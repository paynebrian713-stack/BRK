"""Operator-only explicit re-preparation of existing immutable workspace goals.

Preserves all old IDs, sources, revisions, receipts and costs. Changes the active
preparation pointer only after native Linux kernel goal checking succeeds.
This program is not registered as an MCP tool and never settles a debt.
"""
from pathlib import Path
import os,sys,json,time,sqlite3
sys.path.insert(0,'/local/brk/src/brk_arch_m5_20261128')
from broker import make_gateway,DATA,OUT,ALLOWED,read
from m3_engine import Gateway as DurableGateway
from continuous_execution import install as execution_install
from compile_budget import install as compiler_install
store,g=make_gateway()
execution_install(g,read(DATA/'execution-profile-linux.json'),ALLOWED,OUT)
compiler_install(g,read(DATA/'compiler-profile-linux.json'),ALLOWED,OUT)
# Run with broker stopped. Same worker lock and durable attempt leases still apply.
if (DATA/'workspace-migrations.json').exists():history=read(DATA/'workspace-migrations.json')
else:history=[]
with g.workspaces.connect() as c:
    rows=[dict(x) for x in c.execute('SELECT * FROM m5_workspaces ORDER BY created')]
chosen=set(sys.argv[1:])
try:
 for w in rows:
    if chosen and w['id'] not in chosen:continue
    if (w['head'],w['contract'])!=(store.research(w['research'])['head'],store.research(w['research'])['contract_key']):continue
    if w['prepare_task']:
        old=g.get(w['research'],w['prepare_task'])
        native=(old.get('result') or {}).get('verifier_fingerprint')==g.fingerprint and old['state']=='goal-prepared'
        pin=(old.get('result') or {}).get('prepared_context',{}).get('directory','')
        local_pin=bool(pin) and Path(pin).resolve().is_relative_to((DATA/'artifacts').resolve())
        if native and (DATA.name!='data' or local_pin):continue
    request='linuxprep_'+w['id'][3:]+'_'+g.fingerprint[:8]+('_prod' if DATA.name=='data' else '')
    candidate=dict(kind='workspace_revision',workspace_id=w['id'],revision_hash=None,mode='prepare',research_id=w['research'])
    job=DurableGateway.submit(g,w['research'],w['head'],request,candidate,'CLOUDLAB-PLATFORM-REPREPARE')
    end=time.monotonic()+300
    while time.monotonic()<end:
        row=g.get(w['research'],job['task_id'])
        if row['state'] not in ('queued','running'):break
        if not g.run_one():time.sleep(.25)
    record=dict(workspace_id=w['id'],previous_preparation=w['prepare_task'],linux_preparation=job['task_id'],
        state=row['state'],verifier_fingerprint=g.fingerprint,target_unchanged=True,debt_settlement=False,unix=time.time())
    if row['state']=='goal-prepared':
        with g.workspaces.connect() as c:
            c.execute('BEGIN IMMEDIATE')
            changed=c.execute('UPDATE m5_workspaces SET prepare_task=? WHERE id=? AND prepare_task IS ?',
                (job['task_id'],w['id'],w['prepare_task'])).rowcount
            if changed!=1:raise RuntimeError('workspace preparation changed concurrently; no overwrite')
        record['active_pointer_updated']=True
    history.append(record);(DATA/'workspace-migrations.json').write_text(json.dumps(history,indent=2))
    print(json.dumps(record),flush=True)
finally:g.close()
