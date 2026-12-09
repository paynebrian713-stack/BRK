"""Copy the pinned snapshot to a new Windows recovery branch, never edit archives."""
from pathlib import Path
import hashlib,json,re,secrets,shutil,sqlite3,time
ROOT=Path(__file__).resolve().parent;OUT=ROOT.parent;PRIVATE=ROOT/'private';DATA=Path('E:/brk-local-1209/data')
canonical=lambda x:json.dumps(x,sort_keys=True,separators=(',',':'),ensure_ascii=False,allow_nan=False)
sha=lambda x:hashlib.sha256(x.encode() if isinstance(x,str) else x).hexdigest()
if DATA.exists():raise RuntimeError('Existing recovery branch retained; do not recreate')
import sys
sys.path[:0]=[str(OUT/p) for p in ('brk_arch_m5_20261128','brk_arch_m3_20261128','brk_arch_m2_20261128','brk_arch_m1_20261128','brk_v02','brk_lean_gateway')]
from m5_engine import protect_private
protect_private(DATA.parent);protect_private(DATA)
manifest=json.loads((PRIVATE/'manifest.json').read_text(encoding='utf-8'))
assert sha((PRIVATE/'manifest.json').read_bytes())=='efddeee6f9d74a1c1cfd2f470c5d361dd0fafba0da24f9e85998c2e7cd6aaf27'
parent=json.loads((PRIVATE/'recovery-branch.json').read_text(encoding='utf-8'))
baseline={'schema_version':1,'row_hash_basis':'sha256(canonical(column values in schema order)); BLOB as {__bytes_hex__:hex}; implicit PK uses __rowid__','databases':{}}
encode=lambda value:{'__bytes_hex__':value.hex()} if isinstance(value,bytes) else value
for name,desc in manifest['databases'].items():
 assert name in ('research.sqlite3','tasks.db','legacy.sqlite3') and sha((PRIVATE/name).read_bytes())==desc['sha256']
 shutil.copyfile(PRIVATE/name,DATA/name)
 with sqlite3.connect((DATA/name).as_uri()+'?mode=ro&immutable=1',uri=True) as conn:
  conn.row_factory=sqlite3.Row
  assert conn.execute('PRAGMA integrity_check').fetchone()[0]=='ok'
  entry={'source_sha256':desc['sha256'],'tables':{},'allowed_mutable_tables':['m3_meta','m3_budgets','sqlite_sequence'] if name=='tasks.db' else []}
  for table, in conn.execute("SELECT name FROM sqlite_master WHERE type='table' ORDER BY name"):
   assert re.fullmatch('[A-Za-z0-9_]+',table)
   if table in entry['allowed_mutable_tables']:continue
   info=conn.execute('PRAGMA table_info("'+table+'")').fetchall();cols=[r['name'] for r in info]
   keys=[r['name'] for r in sorted(info,key=lambda r:r['pk']) if r['pk']];implicit=not keys
   if implicit:keys=['__rowid__']
   rows=[{'pk':[encode(row[c]) for c in keys],'sha256':sha(canonical([encode(row[c]) for c in cols]))} for row in conn.execute('SELECT '+('rowid AS __rowid__,' if implicit else '')+'* FROM "'+table+'"')]
   entry['tables'][table]={'columns':cols,'primary_key':keys,'rows':rows,'row_count':len(rows)}
  baseline['databases'][name]=entry
with sqlite3.connect(DATA/'tasks.db') as c:
 workspaces=[x[0] for x in c.execute('SELECT id FROM m5_workspaces')];requests=[x[0] for x in c.execute('SELECT request FROM m5_workspaces')];tasks=[x[0] for x in c.execute('SELECT id FROM m3_tasks')]
 assert len(workspaces)==136 and len(tasks)==900
 assert not c.execute("SELECT 1 FROM m3_tasks WHERE state IN ('running','queued')").fetchone()
 usages=[]
 for rid in parent['research_contexts']:
  row=c.execute('SELECT count(*),COALESCE(sum(a.charged_cpu),0),COALESCE(sum(a.charged_wall),0),COALESCE(sum(CASE WHEN a.measurement_complete=0 THEN 1 ELSE 0 END),0) FROM m3_attempts a JOIN m3_tasks t ON a.task=t.id WHERE t.research=?',(rid,)).fetchone()
  usages.append(dict(research_id=rid,attempts=row[0],charged_cpu=str(row[1]),charged_wall=str(row[2]),incomplete_measurements=row[3]))
with sqlite3.connect(DATA/'legacy.sqlite3') as c:tasks.extend(x[0] for x in c.execute('SELECT id FROM tasks'))
assert len(tasks)==910
raw=(json.dumps(baseline,indent=2,ensure_ascii=False)+'\n').encode();(DATA/'recovery-baseline-rows.json').write_bytes(raw)
shutil.copyfile(PRIVATE/'manifest.json',DATA/'recovery-snapshot-manifest.json')
metadata=dict(parent,schema_version=1,branch_id='recovery-local-20261209-windows',request_prefix='recovery-local-20261209-',snapshot='snapshot-20261207T092849Z',snapshot_manifest_sha256=sha((PRIVATE/'manifest.json').read_bytes()),snapshot_manifest_file='recovery-snapshot-manifest.json',baseline_rows_file='recovery-baseline-rows.json',baseline_rows_sha256=sha(raw),baseline_workspace_ids=workspaces,baseline_task_ids=tasks,baseline_workspace_requests=requests,baseline_usage=usages,parent_branch_id=parent['branch_id'],created_at_utc=time.strftime('%Y-%m-%dT%H:%M:%SZ',time.gmtime()),user_decision='先本地启动，到11号再改线上；保留历史缺口',platform_migration='Linux historical snapshot -> original Windows AppContainer verifier; no acceptance inherited',all_historical_artifacts_locally_restored=False)
(DATA/'recovery-branch.json').write_bytes((json.dumps(metadata,indent=2,ensure_ascii=False)+'\n').encode())
for name in ('client.json','admin.json'):(DATA/name).write_bytes((json.dumps({'url':'http://127.0.0.1:18763/mcp','token':secrets.token_urlsafe(32)})+'\n').encode())
for name in ('execution-profile.json','compiler-profile.json'):shutil.copyfile(OUT/'brk_live/data'/name,DATA/name)
source=(OUT/'brk_platform_recovery_20261207/recovery_broker.py').read_text(encoding='utf-8')
for old,new in [('recovery-20261207-','recovery-local-20261209-'),('== 134','== 136'),('134-workspace','136-workspace'),('== 903','== 910'),('893 modern plus 10','900 modern plus 10'),('== 893','== 900'),('same reviewed proof core; original service history incomplete','original reviewed Windows proof core; Linux receipts historical; original service history incomplete')]:
 assert old in source,old
 source=source.replace(old,new)
(ROOT/'local_recovery_scope.py').write_bytes(source.encode())
report={'passed':True,'branch_id':metadata['branch_id'],'baseline_workspaces':len(workspaces),'baseline_tasks':len(tasks),'history_complete':False,'Linux_receipts_current':False,'all_historical_artifacts_restored':False,'source_databases_unchanged':all(sha((PRIVATE/n).read_bytes())==d['sha256'] for n,d in manifest['databases'].items()),'baseline_rows_sha256':sha(raw)}
(ROOT/'branch-preparation.json').write_bytes((json.dumps(report,indent=2)+'\n').encode());print(json.dumps(report))
