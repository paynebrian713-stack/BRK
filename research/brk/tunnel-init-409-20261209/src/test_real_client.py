"""Real pinned tunnel binary, local synthetic queue/peer; no production control-plane calls."""
from pathlib import Path
from http.server import BaseHTTPRequestHandler,ThreadingHTTPServer
import datetime,json,os,queue,subprocess,sys,threading,time,uuid
ROOT=Path(__file__).resolve().parent;WORKSPACE=ROOT.parent.parent
EXE=WORKSPACE/'work/tunnel-client/bin/tunnel-client.exe'
TUNNEL='tunnel_0123456789abcdef0123456789abcdef'
class Plane:
 def __init__(self):self.pending=queue.Queue();self.responses={};self.cv=threading.Condition();self.events=[];self.polled=threading.Event()
 def command(self,method,rid=None):
  request={'jsonrpc':'2.0','method':method}
  if rid is not None:request['id']=rid
  if method=='initialize':request['params']={'protocolVersion':'2025-11-25','capabilities':{},'clientInfo':{'name':'synthetic-caller','version':'1'}}
  elif method=='tools/call':request['params']={'name':'synthetic_echo','arguments':{}}
  else:request['params']={}
  identifier='case_'+uuid.uuid4().hex
  self.pending.put({'request_id':identifier,'shard_token':'synthetic-shard','channel':'main','command_type':'jsonrpc','created_at':datetime.datetime.now(datetime.timezone.utc).isoformat(),'response_timeout':'15s','headers':{},'jsonrpc':request})
  end=time.monotonic()+18
  with self.cv:
   while identifier not in self.responses:
    remaining=end-time.monotonic()
    if remaining<=0:raise TimeoutError('no real-client response for '+method)
    self.cv.wait(remaining)
   response=self.responses[identifier]
  self.events.append({'method':method,'rpc_id':rid,'response':response});return response
def handler_for(plane):
 class Handler(BaseHTTPRequestHandler):
  def log_message(self,*args):pass
  def send_json(self,code,value):
   raw=json.dumps(value).encode()
   try:
    self.send_response(code);self.send_header('Content-Type','application/json');self.send_header('Content-Length',str(len(raw)));self.end_headers();self.wfile.write(raw)
   except (ConnectionResetError,BrokenPipeError):pass
  def do_GET(self):
   path=self.path.split('?')[0]
   if path==f'/v1/tunnels/{TUNNEL}':return self.send_json(200,{'id':TUNNEL,'name':'isolated test','description':'synthetic transport lifecycle only'})
   if path==f'/v1/tunnels/{TUNNEL}/poll':
    plane.polled.set()
    try:commands=[plane.pending.get(timeout=.2)]
    except queue.Empty:commands=[]
    return self.send_json(200,{'commands':commands})
   return self.send_json(404,{'error':{'message':'not a fixture endpoint'}})
  def do_POST(self):
   raw=self.rfile.read(int(self.headers.get('Content-Length','0')));value=json.loads(raw)
   if self.path!=f'/v1/tunnels/{TUNNEL}/response':return self.send_json(404,{'error':{'message':'not a fixture endpoint'}})
   with plane.cv:plane.responses[value['request_id']]=value;plane.cv.notify_all()
   self.send_json(200,{'status':'ok'})
 return Handler
def one_case(shim):
 name='shim-on-v4' if shim else 'shim-off-v4';folder=ROOT/name
 if folder.exists():raise RuntimeError('retained previous fixture case: '+name)
 folder.mkdir();plane=Plane();http=ThreadingHTTPServer(('127.0.0.1',0),handler_for(plane));threading.Thread(target=http.serve_forever,daemon=True).start()
 command=' '.join('"'+Path(p).as_posix()+'"' for p in (sys.executable,ROOT/'synthetic_stdio.py',folder/'peer-input.jsonl'))
 config='config_version: 1\ncontrol_plane:\n  base_url: '+json.dumps('http://127.0.0.1:'+str(http.server_port))+'\n  tunnel_id: '+json.dumps(TUNNEL)+'\n  api_key: "env:BRK_INIT_TEST_KEY"\nhealth:\n  listen_addr: "127.0.0.1:0"\nadmin_ui:\n  open_browser: false\nlog:\n  level: warn\nmcp:\n  stdio_send_initialized_notification: '+('true' if shim else 'false')+'\n  commands:\n    - channel: main\n      command: '+json.dumps(command)+'\n'
 (folder/'profile.yaml').write_bytes(config.encode())
 env={k:v for k,v in os.environ.items() if not any(w in k.upper() for w in ('API_KEY','TOKEN','SECRET','PASSWORD','PROXY','CONTROL_PLANE','MCP_'))}
 env.update(BRK_INIT_TEST_KEY='synthetic-local-fixture-not-a-real-key',NO_PROXY='127.0.0.1,localhost')
 output=(folder/'client.log').open('wb');process=subprocess.Popen([str(EXE),'run','--config',str(folder/'profile.yaml')],env=env,stdin=subprocess.DEVNULL,stdout=output,stderr=subprocess.STDOUT,creationflags=subprocess.CREATE_NO_WINDOW)
 checks=[]
 def check(name,ok):
  checks.append({'name':name,'passed':bool(ok)})
  if not ok:raise AssertionError(name)
 try:
  check('real binary reached only local queue',plane.polled.wait(12))
  rejected=plane.command('tools/call','before-init')
  check('uninitialized calls rejected even with shim',rejected['resp_code']==409 and rejected['resp_json']['error']['data']['error_type']=='mcp_initialization_required')
  gap=[]
  for generation in range(3):
   initialized=plane.command('initialize','init-'+str(generation));check('initialize success '+str(generation),initialized['resp_code']==200)
   result=plane.command('tools/call','gap-'+str(generation));gap.append(result['resp_code'])
   check('handshake-gap behavior '+str(generation),result['resp_code']==(200 if shim else 409))
   if not shim:check('expected error originates at actual tunnel guard '+str(generation),result['resp_json']['error']['data']['origin']=='tunnel-client')
   note=plane.command('notifications/initialized');check('late notification acknowledged '+str(generation),note['resp_code']<300)
   result=plane.command('tools/call','after-'+str(generation));check('initialized call succeeds '+str(generation),result['resp_code']==200)
  peer=[json.loads(line) for line in (folder/'peer-input.jsonl').read_text(encoding='utf-8').splitlines()]
  check('late notifications never duplicated at child',sum(x['method']=='notifications/initialized' for x in peer)==3)
  check('guard-rejected operations never reach child',sum(x['method']=='tools/call' for x in peer)==(6 if shim else 3))
  result={'passed':True,'real_client':True,'synthetic_control_plane_and_MCP_peer':True,'Lean_run':False,'production_tunnel_used':False,'shim':shim,'gap_statuses':gap,'checks':checks,'events':plane.events}
  (folder/'result.json').write_bytes((json.dumps(result,indent=2)+'\n').encode());print(json.dumps({'case':name,'passed':True,'gap_statuses':gap,'assertions':len(checks)}),flush=True);return result
 except Exception as error:
  (folder/'failure.json').write_bytes((json.dumps({'error':str(error),'checks':checks,'events':plane.events},indent=2)+'\n').encode());raise
 finally:
  process.terminate()
  try:process.wait(timeout=5)
  except subprocess.TimeoutExpired:process.kill();process.wait(timeout=5)
  output.close();http.shutdown();http.server_close()
if __name__=='__main__':
 off=one_case(False);on=one_case(True)
 (ROOT/'real-client-fixture-summary.json').write_bytes((json.dumps({'passed':off['passed'] and on['passed'],'real_tunnel_binary':True,'synthetic_peer':True,'model_API_calls':0,'Lean_run':False,'production_service_changed':False,'shim_off_statuses':off['gap_statuses'],'shim_on_statuses':on['gap_statuses']},indent=2)+'\n').encode())
