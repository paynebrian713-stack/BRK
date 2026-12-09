"""Real stdio MCP calls, using the original registration and disposable fixtures.

An installed/frozen BRK runtime source tree is required. No formal proof is run.
"""
from pathlib import Path
import argparse,asyncio,hashlib,importlib.metadata,json,os,platform,subprocess,sys,time
from mcp import ClientSession,StdioServerParameters
from mcp.client.stdio import stdio_client

ROOT=Path(__file__).resolve().parent

def sha(path):return hashlib.sha256(path.read_bytes()).hexdigest()

async def scenario(runtime,bundle,out,recovery_broker=None):
    report={'passed':False,'scope':'real local stdio MCP; disposable read-store and explicit non-executing backend',
            'production_or_cloud_test':False,'Lean_runs':0,'model_API_calls':0,'checks':[],'calls':[]}
    started=time.monotonic()
    def save():(out/'report.json').write_text(json.dumps(report,indent=2,ensure_ascii=False)+'\n',encoding='utf-8')
    def check(name,value):
        report['checks'].append({'name':name,'passed':bool(value)});save()
        if not value:raise RuntimeError('Failed check: '+name)
    before={str(p.relative_to(bundle)):sha(p) for p in bundle.rglob('*') if p.is_file() and '__pycache__' not in p.parts}
    registry_before=sha(ROOT/'preview-registry.json')
    env=dict(os.environ,PYTHONDONTWRITEBYTECODE='1')
    server_args=[str(ROOT/'mcp_fixture_server.py'),'--runtime-source',str(runtime),
        '--bundle',str(bundle),'--output',str(out)]
    if recovery_broker:server_args+=['--recovery-broker',str(recovery_broker)]
    params=StdioServerParameters(command=sys.executable,args=server_args,env=env)
    try:
      with (out/'server.stderr.log').open('w',encoding='utf-8') as errors:
       async with stdio_client(params,errlog=errors) as (read,write):
        async with ClientSession(read,write) as client:
         init=await client.initialize()
         tools=[t.model_dump(mode='json') for t in (await client.list_tools()).tools]
         original=json.loads((out/'original-tools.json').read_text(encoding='utf-8'))
         check('all 33 original MCP schemas/descriptions/annotations preserved',len(tools)==33 and tools==original)
         (out/'served-tools.json').write_text(json.dumps(tools,indent=2)+'\n')
         check('preview usage discoverable in actual initialize response','record_type=change_preview' in init.instructions)
         async def call(name,args,error=None):
            result=await client.call_tool(name,args)
            index=len(report['calls'])+1
            (out/('%03d-%s.json'%(index,name))).write_text(json.dumps(result.model_dump(mode='json'),indent=2,ensure_ascii=False)+'\n',encoding='utf-8')
            text=' '.join(c.text for c in result.content if hasattr(c,'text'))
            expected=bool(result.isError) if error else not result.isError
            if error:expected=expected and error in text
            report['calls'].append({'number':index,'tool':name,'expected_error':error,'is_error':bool(result.isError),'passed':bool(expected)})
            save()
            if not expected:raise RuntimeError('Unexpected MCP response for '+name+': '+text[:250])
            if error:return None
            return result.structuredContent or json.loads(result.content[0].text)
         state=await call('get_research_state',{'research_id':'NS_INTERACTION_DEV_V01'})
         contract=await call('get_record',{'research_id':'NS_INTERACTION_DEV_V01','record_type':'contract'})
         frontier=await call('get_frontier',{'research_id':'NS_INTERACTION_DEV_V01'})
         for research,count in [('BRK_DEMO',14),('NS_INTERACTION_DEV_V01',3)]:
            result=await call('get_record',{'research_id':research,'record_type':'change_preview','record_id':0})
            check('catalog visibility '+research,len(result['records'])==count and result['current_now'] is None)
         for i in range(1,15):
            result=await call('get_record',{'research_id':'BRK_DEMO','record_type':'change_preview','record_id':i})
            check('preview '+str(i)+' grants no acceptance, permission or settlement',
                  not result['formal_acceptance_granted'] and not result['permission_granted'] and
                  not result['debt_settlement'] and result['current_now'] is None and
                  not result['report']['formal_acceptance_granted'])
            if i in [2,3]:
                matching=result['report']['mathematical_impact']['declared_evidence_target_matches_proposed_target']
                check('actual NS129 declared target relation '+str(i),matching==(i==3))
         for name in ['get_lean_capabilities','get_workspace_capabilities']:
            result=await call(name,{'research_id':'BRK_DEMO'})
            check('capability discovery '+name,result['readonly_change_preview']['record_type']=='change_preview')
         for args,message in [
            ({'research_id':'OTHER','record_id':0},'research is not allowed'),
            ({'research_id':'NS_INTERACTION_DEV_V01','record_id':10},'not registered for this research'),
            ({'research_id':'BRK_DEMO','record_id':999},'not registered for this research'),
            ({'research_id':'BRK_DEMO','record_id':-1},'invalid preview record ID'),
            ({'research_id':'BRK_DEMO','record_id':'../../secret'},'invalid preview record ID'),
            ({'research_id':'BRK_DEMO','record_id':{}},'invalid preview record ID'),
            ({'research_id':'BRK_DEMO','record_id':True},'invalid preview record ID'),
            ({'research_id':'BRK_DEMO','record_id':'2'},'invalid preview record ID'),
            ({'research_id':'BRK_DEMO','record_id':2.0},'invalid preview record ID'),
         ]:
            await call('get_record',dict(args,record_type='change_preview'),message)
         await call('get_record',{'research_id':'BRK_DEMO','record_type':'../../secret'},'filesystem paths are not accepted')
         await call('get_record',{'research_id':'OTHER','record_type':'contract'},'research not exposed')
         # No silently swallowed extra arguments in the new read path.
         await call('get_record',{'research_id':'BRK_DEMO','record_type':'change_preview','record_id':2,
             'source':'raise RuntimeError("must not execute")'},'unexpected preview argument')
         check('existing state read unchanged',state==await call('get_research_state',{'research_id':'NS_INTERACTION_DEV_V01'}))
         check('existing contract read unchanged',contract==await call('get_record',{'research_id':'NS_INTERACTION_DEV_V01','record_type':'contract'}))
         check('existing frontier read unchanged',frontier==await call('get_frontier',{'research_id':'NS_INTERACTION_DEV_V01'}))
         check('tool catalog unchanged after calls',tools==[t.model_dump(mode='json') for t in (await client.list_tools()).tools])
      check('bundle inputs unchanged',before=={str(p.relative_to(bundle)):sha(p) for p in bundle.rglob('*') if p.is_file() and '__pycache__' not in p.parts})
      check('registry unchanged',sha(ROOT/'preview-registry.json')==registry_before)
      db_before=json.loads((out/'db-before.json').read_text())
      db_after={name:sha(out/name) if (out/name).exists() else None for name in db_before}
      check('disposable SQLite main and WAL bytes unchanged',db_before==db_after)
      report.update(passed=True,wall_seconds=time.monotonic()-started,
          total_calls=len(report['calls']),expected_rejections=sum(bool(x['expected_error']) for x in report['calls']),
          Python=sys.version,platform=platform.platform(),
          packages={name:importlib.metadata.version(name) for name in ['mcp','pydantic','starlette','httpx','uvicorn']},
          runtime_source_identities=json.loads((out/'runtime-source-identities.json').read_text()),
          registered_bundle_files=len(before),readonly_database_hashes=db_after)
      if recovery_broker:
          report['recovery_wrapper']=json.loads((out/'recovery-wrapper-identity.json').read_text())
      save();print(json.dumps({k:v for k,v in report.items() if k not in ['checks','calls']},ensure_ascii=False))
    finally:
      report['wall_seconds']=time.monotonic()-started;save()

def main():
    p=argparse.ArgumentParser();p.add_argument('--runtime-source',type=Path,required=True)
    p.add_argument('--bundle',type=Path,required=True);p.add_argument('--output',type=Path,required=True)
    p.add_argument('--recovery-broker',type=Path)
    a=p.parse_args();out=a.output.resolve();out.mkdir(parents=True,exist_ok=False)
    asyncio.run(scenario(a.runtime_source.resolve(strict=True),a.bundle.resolve(strict=True),out,
        a.recovery_broker.resolve(strict=True) if a.recovery_broker else None))

if __name__=='__main__':main()
