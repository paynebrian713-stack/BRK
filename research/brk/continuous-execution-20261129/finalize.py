"""Export explicit evidence and compare historical rows; no private database export."""
from pathlib import Path
import difflib,json,sqlite3,sys
HERE=Path(__file__).resolve().parent
sys.path.insert(0,str(HERE.parent/'brk_rollout_m5_20261128'))
from common import *
import control
backup=DATA/'operator-backups/CONTINUOUS-EXECUTION-20261129/tasks.db'
tables=('m3_tasks','m3_budgets','m3_attempts','m3_stages','m3_artifacts','m3_retries','m3_declarations','m5_workspaces','m5_revisions')
checks={}
with sqlite3.connect(backup.as_uri()+'?mode=ro',uri=True) as before,sqlite3.connect((DATA/'tasks.db').as_uri()+'?mode=ro',uri=True) as after:
    before.row_factory=after.row_factory=sqlite3.Row
    for t in tables:
        rows=before.execute('SELECT rowid,* FROM '+t).fetchall()
        current={r[0]:list(r)[1:] for r in after.execute('SELECT rowid,* FROM '+t)}
        unchanged=all(current.get(r[0])==list(r)[1:] for r in rows)
        checks[t]=dict(historical_rows=len(rows),all_prior_rows_unchanged=unchanged)
        assert unchanged,t+' changed prior data'
    assert before.execute("SELECT value FROM m3_meta WHERE key='cursor_key'").fetchone()[0]==after.execute("SELECT value FROM m3_meta WHERE key='cursor_key'").fetchone()[0]
    targets=[dict(r) for r in after.execute("SELECT t.id,t.request,t.state,a.id AS attempt_id,a.result,a.charged_wall,a.charged_cpu FROM m3_tasks t LEFT JOIN m3_attempts a ON t.current_attempt=a.id WHERE t.request='BRK01-CONTINUOUS-NS-CAP-CROSSING-20261129-01'")]
    for t in targets:
        result=json.loads(t.pop('result')) if t['result'] else {}
        t['result']={k:result.get(k) for k in ('verifier_fingerprint','acceptance_policy_id','acceptance_committed','actual_axiom_dependencies',
            'execution_policy_fingerprint','execution_mode','cumulative_limits_enforced','reason','verification_wall_seconds',
            'measured_user_cpu_seconds','generated_source_sha256','acceptance_evidence_identity','stages')}
    failures=[]
    for t in after.execute("SELECT t.id,t.research,t.request,a.id AS attempt_id,a.state,a.result,a.charged_wall,a.charged_cpu FROM m3_tasks t JOIN m3_attempts a ON a.task=t.id WHERE (t.request LIKE 'CONTINUOUS-%' OR t.request='BRK01-CONTINUOUS-NS-CAP-CROSSING-20261129-01') AND a.state NOT IN ('running','goal-prepared','verified-lemma')"):
        row=dict(t);r=json.loads(row.pop('result')) if t['result'] else {}
        row.update(reason=r.get('reason'),acceptance_committed=r.get('acceptance_committed'),
            stages=[dict(stage=s['stage'],exit_code=s['run']['exit_code'],log_sha256=s.get('log_sha256')) for s in r.get('stages',[])])
        logbase=DATA/'artifacts'/row['attempt_id']
        row['nonempty_logs']=[dict(label=p.name,sha256=digest(p.read_bytes()),text=p.read_text(encoding='utf-8',errors='replace')[:16000]) for p in logbase.glob('*.log') if p.stat().st_size]
        failures.append(row)
    batch_usage=[]
    for b in after.execute('SELECT * FROM m3_budgets'):
        count,wall,cpu=after.execute("SELECT count(*),COALESCE(sum(a.charged_wall),0),COALESCE(sum(a.charged_cpu),0) FROM m3_attempts a JOIN m3_tasks t ON a.task=t.id WHERE t.budget=?",(b['id'],)).fetchone()
        batch_usage.append(dict(research_id=b['research'],budget_context=b['id'],attempts=count,charged_wall=wall,charged_user_cpu=cpu))
save(HERE/'all-new-failures.json',failures)
save(HERE/'ns-cap-crossing-result.json',targets)
profile=read(HERE/'execution-profile.json')
for rel,sha in profile['payload']['sources'].items():assert digest((OUT/rel).read_bytes())==sha
corehash=digest((CORE/'data/brk.sqlite3').read_bytes())
assert corehash==read(HERE/'deployment-invariants.json')['core_sha256']
health=control.health();assert health and health['fingerprint']==profile['payload']['proof_verifier_fingerprint']
recovery=read(HERE/'detached-service-recovery.json');assert health['pid']==recovery['health']['pid']
result=dict(historical_tables=checks,cursor_secret_unchanged=True,core_sha256=corehash,core_unchanged=True,
    verifier_and_isolation_source_hashes_unchanged=profile['payload']['sources'],health=health,tunnel=control.tunnel_ready(),
    broker_lifecycle=read(DATA/'broker-lifecycle.json'),tunnel_lifecycle=read(DATA/'tunnel-lifecycle.json'),
    batch_usage=batch_usage,all_previous_costs_preserved=True,
    runtime_component_sha256={n:digest((ROOT/n).read_bytes()) for n in ('broker.py','continuous_execution.py','control.py','detached_service.py')})
save(HERE/'final-invariants.json',result)
patch=[]
for n in ('broker.py','control.py'):
    rel='outputs/brk_rollout_m5_20261128/'+n
    patch.extend(difflib.unified_diff((HERE/'baseline'/n).read_text(encoding='utf-8').splitlines(keepends=True),
        (ROOT/n).read_text(encoding='utf-8').splitlines(keepends=True),fromfile='a/'+rel,tofile='b/'+rel))
(HERE/'runtime.patch').write_text(''.join(patch),encoding='utf-8')
integration=read(HERE/'integration-result.json')
print(json.dumps(dict(positive=integration['positive']['task_id'],positive_wall=integration['positive']['result']['verification_wall_seconds'],
    negative=integration['negative']['state'],negative_reason=integration['negative']['result'].get('reason'),
    ns_crossing=[dict(task_id=t['id'],state=t['state'],wall=t['charged_wall']) for t in targets],
    prior_rows_unchanged=True,core_unchanged=True,batch_usage=batch_usage,health=health)))
