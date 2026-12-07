"""Private snapshots on separate CloudLab project storage; live SQLite stays local."""
from pathlib import Path
import sqlite3,json,time,hashlib,os,shutil,fcntl,gzip
DATA=Path(os.environ.get('BRK_DATA','/local/brk/data'))
metadata=json.loads((DATA/'recovery-branch.json').read_text())
if DATA.resolve()!=Path('/local/brk/experiments/platform-recovery-20261207/branch-data') or metadata['branch_id']!='recovery-20261207-d689c165':raise RuntimeError('Wrong recovery backup scope')
DEST=Path('/proj/NYU-NetSec/lvtao-brk/20261129/recovery-branches')/metadata['branch_id']
DEST.mkdir(parents=True,exist_ok=True,mode=0o700);DEST.chmod(0o700)
lock=open(DATA/'backup.lock','a+b');fcntl.flock(lock,fcntl.LOCK_EX|fcntl.LOCK_NB)
stamp=time.strftime('%Y%m%dT%H%M%SZ',time.gmtime());stage=DEST/('.snapshot-'+stamp);stage.mkdir(mode=0o700)
files={};stats={}
def hashed_copy(src,dst,expected=None):
    data=src.read_bytes();h=hashlib.sha256(data).hexdigest()
    if expected and h!=expected:raise RuntimeError('evidence hash changed: '+str(src))
    dst.parent.mkdir(parents=True,exist_ok=True,mode=0o700)
    if not dst.exists():
        tmp=dst.with_name(dst.name+'.tmp');tmp.write_bytes(data);tmp.chmod(0o600);tmp.replace(dst)
    elif hashlib.sha256(dst.read_bytes()).hexdigest()!=h:raise RuntimeError('backup evidence corruption')
    files[dst.relative_to(DEST).as_posix()]=dict(sha256=h,size=len(data))
for name in ('research.sqlite3','tasks.db','legacy.sqlite3'):
    with sqlite3.connect((DATA/name).as_uri()+'?mode=ro',uri=True,timeout=30) as a,sqlite3.connect(stage/name) as b:a.backup(b)
    with sqlite3.connect(stage/name) as c:
        if c.execute('PRAGMA integrity_check').fetchone()[0]!='ok':raise RuntimeError('SQLite backup failed integrity check')
        stats[name]={x[0]:c.execute('SELECT count(*) FROM "'+x[0]+'"').fetchone()[0] for x in c.execute("SELECT name FROM sqlite_master WHERE type='table'")}
with sqlite3.connect(stage/'tasks.db') as c:
    for aid,p,h in c.execute('SELECT attempt,path,sha256 FROM m3_artifacts'):
        src=DATA/'artifacts'/aid/p
        if src.is_symlink() or not src.resolve().is_relative_to((DATA/'artifacts').resolve()):raise RuntimeError('invalid evidence namespace')
        hashed_copy(src,DEST/'artifacts'/aid/p,h)
for p in (DATA/'legacy-artifacts').rglob('*'):
    if p.is_file() and not p.is_symlink():hashed_copy(p,DEST/'legacy-artifacts'/p.relative_to(DATA/'legacy-artifacts'))
for name in ('linux-policy.json','execution-profile-linux.json','compiler-profile-linux.json','workspace-migrations.json','migration-report.json','latest-ns-native-recheck.json','deployment-final.json'):
    if (DATA/name).is_file():shutil.copyfile(DATA/name,stage/name)
databases={}
for name in ('research.sqlite3','tasks.db','legacy.sqlite3'):
    raw=(stage/name).read_bytes();databases[name]=dict(sha256=hashlib.sha256(raw).hexdigest(),size=len(raw),archive=name+'.gz')
    with gzip.open(stage/(name+'.gz'),'wb',compresslevel=1) as f:f.write(raw)
    if hashlib.sha256(gzip.decompress((stage/(name+'.gz')).read_bytes())).hexdigest()!=databases[name]['sha256']:raise RuntimeError('compressed database check failed')
    (stage/name).unlink() # exact bytes retained in the verified compressed archive
result=dict(schema_version=2,created_utc=stamp,stats=stats,files=files,databases=databases,
    service_credentials_included=False,pagination_signing_key_preserved_in_task_db=True)
scope_files={}
for name in ('recovery-branch.json','recovery-baseline-rows.json','recovery-snapshot-manifest.json'):
    raw=(DATA/name).read_bytes();(stage/name).write_bytes(raw);scope_files[name]={'sha256':hashlib.sha256(raw).hexdigest(),'bytes':len(raw)}
adapter=Path('/local/brk/ops/recovery_broker.py').read_bytes();(stage/'recovery_broker.py').write_bytes(adapter)
result.update(recovery_branch_id=metadata['branch_id'],history_complete=False,original_service_history_restored=False,
    original_snapshot=metadata['snapshot'],original_snapshot_manifest_sha256=metadata['snapshot_manifest_sha256'],
    known_external_attempts=metadata['known_external_attempts'],unknown_requests=metadata['unknown_requests'],
    recovery_scope_files=scope_files,operations_adapter_sha256=hashlib.sha256(adapter).hexdigest(),
    backup_pointer_scope='this recovery branch only; original global LATEST is never changed')
(stage/'manifest.json').write_text(json.dumps(result,indent=2));target=DEST/('snapshot-'+stamp);stage.rename(target)
pointer=DEST/'LATEST.tmp';pointer.write_text(target.name+'\n');pointer.replace(DEST/'LATEST')
print(json.dumps(dict(snapshot=str(target),evidence_files=len(files),stats=stats)))
