"""Hash archived DBs, query a temporary copy read-only, never update persistent backup."""
from pathlib import Path
import gzip,hashlib,json,shutil,socket,sqlite3,tempfile,time
root=Path('/proj/NYU-NetSec/lvtao-brk/20261129')
name='snapshot-20261206T123013Z';snap=root/name
raw=(snap/'manifest.json').read_bytes()
assert hashlib.sha256(raw).hexdigest()=='deb12d42f8573b6391275c4eaa384408d4ca2e7ae0f2691b5fe2a6a230c3c0ac'
m=json.loads(raw);out={'checked_at':time.strftime('%Y-%m-%dT%H:%M:%SZ',time.gmtime()),'read_only_backup':True,'temporary_private_copy_only':True,'snapshot':name,'manifest_sha256':hashlib.sha256(raw).hexdigest(),'databases':{}}
with tempfile.TemporaryDirectory(prefix='brk-t-recovery-readonly-') as private:
 for name,meta in m['databases'].items():
  target=Path(private)/name;h=hashlib.sha256();size=0
  with gzip.open(snap/meta['archive'],'rb') as src,target.open('xb') as dst:
   for block in iter(lambda:src.read(1024*1024),b''):
    dst.write(block);h.update(block);size+=len(block)
  if h.hexdigest()!=meta['sha256'] or size!=meta['size']:raise RuntimeError('Archive bytes differ: '+name)
  c=sqlite3.connect(target.as_uri()+'?mode=ro',uri=True);c.row_factory=sqlite3.Row
  if c.execute('PRAGMA integrity_check').fetchone()[0]!='ok':raise RuntimeError('Database failed integrity: '+name)
  counts={table:c.execute('SELECT count(*) FROM "'+table+'"').fetchone()[0] for table in m['stats'][name]}
  if counts!=m['stats'][name]:raise RuntimeError('Counts differ: '+name)
  out['databases'][name]={'sha256':h.hexdigest(),'size':size,'integrity_check':'ok','counts_match':True}
  if name=='tasks.db':
   schema={table:[r[1] for r in c.execute('PRAGMA table_info("'+table+'")')] for table in ['m5_workspaces','m5_revisions','m3_tasks','m3_attempts','m3_stages','m3_budgets','m3_meta','m3_artifacts']}
   out['task_schema']=schema
   wid='ws_bedaf9ceea7c405785b0fd680506ab3b'
   for table in ['m5_workspaces','m5_revisions']:
    col=next((col for col in schema[table] if col in ('workspace_id','workspace','id') and (col!='id' or table=='m5_workspaces')),None)
    if col:
     rows=[dict(r) for r in c.execute('SELECT * FROM "'+table+'" WHERE "'+col+'"=?',(wid,))]
     out[table+'_matching']=[{k:v for k,v in r.items() if k not in ['source','proof','proof_body','goal','imports','statement','stem','suffix','payload','data','candidate'] and (not isinstance(v,str) or len(v)<1200)} for r in rows]
   out['pending_task_count']=c.execute("SELECT count(*) FROM m3_tasks WHERE state IN ('queued','running')").fetchone()[0]
  c.close()
print(json.dumps(out,indent=2))
