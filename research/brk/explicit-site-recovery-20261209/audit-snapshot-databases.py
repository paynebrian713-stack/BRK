"""Private local byte copies; SQLite opened immutable/read-only, no original state changes."""
from pathlib import Path
import gzip,hashlib,json,re,sqlite3,subprocess,time
import win32api,win32con,win32security

root=Path(__file__).resolve().parent
private=root/'private-snapshot';private.mkdir(exist_ok=False)
token=win32security.OpenProcessToken(win32api.GetCurrentProcess(),win32con.TOKEN_QUERY)
try:owner=win32security.GetTokenInformation(token,win32security.TokenUser)[0]
finally:token.Close()
acl=win32security.ACL();acl.AddAccessAllowedAceEx(4,3,0x1f01ff,owner)
acl.AddAccessAllowedAceEx(4,3,0x1f01ff,win32security.ConvertStringSidToSid('S-1-5-18'))
win32security.SetNamedSecurityInfo(str(private),win32security.SE_FILE_OBJECT,
 win32security.DACL_SECURITY_INFORMATION|win32security.PROTECTED_DACL_SECURITY_INFORMATION,None,None,acl,None)
cfg='C:/Users/lvtao/Documents/Codex/2026-11-29/referenced-chatgpt-conversation-this-is-an/outputs/ns129-source-trace-resume-20261206/ssh-config-project'
base='/proj/NYU-NetSec/lvtao-brk/20261129/recovery-branches/recovery-20261207-d689c165/snapshot-20261207T092849Z'
expected='efddeee6f9d74a1c1cfd2f470c5d361dd0fafba0da24f9e85998c2e7cd6aaf27'
report={'passed':False,'history_complete':False,'server_state_modified':False,'private_data_published':False,
 'proof_or_Lean_rerun':False,'checks':[]};started=time.monotonic()
def save():(root/'snapshot-database-audit-summary.json').write_bytes((json.dumps(report,indent=2)+'\n').encode())
def copy(name):
 if Path(name).name!=name or not re.fullmatch(r'[A-Za-z0-9_.-]+',name):raise RuntimeError('Unexpected backup filename')
 with (private/(name+'.scp.stdout')).open('xb') as out,(private/(name+'.scp.stderr')).open('xb') as err:
  r=subprocess.run(['scp','-F',cfg,'-o','BatchMode=yes','-o','KexAlgorithms=curve25519-sha256',
   '-o','ConnectTimeout=12','brk-project-store:'+base+'/'+name,str(private/name)],stdout=out,stderr=err,timeout=120)
 if r.returncode:raise RuntimeError('Private backup copy failed')
 return private/name
sha=lambda raw:hashlib.sha256(raw).hexdigest()
try:
 manifest_path=copy('manifest.json');raw=manifest_path.read_bytes()
 if sha(raw)!=expected:raise RuntimeError('Manifest pin mismatch')
 manifest=json.loads(raw)
 rows={}
 for name,desc in manifest['databases'].items():
  if name not in ['tasks.db','research.sqlite3','legacy.sqlite3']:raise RuntimeError('Unexpected DB set')
  compressed=copy(desc['archive']);target=private/name;size=0;h=hashlib.sha256()
  with gzip.open(compressed,'rb') as stream,target.open('xb') as out:
   for chunk in iter(lambda:stream.read(1048576),b''):
    size+=len(chunk)
    if size>desc['size']:raise RuntimeError('Database length exceeded')
    h.update(chunk);out.write(chunk)
  if size!=desc['size'] or h.hexdigest()!=desc['sha256']:raise RuntimeError('Database byte mismatch')
  with sqlite3.connect(target.as_uri()+'?mode=ro&immutable=1',uri=True) as db:
   db.execute('PRAGMA query_only=ON');db.execute('PRAGMA trusted_schema=OFF')
   if db.execute('PRAGMA integrity_check').fetchone()[0]!='ok':raise RuntimeError('SQLite integrity check failed')
   counts={}
   for table in manifest['stats'][name]:
    if not re.fullmatch(r'[A-Za-z0-9_]+',table):raise RuntimeError('Unsafe table name')
    counts[table]=db.execute('SELECT count(*) FROM "'+table+'"').fetchone()[0]
   if counts!=manifest['stats'][name]:raise RuntimeError('Table counts differ')
   rows[name]=counts
   if name=='tasks.db':
    report['queued_or_running_tasks']=dict(db.execute("SELECT state,count(*) FROM m3_tasks WHERE state IN ('queued','running') GROUP BY state"))
    report['workspace_count']=counts['m5_workspaces'];report['modern_task_count']=counts['m3_tasks']
    report['attempt_count']=counts['m3_attempts']
    report['previous_branch_prefix_workspace_count']=db.execute("SELECT count(*) FROM m5_workspaces WHERE request LIKE 'recovery-20261207-%'").fetchone()[0]
   if name=='research.sqlite3':
    report['research_contexts']=[{'research_id':r,'head':head,'revision':rev}
        for r,head,rev in db.execute('SELECT id,head,revision FROM research')]
  if sha(target.read_bytes())!=desc['sha256']:raise RuntimeError('Read test changed local database')
  report['checks'].append({'name':name,'sha256':h.hexdigest(),'bytes':size,'integrity':'ok','counts_match':True,'local_bytes_unchanged':True});save()
 report.update(passed=True,manifest_sha256=expected,legacy_task_count=rows['legacy.sqlite3']['tasks'],
  history_notes='Only pinned backup scope; client-only v3, unknown v4 and later tail remain outside these DBs.')
except Exception as exc:
 report.update(error_type=type(exc).__name__,error=str(exc));raise
finally:
 report['wall_seconds']=time.monotonic()-started;save();print(json.dumps(report))
