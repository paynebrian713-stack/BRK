"""Bounded byte audit: cache checked parent directories, retain progress on timeout."""
from pathlib import Path
import json,subprocess,time
root=Path(__file__).resolve().parent
cfg='C:/Users/lvtao/Documents/Codex/2026-11-29/referenced-chatgpt-conversation-this-is-an/outputs/ns129-source-trace-resume-20261206/ssh-config-project'
source='''from pathlib import Path
from concurrent.futures import ThreadPoolExecutor
import hashlib,json,os,resource,stat,time
start=time.monotonic();cpu=resource.getrusage(resource.RUSAGE_SELF).ru_utime
base=Path('/proj/NYU-NetSec/lvtao-brk/20261129/recovery-branches/recovery-20261207-d689c165').resolve(strict=True)
snapshot='snapshot-20261207T092849Z';expected='efddeee6f9d74a1c1cfd2f470c5d361dd0fafba0da24f9e85998c2e7cd6aaf27'
sha=lambda raw:hashlib.sha256(raw).hexdigest()
pointer=(base/'LATEST').read_bytes();raw=(base/snapshot/'manifest.json').read_bytes()
assert pointer.decode().strip()==snapshot and sha(raw)==expected
m=json.loads(raw);parents={base}
for name in m['files']:
 rel=Path(name);assert not rel.is_absolute() and '..' not in rel.parts
 current=base
 for part in rel.parts[:-1]:
  current=current/part
  if current not in parents:
   mode=current.lstat().st_mode;assert stat.S_ISDIR(mode) and not stat.S_ISLNK(mode);parents.add(current)
print(json.dumps({'phase':'manifest-and-parent-directories-checked','files':len(m['files']),'parent_directories':len(parents)}),flush=True)
def check(item):
 name,desc=item;path=base/name;size=0;h=hashlib.sha256()
 with os.fdopen(os.open(str(path),os.O_RDONLY|os.O_NOFOLLOW),'rb') as stream:
  info=os.fstat(stream.fileno());assert stat.S_ISREG(info.st_mode) and info.st_size==desc['size']
  for block in iter(lambda:stream.read(1048576),b''):
   size+=len(block);assert size<=desc['size'];h.update(block)
 assert size==desc['size'] and h.hexdigest()==desc['sha256']
 return size
count=0;size=0
with ThreadPoolExecutor(max_workers=4) as pool:
 for amount in pool.map(check,m['files'].items()):
  count+=1;size+=amount
  if count%1000==0:print(json.dumps({'phase':'progress','files':count,'bytes':size}),flush=True)
  assert time.monotonic()-start<240
assert (base/'LATEST').read_bytes()==pointer and sha((base/snapshot/'manifest.json').read_bytes())==expected
result={'passed':True,'evidence_files_verified':count,'evidence_bytes_verified':size,'parent_directories_checked':len(parents),
 'read_only':True,'history_complete':False,'Lean_run':False,'manifest_sha256':expected,
 'source_pointer_unchanged':True,'wall_seconds':time.monotonic()-start,'user_cpu_seconds':resource.getrusage(resource.RUSAGE_SELF).ru_utime-cpu}
print(json.dumps({'phase':'complete','result':result}),flush=True)
'''
started=time.monotonic()
try:
 r=subprocess.run(['ssh','-F',cfg,'-o','BatchMode=yes','-o','KexAlgorithms=curve25519-sha256',
  '-o','ConnectTimeout=12','-o','ServerAliveInterval=10','-o','ServerAliveCountMax=2',
  'brk-project-store','/usr/local/bin/python3.9','-u','-'],input=source.encode(),capture_output=True,timeout=270)
 out,err=r.stdout,r.stderr;status={'exit_code':r.returncode,'timed_out':False}
except subprocess.TimeoutExpired as exc:
 out,err=exc.stdout or b'',exc.stderr or b'';status={'timed_out':True,'passed':False}
(root/'full-evidence-audit-v2.stdout.jsonl').write_bytes(out);(root/'full-evidence-audit-v2.stderr.log').write_bytes(err)
rows=[json.loads(line) for line in out.splitlines() if line];done=[x['result'] for x in rows if x.get('phase')=='complete']
status.update(wall_seconds=time.monotonic()-started,passed=bool(done and done[0]['passed']),result=done[0] if done else None)
(root/'full-evidence-audit-v2-summary.json').write_bytes((json.dumps(status,indent=2)+'\n').encode());print(json.dumps(status))
