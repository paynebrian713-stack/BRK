"""Local recovery service using the original Windows M5 verifier, never Linux acceptance."""
from pathlib import Path
from types import SimpleNamespace
from functools import wraps
import importlib.util,json,os,sys,time
ROOT=Path(__file__).resolve().parent;OUT=ROOT.parent;DATA=Path('E:/brk-local-1209/data')
roots=['brk_arch_m5_20261128','brk_arch_m3_20261128','brk_arch_m2_20261128','brk_arch_m1_20261128','brk_v02','brk_lean_gateway','brk_rollout_m5_20261128']
sys.path[:0]=[str(OUT/p) for p in roots]
from common import Gateway,ReadOnlyStore,Registry,ALLOWED,CORE,M4,M5,read,save,digest
from broker import ReadOnlyLegacy,Router,Authenticate
from continuous_execution import install as execution_install
from compile_budget import install as compiler_install

def load(name,path):
 spec=importlib.util.spec_from_file_location(name,path);module=importlib.util.module_from_spec(spec);spec.loader.exec_module(module);return module

def main():
 scope_module=load('local_recovery_scope',ROOT/'local_recovery_scope.py')
 scope_module.PREFIX='recovery-local-20261209-'
 metadata,baseline=scope_module.load_metadata(DATA)
 for key in list(os.environ):
  if any(word in key.upper() for word in ('API_KEY','TOKEN','SECRET','PASSWORD')):os.environ.pop(key,None)
 store=ReadOnlyStore(DATA/'research.sqlite3')
 gateway=Gateway(CORE,store,DATA/'tasks.db',DATA/'artifacts',ALLOWED,Registry(M4/'release/catalog',M4/'release/targets'),M5/'security-local-20261209/result.json')
 try:
  deployment=read(OUT/'brk_rollout_m5_20261128/active-policy.json')
  if gateway.fingerprint!=deployment['fingerprint']:raise RuntimeError('Original Windows verifier fingerprint changed; independent policy review required')
  execution=execution_install(gateway,read(DATA/'execution-profile.json'),ALLOWED,OUT)
  compiler=compiler_install(gateway,read(DATA/'compiler-profile.json'),ALLOWED,OUT)
  legacy=ReadOnlyLegacy(CORE,store,DATA/'legacy.sqlite3',DATA/'legacy-artifacts',ALLOWED)
  broker=SimpleNamespace(ALLOWED=ALLOWED,Router=lambda g:Router(g,legacy),Invalid=scope_module.importlib.import_module('registry').Invalid)
  tools_module=load('original_windows_tools',M5/'server.py')
  server,scope=scope_module.build_recovery_server(tools_module,broker,store,gateway,metadata,DATA,execution,compiler)
  original_metadata=scope.metadata
  def describe_recovery(*args,**kwargs):
   return dict(original_metadata(*args,**kwargs),backend='local-windows',platform_migration=metadata['platform_migration'],all_historical_artifacts_locally_restored=False,missing_local_artifacts='unavailable locally; not a claim of archive corruption',historical_acceptance_inherited=False)
  scope.metadata=describe_recovery
  adapter=OUT/'brk_preview_mcp_20261209/public-tree/research/brk/preview-read-integration-20261209'
  sys.path.insert(0,str(adapter))
  from mount_preview import PreviewRecords,REGISTRY_SHA256
  from preview_records import install
  records=PreviewRecords(OUT/'brk_change_impact_preview_20261209/package',adapter/'preview-registry.json',REGISTRY_SHA256,ALLOWED)
  install(server,records,scope.metadata)
  # Only operator-authenticated freeze changes availability; proof policy remains original.
  for tool in server._tool_manager.list_tools():
   if tool.name not in scope_module.WRITES:continue
   original=tool.fn
   def guarded(fn):
    @wraps(fn)
    def call(*args,**kwargs):
     if (DATA/'writes-frozen.json').exists():raise broker.Invalid('Local writes frozen for an operator-verified cutover; reads retained')
     return fn(*args,**kwargs)
    return call
   tool.fn=guarded(original)
  scope_module.validate_baseline(DATA,metadata,baseline)
  server.settings.stateless_http=True;server.settings.json_response=True;server.settings.max_request_body_size=262144
  server._mcp_server.instructions+=' Local Windows recovery branch. Linux receipts remain historical. Not all historical artifact files are restored locally; absence is unavailable, not corruption. All new request IDs must start recovery-local-20261209-. '
  app=server.streamable_http_app();holder={}
  from starlette.responses import JSONResponse
  from starlette.routing import Route
  import uvicorn
  async def health(request):return JSONResponse(dict(ready=True,backend='local-windows',url='http://127.0.0.1:18763/mcp',tools=33,branch_id=metadata['branch_id'],history_complete=False,baseline_workspaces=136,baseline_tasks=910,all_historical_artifacts_restored=False,fingerprint=gateway.fingerprint,acceptance_policy_id=gateway.verifier.policy_id,execution_policy_fingerprint=execution.fingerprint,compiler_policy_fingerprint=compiler.fingerprint,writes_frozen=(DATA/'writes-frozen.json').exists(),pid=os.getpid()))
  async def stop(request):holder['server'].should_exit=True;return JSONResponse({'stopping':True})
  async def freeze(request):save(DATA/'writes-frozen.json',{'frozen_at':time.time(),'reason':'operator cutover'});return JSONResponse({'writes_frozen':True})
  app.routes.extend([Route('/health',health),Route('/admin/stop',stop,methods=['POST']),Route('/admin/freeze',freeze,methods=['POST'])])
  class Auth:
   async def __call__(self,scope,receive,send):
    # Reuse original authentication, with admin authority for every /admin operation.
    import hmac
    if scope['type']=='http' and scope['path'].startswith('/admin/'):
     supplied=dict(scope.get('headers',[])).get(b'authorization',b'')
     if not hmac.compare_digest(supplied,('Bearer '+read(DATA/'admin.json')['token']).encode()):return await JSONResponse({'error':'unauthorized'},status_code=401)(scope,receive,send)
     return await app(scope,receive,send)
    return await Authenticate(app,read(DATA/'client.json')['token'],read(DATA/'admin.json')['token'])(scope,receive,send)
  service=uvicorn.Server(uvicorn.Config(Auth(),host='127.0.0.1',port=18763,access_log=False,log_level='warning',timeout_graceful_shutdown=300));holder['server']=service
  save(DATA/'service-policy.json',dict(fingerprint=gateway.fingerprint,acceptance_policy_id=gateway.verifier.policy_id,source_snapshot=metadata['snapshot'],snapshot_manifest_sha256=metadata['snapshot_manifest_sha256'],proof_core_migration='original Windows AppContainer M5; independent fresh proof only',Linux_acceptance_inherited=False))
  gateway.start();save(DATA/'broker-state.json',dict(pid=os.getpid(),phase='running',backend='local-windows'));service.run()
 finally:
  gateway.close();save(DATA/'broker-state.json',dict(pid=os.getpid(),phase='stopped',sdk_restored=True))
if __name__=='__main__':main()
