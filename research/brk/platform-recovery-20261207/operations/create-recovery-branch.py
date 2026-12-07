"""Create an explicit writable branch; preserve the historical checkpoint byte-for-byte."""
from pathlib import Path
from decimal import Decimal
import base64,hashlib,json,os,re,secrets,shutil,sqlite3,time,uuid

os.umask(0o077)
ROOT=Path('/local/brk/experiments/platform-recovery-20261207')
OLD=ROOT/'checkpoint-data';DEST=ROOT/'branch-data'
if DEST.exists():raise RuntimeError('Recovery branch already exists; no overwrite')
stage=ROOT/('.branch-data-'+uuid.uuid4().hex)
sha=lambda raw:hashlib.sha256(raw).hexdigest()
canonical=lambda value:json.dumps(value,sort_keys=True,separators=(',',':'),ensure_ascii=False,allow_nan=False).encode()
def encode(value):return {'__bytes_hex__':value.hex()} if isinstance(value,bytes) else value
expected={'tasks.db':'4f767c88f8079665b80f8f8e08d50dd13246421d4d88ee3da47a1bc81e903f16','research.sqlite3':'35c409efcffb756786c3884572ebf07f6e6459ee51fb05875b39d55991d67fff','legacy.sqlite3':'ccd3f21ebf9e8207d105e913d841f366cf7d986ba7e99d3551281709825ef2dc'}
for name,h in expected.items():
    if sha((OLD/name).read_bytes())!=h:raise RuntimeError('Historical database differs')
started=time.monotonic()
shutil.copytree(OLD,stage,ignore=shutil.ignore_patterns('context-restore-operator-runs'))
baseline={'schema_version':1,'row_hash_basis':'sha256(canonical(column values in schema order)); BLOB as {__bytes_hex__:hex}; implicit PK uses __rowid__','databases':{}}
mutable={'m3_meta','m3_budgets','sqlite_sequence'}
for name,h in expected.items():
    path=stage/name
    if sha(path.read_bytes())!=h:raise RuntimeError('Copied database differs')
    with sqlite3.connect(path.as_uri()+'?mode=ro',uri=True) as conn:
        conn.row_factory=sqlite3.Row
        entry={'source_sha256':h,'tables':{},'allowed_mutable_tables':sorted(mutable) if name=='tasks.db' else []}
        for (table,) in conn.execute("SELECT name FROM sqlite_master WHERE type='table' ORDER BY name"):
            if not re.fullmatch(r'[A-Za-z0-9_]+',table):raise RuntimeError('Unsafe table name')
            if name=='tasks.db' and table in mutable:continue
            info=conn.execute('PRAGMA table_info("'+table+'")').fetchall()
            columns=[r['name'] for r in info]
            primary=[r['name'] for r in sorted(info,key=lambda r:r['pk']) if r['pk']]
            implicit=not primary
            if implicit:primary=['__rowid__']
            rows=[]
            query='SELECT '+('rowid AS __rowid__,' if implicit else '')+'* FROM "'+table+'"'
            for row in conn.execute(query):
                pk=[encode(row[col]) for col in primary]
                values=[encode(row[col]) for col in columns]
                rows.append({'pk':pk,'sha256':sha(canonical(values))})
            entry['tables'][table]={'columns':columns,'primary_key':primary,'rows':rows,'row_count':len(rows)}
        baseline['databases'][name]=entry
    path.chmod(0o600 if name=='tasks.db' else 0o400)
with sqlite3.connect((stage/'research.sqlite3').as_uri()+'?mode=ro',uri=True) as conn:
    contexts={rid:{'head':head,'contract':contract,'revision':revision} for rid,contract,head,revision in conn.execute('SELECT id,contract_key,head,revision FROM research')}
with sqlite3.connect((stage/'tasks.db').as_uri()+'?mode=ro',uri=True) as conn:
    old_workspaces=[r[0] for r in conn.execute('SELECT id FROM m5_workspaces')]
    old_requests=[r[0] for r in conn.execute('SELECT request FROM m5_workspaces')]
    old_tasks=[r[0] for r in conn.execute('SELECT id FROM m3_tasks')]
    queued=dict(conn.execute("SELECT state,count(*) FROM m3_tasks WHERE state IN ('queued','running') GROUP BY state"))
    if queued:raise RuntimeError('Old queued/running work exists; no automatic start')
    recovery_candidates=[r[0] for r in conn.execute("SELECT id FROM m3_attempts WHERE state='interrupted-unverified' AND NOT EXISTS(SELECT 1 FROM m3_artifacts x WHERE x.attempt=m3_attempts.id)") if (stage/'artifacts'/r[0]).is_dir()]
    usage_row=conn.execute('SELECT count(*),sum(charged_cpu),sum(charged_wall),sum(CASE WHEN measurement_complete=0 THEN 1 ELSE 0 END) FROM m3_attempts WHERE task IN (SELECT id FROM m3_tasks WHERE research=?)',('NS_INTERACTION_DEV_V01',)).fetchone()
with sqlite3.connect((stage/'legacy.sqlite3').as_uri()+'?mode=ro',uri=True) as conn:
    old_tasks.extend(r[0] for r in conn.execute('SELECT id FROM tasks'))
baseline_bytes=json.dumps(baseline,indent=2,ensure_ascii=False).encode()+b'\n'
(stage/'recovery-baseline-rows.json').write_bytes(baseline_bytes);(stage/'recovery-baseline-rows.json').chmod(0o400)
manifest=Path('/proj/NYU-NetSec/lvtao-brk/20261129/snapshot-20261206T123013Z/manifest.json').read_bytes()
if sha(manifest)!='deb12d42f8573b6391275c4eaa384408d4ca2e7ae0f2691b5fe2a6a230c3c0ac':raise RuntimeError('Manifest changed')
(stage/'recovery-snapshot-manifest.json').write_bytes(manifest);(stage/'recovery-snapshot-manifest.json').chmod(0o400)
metadata={'schema_version':1,'branch_id':'recovery-20261207-d689c165','request_prefix':'recovery-20261207-','snapshot':'snapshot-20261206T123013Z','snapshot_manifest_sha256':sha(manifest),'snapshot_manifest_file':'recovery-snapshot-manifest.json','baseline_rows_file':'recovery-baseline-rows.json','baseline_rows_sha256':sha(baseline_bytes),'created_at_utc':time.strftime('%Y-%m-%dT%H:%M:%SZ',time.gmtime()),'user_decision':'保留缺口，开新恢复分支继续（推荐）','baseline_workspace_ids':old_workspaces,'baseline_task_ids':old_tasks,'baseline_workspace_requests':old_requests,'baseline_usage':{'research_id':'NS_INTERACTION_DEV_V01','attempts':usage_row[0],'charged_cpu':str(usage_row[1]),'charged_wall':str(usage_row[2]),'incomplete_measurements':usage_row[3]},'research_contexts':contexts,'history_complete':False,'known_external_attempts':[{'research_id':'NS_INTERACTION_DEV_V01','workspace_id':'ws_bedaf9ceea7c405785b0fd680506ab3b','task_id':'lean_929d01c0735c467199bf3805715d7184','attempt_id':'attempt_52d0584885a5457589a70c85f6bd87c5','state':'unverified','charged_cpu':'31.340226','measurement_complete':True,'provenance':'historical client export; not server row'}],'unknown_requests':[{'request_id':'NS129-source-trace-T-v4-save','workspace_id':'ws_bedaf9ceea7c405785b0fd680506ab3b','expected_parent':'4a7a682d2301903f91a85267e585b313f27f3583fd5b2726101146e5e5e81190','effect':'unknown'}],'recover_artifact_candidates':recovery_candidates,'production_latest_history_recovered':False}
(stage/'recovery-branch.json').write_bytes(json.dumps(metadata,indent=2,ensure_ascii=False).encode()+b'\n');(stage/'recovery-branch.json').chmod(0o400)
for name in ['client.json','admin.json']:
    payload={'token':secrets.token_urlsafe(32),'url':'http://127.0.0.1:18763/mcp'}
    (stage/name).write_bytes(json.dumps(payload).encode()+b'\n');(stage/name).chmod(0o600)
probes=stage/'probes';probes.mkdir(exist_ok=True)
shutil.copyfile('/local/brk/data/probes/isolation-result.json',probes/'isolation-result.json')
stage.rename(DEST)
for name,h in expected.items():
    if sha((OLD/name).read_bytes())!=h:raise RuntimeError('Historical database modified')
print(json.dumps({'branch_created':True,'branch_id':metadata['branch_id'],'baseline_workspaces':len(old_workspaces),'baseline_task_ids':len(old_tasks),'baseline_protected_rows':sum(len(t['rows']) for db in baseline['databases'].values() for t in db['tables'].values()),'baseline_rows_sha256':sha(baseline_bytes),'baseline_usage':metadata['baseline_usage'],'queued_old_tasks':queued,'recover_artifact_candidates':recovery_candidates,'old_databases_unchanged':True,'Gateway_started':False,'wall_seconds':time.monotonic()-started}))
