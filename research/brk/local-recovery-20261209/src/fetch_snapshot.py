"""Read-only SSH streaming transfer of the pinned recovery snapshot, no SFTP walk."""
from pathlib import Path
import gzip,hashlib,io,json,subprocess,tarfile,time
ROOT=Path(__file__).resolve().parent
PRIVATE=ROOT/'private'
PRIVATE.mkdir(exist_ok=True)
import win32api,win32con,win32security
token=win32security.OpenProcessToken(win32api.GetCurrentProcess(),win32con.TOKEN_QUERY)
user=win32security.GetTokenInformation(token,win32security.TokenUser)[0];token.Close()
acl=win32security.ACL()
for sid in (user,win32security.ConvertStringSidToSid('S-1-5-18')):acl.AddAccessAllowedAceEx(4,3,0x1f01ff,sid)
win32security.SetNamedSecurityInfo(str(PRIVATE),win32security.SE_FILE_OBJECT,win32security.DACL_SECURITY_INFORMATION|win32security.PROTECTED_DACL_SECURITY_INFORMATION,None,None,acl,None)
CFG='C:/Users/lvtao/Documents/Codex/2026-11-29/referenced-chatgpt-conversation-this-is-an/outputs/ns129-source-trace-resume-20261206/ssh-config-project'
MANIFEST='efddeee6f9d74a1c1cfd2f470c5d361dd0fafba0da24f9e85998c2e7cd6aaf27'
SOURCE="""from pathlib import Path
import hashlib,tarfile,sys
base=Path('/proj/NYU-NetSec/lvtao-brk/20261129/recovery-branches/recovery-20261207-d689c165')
snapshot='snapshot-20261207T092849Z'
assert (base/'LATEST').read_text().strip()==snapshot
folder=base/snapshot
assert hashlib.sha256((folder/'manifest.json').read_bytes()).hexdigest()=='efddeee6f9d74a1c1cfd2f470c5d361dd0fafba0da24f9e85998c2e7cd6aaf27'
names=('manifest.json','research.sqlite3.gz','tasks.db.gz','legacy.sqlite3.gz','recovery-branch.json','recovery-baseline-rows.json','recovery-snapshot-manifest.json')
with tarfile.open(fileobj=sys.stdout.buffer,mode='w|gz') as out:
 for name in names:out.add(folder/name,arcname=name,recursive=False)
"""
archive=PRIVATE/'snapshot-transfer-02.tar.gz'
if archive.exists():raise RuntimeError('Existing transfer retained; use its manifest or a new explicit attempt')
start=time.monotonic()
with archive.open('xb') as out,(PRIVATE/'transfer-02.stderr.log').open('xb') as err:
 result=subprocess.run(['ssh','-F',CFG,'-o','BatchMode=yes','-o','KexAlgorithms=curve25519-sha256','-o','ConnectTimeout=12','-o','ServerAliveInterval=10','-o','ServerAliveCountMax=2','brk-project-store','/usr/local/bin/python3.9','-u','-'],input=SOURCE.encode(),stdout=out,stderr=err,timeout=300)
if result.returncode:raise RuntimeError('Pinned snapshot transfer failed: '+str(result.returncode))
names={'manifest.json','research.sqlite3.gz','tasks.db.gz','legacy.sqlite3.gz','recovery-branch.json','recovery-baseline-rows.json','recovery-snapshot-manifest.json'}
with tarfile.open(archive,'r:gz') as incoming:
 members=incoming.getmembers()
 assert {m.name for m in members}==names and len(members)==len(names)
 blobs={}
 for member in members:
  assert member.isfile() and member.size<120_000_000
  blobs[member.name]=incoming.extractfile(member).read()
assert hashlib.sha256(blobs['manifest.json']).hexdigest()==MANIFEST
manifest=json.loads(blobs['manifest.json'])
for name,desc in manifest['databases'].items():
 assert name in ('research.sqlite3','tasks.db','legacy.sqlite3')
 raw=gzip.decompress(blobs[desc['archive']]);assert len(raw)==desc['size'] and hashlib.sha256(raw).hexdigest()==desc['sha256']
 (PRIVATE/name).write_bytes(raw)
for name,desc in manifest['recovery_scope_files'].items():
 assert len(blobs[name])==desc['bytes'] and hashlib.sha256(blobs[name]).hexdigest()==desc['sha256']
for name in ('manifest.json','recovery-branch.json','recovery-baseline-rows.json','recovery-snapshot-manifest.json'):(PRIVATE/name).write_bytes(blobs[name])
report={'passed':True,'source_read_only':True,'manifest_sha256':MANIFEST,'database_hashes':{n:d['sha256'] for n,d in manifest['databases'].items()},'scope_files_verified':True,'archive_bytes':archive.stat().st_size,'wall_seconds':time.monotonic()-start,'all_artifacts_restored':False,'history_complete':False}
(ROOT/'snapshot-transfer.json').write_bytes((json.dumps(report,indent=2)+'\n').encode());print(json.dumps(report))
