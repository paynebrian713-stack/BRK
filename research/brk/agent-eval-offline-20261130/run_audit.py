"""One offline command: actual native scoring, save, export and scoped release audit."""
import argparse
from copy import deepcopy
from importlib.metadata import distributions
import hashlib
import json
import os
from pathlib import Path
import platform
import resource
import shutil
import subprocess
import sys
import time
import uuid
from unittest.mock import patch

import network_guard
network_guard.install()

HERE = Path(__file__).resolve().parent


def sha(path):
    return hashlib.sha256(Path(path).read_bytes()).hexdigest()


def write(path, value):
    from tau2_adapter import save_json
    save_json(path, value)


def configure(source):
    os.environ.setdefault('TAU2_DATA_DIR', str(source/'data'))
    os.environ['LITELLM_LOCAL_MODEL_COST_MAP'] = 'True'
    sys.path.insert(0, str(source/'src'))


def validate_sources(source):
    def git(*args):
        return subprocess.check_output(['git', '-C', str(source), *args], text=True).strip()
    pins = json.loads((HERE/'pins.json').read_text())
    policy = json.loads((HERE/'freeze.json').read_text())
    if git('rev-parse', 'HEAD') != policy['tau2_revision']:
        raise ValueError('Runtime checkout has the wrong revision')
    if git('status', '--porcelain', '--untracked-files=no'):
        raise ValueError('Tracked runtime files were modified')
    if sha(HERE/'freeze.json') != pins['freeze_sha256']:
        raise ValueError('Frozen policy bytes changed')
    for item in pins['sources']:
        if item['repository'] == 'sierra-research/tau2-bench' and item['revision'] == policy['tau2_revision']:
            path = source/item['path']
        elif item['path'] == policy['pr580_component'] and item['revision'] == policy['pr580_revision']:
            path = HERE/'pr580_evaluator_env.py'
        elif item['path'] == policy['migration_path']:
            path = HERE/'migration.py'
        else:
            continue
        if sha(path) != item['sha256']:
            raise ValueError('Source digest mismatch: ' + str(path))
    return {'revision': git('rev-parse', 'HEAD'), 'tracked_clean': True,
            'uv_lock_sha256': sha(source/'uv.lock'), 'policy_sha256': pins['freeze_sha256']}


def score(task, history, loaded, scorer):
    from runpy import run_path
    from tau2.data_model.simulation import NLAssertionCheck, RewardInfo, SimulationRun, TerminationReason
    from tau2.data_model.tasks import RewardType
    from tau2.environment.environment import Environment
    from tau2.evaluator import evaluator
    from tau2.multilingual.runtime import language_environment_kwargs
    original_nl = evaluator.NLAssertionsEvaluator.calculate_reward
    def fixture_nl(task, full_trajectory):
        if not task.evaluation_criteria.nl_assertions:
            return original_nl(task=task, full_trajectory=full_trajectory)
        network_guard.STATE['nl_fixture_calls'] += 1
        return RewardInfo(reward=1.0,
            nl_assertions=[NLAssertionCheck(nl_assertion=a, met=True, justification='controlled passing stub; not a real NL judge')
                           for a in task.evaluation_criteria.nl_assertions],
            reward_basis=[RewardType.NL_ASSERTION], reward_breakdown={RewardType.NL_ASSERTION: 1.0},
            info={'fixture_stub': 'passing-nl-v1'})
    klass = evaluator.EnvironmentEvaluator if scorer == 'native' else run_path(str(HERE/'pr580_evaluator_env.py'))['EnvironmentEvaluator']
    sim = SimulationRun(id='fixture-'+task.id, task_id=task.id, trial=0,
        start_time='2026-11-30T00:00:00Z', end_time='2026-11-30T00:00:00Z', duration=0,
        termination_reason=TerminationReason.AGENT_STOP, messages=history)
    with patch.object(Environment, 'is_mutating_tool', Environment._is_mutating_tool, create=True), \
         patch.object(evaluator, 'EnvironmentEvaluator', klass), \
         patch.object(evaluator.NLAssertionsEvaluator, 'calculate_reward', side_effect=fixture_nl):
        sim.reward_info = evaluator.evaluate_simulation(simulation=sim, task=task,
            evaluation_type=evaluator.EvaluationType.ALL, solo_mode=False, domain='retail',
            env_kwargs=deepcopy(language_environment_kwargs(loaded)),
            communicate_scoring=evaluator.CommunicateScoring(), customer_language='en')
    return sim


def make_results(root, scorer, ids=('17','64','105')):
    from tau2.data_model.simulation import Results, TextRunConfig
    from tau2.multilingual.runtime import load_language
    from tau2.runner.helpers import get_info, select_run_tasks
    from tau2.runner.presets import BenchmarkRequest, resolve_benchmark
    from tau2_adapter import replay_reference
    plan = resolve_benchmark(BenchmarkRequest(preset='text',
        template=TextRunConfig(num_trials=1, task_ids=list(ids), workers=0,
            llm_agent='offline-fixture', llm_user='offline-fixture'),
        languages=['en'], domains=['retail'], output=root))
    config, = plan.configs
    loaded = load_language('en', 'retail', mode='text')
    tasks = select_run_tasks(config, loaded)
    info = get_info(config, tasks=tasks)
    if info.git_commit != '989d3285ae669e49503324bdb9981bf14fccedeb':
        raise ValueError('Native Info.git_commit is missing or does not identify the frozen runtime')
    sims = []
    traces = {}
    for task in tasks:
        replayed = replay_reference(task, loaded)
        history = [] if task.id == '105' else replayed['messages']
        sim = score(task, history, loaded, scorer)
        sim.language_context = info.language_tasks[task.id]
        sims.append(sim)
        traces[task.id] = {'reward': sim.reward_info.reward,
            'db_check': sim.reward_info.db_check.model_dump() if sim.reward_info.db_check else None,
            'component_info': sim.reward_info.info, 'reference_errors': replayed['failures']}
    root.mkdir(parents=True, exist_ok=True)
    write(root/'benchmark-frame.json', plan.frame)
    write(root/'benchmark-plan.json', plan)
    Results(info=info, tasks=tasks, simulations=sims).save(root/'en-retail/results.json', format='json')
    write(root/'run-provenance.json', {'mode':'synthetic-offline', 'scorer':scorer,
        'execution_id':uuid.uuid4().hex,
        'runtime_revision':'989d3285ae669e49503324bdb9981bf14fccedeb',
        'component_sha256':sha(HERE/'pr580_evaluator_env.py') if scorer != 'native' else None,
        'shim':'scoped Environment.is_mutating_tool -> _is_mutating_tool',
        'nl_fixture':'passing-nl-v1', 'harness_source_sha256':sha(__file__)})
    return traces


def probe_binding(args):
    from tau2.multilingual.runtime import load_language, task_digest
    from tau2.runner.presets import binding_revision, load_frame
    from tau2.metrics.benchmark import read_task_trials
    loaded = load_language('en','retail',mode='text')
    task = next(t for t in loaded.tasks if t.id == '105')
    payload = task.model_dump(mode='json')
    result = {'binding':binding_revision(loaded), 'task_sha256':task_digest(task),
              'sentinel_effective':'BRK_BINDING_SENTINEL' in json.dumps(payload),
              'task_file':loaded.binding.tasks_file,
              'registry_file_sha256':sha(Path(os.environ['TAU2_DATA_DIR'])/'tau2/domains/retail/tasks.json'),
              'published_file_sha256':sha(Path(os.environ['TAU2_DATA_DIR'])/'tau2/multilingual/en/retail_tasks_en.json')}
    try:
        read_task_trials(args.result_file, load_frame('text'))
        result['old_result_accepted'] = True
    except ValueError as error:
        result.update(old_result_accepted=False, rejection=str(error))
    print(json.dumps(result))


def clone_result(source, target, edit):
    shutil.copytree(source, target, ignore=shutil.ignore_patterns('native-submission.json','release-audit.json','audit-history'))
    path = target/'en-retail/results.json'
    value = json.loads(path.read_text())
    edit(value)
    write(path, value)


def reject_test(name, operation):
    try:
        operation()
    except (ValueError, TypeError) as error:
        return {'name': name, 'passed': True, 'actual_rejection': str(error)}
    raise AssertionError('Expected rejection missing: '+name)


def main(args):
    start = time.perf_counter()
    source_info = validate_sources(args.source)
    from tau2_adapter import save_json
    from release_audit import audit_release
    from controls import run_controls
    from test_core import run_tests
    network_guard.block_models()
    from loguru import logger
    logger.remove()
    logger.add(sys.stderr, level='WARNING')
    if any(name != 'lo' for name in os.listdir('/sys/class/net')):
        raise RuntimeError('Execute inside the documented network-none container')
    if args.output.exists() and any(args.output.iterdir()):
        raise ValueError('Use a fresh output directory; previous attempts are immutable')
    args.output.mkdir(parents=True, exist_ok=True)
    unit = run_tests()
    policy = HERE/'freeze.json'
    traces, reports = {}, {}
    for scorer in ('native', 'component580'):
        root = args.output/scorer
        traces[scorer] = make_results(root, scorer)
        reports[scorer] = audit_release(root, root/'benchmark-frame.json', policy)
        print('SCORED_EXPORTED_AUDITED', scorer, flush=True)
    component = reports['component580']
    controls = run_controls(args, component)
    same = component['brk']['trials'] == component['direct_evidence']['trials']
    assert same, 'Strong-baseline comparison disagrees'
    expected = json.loads(policy.read_text())['baselines']
    lanes = {'native':reports['native']['native'], 'component580':component['native'],
             'minimal_guard':component['minimal_guard'], 'direct_evidence':component['direct_evidence'], 'brk':component['brk']}
    for item in expected:
        observed = lanes[item['id']]
        actual = {'passed':observed['passed_trials'], 'scored':observed['requested']['scored_trials'],
                  'unscored':observed['requested']['unscored_trials']}
        assert actual == item['expected'], (item['id'], actual, item['expected'])
        assert observed['official']['expected_trials'] == 900 and observed['official']['score'] is None
    assert network_guard.STATE['model_api_attempts'] == 0
    result = {'freeze_commit':(HERE/'freeze-commit.txt').read_text().strip(),
        'scope':'synthetic propagation audit; not agent capability or production approval',
        'source':source_info, 'python':platform.python_version(),
        'packages':{d.metadata['Name']:d.version for d in distributions() if d.metadata['Name']},
        'harness_sha256':{p.name:sha(p) for p in HERE.glob('*.py')},
        'wall_seconds':time.perf_counter()-start,
        'user_cpu_seconds':resource.getrusage(resource.RUSAGE_SELF).ru_utime,
        'max_rss_kib':resource.getrusage(resource.RUSAGE_SELF).ru_maxrss,
        'child_user_cpu_seconds':resource.getrusage(resource.RUSAGE_CHILDREN).ru_utime,
        'network_guard':network_guard.STATE, 'network_interfaces':os.listdir('/sys/class/net'),
        'lanes':lanes, 'native_score_records':traces, 'core_tests':unit, 'controls':controls,
        'strong_baseline_same_decisions':same, 'demonstrated_model_retests_saved':0,
        'manual_review_time_saved':None, 'framework_expansion':'stop; no demonstrated incremental decision benefit',
        'production_release_approved':False, 'online_brk_modified':False}
    save_json(args.output/'report.json', result)
    print(json.dumps({'passed':True,'controls':len(controls),'wall_seconds':result['wall_seconds'],
                      'model_api_attempts':0,'strong_baseline_same_decisions':same}))


if __name__ == '__main__':
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument('--source',type=Path,required=True)
    parser.add_argument('--output',type=Path)
    parser.add_argument('--probe-binding',action='store_true')
    parser.add_argument('--result-file',type=Path)
    args = parser.parse_args()
    args.source = args.source.resolve()
    configure(args.source)
    if args.probe_binding:
        probe_binding(args)
    else:
        if not args.output:
            parser.error('--output is required')
        main(args)
