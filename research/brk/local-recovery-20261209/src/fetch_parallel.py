"""Bounded parallel reads of one already-pinned archive; no remote writes."""
from pathlib import Path
from concurrent.futures import ThreadPoolExecutor,as_completed
import gzip,hashlib,json,subprocess,tarfile,time
ROOT=Path(__file__).resolve().parent;PRIVATE=ROOT/'private'
CFG='C:/Users/lvtao/Documents/Codex/2026-11-29/referenced-chatgpt-conversation-this-is-an/outputs/ns129-source-trace-resume-20261206/ssh-config-project'
BASE='/proj/NYU-NetSec/lvtao-brk/20261129/recovery-branches/recovery-20261207-d689c165/snapshot-20261207T092849Z'
SSH=['ssh','-F',CFG,'-o','BatchMode=yes','-o','KexAlgorithms=curve25519-sha256','-o','ConnectTimeout=12','-o','ServerAliveInterval=10','-o','ServerAliveCountMax=2','brk-project-store','/usr/local/bin/python3.9','-u','-']
size=30846626;chunk=1024*1024
start=time.monotonic();parts=PRIVATE/'parts';parts.mkdir(exist_ok=True)
def read_part(index):
 offset=index*chunk;count=min(chunk,size-offset);dest=parts/('%03d.bin'%index)
 if dest.exists() and dest.stat().st_size==count:return {'index':index,'bytes':count,'reused':True}
 if dest.exists():raise RuntimeError('Partial segment retained; reconcile before retry')
 source="from pathlib import Path\nimport sys\np=Path(%r)\nwith p.open('rb') as f:\n f.seek(%d)\n raw=f.read(%d)\n assert len(raw)==%d\n sys.stdout.buffer.write(raw)\n"%(BASE+'/tasks.db.gz',offset,count,count)
 t=time.monotonic()
 with dest.open('xb') as out,(parts/('%03d.stderr.log'%index)).open('xb') as err:r=subprocess.run(SSH,input=source.encode(),stdout=out,stderr=err,timeout=180)
 assert r.returncode==0 and dest.stat().st_size==count
 return {'index':index,'bytes':count,'wall_seconds':time.monotonic()-t}
def metadata():
 dest=PRIVATE/'metadata.tar.gz'
 if not dest.exists():
  source="from pathlib import Path\nimport sys,tarfile\np=Path(%r)\nwith tarfile.open(fileobj=sys.stdout.buffer,mode='w|gz') as out:\n for n in ('manifest.json','research.sqlite3.gz','legacy.sqlite3.gz','recovery-branch.json','recovery-baseline-rows.json','recovery-snapshot-manifest.json'):out.add(p/n,arcname=n,recursive=False)\n"%BASE
  with dest.open('xb') as out,(PRIVATE/'metadata.stderr.log').open('xb') as err:r=subprocess.run(SSH,input=source.encode(),stdout=out,stderr=err,timeout=300)
  assert r.returncode==0
 with tarfile.open(dest,'r:gz') as tar:
  members=tar.getmembers();assert len(members)==6 and all(m.isfile() and '/' not in m.name and m.size<10_000_000 for m in members)
  blobs={m.name:tar.extractfile(m).read() for m in members}
 assert hashlib.sha256(blobs['manifest.json']).hexdigest()=='efddeee6f9d74a1c1cfd2f470c5d361dd0fafba0da24f9e85998c2e7cd6aaf27'
 for n,raw in blobs.items():(PRIVATE/n).write_bytes(raw)
 return {'metadata_verified':True}
reports=[]
with ThreadPoolExecutor(max_workers=8) as pool:
 futures=[pool.submit(metadata)]+[pool.submit(read_part,i) for i in range((size+chunk-1)//chunk)]
 for f in as_completed(futures):
  record=f.result();reports.append(record);print(json.dumps(record),flush=True)
archive=PRIVATE/'tasks.db.gz'
with archive.open('xb') as out:
 for i in range((size+chunk-1)//chunk):out.write((parts/('%03d.bin'%i)).read_bytes())
manifest=json.loads((PRIVATE/'manifest.json').read_text(encoding='utf-8'))
for name,desc in manifest['databases'].items():
 raw=gzip.decompress((PRIVATE/desc['archive']).read_bytes())
 assert len(raw)==desc['size'] and hashlib.sha256(raw).hexdigest()==desc['sha256']
 (PRIVATE/name).write_bytes(raw)
for name,desc in manifest['recovery_scope_files'].items():
 raw=(PRIVATE/name).read_bytes();assert len(raw)==desc['bytes'] and hashlib.sha256(raw).hexdigest()==desc['sha256']
report={'passed':True,'source_read_only':True,'manifest_sha256':hashlib.sha256((PRIVATE/'manifest.json').read_bytes()).hexdigest(),'database_hashes':{n:d['sha256'] for n,d in manifest['databases'].items()},'scope_files_verified':True,'wall_seconds':time.monotonic()-start,'all_artifacts_restored':False,'history_complete':False,'parallel_readers':8,'segments':reports}
(ROOT/'snapshot-transfer.json').write_bytes((json.dumps(report,indent=2)+'\n').encode());print(json.dumps({'complete':True,'wall_seconds':report['wall_seconds']}),flush=True)
