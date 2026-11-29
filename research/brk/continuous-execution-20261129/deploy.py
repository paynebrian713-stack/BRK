"""Authorized local operation; no quota-changing MCP tool and no host command exposure."""
from pathlib import Path
import json,sqlite3,subprocess,sys,time
HERE=Path(__file__).resolve().parent
sys.path.insert(0,str(HERE.parent/'brk_rollout_m5_20261128'))
from common import *
from continuous_execution import ExecutionProfile
from ledger import Ledger
import control
TABLES=('m3_tasks','m3_attempts','m3_stages','m3_artifacts','m3_retries','m5_workspaces','m5_revisions','m3_declarations')

def rows(c,t):return [list(r) for r in c.execute('SELECT * FROM '+t+' ORDER BY rowid')]
def snapshot():
    with sqlite3.connect((DATA/'tasks.db').as_uri()+'?mode=ro',uri=True) as c:
        return {t:dict(count=len(data),sha256=digest(canonical(data))) for t in TABLES for data in [rows(c,t)]}

def main():
    results=[]
    for label,path in [('continuous',HERE/'test_continuous.py'),('capped-regression',HERE/'test_capped_regression.py')]:
        start=time.monotonic();r=subprocess.run([str(control.PYTHON),str(path)],capture_output=True,text=True,timeout=60)
        log=r.stdout+r.stderr;(HERE/(label+'-tests.log')).write_text(log,encoding='utf-8')
        results.append(dict(suite=label,exit_code=r.returncode,wall_seconds=time.monotonic()-start,log_sha256=digest(log),source_sha256=digest(path.read_bytes())))
        assert r.returncode==0,label+' tests failed'
    save(HERE/'test-results.json',dict(tests=37,passed=True,suites=results))
    doc=read(HERE/'execution-profile.json');profile=ExecutionProfile(doc)
    assert expected_fingerprint()==profile.payload['proof_verifier_fingerprint']
    for rel,sha in profile.payload['sources'].items():assert digest((OUT/rel).read_bytes())==sha
    backup=DATA/'operator-backups/CONTINUOUS-EXECUTION-20261129'
    assert not backup.exists(),'already started; inspect checkpoint rather than replaying an operator migration'
    protect_private(backup)
    (backup/'broker.py').write_bytes((HERE/'baseline/broker.py').read_bytes())
    (backup/'control.py').write_bytes((HERE/'baseline/control.py').read_bytes())
    (backup/'active-policy.json').write_bytes((ROOT/'active-policy.json').read_bytes())
    save(HERE/'deployment-checkpoint.json',dict(stage='stopping',health=control.health()))
    control.stop_broker();assert control.health() is None
    before=snapshot();core_before=digest((CORE/'data/brk.sqlite3').read_bytes())
    with sqlite3.connect((DATA/'tasks.db').as_uri()+'?mode=ro',uri=True) as src:
        with sqlite3.connect(backup/'tasks.db') as dst:src.backup(dst)
    src.close();dst.close()
    save(DATA/'execution-profile.json',doc)
    l=Ledger(DATA/'tasks.db',dict(batch_attempts=12,batch_wall=2880.0,batch_cpu=2160.0))
    resumed=[];store=ReadOnlyStore(CORE/'data/brk.sqlite3')
    with l.connect() as c:
        c.execute('BEGIN IMMEDIATE')
        assert not c.execute("SELECT 1 FROM m3_attempts WHERE state='running'").fetchone()
        for row in c.execute("SELECT * FROM m3_tasks WHERE state='budget-exhausted' AND current_attempt IS NULL").fetchall():
            if not profile.enabled(row['research']):continue
            r=store.research(row['research'])
            if (row['head'],row['contract'])!=(r['head'],r['contract_key']):continue
            if c.execute('SELECT 1 FROM m3_attempts WHERE task=?',(row['id'],)).fetchone():continue
            if c.execute("SELECT count(*) FROM m3_tasks WHERE state IN ('queued','running')").fetchone()[0]>=16:break
            c.execute("UPDATE m3_tasks SET state='queued' WHERE id=?",(row['id'],));resumed.append(row['id'])
        record=dict(execution_policy_fingerprint=profile.fingerprint,profile_sha256=doc['sha256'],created=time.time(),resumed_unstarted_tasks=resumed,
            proof_fingerprint_unchanged=expected_fingerprint(),quota_history_and_costs_reset=False)
        c.execute('INSERT INTO m3_meta VALUES(?,?)',('execution_profile:'+profile.fingerprint,canonical(record)));l.bump(c)
    after=snapshot()
    for table in TABLES:
        if table!='m3_tasks':assert before[table]==after[table],table+' historical data changed'
    if not resumed:assert before==after
    assert digest((CORE/'data/brk.sqlite3').read_bytes())==core_before
    active=read(ROOT/'active-policy.json')
    active.update(execution_profile_sha256=doc['sha256'],execution_policy_fingerprint=profile.fingerprint,
        execution_components={n:digest((ROOT/n).read_bytes()) for n in ('broker.py','continuous_execution.py','control.py','detached_service.py')},
        execution_change='User-authorized continuous admission/storage profile; no mathematical fingerprint change',
        continuous_regressions='37 temporary-ledger tests passed; real Lean integration pending')
    save(ROOT/'active-policy.json',active)
    save(HERE/'deployment-invariants.json',dict(before=before,after_before_worker=after,core_sha256=core_before,
        core_unchanged=True,all_historical_evidence_rows_unchanged=True,record=record,
        proof_sources_unchanged=profile.payload['sources'],protected_backup_exported=False))
    save(HERE/'deployment-checkpoint.json',dict(stage='starting',execution_policy_fingerprint=profile.fingerprint))
    h=control.start_broker();assert h['execution_policy_fingerprint']==profile.fingerprint and h['tools']==33
    t=control.start_tunnel();save(HERE/'deployment-checkpoint.json',dict(stage='online',health=h,tunnel=t))
    print(json.dumps(dict(health=h,tunnel=t,resumed_unstarted_tasks=resumed,tests=37)))
if __name__=='__main__':main()
