"""Reuse the authorized DPAPI tunnel credential; never print or persist plaintext."""
from pathlib import Path
import json,os,re,subprocess,sys
ROOT=Path(__file__).resolve().parent
WORKSPACE=ROOT.parent.parent
OLD=ROOT.parent/'brk_v02'
DATA=Path('E:\\brk-local-1209\\data');DATA.mkdir(exist_ok=True)
PROFILE=DATA/'brk-m5.yaml'
EXE=WORKSPACE/'work/tunnel-client/bin/tunnel-client.exe'

def prepare():
    parts=[str(Path('C:\\Users\\lvtao\\Documents\\Codex\\2026-11-27\\referenced-chatgpt-conversation-this-is-an\\outputs\\brk_preview_mcp_20261209\\test-env\\Scripts\\python.exe')),str(ROOT/'frontend.py')]
    if any('"' in s or '\n' in s or '\r' in s for s in parts):raise RuntimeError('invalid fixed command path')
    command=' '.join('"'+s.replace('\\','/')+'"' for s in parts)
    old=(OLD/'data/tunnel-profiles/brk-pro-readonly.yaml').read_text(encoding='utf-8')
    if 'api_key: "env:CONTROL_PLANE_API_KEY"' not in old:raise RuntimeError('unexpected credential declaration')
    expected='tunnel_6b08e81c6d5481919a0793875e0d591a'
    if expected not in old:raise RuntimeError('tunnel identity mismatch')
    profile,n=re.subn(r'^      command: .+$',lambda _: '      command: '+json.dumps(command),old,flags=re.M)
    if n!=1:raise RuntimeError('unexpected MCP profile')
    if profile.count('mcp:\n')!=1:raise RuntimeError('one MCP profile block required')
    profile=profile.replace('mcp:\n','mcp:\n  stdio_send_initialized_notification: true\n',1)
    PROFILE.write_text(profile,encoding='utf-8')

def main():
    prepare()
    if '--prepare' in sys.argv:
        print('Controlled Lean tunnel profile prepared; no credential loaded.');return
    import win32crypt
    key=win32crypt.CryptUnprotectData((OLD/'data/secrets/tunnel-runtime.dpapi').read_bytes(),None,None,None,0)[1].decode('utf-8')
    env=dict(os.environ,CONTROL_PLANE_API_KEY=key)
    import winreg
    with winreg.OpenKey(winreg.HKEY_CURRENT_USER,r'Software\Microsoft\Windows\CurrentVersion\Internet Settings') as settings:
        if winreg.QueryValueEx(settings,'ProxyEnable')[0]:
            proxy=winreg.QueryValueEx(settings,'ProxyServer')[0]
            if proxy.startswith(('http://','https://')) and ';' not in proxy:
                env.update(HTTP_PROXY=proxy,HTTPS_PROXY=proxy,NO_PROXY='localhost,127.0.0.1,::1')
    def safe(text):return re.sub(r'sk-[A-Za-z0-9_-]+','[REDACTED]',text.replace(key,'[REDACTED]'))
    if '--doctor' in sys.argv:
        result=subprocess.run([str(EXE),'doctor','--config',str(PROFILE),'--explain'],env=env,
            capture_output=True,text=True,encoding='utf-8',errors='backslashreplace',timeout=60,creationflags=subprocess.CREATE_NO_WINDOW)
        (DATA/'doctor-redacted.json').write_text(json.dumps({'exit_code':result.returncode,
            'output':safe(result.stdout+result.stderr)},indent=2),encoding='utf-8')
        print(json.dumps({'doctor_exit_code':result.returncode}));raise SystemExit(result.returncode)
    client=subprocess.Popen([str(EXE),'run','--config',str(PROFILE),
        '--health.url-file',str(DATA/'tunnel-health.url'),'--pid.file',str(DATA/'tunnel-client.pid')],
        env=env,stdin=subprocess.DEVNULL,stdout=subprocess.PIPE,stderr=subprocess.STDOUT,
        text=True,encoding='utf-8',errors='backslashreplace',creationflags=subprocess.CREATE_NO_WINDOW)
    env.pop('CONTROL_PLANE_API_KEY',None)
    with (DATA/'tunnel-redacted.log').open('w',encoding='utf-8') as log:
        for line in client.stdout:log.write(safe(line));log.flush()
    raise SystemExit(client.wait())

if __name__=='__main__':main()
