"""Read status with the account's standard client certificate only if already usable."""
from pathlib import Path
import json,subprocess
root=Path(__file__).resolve().parent
cfg='C:/Users/lvtao/Documents/Codex/2026-11-29/referenced-chatgpt-conversation-this-is-an/outputs/ns129-source-trace-resume-20261206/ssh-config-project'
source='''from pathlib import Path
import http.client,json,re,ssl,xmlrpc.client
cert=Path.home()/'.ssl/emulab.pem'
report={'read_only':True,'certificate_present':cert.is_file(),'credentials_disclosed':False,'TLS_validation_disabled':False,
 'experiment_id':'4a0fcdbf-9fd8-4d76-8861-af7b2f773196','status_detail_obtained':False}
try:
 if cert.is_file():
  ctx=ssl.create_default_context();ctx.load_cert_chain(str(cert),password=lambda:'');ctx.load_verify_locations(cafile=str(cert))
  report['stored_chain_loaded_and_added_to_this_request_trust']=True
  body=xmlrpc.client.dumps((0.1,{'experiment':report['experiment_id'],'asjson':1}),methodname='portal.experimentStatus').encode()
  conn=http.client.HTTPSConnection('boss.emulab.net',3069,context=ctx,timeout=12)
  try:
   conn.request('POST','/usr/testbed',body=body,headers={'Content-Type':'text/xml'})
   response=conn.getresponse();raw=response.read(1048577);assert len(raw)<=1048576
   report['http_status']=response.status
   result=xmlrpc.client.loads(raw)[0][0];report['code']=result.get('code')
   value=result.get('value')
   if isinstance(value,str):
    try:value=json.loads(value)
    except ValueError:value={'text':value[:1000]}
   if isinstance(value,dict):
    report['result_keys']=list(value);report['status_detail_obtained']=True
    for k in ('status','error','error_message','errmsg','failure_message','output','text'):
     if isinstance(value.get(k),str):report[k]=re.sub(r'[A-Za-z0-9+/_=-]{48,}','[redacted]',value[k])[:1000]
  finally:conn.close()
except Exception as exc:report.update(error_type=type(exc).__name__,diagnostic=str(exc)[:250])
print(json.dumps(report))
'''
try:
 r=subprocess.run(['ssh','-F',cfg,'-o','BatchMode=yes','-o','KexAlgorithms=curve25519-sha256',
  '-o','ConnectTimeout=12','brk-project-store','/usr/local/bin/python3.9','-'],input=source.encode(),capture_output=True,timeout=35)
 (root/'stored-cert-status-v2.stdout.json').write_bytes(r.stdout);(root/'stored-cert-status-v2.stderr.log').write_bytes(r.stderr)
 print(r.stdout.decode());print(json.dumps({'exit_code':r.returncode}))
except subprocess.TimeoutExpired as e:
 (root/'stored-cert-status-v2.stdout.json').write_bytes(e.stdout or b'');(root/'stored-cert-status-v2.stderr.log').write_bytes(e.stderr or b'')
 print(json.dumps({'timed_out':True,'status_detail_obtained':False}))
