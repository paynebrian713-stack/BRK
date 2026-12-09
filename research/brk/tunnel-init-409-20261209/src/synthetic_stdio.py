"""Synthetic MCP lifecycle peer for transport tests. No Lean or BRK certificate."""
from pathlib import Path
import json,sys
audit=Path(sys.argv[1]);ready=False
for line in sys.stdin:
 request=json.loads(line);method=request.get('method');rid=request.get('id')
 with audit.open('a',encoding='utf-8') as log:log.write(json.dumps({'method':method,'id':rid})+'\n')
 if method=='initialize':
  ready=False;result={'protocolVersion':'2025-11-25','capabilities':{'tools':{}},'serverInfo':{'name':'synthetic-lifecycle-peer','version':'1'}}
 elif method=='notifications/initialized':ready=True;continue
 elif rid is None:continue
 elif method=='tools/call':
  result={'content':[{'type':'text','text':'synthetic transport reply'}],'isError':False}
  if not ready:
   print(json.dumps({'jsonrpc':'2.0','id':rid,'error':{'code':-32099,'message':'synthetic peer not initialized'}}),flush=True);continue
 elif method=='tools/list':result={'tools':[]}
 else:result={}
 print(json.dumps({'jsonrpc':'2.0','id':rid,'result':result}),flush=True)
