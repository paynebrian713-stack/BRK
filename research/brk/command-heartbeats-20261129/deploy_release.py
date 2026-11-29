"""Operator deployment: preserve all ledger rows and mathematical core, with guarded rollback."""
from pathlib import Path
import json,os,sqlite3,sys,time
HERE=Path(__file__).resolve().parent;OUT=Path(os.environ['BRK_RUNTIME_OUTPUTS']).resolve()
sys.path[:0]=[str(HERE),str(OUT/'brk_rollout_m5_20261128')]
from common import *
from compile_budget import CompileBudget
import control
TABLES=('m3_tasks','m3_attempts','m3_stages','m3_artifacts','m3_retries','m5_workspaces','m5_revisions','m3_declarations')
def snapshot():
    with sqlite3.connect((DATA/'tasks.db').as_uri()+'?mode=ro',uri=True) as c:
        return {t:dict(count=len(rows),sha256=digest(canonical(rows))) for t in TABLES
            for rows in [[list(r) for r in c.execute('SELECT * FROM '+t+' ORDER BY rowid')]]}
def main():
    prepared=read(HERE/'prepared.json');tests=read(HERE/'tests.json')
    assert tests['passed'] and tests['total_tests']==45
    assert digest((ROOT/'broker.py').read_bytes())==prepared['broker_before_sha256']
    assert digest((HERE/'broker.updated.py').read_bytes())==prepared['broker_after_sha256']
    document=read(HERE/'compiler-profile.json');profile=CompileBudget(document)
    assert profile.fingerprint==prepared['compiler_policy_fingerprint']
    for rel,h in prepared['core_sources'].items():assert digest((OUT/rel).read_bytes())==h
    with sqlite3.connect((DATA/'tasks.db').as_uri()+'?mode=ro',uri=True) as c:
        assert c.execute("SELECT count(*) FROM m3_tasks WHERE state IN ('queued','running')").fetchone()[0]==0,'active verification; wait before deployment'
    backup=DATA/'operator-backups/COMMAND-HEARTBEATS-20261129'
    assert not backup.exists(),'deployment already started; inspect checkpoint'
    protect_private(backup)
    (backup/'broker.py').write_bytes((ROOT/'broker.py').read_bytes())
    (backup/'active-policy.json').write_bytes((ROOT/'active-policy.json').read_bytes())
    save(HERE/'deployment-checkpoint.json',dict(stage='stopping',before_health=control.health()))
    control.stop_broker();assert control.health() is None
    before=snapshot();core_before=digest((CORE/'data/brk.sqlite3').read_bytes())
    with sqlite3.connect((DATA/'tasks.db').as_uri()+'?mode=ro',uri=True) as src:
        with sqlite3.connect(backup/'tasks.db') as dst:src.backup(dst)
    src.close();dst.close()
    try:
        (ROOT/'compile_budget.py').write_bytes((HERE/'compile_budget.py').read_bytes())
        (ROOT/'broker.py').write_bytes((HERE/'broker.updated.py').read_bytes())
        save(DATA/'compiler-profile.json',document)
        active=read(ROOT/'active-policy.json')
        active['execution_components']['broker.py']=digest((ROOT/'broker.py').read_bytes())
        active.update(compiler_profile_sha256=document['sha256'],compiler_policy_fingerprint=profile.fingerprint,
            compiler_components={'compile_budget.py':digest((ROOT/'compile_budget.py').read_bytes())})
        save(ROOT/'active-policy.json',active)
        after=snapshot();assert before==after,'historical ledger rows changed'
        assert digest((CORE/'data/brk.sqlite3').read_bytes())==core_before
        save(HERE/'deployment-invariants.json',dict(before=before,after_before_restart=after,
            core_sha256=core_before,core_unchanged=True,historical_rows_unchanged=True,
            proof_verifier_fingerprint=prepared['proof_verifier_fingerprint'],
            mathematical_core_sources=prepared['core_sources'],compiler_policy_fingerprint=profile.fingerprint,
            budgets_and_usage_reset=False))
        save(HERE/'deployment-checkpoint.json',dict(stage='starting'))
        health=control.start_broker()
        assert health['fingerprint']==prepared['proof_verifier_fingerprint']
        assert health['compiler_policy_fingerprint']==profile.fingerprint and health['tools']==33
        assert digest((CORE/'data/brk.sqlite3').read_bytes())==core_before
        prepared['deployed']=True;save(HERE/'prepared.json',prepared)
        save(HERE/'deployment-checkpoint.json',dict(stage='online',health=health))
        print(json.dumps(dict(deployed=True,health=health,historical_rows_unchanged=True,core_unchanged=True)))
    except BaseException as e:
        save(HERE/'deployment-checkpoint.json',dict(stage='failed',reason=type(e).__name__+': '+str(e)[:300]))
        if control.health():control.stop_broker()
        (ROOT/'broker.py').write_bytes((backup/'broker.py').read_bytes())
        (ROOT/'active-policy.json').write_bytes((backup/'active-policy.json').read_bytes())
        health=control.start_broker()
        save(HERE/'rollback.json',dict(restored_previous_broker=True,health=health))
        raise
if __name__=='__main__':main()
