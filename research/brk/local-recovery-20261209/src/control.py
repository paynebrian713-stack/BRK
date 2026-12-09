"""Operator-only fixed local service control. Never exposed through MCP."""
from pathlib import Path
import ctypes,json,os,subprocess,sys,time
import httpx
ROOT=Path(__file__).resolve().parent;OUT=ROOT.parent;DATA=Path('E:/brk-local-1209/data')
PYTHON=OUT/'brk_preview_mcp_20261209/test-env/Scripts/python.exe'
def read(path):return json.loads(path.read_text(encoding='utf-8'))
def health():
 try:
  r=httpx.get('http://127.0.0.1:18763/health',headers={'Authorization':'Bearer '+read(DATA/'client.json')['token']},trust_env=False,timeout=3);r.raise_for_status();return r.json()
 except (httpx.HTTPError,OSError):return None
def launch(component):
 import win32com.client
 assert component in ('broker','tunnel')
 service=win32com.client.Dispatch('WbemScripting.SWbemLocator').ConnectServer('.','root\\cimv2')
 startup=service.Get('Win32_ProcessStartup').SpawnInstance_();startup.Properties_.Item('ShowWindow').Value=0;startup.Properties_.Item('CreateFlags').Value=0x08000000|0x01000000
 method=service.Get('Win32_Process').Methods_.Item('Create');args=method.InParameters.SpawnInstance_()
 args.Properties_.Item('CommandLine').Value=subprocess.list2cmdline([str(PYTHON.with_name('pythonw.exe')),str(ROOT/'detached_service.py'),component]);args.Properties_.Item('CurrentDirectory').Value=str(ROOT);args.Properties_.Item('ProcessStartupInformation').Value=startup
 result=service.ExecMethod('Win32_Process','Create',args)
 if result.Properties_.Item('ReturnValue').Value!=0:raise RuntimeError('Hidden independent service creation failed')
def main():
 action=sys.argv[1]
 if action=='status':print(json.dumps(health()));return
 if action in ('freeze','stop'):
  r=httpx.post('http://127.0.0.1:18763/admin/'+action,headers={'Authorization':'Bearer '+read(DATA/'admin.json')['token']},trust_env=False,timeout=10);r.raise_for_status();print(r.text);return
 if action=='broker':
  existing=health()
  if existing:
   if existing.get('branch_id')!='recovery-local-20261209-windows':raise RuntimeError('Another backend occupies the endpoint; not stopped')
   print(json.dumps(existing));return
  launch('broker')
  end=time.monotonic()+120
  while time.monotonic()<end:
   result=health()
   if result:print(json.dumps(result));return
   time.sleep(.5)
  raise RuntimeError('Local service did not become ready; inspect private broker.stderr.log')
 if action=='tunnel':
  if not health():raise RuntimeError('Local backend must be healthy before tunnel switch')
  p=DATA/'tunnel-health.url'
  if p.exists():
   url=p.read_text().strip()
   if url.startswith('http://127.0.0.1:'):
    try:
     ready=httpx.get(url.rstrip('/')+'/readyz',trust_env=False,timeout=2)
     if ready.status_code==200 and ready.text.strip()=='ready':
      sys.path.insert(0,str(OUT/'brk_rollout_m5_20261128'));import control as old_control
      if old_control.stop_client(DATA/'tunnel-client.pid',terminate=False):print(json.dumps({'tunnel_ready':True,'reused_existing_client':True,'backend':'http://127.0.0.1:18763/mcp'}));return
    except httpx.HTTPError:pass
  # Doctor initializes the real stdio frontend before touching an existing client.
  preflight=subprocess.run([str(PYTHON),str(ROOT/'launch_tunnel.py'),'--doctor'],capture_output=True,timeout=70)
  if preflight.returncode:raise RuntimeError('Tunnel doctor rejected new backend; existing client retained')
  sys.path.insert(0,str(OUT/'brk_rollout_m5_20261128'));import control as old_control
  for path in (OUT/'brk_v02/data/tunnel-client.pid',OUT/'brk_lean_gateway/data/tunnel-client.pid',OUT/'brk_live/data/tunnel-client.pid',DATA/'tunnel-client.pid'):old_control.stop_client(path)
  if (DATA/'tunnel-health.url').exists():(DATA/'tunnel-health.url').unlink()
  launch('tunnel');end=time.monotonic()+90
  while time.monotonic()<end:
   p=DATA/'tunnel-health.url'
   if p.exists():
    url=p.read_text().strip()
    if not url.startswith('http://127.0.0.1:'):raise RuntimeError('Unexpected tunnel health address')
    try:
     r=httpx.get(url.rstrip('/')+'/readyz',trust_env=False,timeout=2)
     if r.status_code==200 and r.text.strip()=='ready':print(json.dumps({'tunnel_ready':True,'backend':'http://127.0.0.1:18763/mcp'}));return
    except httpx.HTTPError:pass
   time.sleep(.5)
  raise RuntimeError('Tunnel not ready; preserve logs and local service')
 raise ValueError('Unknown fixed operator action')
if __name__=='__main__':main()
