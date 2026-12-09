"""Read only known experiment paths; no account changes or broad project scans."""
from pathlib import Path
import json,subprocess,time
root=Path(__file__).resolve().parent
cfg='C:/Users/lvtao/Documents/Codex/2026-11-29/referenced-chatgpt-conversation-this-is-an/outputs/ns129-source-trace-resume-20261206/ssh-config-project'
source='''from pathlib import Path
import json,re,socket,time
print(json.dumps({'phase':'SSH-command-started','host':socket.getfqdn(),'read_only':True}),flush=True)
paths=[Path('/proj/NYU-NetSec/exp/brk-fix-1209'),Path('/proj/NYU-NetSec/exp/brk-fix-1209/tbdata'),Path('/proj/NYU-NetSec/exp/brk-fix-1209/logs')]
results=[]
for path in paths:
 row={'path':str(path),'exists':path.exists()}
 if path.is_dir():
  row['files']=[p.name for p in list(path.iterdir())[:60] if p.is_file()]
  row['sanitized_error_lines']=[]
  for p in list(path.iterdir())[:60]:
   if not p.is_file() or not re.search(r'log|error|assign|swap',p.name,re.I):continue
   with p.open('rb') as f:
    size=p.stat().st_size
    if size>32768:f.seek(size-32768)
    text=f.read(32768).decode('utf-8','replace')
   for line in text.splitlines():
    if re.search(r'error|failed|denied|not enough|insufficient|quota|cannot map|no.*nodes|reservation',line,re.I) and not re.search(r'password|token|secret|private key|ssh-rsa',line,re.I):
     row['sanitized_error_lines'].append(re.sub(r'[A-Za-z0-9+/_=-]{48,}','[redacted]',line)[:350])
  row['sanitized_error_lines']=row['sanitized_error_lines'][-25:]
 results.append(row);print(json.dumps({'phase':'path-read','result':row}),flush=True)
'''
start=time.monotonic()
try:
 r=subprocess.run(['ssh','-F',cfg,'-o','BatchMode=yes','-o','KexAlgorithms=curve25519-sha256',
  '-o','ConnectTimeout=12','-o','ServerAliveInterval=10','-o','ServerAliveCountMax=2',
  'brk-project-store','/usr/local/bin/python3.9','-u','-'],input=source.encode(),capture_output=True,timeout=50)
 out,err=r.stdout,r.stderr;report={'exit_code':r.returncode,'timed_out':False}
except subprocess.TimeoutExpired as exc:
 out,err=exc.stdout or b'',exc.stderr or b'';report={'timed_out':True,'completion':'unknown; no mutation requested'}
(root/'own-instance-logs.stdout.jsonl').write_bytes(out)
(root/'own-instance-logs.stderr.log').write_bytes(err)
report.update(wall_seconds=time.monotonic()-start,read_only=True,output_bytes=len(out),stderr_bytes=len(err))
(root/'own-instance-logs-summary.json').write_bytes((json.dumps(report,indent=2)+'\n').encode())
print(json.dumps(report));print(out.decode('utf-8','replace'))
