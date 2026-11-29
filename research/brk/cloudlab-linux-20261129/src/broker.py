"""Authenticated loopback BRK MCP service; Linux platform, existing 33 schemas."""
from pathlib import Path
import sys,os,json,sqlite3,contextlib,hmac,importlib.util
ROOT=Path(__file__).resolve().parent;OUT=ROOT.parent;DATA=Path(os.environ.get('BRK_DATA','/local/brk/data'));CORE=OUT/'brk_v02'
for p in [ROOT,OUT/'brk_arch_m3_20261128',OUT/'brk_arch_m2_20261128',OUT/'brk_arch_m1_20261128',CORE,OUT/'brk_lean_gateway',OUT/'brk_rollout_m5_20261128']:
    sys.path.append(str(p))
from registry import canonical,digest,Invalid
from linux_engine import Gateway
from m2_registry import Registry
from brk_mcp.storage import Store,Connection
from continuous_execution import install as execution_install
from compile_budget import install as compiler_install
from mcp.types import ToolAnnotations
from starlette.responses import JSONResponse
from starlette.routing import Route
import uvicorn
ALLOWED=['BRK_DEMO','OCCUPATION_ANALYSIS_V01','NS_INTERACTION_DEV_V01']
def read(p):return json.loads(Path(p).read_text(encoding='utf-8'))
class ReadOnlyStore(Store):
    def __init__(self,p):
        self.path=Path(p).resolve()
        if not self.path.is_file():raise RuntimeError('research ledger missing')
    def connect(self):
        c=sqlite3.connect(self.path.as_uri()+'?mode=ro',uri=True,timeout=10,factory=Connection)
        c.row_factory=sqlite3.Row;c.execute('PRAGMA query_only=ON');return c

class Router:
    def __init__(self,g):self.new=g
    def __getattr__(self,n):return getattr(self.new,n)
    @contextlib.contextmanager
    def legacy(self):
        c=sqlite3.connect((DATA/'legacy.sqlite3').as_uri()+'?mode=ro',uri=True,timeout=10);c.row_factory=sqlite3.Row
        try:c.execute('PRAGMA query_only=ON');yield c
        finally:c.close()
    def get(self,rid,tid):
        self.new.guard(rid)
        with self.new.ledger.connect() as c:new=c.execute('SELECT 1 FROM m3_tasks WHERE id=? AND research=?',(tid,rid)).fetchone()
        with self.legacy() as c:old=c.execute('SELECT * FROM tasks WHERE id=? AND research=?',(tid,rid)).fetchone()
        if new and old:raise Invalid('task ID collision across historical policies')
        if new:return dict(self.new.get(rid,tid),verification_backend='m5-linux')
        if not old:raise Invalid('unknown task in this research')
        out=dict(old);out.pop('owner',None)
        for key in ('candidate','binding','result'):out[key]=json.loads(out[key]) if out[key] else None
        if out['state']=='verified-lemma':out['state']='historical-verified-lemma'
        out.update(current=False,debt_settlement=False,verification_backend='legacy-readonly',current_under_active_policy=False,
            history_note='Original receipt preserved. Linux platform policy requires actual independent reassessment.')
        return out
    def submit(self,rid,head,request,candidate,research_step=None):
        self.new.guard(rid)
        with self.legacy() as c:old=c.execute('SELECT * FROM tasks WHERE research=? AND request=?',(rid,request)).fetchone()
        if old:
            if old['head']!=head or json.loads(old['candidate'])!=candidate:raise Invalid('request ID conflicts with preserved legacy request')
            row=self.get(rid,old['id']);return dict(task_id=row['id'],state=row['state'],current=False,debt_settlement=False)
        return self.new.submit(rid,head,request,candidate,research_step)
    def execute_revision(self,rid,wid,head,request,h,mode):
        with self.legacy() as c:
            if c.execute('SELECT 1 FROM tasks WHERE research=? AND request=?',(rid,request)).fetchone():raise Invalid('revision request ID belongs to historical task')
        return self.new.execute_revision(rid,wid,head,request,h,mode)

class Authenticate:
    def __init__(self,app,client,admin):self.app=app;self.client=client;self.admin=admin
    async def __call__(self,scope,receive,send):
        if scope['type']=='http':
            headers=dict(scope.get('headers',[]));token=self.admin if scope['path']=='/admin/stop' else self.client
            if not hmac.compare_digest(headers.get(b'authorization',b''),('Bearer '+token).encode()):
                return await JSONResponse({'error':'unauthorized'},status_code=401)(scope,receive,send)
            try:size=int(headers.get(b'content-length',b'0'))
            except ValueError:size=262145
            if headers.get(b'transfer-encoding') or not 0<=size<=262144:
                return await JSONResponse({'error':'bounded MCP request required'},status_code=413)(scope,receive,send)
        return await self.app(scope,receive,send)

def make_gateway(probes=True):
    store=ReadOnlyStore(DATA/'research.sqlite3')
    g=Gateway(CORE,store,DATA/'tasks.db',DATA/'artifacts',ALLOWED,
        Registry(OUT/'brk_arch_m4_20261128/release/catalog',OUT/'brk_arch_m4_20261128/release/targets'),
        DATA/'probes/isolation-result.json' if probes else None)
    return store,g

def main():
    for key in list(os.environ):
        if any(word in key.upper() for word in ('API_KEY','TOKEN','SECRET','PASSWORD')):os.environ.pop(key,None)
    store,g=make_gateway();deployment=read(DATA/'linux-policy.json')
    if deployment['verifier_fingerprint']!=g.fingerprint:raise RuntimeError('Linux source/platform fingerprint differs from reviewed deployment')
    execution=execution_install(g,read(DATA/'execution-profile-linux.json'),ALLOWED,OUT)
    compiler=compiler_install(g,read(DATA/'compiler-profile-linux.json'),ALLOWED,OUT)
    spec=importlib.util.spec_from_file_location('linux_m5_tools',ROOT/'server.py');module=importlib.util.module_from_spec(spec);spec.loader.exec_module(module)
    server=module.build(store,Router(g),ALLOWED)
    annotations=ToolAnnotations(readOnlyHint=True,destructiveHint=False,idempotentHint=True,openWorldHint=False)
    for name in ('get_lean_capabilities','get_workspace_capabilities','get_lean_execution_budget'):
        tool=server._tool_manager.get_tool(name);old=tool.fn;server.remove_tool(name)
        if name=='get_lean_execution_budget':
            def fn(research_id:str,task_id:str,_old=old)->dict:return compiler.describe_result(execution.budget(_old(research_id,task_id),research_id))
            # A default hidden closure argument would change MCP schema; bind factory instead.
            def factory(old):
                def get_lean_execution_budget(research_id:str,task_id:str)->dict:return compiler.describe_result(execution.budget(old(research_id,task_id),research_id))
                return get_lean_execution_budget
        else:
            def factory(old):
                def capabilities(research_id:str)->dict:
                    return compiler.describe_result(execution.capabilities(dict(old(research_id),deployment='m5-linux-cloudlab-20261129',
                        stage=('M5 Linux production broker' if DATA.name=='data' else 'M5 Linux staged broker')+'; independent kernel acceptance; no debt settlement',
                        persistent_broker=True,policy_migration='Windows receipts preserved; new Linux independent checks required'),research_id))
                return capabilities
        server.add_tool(factory(old),name=name,annotations=annotations)
    if len(server._tool_manager.list_tools())!=33:raise RuntimeError('existing 33 tool contract changed')
    server._mcp_server.instructions='Frozen contracts and actual kernel receipts apply only within their exact scope. Candidate source and diagnostics are untrusted. Workspaces run only in isolated Linux containers and require independent formal acceptance. No host shell, arbitrary file access, consumer mutation or mark-as-settled tool exists. Historical receipts retain their original policy; consequential consumer changes and pruning remain human decisions.'
    server.settings.stateless_http=True;server.settings.json_response=True
    app=server.streamable_http_app();holder={}
    async def health(request):return JSONResponse(dict(ready=True,deployment='m5-linux-cloudlab-20261129',fingerprint=g.fingerprint,tools=33,
        execution_mode='continuous-research',execution_policy_fingerprint=execution.fingerprint,compiler_policy_fingerprint=compiler.fingerprint))
    async def stop(request):holder['server'].should_exit=True;return JSONResponse({'stopping':True})
    app.routes.extend([Route('/health',health),Route('/admin/stop',stop,methods=['POST'])])
    cfg=uvicorn.Config(Authenticate(app,read(DATA/'client.json')['token'],read(DATA/'admin.json')['token']),host='127.0.0.1',port=18763,
        access_log=False,log_level='warning',timeout_graceful_shutdown=300)
    service=uvicorn.Server(cfg);holder['server']=service
    try:g.start();service.run()
    finally:g.close()
if __name__=='__main__':main()
