"""Native tunnel launcher. Fixed private credential, redacted diagnostics, no candidate execution."""
from pathlib import Path
import os,sys,subprocess,re,json
ROOT=Path('/local/brk/tunnel');DATA=Path(os.environ.get('BRK_DATA','/local/brk/data'))
def main():
    cred=Path(os.environ.get('CREDENTIALS_DIRECTORY','/local/brk/data'))/'tunnel-key'
    key=cred.read_text().strip()
    if not key.startswith('sk-'):raise RuntimeError('configured private tunnel credential missing')
    env=dict(os.environ,CONTROL_PLANE_API_KEY=key)
    def safe(s):return re.sub(r'sk-[A-Za-z0-9_-]+','[REDACTED]',s.replace(key,'[REDACTED]'))
    args=[str(ROOT/'bin/tunnel-client'),'doctor' if '--doctor' in sys.argv else 'run','--config',str(ROOT/'brk.yaml')]
    if '--doctor' in sys.argv:args+=['--explain']
    else:args+=['--health.url-file',str(DATA/'tunnel-health.url'),'--pid.file',str(DATA/'tunnel-client.pid'),
        '--mcp.stdio-send-initialized-notification','--mcp.max-concurrent-requests','1']
    p=subprocess.Popen(args,env=env,stdin=subprocess.DEVNULL,stdout=subprocess.PIPE,stderr=subprocess.STDOUT,text=True)
    env.pop('CONTROL_PLANE_API_KEY',None)
    with (DATA/('tunnel-doctor-redacted.log' if '--doctor' in sys.argv else 'tunnel-redacted.log')).open('w') as log:
        for line in p.stdout:log.write(safe(line));log.flush()
    raise SystemExit(p.wait())
if __name__=='__main__':main()
