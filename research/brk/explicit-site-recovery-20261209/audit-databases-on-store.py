"""Avoid bulk credential-bearing DB transfer; audit temporary copies on project storage."""
from pathlib import Path
import json,subprocess,time
root=Path(__file__).resolve().parent
cfg='C:/Users/lvtao/Documents/Codex/2026-11-29/referenced-chatgpt-conversation-this-is-an/outputs/ns129-source-trace-resume-20261206/ssh-config-project'
source='''from pathlib import Path
import gzip,hashlib,json,re,resource,shutil,sqlite3,tempfile,time
start=time.monotonic();cpu=resource.getrusage(resource.RUSAGE_SELF).ru_utime
base=Path('/proj/NYU-NetSec/lvtao-brk/20261129/recovery-branches/recovery-20261207-d689c165')
snapshot='snapshot-20261207T092849Z';expected='efddeee6f9d74a1c1cfd2f470c5d361dd0fafba0da24f9e85998c2e7cd6aaf27'
original=(base/'LATEST').read_bytes();raw=(base/snapshot/'manifest.json').read_bytes()
sha=lambda raw:hashlib.sha256(raw).hexdigest()
assert original.decode().strip()==snapshot and sha(raw)==expected
manifest=json.loads(raw);report={'passed':False,'source_read_only':True,'temporary_local_copies_only':True,
 'history_complete':False,'Lean_run':False,'databases':[],'manifest_sha256':expected}
print(json.dumps({'phase':'manifest-pinned','passed':True}),flush=True)
assert shutil.disk_usage('/tmp').free>512*1024**2
with tempfile.TemporaryDirectory(prefix='brk-db-read-audit-') as folder:
 for name,desc in manifest['databases'].items():
  assert name in ('tasks.db','research.sqlite3','legacy.sqlite3') and Path(desc['archive']).name==desc['archive']
  target=Path(folder)/name;size=0;h=hashlib.sha256()
  with gzip.open(base/snapshot/desc['archive'],'rb') as stream,target.open('xb') as out:
   for chunk in iter(lambda:stream.read(1048576),b''):
    size+=len(chunk);assert size<=desc['size'];h.update(chunk);out.write(chunk)
  assert size==desc['size'] and h.hexdigest()==desc['sha256']
  target.chmod(0o400)
  with sqlite3.connect(target.as_uri()+'?mode=ro&immutable=1',uri=True) as db:
   db.execute('PRAGMA query_only=ON');db.execute('PRAGMA trusted_schema=OFF')
   assert db.execute('PRAGMA integrity_check').fetchone()[0]=='ok'
   counts={}
   for table in manifest['stats'][name]:
    assert re.fullmatch(r'[A-Za-z0-9_]+',table)
    counts[table]=db.execute('SELECT count(*) FROM "'+table+'"').fetchone()[0]
   assert counts==manifest['stats'][name]
   if name=='tasks.db':
    report['queued_or_running_tasks']=dict(db.execute("SELECT state,count(*) FROM m3_tasks WHERE state IN ('queued','running') GROUP BY state"))
    report['workspaces']=counts['m5_workspaces'];report['modern_tasks']=counts['m3_tasks'];report['attempts']=counts['m3_attempts']
   if name=='legacy.sqlite3':report['legacy_tasks']=counts['tasks']
  assert sha(target.read_bytes())==desc['sha256']
  item={'name':name,'sha256':h.hexdigest(),'bytes':size,'integrity':'ok','counts_match':True,'copy_unchanged':True}
  report['databases'].append(item);print(json.dumps({'phase':'database-checked','result':item}),flush=True)
assert (base/'LATEST').read_bytes()==original and sha((base/snapshot/'manifest.json').read_bytes())==expected
report.update(passed=True,source_pointer_unchanged=True,wall_seconds=time.monotonic()-start,
 user_cpu_seconds=resource.getrusage(resource.RUSAGE_SELF).ru_utime-cpu)
print(json.dumps({'phase':'complete','result':report}),flush=True)
'''
started=time.monotonic()
try:
 r=subprocess.run(['ssh','-F',cfg,'-o','BatchMode=yes','-o','KexAlgorithms=curve25519-sha256',
  '-o','ConnectTimeout=12','-o','ServerAliveInterval=10','-o','ServerAliveCountMax=2',
  'brk-project-store','/usr/local/bin/python3.9','-u','-'],input=source.encode(),capture_output=True,timeout=120)
 out,err=r.stdout,r.stderr;status={'exit_code':r.returncode,'timed_out':False}
except subprocess.TimeoutExpired as exc:
 out,err=exc.stdout or b'',exc.stderr or b'';status={'timed_out':True,'passed':False}
(root/'db-store-audit.stdout.jsonl').write_bytes(out);(root/'db-store-audit.stderr.log').write_bytes(err)
rows=[json.loads(line) for line in out.splitlines() if line]
completed=[x['result'] for x in rows if x.get('phase')=='complete']
status.update(wall_seconds=time.monotonic()-started,passed=bool(completed and completed[0]['passed']),result=completed[0] if completed else None)
(root/'db-store-audit-summary.json').write_bytes((json.dumps(status,indent=2)+'\n').encode());print(json.dumps(status))
