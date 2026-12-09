"""Enable the official lifecycle shim; restart only the single tunnel, retain broker/data."""
from pathlib import Path
import hashlib,importlib.util,json,subprocess,sys,time
import httpx
ROOT=Path(__file__).resolve().parent;OUT=ROOT.parent;DEPLOY=OUT/'brk_local_recovery_20261209';DATA=Path('E:/brk-local-1209/data')
PYTHON=OUT/'brk_preview_mcp_20261209/test-env/Scripts/python.exe'
def read(p):return json.loads(p.read_text(encoding='utf-8'))
def sha(p):return hashlib.sha256(p.read_bytes()).hexdigest()
def load(name,path):
 spec=importlib.util.spec_from_file_location(name,path);module=importlib.util.module_from_spec(spec);spec.loader.exec_module(module);return module
def health():
 r=httpx.get('http://127.0.0.1:18763/health',headers={'Authorization':'Bearer '+read(DATA/'client.json')['token']},trust_env=False,timeout=4);r.raise_for_status();return r.json()
fixture=read(ROOT/'real-client-fixture-summary.json')
if not fixture['passed'] or fixture['shim_off_statuses']!=[409]*3 or fixture['shim_on_statuses']!=[200]*3:raise RuntimeError('Actual pinned-binary positive/negative controls required')
before=health();assert before['branch_id']=='recovery-local-20261209-windows'
paths=['research.sqlite3','tasks.db','legacy.sqlite3','recovery-branch.json','client.json','admin.json']
hashes={p:sha(DATA/p) for p in paths}
sys.path.insert(0,str(OUT/'brk_rollout_m5_20261128'))
old_control=load('original_tunnel_operator',OUT/'brk_rollout_m5_20261128/control.py')
local_control=load('local_tunnel_operator',DEPLOY/'control.py')
from m5_engine import protect_private
private=ROOT/'private';protect_private(private)
source=DEPLOY/'launch_tunnel.py';backup=ROOT/'before-launch_tunnel.py'
if backup.exists():raise RuntimeError('A deployment attempt is retained; inspect before retry')
backup.write_bytes(source.read_bytes());(private/'before-profile.yaml').write_bytes((DATA/'brk-m5.yaml').read_bytes())
(private/'before-tunnel.log').write_bytes((DATA/'tunnel-redacted.log').read_bytes())
text=source.read_text(encoding='utf-8')
needle="    PROFILE.write_text(profile,encoding='utf-8')"
if text.count(needle)!=1:raise RuntimeError('Unexpected deployment generator')
replacement="    if profile.count('mcp:\\n')!=1:raise RuntimeError('one MCP profile block required')\n    profile=profile.replace('mcp:\\n','mcp:\\n  stdio_send_initialized_notification: true\\n',1)\n"+needle
source.write_bytes(text.replace(needle,replacement).encode())
preflight=subprocess.run([str(PYTHON),str(DEPLOY/'launch_tunnel.py'),'--doctor'],capture_output=True,timeout=70)
if preflight.returncode:
 source.write_bytes(backup.read_bytes());(DATA/'brk-m5.yaml').write_bytes((private/'before-profile.yaml').read_bytes())
 raise RuntimeError('Official doctor rejected the new profile; original running tunnel retained')
old_pid=int((DATA/'tunnel-client.pid').read_text().strip());old_url=(DATA/'tunnel-health.url').read_text().strip()
old_control.stop_client(DATA/'tunnel-client.pid')
end=time.monotonic()+8
while time.monotonic()<end:
 try:
  httpx.get(old_url.rstrip('/')+'/readyz',trust_env=False,timeout=.5);time.sleep(.1)
 except httpx.HTTPError:break
else:raise RuntimeError('Old tunnel still has readiness; no second daemon was launched')
(DATA/'tunnel-health.url').unlink()
local_control.launch('tunnel');end=time.monotonic()+60;ready=False
while time.monotonic()<end:
 p=DATA/'tunnel-health.url'
 if p.exists():
  url=p.read_text().strip()
  if not url.startswith('http://127.0.0.1:'):raise RuntimeError('Unexpected local health URL')
  try:
   r=httpx.get(url.rstrip('/')+'/readyz',trust_env=False,timeout=1)
   if r.status_code==200 and r.text.strip()=='ready':ready=True;break
  except httpx.HTTPError:pass
 time.sleep(.25)
after=health();new_pid=int((DATA/'tunnel-client.pid').read_text().strip())
result={'ready':ready,'broker_pid_before':before['pid'],'broker_pid_after':after['pid'],'broker_not_restarted':before['pid']==after['pid'],'proof_fingerprint_before':before['fingerprint'],'proof_fingerprint_after':after['fingerprint'],'database_and_credentials_unchanged':hashes=={p:sha(DATA/p) for p in paths},'old_tunnel_pid':old_pid,'new_tunnel_pid':new_pid,'tunnel_binary_sha256':sha(OUT.parent/'work/tunnel-client/bin/tunnel-client.exe'),'shim_enabled':'  stdio_send_initialized_notification: true' in (DATA/'brk-m5.yaml').read_text(encoding='utf-8'),'launch_generator_sha256':sha(source),'model_API_calls':0,'proof_runs':0,'rollback_source_retained':True,'only_tunnel_restarted':True}
(ROOT/'deployment-result.json').write_bytes((json.dumps(result,indent=2)+'\n').encode());print(json.dumps(result))
if not all(result[k] for k in ('ready','broker_not_restarted','database_and_credentials_unchanged','shim_enabled')):raise SystemExit(1)
