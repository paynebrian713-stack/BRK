"""Read-only exact T goal, task, usage and manifest bindings from the verified archive."""
from pathlib import Path
import gzip,hashlib,json,shutil,sqlite3,tempfile,time
root=Path('/proj/NYU-NetSec/lvtao-brk/20261129');snap=root/'snapshot-20261206T123013Z'
raw=(snap/'manifest.json').read_bytes();assert hashlib.sha256(raw).hexdigest()=='deb12d42f8573b6391275c4eaa384408d4ca2e7ae0f2691b5fe2a6a230c3c0ac'
m=json.loads(raw);rid='NS_INTERACTION_DEV_V01';wid='ws_bedaf9ceea7c405785b0fd680506ab3b'
with tempfile.TemporaryDirectory(prefix='brk-t-bindings-readonly-') as private:
 db=Path(private)/'tasks.db'
 with gzip.open(snap/'tasks.db.gz','rb') as src,db.open('xb') as dst:shutil.copyfileobj(src,dst)
 assert hashlib.sha256(db.read_bytes()).hexdigest()==m['databases']['tasks.db']['sha256']
 c=sqlite3.connect(db.as_uri()+'?mode=ro',uri=True);c.row_factory=sqlite3.Row
 w=dict(c.execute('SELECT * FROM m5_workspaces WHERE id=?',(wid,)).fetchone())
 out={'checked_at':time.strftime('%Y-%m-%dT%H:%M:%SZ',time.gmtime()),'read_only':True,'workspace':{k:v for k,v in w.items() if k!='target'},'target':json.loads(w['target']),'tasks':[]}
 ids=[w['prepare_task'],'lean_21dacbde75fb44eb94386e862a4a6901','lean_f5955551895840149c958b6348a1e719','lean_929d01c0735c467199bf3805715d7184']
 for tid in ids:
  row=c.execute('SELECT id,research,request,state,head,contract,current_attempt FROM m3_tasks WHERE id=?',(tid,)).fetchone()
  if not row:out['tasks'].append({'id':tid,'present':False});continue
  item=dict(row);item['present']=True
  item['attempts']=[dict(a) for a in c.execute('SELECT id,ordinal,state,started,ended,charged_wall,charged_cpu,measurement_complete FROM m3_attempts WHERE task=? ORDER BY ordinal',(tid,))]
  out['tasks'].append(item)
 out['budgets']=[dict(b) for b in c.execute('SELECT * FROM m3_budgets WHERE research=?',(rid,))]
 for b in out['budgets']:b['config']=json.loads(b['config'])
 out['research_charged_usage']=dict(c.execute('SELECT count(*) attempts,SUM(a.charged_wall) charged_wall,SUM(a.charged_cpu) charged_cpu,SUM(CASE WHEN a.measurement_complete=0 THEN 1 ELSE 0 END) incomplete_measurements FROM m3_attempts a JOIN m3_tasks t ON a.task=t.id WHERE t.research=?',(rid,)).fetchone())
 out['v4_saved_revision_present']=c.execute('SELECT count(*) FROM m5_revisions WHERE workspace=? AND request=?',(wid,'NS129-source-trace-T-v4-save')).fetchone()[0]>0
 out['artifact_manifest_binding_mismatches']=0
 for a in c.execute('SELECT attempt,path,size,sha256 FROM m3_artifacts'):
  rel='artifacts/'+a['attempt']+'/'+a['path'];expected=m['files'].get(rel)
  if not expected or expected['sha256']!=a['sha256'] or expected['size']!=a['size']:out['artifact_manifest_binding_mismatches']+=1
 c.close()
print(json.dumps(out,indent=2))
