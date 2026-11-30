"""Actual native boundary controls, including loaded-file provenance and repair."""
from copy import deepcopy
import json
import os
import shutil
import subprocess
import sys
import uuid


def run_controls(args, component):
    from release_audit import audit_release
    from run_audit import HERE, clone_result, make_results, reject_test, write, score
    from tau2_adapter import public_replay, replay_reference
    from tau2.data_model.benchmark import BenchmarkFrame
    from tau2.metrics.benchmark import export_submission, read_task_trials
    from tau2.multilingual.runtime import load_language
    policy=HERE/'freeze.json'
    base=args.output/'component580'
    controls_root=args.output/'controls';controls_root.mkdir()
    observations=[]
    def record(name, **values):
        observations.append({'name':name,'passed':True,**values})
    loaded=load_language('en','retail',mode='text')
    task64=next(t for t in loaded.tasks if t.id=='64')
    original=replay_reference(task64,loaded)
    fixed=replay_reference(task64,loaded,drop=('64_6',))
    damaged=replay_reference(task64,loaded,drop=('64_6','64_7'))
    assert original['target']==fixed['target']!=damaged['target']
    assert not fixed['failures']
    record('64_reference_repair_and_real_write_negative',original=public_replay(original),
           fixed=public_replay(fixed),damaged=public_replay(damaged),
           decision_for_damaged='regrade; prior target-equivalence withdrawn')
    # Actual same input with no agent writes: a validated zero must stay scored zero.
    no_op=controls_root/'noop64'
    def empty64(value):
        sim=next(s for s in value['simulations'] if s['task_id']=='64')
        actual=score(task64,[],loaded,'component580')
        context=sim['language_context']
        sim.update(actual.model_dump(mode='json'))
        sim['language_context']=context
    clone_result(base,no_op,empty64)
    no_op_report=audit_release(no_op,no_op/'benchmark-frame.json',policy)
    row=next(x for x in no_op_report['brk']['trials'] if x['canonical_task_id']=='64')
    assert row['status']=='scored' and row['reward']==0.0
    record('64_noop_valid_zero_retained',projected_trial=row)
    # No blanket reference-error rejection: task68 has only read failures.
    single68=controls_root/'readonly68'
    make_results(single68,'component580',ids=('68',))
    report68=audit_release(single68,single68/'benchmark-frame.json',policy)
    assert report68['brk']['passed_trials']==1
    db68=report68['decisions'][0]['facts']['DB']
    assert db68['evidence']['reference']['failures']
    assert all(not f['mutating'] for f in db68['evidence']['reference']['failures'])
    record('68_readonly_reference_error_retained',db_fact=db68)
    # Remove and then restore only NL evidence; replay facts are fresh before any reuse.
    missing68=controls_root/'missing_nl68'
    def drop_nl(value):
        value['simulations'][0]['reward_info']['nl_assertions']=None
    clone_result(single68,missing68,drop_nl)
    missing=audit_release(missing68,missing68/'benchmark-frame.json',policy)
    assert missing['brk']['requested']['unscored_trials']==1
    restored=controls_root/'restored_nl68'
    clone_result(single68,restored,lambda value:None)
    recovered=audit_release(restored,restored/'benchmark-frame.json',policy,previous=missing)
    actions={r['criterion']:r['action'] for r in recovered['assessments']}
    assert actions=={'DB':'reuse','NL_ASSERTION':'regrade'} and recovered['brk']['passed_trials']==1
    record('68_nl_recovery_updates_only_affected_criterion',actions=actions,
           caveat='facts revalidated; no saved replay time or model calls claimed')
    again=audit_release(base,base/'benchmark-frame.json',policy,previous=component)
    assert all(x['action']=='reuse' for x in again['assessments'] if x['result'] in ('pass','fail'))
    record('unchanged_receipt_reuse',actions=[x['action'] for x in again['assessments']])
    foreign=controls_root/'foreign_execution'
    clone_result(base,foreign,lambda value:None)
    identity=json.loads((foreign/'run-provenance.json').read_text())
    identity['execution_id']=uuid.uuid4().hex
    write(foreign/'run-provenance.json',identity)
    fresh=audit_release(foreign,foreign/'benchmark-frame.json',policy,previous=component)
    assert not any(x['action']=='reuse' for x in fresh['assessments'])
    record('different_execution_cannot_reuse_identical_run_content',actions=[x['action'] for x in fresh['assessments']])
    frame=BenchmarkFrame.model_validate_json((base/'benchmark-frame.json').read_text())
    duplicate=controls_root/'duplicate'
    def add_duplicate(value):
        dup=deepcopy(value['simulations'][0]);dup['id']='same-task-second-attempt'
        value['simulations'].append(dup)
    clone_result(base,duplicate,add_duplicate)
    observations.append(reject_test('duplicate_task_trial_rejected',lambda:read_task_trials(duplicate/'en-retail/results.json',frame)))
    missing_reward=controls_root/'missing_reward'
    clone_result(base,missing_reward,lambda v:v['simulations'][0].update(reward_info=None))
    out=audit_release(missing_reward,missing_reward/'benchmark-frame.json',policy)
    assert out['native']['requested']['unscored_trials']==1
    assert out['brk']['requested']['unscored_trials']==2
    record('whole_reward_missing_not_zero',native=out['native']['requested'],audited=out['brk']['requested'])
    infra=controls_root/'infrastructure'
    clone_result(base,infra,lambda v:v['simulations'][0].update(termination_reason='infrastructure_error'))
    out=audit_release(infra,infra/'benchmark-frame.json',policy)
    assert out['brk']['requested']['error_trials']==1
    assert out['brk']['trials'][0]['reward'] is None
    record('infrastructure_kept_error_not_model_failure',trial=out['brk']['trials'][0])
    wrong=controls_root/'wrong_binding'
    zh='72f4818e02a34f40e704e6b6406d4bc5317fe850be6366a28212a2bbf41056c1'
    clone_result(base,wrong,lambda v:v['info']['benchmark'].update(binding_revision=zh))
    observations.append(reject_test('wrong_language_binding_rejected',lambda:read_task_trials(wrong/'en-retail/results.json',frame)))
    observations.append(reject_test('partial_frame_refused_complete_export',lambda:export_submission(base,frame,require_complete=True)))
    from tau2.scripts.leaderboard.prepare_submission import _benchmark_package
    observations.append(reject_test('actual_publication_packaging_refuses_partial',lambda:_benchmark_package(base,'text')))
    # Use separate real processes: domain path constants must be resolved after TAU2_DATA_DIR.
    def probe(data):
        env=dict(os.environ,TAU2_DATA_DIR=str(data))
        p=subprocess.run([sys.executable,str(HERE/'run_audit.py'),'--source',str(args.source),
                          '--probe-binding','--result-file',str(base/'en-retail/results.json')],
                         env=env,capture_output=True,text=True,timeout=120)
        if p.returncode:
            raise RuntimeError('binding subprocess failed: '+p.stderr[-2500:])
        return json.loads(p.stdout.strip().splitlines()[-1])
    data_root=controls_root/'data_variants';data_root.mkdir()
    for kind,relative in [('registry','tau2/domains/retail/tasks.json'),
                          ('published','tau2/multilingual/en/retail_tasks_en.json')]:
        data=data_root/kind
        shutil.copytree(args.source/'data',data)
        path=data/relative
        tasks=json.loads(path.read_text())
        task=next(t for t in tasks if t['id']=='105')
        task['user_scenario']['instructions']['reason_for_call']+=' BRK_BINDING_SENTINEL'
        write(path,tasks)
        observed=probe(data)
        if kind=='registry':
            assert not observed['sentinel_effective'] and observed['old_result_accepted']
            assert observed['binding']==json.loads(policy.read_text())['en_binding']
        else:
            assert observed['sentinel_effective'] and not observed['old_result_accepted']
            assert observed['binding']!=json.loads(policy.read_text())['en_binding']
        record('actual_'+kind+'_edit_binding',**observed,
               decision='retain actual old input; edited registry not used' if kind=='registry' else 'rerun for new visible input after publishing a new frame')
    # The old registry task44 is an impact-scope control, never a published trial.
    from tau2.domains.retail.environment import get_environment,get_tasks
    from tau2.data_model.message import ToolCall
    task44=next(t for t in get_tasks() if t.id=='44')
    ends=[]
    for balance in (17.0,25.0):
        env=get_environment()
        env.tools.db.users['aarav_anderson_8794'].payment_methods['gift_card_7245904'].balance=balance
        initial=env.get_db_hash()
        for action in task44.evaluation_criteria.actions:
            reply=env.get_response(ToolCall(id=action.action_id,name=action.name,arguments=action.arguments,requestor=action.requestor))
            assert not reply.error
        ends.append({'initial':initial,'target':env.get_db_hash(),
                     'balance':env.tools.db.users['aarav_anderson_8794'].payment_methods['gift_card_7245904'].balance})
    assert ends[0]['target']!=ends[1]['target']
    assert [x['balance'] for x in ends]==[34.99,42.99]
    record('44_shared_balance_changes_target_outside_release_subset',variants=ends,in_release_counts=False,
           decision='regrade archived evidence against changed DB; no old-input reuse')
    write(controls_root/'observations.json',observations)
    return observations
