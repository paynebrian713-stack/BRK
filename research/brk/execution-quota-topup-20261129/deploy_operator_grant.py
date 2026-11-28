"""Local operator quota deployment. Not imported or registered by the MCP server.

Run after tests, while the user-authorized engineering repair owns the drained service.
Preserves prior counts and receipts; never launches the pending Gaussian proof.
"""
from pathlib import Path
import hashlib,json,sqlite3,subprocess,sys,time
HERE=Path(__file__).resolve().parent
sys.path.insert(0,str(HERE.parent/'brk_rollout_m5_20261128'))
import control
from common import *
from ledger import Ledger

RID='NS_INTERACTION_DEV_V01'
TID='lean_2dd2ed2035954ad08f82855b572e7dd2'
WID='ws_e35786f807c446a49af261908051724f'
HEAD='945c0429521d99cc33b9e1b22ea51b3ea9e52d7ba4ad25ea9816d952790feda9'
OLD_FP='34b441bb39a98da8ed2d1613dd7d33f94b74c35a8f2313bee69eb0583c399b6b'
REQUEST='BRK01-QUOTA-TOPUP-20261129-01'
REASON='User requested recovery of the exhausted NS-128 shared execution batch; add 12 attempts and resume only the original unstarted preparation.'
SOURCES={n:OUT/'brk_arch_m3_20261128'/n for n in ('ledger.py','m3_engine.py')}
SOURCES['broker.py']=ROOT/'broker.py'
TABLES=('m3_attempts','m3_stages','m3_artifacts','m3_retries','m5_workspaces','m5_revisions')

def hashes(c):
    return {t:digest(canonical([list(r) for r in c.execute('SELECT * FROM '+t+' ORDER BY rowid')])) for t in TABLES}
def snapshot():
    with sqlite3.connect((DATA/'tasks.db').as_uri()+'?mode=ro',uri=True) as c:
        c.row_factory=sqlite3.Row
        t=dict(c.execute('SELECT * FROM m3_tasks WHERE id=?',(TID,)).fetchone())
        w=dict(c.execute('SELECT * FROM m5_workspaces WHERE id=?',(WID,)).fetchone())
        # Only publish identity digests for private rows, never credentials or raw DB data.
        return dict(private_table_hashes=hashes(c),target_task_hash=digest(canonical(t)),
                    target_workspace_hash=digest(canonical(w)),target_task=t,target_workspace=w,
                    budgets=[dict(r) for r in c.execute('SELECT id,research,head,config FROM m3_budgets')],
                    active=[dict(r) for r in c.execute("SELECT id,state FROM m3_tasks WHERE state IN ('queued','running')")])
def identity():
    p=subprocess.run([str(control.PYTHON),str(HERE/'gateway_identity.py')],capture_output=True,text=True,timeout=120)
    if p.returncode:raise RuntimeError('offline identity failed: '+p.stderr[-6000:])
    return json.loads(p.stdout)
def public_snapshot(s):return {k:v for k,v in s.items() if k not in ('target_task','target_workspace')}

def main():
    before=snapshot();h=control.health()
    # The first run may have stopped safely before any grant when baseline identity failed.
    checkpoint=read(HERE/'deployment-checkpoint.json') if (HERE/'deployment-checkpoint.json').exists() else {}
    if h is None:
        assert checkpoint.get('stage')=='stopping','offline recovery requires the pre-grant checkpoint'
        assert read(DATA/'broker-state.json').get('phase')=='stopped' and read(DATA/'sdk-acl.json')['restored']
        h=checkpoint['old_health']
    assert h['fingerprint']==OLD_FP and h['tools']==33
    assert not before['active'],'drain the queue first'
    t=before['target_task'];w=before['target_workspace']
    assert (t['research'],t['head'],t['state'],t['current_attempt'])==(RID,HEAD,'budget-exhausted',None)
    assert w['prepare_task']==TID and w['latest'] is None
    assert json.loads(t['candidate'])==dict(kind='workspace_revision',workspace_id=WID,revision_hash=None,mode='prepare',research_id=RID)
    core_path=CORE/'data/brk.sqlite3';core_before=digest(core_path.read_bytes())
    backup=DATA/'operator-backups'/REQUEST
    if backup.exists():
        with sqlite3.connect((DATA/'tasks.db').as_uri()+'?mode=ro',uri=True) as c:
            assert c.execute('SELECT count(*) FROM m3_meta WHERE key=?',('quota_request:'+REQUEST,)).fetchone()[0]==0,'grant already committed; never reset usage or restore over live attempts'
        assert checkpoint.get('stage')=='stopping','existing backup requires pre-grant checkpoint'
    protect_private(backup)
    new_sources={n:p.read_bytes() for n,p in SOURCES.items()}
    save(HERE/'deployment-checkpoint.json',dict(stage='stopping',old_health=h))
    control.stop_broker()
    assert control.health() is None
    stopped=snapshot()
    assert before==stopped,'ledger changed while stopping; inspect before quota grant'
    with sqlite3.connect((DATA/'tasks.db').as_uri()+'?mode=ro',uri=True) as src:
        with sqlite3.connect(backup/'tasks.db') as dst:src.backup(dst)
    src.close();dst.close()
    (backup/'active-policy.json').write_bytes((ROOT/'active-policy.json').read_bytes())
    for n,data in new_sources.items():(backup/('new-'+n)).write_bytes(data)
    # Reconstructed pre-edit bytes must reproduce the live fingerprint before use as a backup.
    try:
        for n,p in SOURCES.items():p.write_bytes((HERE/'baseline'/n).read_bytes())
        original=identity()
        assert original['fingerprint']==OLD_FP,'baseline does not match the actual deployed policy'
        assert original['head']==HEAD
        for n,p in SOURCES.items():(backup/('old-'+n)).write_bytes(p.read_bytes())
    finally:
        for n,p in SOURCES.items():p.write_bytes(new_sources[n])
    fresh=identity()
    assert fresh['head']==HEAD and fresh['isolation_available']
    assert fresh['acceptance_policy_id']==original['acceptance_policy_id']
    assert fresh['fingerprint']!=OLD_FP
    save(HERE/'deployment-checkpoint.json',dict(stage='backed-up-identity-checked',old=original,new=fresh))
    l=Ledger(DATA/'tasks.db',dict(batch_attempts=12,batch_wall=2880.0,batch_cpu=2160.0))
    grant=l.grant_batch_attempts(RID,TID,HEAD,REQUEST,12,12,REASON)
    after=snapshot()
    assert after['private_table_hashes']==before['private_table_hashes']
    assert after['target_workspace_hash']==before['target_workspace_hash']
    expected=dict(t,state='queued');assert after['target_task']==expected
    for b in before['budgets']:
        newer=next(x for x in after['budgets'] if x['id']==b['id'])
        expected=dict(b)
        if b['id']==t['budget']:expected['config']=canonical(dict(json.loads(b['config']),batch_attempts=24))
        assert newer==expected
    assert digest(core_path.read_bytes())==core_before
    save(HERE/'operator-grant.json',grant)
    save(HERE/'invariants-before-worker.json',dict(before=public_snapshot(before),after=public_snapshot(after),
        core_sha256=core_before,core_unchanged=True,all_historical_tables_byte_identical=True,
        baseline_identity=original,new_identity=fresh,grant_id=grant['grant_id'],
        backup='protected local operator backup; not exported'))
    manifest=read(backup/'active-policy.json')
    manifest.update(supersedes_fingerprint=OLD_FP,fingerprint=fresh['fingerprint'],
        reason='Audited per-batch operator execution quota grant; no mathematical verifier or isolation change',
        operator_grant_id=grant['grant_id'],regressions='18 SQLite quota tests passed; original Prepare pending',
        historical_receipts='preserved at recorded policy; current validity requires matching active gateway fingerprint',
        quota_source_files={n:digest(data) for n,data in new_sources.items()})
    save(ROOT/'active-policy.json',manifest)
    save(HERE/'deployment-checkpoint.json',dict(stage='grant-committed-starting',grant_id=grant['grant_id'],new=fresh))
    health=control.start_broker()
    assert health['fingerprint']==fresh['fingerprint'] and health['tools']==33
    tunnel=control.start_tunnel()
    result=dict(stage='service-online-original-task-resumed',health=health,tunnel=tunnel,grant_id=grant['grant_id'])
    save(HERE/'deployment-checkpoint.json',result);print(json.dumps(result))
if __name__=='__main__':main()
