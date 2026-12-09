"""Read-only complete evidence byte audit on project storage, not a proof replay."""
from pathlib import Path
import json,subprocess
root=Path(__file__).resolve().parent
cfg='C:/Users/lvtao/Documents/Codex/2026-11-29/referenced-chatgpt-conversation-this-is-an/outputs/ns129-source-trace-resume-20261206/ssh-config-project'
script='''from pathlib import Path
from concurrent.futures import ThreadPoolExecutor
import hashlib,json,stat,time
start=time.monotonic()
global_root=Path('/proj/NYU-NetSec/lvtao-brk/20261129')
base=global_root/'recovery-branches/recovery-20261207-d689c165'
snapshot='snapshot-20261207T092849Z'
expected='efddeee6f9d74a1c1cfd2f470c5d361dd0fafba0da24f9e85998c2e7cd6aaf27'
sha=lambda raw:hashlib.sha256(raw).hexdigest()
original=(global_root/'LATEST').read_bytes();pointer=(base/'LATEST').read_bytes()
assert original.strip()==b'snapshot-20261206T123013Z' and pointer.decode().strip()==snapshot
raw=(base/snapshot/'manifest.json').read_bytes();assert sha(raw)==expected
manifest=json.loads(raw)
def verify(item):
 name,desc=item;part=Path(name)
 assert not part.is_absolute() and '..' not in part.parts
 path=base/part
 assert not path.is_symlink() and path.resolve().is_relative_to(base)
 assert stat.S_ISREG(path.stat().st_mode) and path.stat().st_size==desc['size']
 size=0;h=hashlib.sha256()
 with path.open('rb') as stream:
  for block in iter(lambda:stream.read(1048576),b''):
   size+=len(block);assert size<=desc['size'];h.update(block)
 assert size==desc['size'] and h.hexdigest()==desc['sha256']
 return size
count=0;size=0
with ThreadPoolExecutor(max_workers=4) as pool:
 for amount in pool.map(verify,manifest['files'].items()):count+=1;size+=amount
assert (global_root/'LATEST').read_bytes()==original and (base/'LATEST').read_bytes()==pointer
assert sha((base/snapshot/'manifest.json').read_bytes())==expected
print(json.dumps({'passed':True,'read_only':True,'snapshot':snapshot,'manifest_sha256':expected,
 'evidence_files_verified':count,'evidence_bytes_verified':size,'hash_workers':4,
 'source_pointers_unchanged':True,'history_complete':False,'proof_or_Lean_rerun':False,
 'wall_seconds':time.monotonic()-start}))
'''
r=subprocess.run(['ssh','-F',cfg,'-o','BatchMode=yes','-o','KexAlgorithms=curve25519-sha256',
 '-o','ConnectTimeout=12','brk-project-store','/usr/local/bin/python3.9','-'],
 input=script.encode(),capture_output=True,timeout=150)
(root/'full-evidence-audit.stdout.json').write_bytes(r.stdout)
(root/'full-evidence-audit.stderr.log').write_bytes(r.stderr)
if r.returncode:raise SystemExit('Read-only evidence audit failed, exit '+str(r.returncode))
print(r.stdout.decode())
