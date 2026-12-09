"""Owner-authorized read only; never request instance certificates or disable TLS validation."""
from pathlib import Path
import hashlib,http.client,json,re,ssl,time,xmlrpc.client
root=Path(__file__).resolve().parent
report={'read_only':True,'method':'portal.experimentStatus','experiment_id':'4a0fcdbf-9fd8-4d76-8861-af7b2f773196',
        'instance_credentials_requested':False,'TLS_verification_disabled':False,'credential_printed':False}
started=time.monotonic()
try:
    context=ssl.create_default_context()
    # Fail immediately for a password-protected key; never prompt for passwords.
    context.load_cert_chain('E:/cloudlab/cloudlab-mcp/cloudlab.pem',password=lambda:'')
    report['client_certificate_loaded']=True
    payload=xmlrpc.client.dumps((0.1,{'experiment':report['experiment_id'],'asjson':1}),
        methodname=report['method'],allow_none=False).encode()
    connection=http.client.HTTPSConnection('boss.emulab.net',3069,timeout=15,context=context)
    try:
        connection.request('POST','/usr/testbed',body=payload,headers={'Content-Type':'text/xml'})
        response=connection.getresponse();raw=response.read(1024*1024+1)
        report['http_status']=response.status
        if len(raw)>1024*1024:raise ValueError('Status response exceeds bound')
        (root/'legacy-status-response-private.xml').write_bytes(raw)
        report['response_sha256']=hashlib.sha256(raw).hexdigest()
        result=xmlrpc.client.loads(raw)[0][0]
        report['code']=result.get('code')
        output=result.get('output')
        if isinstance(output,str):report['sanitized_output']=re.sub(r'[A-Za-z0-9+/_=-]{48,}','[redacted]',output)[:1000]
        value=result.get('value')
        if isinstance(value,str):
            try:value=json.loads(value)
            except ValueError:value={'text':re.sub(r'[A-Za-z0-9+/_=-]{48,}','[redacted]',value)[:1000]}
        if isinstance(value,dict):
            report['result_keys']=list(value)
            for key in ['status','errmsg','error','error_message','last_error','failure_message','output']:
                v=value.get(key)
                if isinstance(v,(str,int,bool)):
                    report[key]=re.sub(r'[A-Za-z0-9+/_=-]{48,}','[redacted]',v)[:1000] if isinstance(v,str) else v
    finally:connection.close()
except Exception as exc:
    report.update(error_type=type(exc).__name__,diagnostic=str(exc)[:350],status_detail_obtained=False)
finally:
    report['wall_seconds']=time.monotonic()-started
    (root/'legacy-status-summary.json').write_bytes((json.dumps(report,indent=2)+'\n').encode())
    print(json.dumps(report))
