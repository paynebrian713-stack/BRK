"""Actual authenticated HTTP MCP and OS-contained Lean acceptance, no mock backend."""
from pathlib import Path
import asyncio,hashlib,json,time
import httpx
from mcp import ClientSession
from mcp.client.streamable_http import streamable_http_client
ROOT=Path(__file__).resolve().parent;DATA=Path('E:/brk-local-1209/data');PRIVATE=ROOT/'private/acceptance-03';PRIVATE.mkdir(exist_ok=True)
PREFIX='recovery-local-20261209-acceptance-01-';RID='BRK_DEMO'
report={'passed':False,'model_API_calls':0,'actual_HTTP_MCP':True,'actual_Lean':True,'checks':[],'calls':[]}
def save():(ROOT/'acceptance-report-03.json').write_bytes((json.dumps(report,indent=2,ensure_ascii=False)+'\n').encode())
def check(name,ok):
 report['checks'].append({'name':name,'passed':bool(ok)});save()
 if not ok:raise AssertionError(name)
async def main():
 credentials=json.loads((DATA/'client.json').read_text(encoding='utf-8'));before=hashlib.sha256((DATA/'research.sqlite3').read_bytes()).hexdigest();started=time.monotonic()
 async with httpx.AsyncClient(headers={'Authorization':'Bearer '+credentials['token']},trust_env=False,timeout=300) as http:
  async with streamable_http_client(credentials['url'],http_client=http) as (reader,writer,_):
   async with ClientSession(reader,writer) as client:
    initialized=await client.initialize();tools=(await client.list_tools()).tools
    check('33 original tools with 5 write capabilities',len(tools)==33 and len([t for t in tools if not t.annotations.readOnlyHint])==5)
    check('local prefix and preview guidance discoverable',PREFIX.split('acceptance')[0] in initialized.instructions and 'record_type=change_preview' in initialized.instructions)
    async def call(name,args,error=None):
     result=await client.call_tool(name,args);number=len(report['calls'])+1
     (PRIVATE/('%03d-%s.json'%(number,name))).write_bytes((json.dumps(result.model_dump(mode='json'),ensure_ascii=False,indent=2)+'\n').encode())
     text=' '.join(c.text for c in result.content if hasattr(c,'text'))
     ok=bool(result.isError) and error.lower() in text.lower() if error else not result.isError
     report['calls'].append({'number':number,'tool':name,'expected_error':error,'is_error':bool(result.isError),'passed':bool(ok)});save()
     if not ok:raise AssertionError(name+': '+text[:400])
     return None if error else (result.structuredContent or json.loads(result.content[0].text))
    async def wait(task,expected=None):
     end=time.monotonic()+350
     while time.monotonic()<end:
      row=await call('get_lean_task',{'research_id':RID,'task_id':task})
      if row['state'] not in ('queued','running'):
       print(json.dumps({'task_id':task,'state':row['state'],'current':row['current']}),flush=True)
       if expected:check(task+' '+expected,row['state']==expected)
       return row
      await asyncio.sleep(2)
     raise TimeoutError(task)
    ns=await call('get_research_state',{'research_id':'NS_INTERACTION_DEV_V01'})
    contract=await call('get_record',{'research_id':'NS_INTERACTION_DEV_V01','record_type':'contract'})
    frontier=await call('get_frontier',{'research_id':'NS_INTERACTION_DEV_V01'})
    report['NS_state_before']=ns;report['NS_contract_before']=contract;report['NS_frontier_before']=frontier
    capability=await call('get_workspace_capabilities',{'research_id':RID})
    check('actual reviewed Windows policy and no host fallback',capability['isolation_available'] and capability['no_host_fallback'] and capability['verifier_fingerprint']=='79db2a2c18e419176db2f4b09806b35162f8f4192ebd0e205b6e91709d66d6f5')
    for i in (2,3):
     preview=await call('get_record',{'research_id':'NS_INTERACTION_DEV_V01','record_type':'change_preview','record_id':i})
     check('preview '+str(i)+' advisory only',preview['current_now'] is None and not preview['formal_acceptance_granted'] and not preview['debt_settlement'])
    await call('get_record',{'research_id':RID,'record_type':'change_preview','record_id':True},'invalid preview record ID')
    await call('get_record',{'research_id':RID,'record_type':'change_preview','record_id':2,'source':'unexpected'},'unexpected preview argument')
    await call('retry_lean_task',{'research_id':'NS_INTERACTION_DEV_V01','task_id':'lean_be87643e2483405aa942262b831b4add','expected_head':ns['head'],'request_id':PREFIX+'old-retry'},'historical')
    state=await call('get_research_state',{'research_id':RID});head=state['head']
    await call('create_lean_workspace',{'research_id':RID,'expected_head':'0'*64,'request_id':PREFIX+'stale','target':{'kind':'lean_goal','term':'True','imports':['Lean']}},'stale')
    created=await call('create_lean_workspace',{'research_id':RID,'expected_head':head,'request_id':PREFIX+'create','target':{'kind':'lean_goal','term':'∀ n : Nat, n + 0 = n','imports':['Lean']}})
    report['workspace']=created;save();wid=created['workspace_id']
    prepared=await wait(created['preparation_task_id'],'goal-prepared');report['prepare']=prepared;save()
    revision=await call('save_lean_revision',{'research_id':RID,'workspace_id':wid,'expected_head':head,'request_id':PREFIX+'save','source':'intro n\nrfl','expected_parent':None,'format':'proof_body'})
    report['positive_revision']=revision;save();h=revision['revision_hash']
    for mode,expected in [('explore','exploration-compiled'),('formal','verified-lemma')]:
     task=await call('run_lean_revision',{'research_id':RID,'workspace_id':wid,'expected_head':head,'request_id':PREFIX+mode,'revision_hash':h,'mode':mode})
     row=await wait(task['task_id'],expected);report[mode]=row;save()
    check('formal has fresh current acceptance',report['formal']['current'] and report['formal']['result']['acceptance_committed'] and not report['formal']['debt_settlement'])
    bad=await call('save_lean_revision',{'research_id':RID,'workspace_id':wid,'expected_head':head,'request_id':PREFIX+'negative-save','source':'intro n\nexact False.elim (by sorry)','expected_parent':h,'format':'proof_body'})
    task=await call('run_lean_revision',{'research_id':RID,'workspace_id':wid,'expected_head':head,'request_id':PREFIX+'negative-formal','revision_hash':bad['revision_hash'],'mode':'formal'})
    row=await wait(task['task_id']);report['negative_formal']=row;save()
    check('sorry proof never accepted',row['state'] not in ('verified-lemma','goal-prepared','exploration-compiled') and not row['current'] and not (row.get('result') or {}).get('acceptance_committed',False))
    report['NS_state_after']=await call('get_research_state',{'research_id':'NS_INTERACTION_DEV_V01'})
    report['NS_contract_after']=await call('get_record',{'research_id':'NS_INTERACTION_DEV_V01','record_type':'contract'})
    report['NS_frontier_after']=await call('get_frontier',{'research_id':'NS_INTERACTION_DEV_V01'})
    check('NS contract and frontier unchanged',report['NS_state_before']==report['NS_state_after'] and report['NS_contract_before']==report['NS_contract_after'] and report['NS_frontier_before']==report['NS_frontier_after'])
    check('research database bytes unchanged',before==hashlib.sha256((DATA/'research.sqlite3').read_bytes()).hexdigest())
 report.update(passed=True,wall_seconds=time.monotonic()-started);save();print(json.dumps({'passed':True,'calls':len(report['calls']),'checks':len(report['checks']),'wall_seconds':report['wall_seconds']}),flush=True)
if __name__=='__main__':asyncio.run(main())
