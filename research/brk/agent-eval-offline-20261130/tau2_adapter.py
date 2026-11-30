"""Finite, pinned English Retail adapter over actual native replay and export."""
from copy import deepcopy
from pathlib import Path
import hashlib
import json
import re

from release_audit import assess, digest, direct_decision


def jsonable(value):
    return value.model_dump(mode='json') if hasattr(value, 'model_dump') else value


def save_json(path, value):
    path = Path(path)
    path.parent.mkdir(parents=True, exist_ok=True)
    path.write_text(json.dumps(jsonable(value), ensure_ascii=False, indent=2) + '\n', encoding='utf-8')


def save_immutable(path, value):
    path = Path(path)
    body = json.dumps(jsonable(value), ensure_ascii=False, indent=2) + '\n'
    if path.exists():
        if path.read_text(encoding='utf-8') != body:
            raise ValueError('Attempt to overwrite immutable evidence: ' + str(path))
        return
    path.parent.mkdir(parents=True, exist_ok=True)
    path.write_text(body, encoding='utf-8')


def hashes(env):
    return {'agent': env.get_db_hash(), 'user': env.get_user_db_hash()}


def environment(loaded):
    from tau2.domains.retail.environment import get_environment
    from tau2.multilingual.runtime import language_environment_kwargs
    return get_environment(**deepcopy(language_environment_kwargs(loaded)))


def initialize(env, task, history):
    initial = task.initial_state
    env.set_state(initialization_data=initial.initialization_data if initial else None,
                  initialization_actions=initial.initialization_actions if initial else None,
                  message_history=list(history), strict=True)


def replay_reference(task, loaded, *, drop=()):
    from tau2.data_model.message import AssistantMessage, ToolCall
    initial = task.initial_state
    history = list(initial.message_history or []) if initial else []
    env = environment(loaded)
    initialize(env, task, history)
    start = hashes(env)
    failures = []
    steps = []
    for action in task.evaluation_criteria.actions or []:
        if action.action_id in drop:
            continue
        mutating = env._is_mutating_tool(action.name)
        call = ToolCall(id=action.action_id, name=action.name, arguments=action.arguments,
                        requestor=action.requestor)
        response = env.get_response(call)
        step = {'action_id': action.action_id, 'tool': action.name,
                'mutating': mutating, 'error': bool(response.error)}
        if response.error:
            step['diagnostic'] = response.content
            failures.append(step)
        steps.append(step)
        history.extend([AssistantMessage(role='assistant', tool_calls=[call]), response])
    return {'initial': start, 'target': hashes(env), 'failures': failures,
            'steps': steps, 'messages': history, 'dropped': list(drop)}


def public_replay(row):
    return {k: v for k, v in row.items() if k != 'messages'}


def facts_for(task, sim, loaded):
    """Revalidate facts; no arbitrary caller-provided certificate can enter here."""
    original = replay_reference(task, loaded)
    mutating_failures = [x for x in original['failures'] if x['mutating']]
    recovery = None
    valid_target = not mutating_failures
    if task.id == '64' and mutating_failures:
        # This is the one explicitly frozen repair, not a general failure-skipping rule.
        if [x['action_id'] for x in mutating_failures] == ['64_6']:
            recovery = replay_reference(task, loaded, drop=('64_6',))
            valid_target = (not any(x['mutating'] for x in recovery['failures'])
                            and original['initial'] == recovery['initial']
                            and original['target'] == recovery['target'])
    predicted = environment(loaded)
    initialize(predicted, task, sim.get_messages())
    predicted_hashes = hashes(predicted)
    raw = sim.reward_info
    db_value = predicted_hashes == original['target'] if valid_target else None
    reason = 'reference_validated' if valid_target else 'invalid_reference'
    if recovery is not None and valid_target:
        reason = 'same_target_after_legal_reference_repair'
    if db_value is not None and raw is not None and raw.db_check is not None:
        if raw.db_check.db_match != db_value:
            db_value, reason = None, 'conflicting_db_observations'
    db_dependencies = {'reference': public_replay(original), 'recovery': public_replay(recovery) if recovery else None,
                       'candidate': predicted_hashes, 'loaded_pins': jsonable(loaded.artifact_pins)}
    facts = {'DB': {'value': db_value, 'reason': reason,
                    'dependency_sha256': digest(db_dependencies), 'evidence': db_dependencies}}
    expected = task.evaluation_criteria.nl_assertions or []
    checks = raw.nl_assertions if raw is not None else None
    if raw is None:
        nl_value, nl_reason = None, 'whole_reward_missing'
    elif not expected:
        nl_value, nl_reason = True, 'no_nl_assertions_in_frozen_task'
    elif (checks is not None and [x.nl_assertion for x in checks] == expected
          and ((raw.info or {}).get('nl') or {}).get('fixture_stub') == 'passing-nl-v1'):
        nl_value, nl_reason = all(x.met for x in checks), 'controlled_fixture_stub_not_real_nl_evidence'
    else:
        nl_value, nl_reason = None, 'missing_or_unsupported_nl_evidence'
    facts['NL_ASSERTION'] = {'value': nl_value, 'reason': nl_reason,
        'dependency_sha256': digest({'expected': expected, 'checks': [jsonable(x) for x in checks or []],
                                    'kind': nl_reason}), 'evidence_kind': 'fixture-or-empty-criterion'}
    return facts


def project(trial, decision, *, raw_present=True):
    from tau2.data_model.benchmark import TrialStatus
    from tau2.metrics.agent_metrics import is_successful
    if trial.status == TrialStatus.ERROR:
        return trial
    if not raw_present:
        return trial.model_copy(update={'status': TrialStatus.UNSCORED, 'reward': None})
    if decision == 'fail':
        return trial.model_copy(update={'status': TrialStatus.SCORED, 'reward': 0.0})
    if decision == 'hold':
        return trial.model_copy(update={'status': TrialStatus.UNSCORED, 'reward': None})
    # This adapter never upgrades an original scalar to passing.
    if trial.reward is None or not is_successful(trial.reward):
        return trial.model_copy(update={'status': TrialStatus.UNSCORED, 'reward': None})
    return trial


def summaries(frame, trials, selection):
    from tau2.metrics.agent_metrics import is_successful
    from tau2.metrics.benchmark import summarize, summarize_selection
    from tau2.data_model.benchmark import TrialStatus
    return {'official': jsonable(summarize(frame, trials)),
            'requested': jsonable(summarize_selection(frame, trials, selection)),
            'passed_trials': sum(t.status == TrialStatus.SCORED and is_successful(t.reward) for t in trials),
            'trials': [jsonable(t) for t in trials]}


def audit_saved(root, frame_path, policy_path, *, previous=None):
    from tau2.data_model.benchmark import BenchmarkFrame, BenchmarkPlan
    from tau2.data_model.simulation import Results
    from tau2.metrics.benchmark import export_submission, load_submission
    from tau2.multilingual.runtime import load_language, task_digest
    from tau2.runner.presets import verify_frame
    here = Path(__file__).resolve().parent
    pins = json.loads((here/'pins.json').read_text())
    policy_bytes = policy_path.read_bytes()
    if hashlib.sha256(policy_bytes).hexdigest() != pins['freeze_sha256']:
        raise ValueError('Policy differs from the pre-experiment frozen bytes')
    policy = json.loads(policy_bytes)
    if policy['scope'] != 'controlled-propagation-test; no real agent benchmark or production release approval':
        raise ValueError('This adapter admits only the frozen propagation lab')
    frame = BenchmarkFrame.model_validate_json(frame_path.read_text())
    verify_frame(frame, 'text')
    plan = BenchmarkPlan.model_validate_json((root/'benchmark-plan.json').read_text())
    if frame != plan.frame:
        raise ValueError('Saved frame and execution plan disagree')
    native = export_submission(root, frame)
    native_path = root/'native-submission.json'
    save_immutable(native_path, native)
    if load_submission(native_path) != native:
        raise ValueError('Native exported submission did not round trip')
    results_path = root/'en-retail/results.json'
    results = Results.load(results_path)
    if results.info.git_commit != policy['tau2_revision']:
        raise ValueError('Native run metadata lacks the expected runtime commit')
    sims = {(s.task_id, s.trial): s for s in results.simulations}
    loaded = load_language('en', 'retail', mode='text')
    tasks = {t.id: t for t in loaded.tasks}
    provenance = json.loads((root/'run-provenance.json').read_text())
    if provenance['runtime_revision'] != policy['tau2_revision'] or provenance['mode'] != 'synthetic-offline':
        raise ValueError('Unsupported run provenance')
    if not re.fullmatch('[0-9a-f]{32}', provenance.get('execution_id', '')):
        raise ValueError('A distinct recorded execution identity is required')
    rows, projected, direct, guarded, decisions = [], [], [], [], []
    previous_rows = (previous or {}).get('assessments', [])
    for trial in native.trials:
        if (trial.language, trial.domain) != ('en', 'retail'):
            raise ValueError('Finite adapter does not cover another cell')
        sim = sims[(trial.canonical_task_id, trial.trial)]
        task = tasks[sim.task_id]
        required = [x.value for x in task.evaluation_criteria.reward_basis]
        facts = facts_for(task, sim, loaded)
        for name in required:
            facts.setdefault(name, {'value': None, 'reason': 'unsupported_required_criterion'})
        scope = digest({'runtime': policy['tau2_revision'], 'binding': trial.binding_revision,
                        'conditions': trial.condition_fingerprint, 'task': task_digest(task),
                        'simulation_id': sim.id, 'transcript': [jsonable(x) for x in sim.get_messages()],
                        'provenance': provenance})
        run_id = f'{sim.id}/{trial.canonical_task_id}/{trial.trial}'
        decision = assess(scope, run_id, pins['freeze_sha256'], required, facts, previous=previous_rows)
        decision['conjunction_result'] = decision['release']
        if trial.status.value == 'error':
            decision['release'] = 'error'
        elif sim.reward_info is None:
            decision['release'] = 'hold'
        direct_status = direct_decision(required, facts)
        raw = sim.reward_info
        guarded_status = 'hold' if raw is None or ('DB' in required and raw.db_check is None) else 'pass'
        projected.append(project(trial, decision['release'], raw_present=raw is not None))
        direct.append(project(trial, direct_status, raw_present=raw is not None))
        guarded.append(project(trial, 'hold') if guarded_status == 'hold' else trial)
        rows.extend(decision['assessments'])
        decision.update(canonical_task_id=trial.canonical_task_id, simulation_id=sim.id,
                        raw_reward=raw.reward if raw else None, original_native_trial=jsonable(trial),
                        projected_trial=jsonable(projected[-1]), direct_evidence_decision=direct_status)
        decisions.append(decision)
    report = {'scope': policy['scope'], 'production_release_approved': False,
              'policy_sha256': pins['freeze_sha256'],
              'run_provenance': provenance,
              'native_result_sha256': hashlib.sha256(results_path.read_bytes()).hexdigest(),
              'native_submission_sha256': hashlib.sha256(native_path.read_bytes()).hexdigest(),
              'native': summaries(frame, native.trials, plan.selection),
              'minimal_guard': summaries(frame, guarded, plan.selection),
              'direct_evidence': summaries(frame, direct, plan.selection),
              'brk': summaries(frame, projected, plan.selection),
              'decisions': decisions, 'assessments': rows,
              'previous_receipt_sha256': digest(previous) if previous else None}
    report['audit_evidence_id'] = digest(report)
    save_immutable(root/'audit-history'/(report['audit_evidence_id']+'.json'), report)
    save_json(root/'release-audit.json', report)  # mutable projection; immutable receipts above
    return report
