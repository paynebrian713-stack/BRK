"""Bounded read-only byte verification of the published checkpoint's artifact manifest."""
from pathlib import Path
import hashlib,json,time
root=Path('/proj/NYU-NetSec/lvtao-brk/20261129')
manifest=root/'snapshot-20261206T123013Z/manifest.json'
raw=manifest.read_bytes();assert hashlib.sha256(raw).hexdigest()=='deb12d42f8573b6391275c4eaa384408d4ca2e7ae0f2691b5fe2a6a230c3c0ac'
m=json.loads(raw);total=sum(d['size'] for d in m['files'].values());start=time.monotonic()
out={'checked_at':time.strftime('%Y-%m-%dT%H:%M:%SZ',time.gmtime()),'read_only':True,'artifact_entries':len(m['files']),'declared_total_bytes':total,'verified_count':0,'verified_bytes':0,'failures':[],'complete':False,'time_budget_seconds':150}
if total<=3*1024**3:
 for rel,meta in m['files'].items():
  p=root/rel
  if p.is_symlink() or not p.resolve().is_relative_to(root.resolve()):raise RuntimeError('Invalid artifact path')
  if time.monotonic()-start>150:out['stop_reason']='bounded read time budget';break
  try:
   h=hashlib.sha256();size=0
   with p.open('rb') as f:
    for block in iter(lambda:f.read(1024*1024),b''):h.update(block);size+=len(block)
   if h.hexdigest()!=meta['sha256'] or size!=meta['size']:out['failures'].append(rel)
   else:out['verified_count']+=1;out['verified_bytes']+=size
  except FileNotFoundError:out['failures'].append(rel)
 else:out['complete']=True
else:out['stop_reason']='manifest exceeds bounded shared-server read budget'
out['elapsed_seconds']=time.monotonic()-start
print(json.dumps(out,indent=2))
