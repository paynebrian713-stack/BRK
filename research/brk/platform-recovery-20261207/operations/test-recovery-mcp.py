"""Real loopback MCP security controls and a fresh independent Lean demo."""
from pathlib import Path
import asyncio,hashlib,json,sys,time
import httpx
from mcp import ClientSession
from mcp.client.streamable_http import streamable_http_client

DATA=Path('/local/brk/experiments/platform-recovery-20261207/branch-data')
OUT=Path('/local/brk/experiments/platform-recovery-20261207/mcp-live-test-01')
OUT.mkdir(mode=0o700)
REPORT={'passed':False,'checks':[],'scope':'recovery branch platform engineering; fresh BRK_DEMO only; no NS or root settlement','new_NS_writes':False}
def save(): (OUT/'report.json').write_text(json.dumps(REPORT,indent=2)+'\n')
def check(name,value):
    REPORT['checks'].append({'name':name,'passed':bool(value)});save()
    if not value:raise RuntimeError('Check failed: '+name)
def decode(result):
    return result.structuredContent or json.loads(result.content[0].text)

async def main():
    credential=json.loads((DATA/'client.json').read_text())
    async with httpx.AsyncClient(headers={'Authorization':'Bearer '+credential['token']},timeout=80,trust_env=False) as http:
      async with streamable_http_client(credential['url'],http_client=http) as (read,write,_):
       async with ClientSession(read,write) as client:
        init=await client.initialize()
        tools=(await client.list_tools()).tools
        check('33 tools visible',len(tools)==33)
        (OUT/'tools.json').write_text(json.dumps([t.model_dump(mode='json') for t in tools],indent=2)+'\n')
        check('recovery scope in MCP instructions','recovery-branch' in init.instructions)
        counter=0
        async def call(name,args,expect_error=None):
            nonlocal counter
            counter+=1
            result=await client.call_tool(name,args)
            # No credentials or original private proof bodies are serialized here.
            path=OUT/(str(counter).zfill(3)+'-'+name+'.json')
            path.write_text(json.dumps(result.model_dump(mode='json'),indent=2)+'\n')
            if expect_error:
                text=' '.join(c.text for c in result.content if hasattr(c,'text'))
                check('reject '+expect_error,bool(result.isError) and expect_error in text)
                return None
            if result.isError:raise RuntimeError('Unexpected tool failure: '+name)
            return decode(result)
        ns=await call('get_research_state',{'research_id':'NS_INTERACTION_DEV_V01'})
        check('NS consumer/head read is snapshot-scoped',ns['head']=='945c0429521d99cc33b9e1b22ea51b3ea9e52d7ba4ad25ea9816d952790feda9' and ns['recovery']['history_complete'] is False and ns['candidate_count']==19)
        demo=await call('get_research_state',{'research_id':'BRK_DEMO'})
        caps=await call('get_workspace_capabilities',{'research_id':'BRK_DEMO'})
        check('isolation actually advertised',caps['isolation_available'] is True and caps['recovery']['history_complete'] is False)
        old=await call('get_lean_task',{'research_id':'NS_INTERACTION_DEV_V01','task_id':'lean_84c6c7bd5e79457e86e42b19c6c34c12'})
        check('old proof remains historical not current',old['current'] is False and old['historical'] is True and old['state']=='historical-verified-lemma')
        wid='ws_bedaf9ceea7c405785b0fd680506ab3b'
        oldws=await call('get_lean_workspace',{'research_id':'NS_INTERACTION_DEV_V01','workspace_id':wid})
        check('old T workspace read-only',oldws['read_only'] is True and oldws['context_current'] is False and oldws['latest_revision']=='73c630b783abbacbe82dd23bfe4d2c916d45bbbaae03f45f1398b630278f80d3')
        prefix='recovery-20261207-'
        await call('save_lean_revision',{'research_id':'NS_INTERACTION_DEV_V01','workspace_id':wid,'expected_head':ns['head'],'request_id':prefix+'deny-old-save','expected_parent':oldws['latest_revision'],'format':'proof_body','source':'trivial'},'historical workspace is read-only')
        await call('run_lean_revision',{'research_id':'NS_INTERACTION_DEV_V01','workspace_id':wid,'expected_head':ns['head'],'request_id':prefix+'deny-old-run','revision_hash':oldws['latest_revision'],'mode':'explore'},'historical workspace is read-only')
        await call('retry_lean_task',{'research_id':'NS_INTERACTION_DEV_V01','task_id':'lean_f5955551895840149c958b6348a1e719','expected_head':ns['head'],'request_id':prefix+'deny-old-retry'},'historical task cannot be retried')
        await call('submit_lean_task',{'research_id':'BRK_DEMO','expected_head':demo['head'],'request_id':prefix+'deny-direct','candidate':{'template':'radial-log-integral-v1','parameters':{}}},'direct submission is disabled')
        goal={'kind':'lean_goal','term':'∀ n : Nat, (n, (true, false)) = (n, (true, false))','imports':['Lean']}
        await call('create_lean_workspace',{'research_id':'BRK_DEMO','expected_head':demo['head'],'request_id':'old-request-replay-test','target':goal},'new writes require request_id prefix')
        await call('create_lean_workspace',{'research_id':'BRK_DEMO','expected_head':'0'*64,'request_id':prefix+'deny-stale-head','target':goal},'stale contract head')
        state_before=await call('get_research_state',{'research_id':'NS_INTERACTION_DEV_V01'})
        check('negative controls preserved NS state',state_before['head']==ns['head'] and state_before['candidate_count']==ns['candidate_count'])
        created=await call('create_lean_workspace',{'research_id':'BRK_DEMO','expected_head':demo['head'],'request_id':prefix+'smoke-create-01','target':goal})
        REPORT.update(workspace_id=created['workspace_id'],preparation_task_id=created['preparation_task_id']);save()
        async def poll(task_id,label):
            deadline=time.monotonic()+350
            while time.monotonic()<deadline:
                row=await call('get_lean_task',{'research_id':'BRK_DEMO','task_id':task_id})
                if row['state'] not in ('queued','running'):
                    (OUT/(label+'-receipt.json')).write_text(json.dumps(row,indent=2)+'\n')
                    return row
                await asyncio.sleep(2)
            raise RuntimeError(label+' did not finish within bounded wait')
        prepared=await poll(created['preparation_task_id'],'prepare')
        check('fresh target kernel-prepared',prepared['state']=='goal-prepared')
        revised=await call('save_lean_revision',{'research_id':'BRK_DEMO','workspace_id':created['workspace_id'],'expected_head':demo['head'],'request_id':prefix+'smoke-save-01','expected_parent':None,'format':'proof_body','source':'intro n\nrfl\n'})
        REPORT['revision_hash']=revised['revision_hash'];save()
        explored=await call('run_lean_revision',{'research_id':'BRK_DEMO','workspace_id':created['workspace_id'],'expected_head':demo['head'],'request_id':prefix+'smoke-explore-01','revision_hash':revised['revision_hash'],'mode':'explore'})
        REPORT['explore_task_id']=explored['task_id'];save()
        explore=await poll(explored['task_id'],'explore')
        check('explore compile not mathematical acceptance',explore['state']=='exploration-compiled' and explore.get('current') is not True)
        formal_job=await call('run_lean_revision',{'research_id':'BRK_DEMO','workspace_id':created['workspace_id'],'expected_head':demo['head'],'request_id':prefix+'smoke-formal-01','revision_hash':revised['revision_hash'],'mode':'formal'})
        REPORT['formal_task_id']=formal_job['task_id'];save()
        formal=await poll(formal_job['task_id'],'formal')
        check('fresh formal independently accepted in new branch',formal['state']=='verified-lemma' and formal['current'] is True and formal['recovery']['history_complete'] is False and formal.get('debt_settlement') is False)
        budget=await call('get_lean_execution_budget',{'research_id':'BRK_DEMO','task_id':formal_job['task_id']})
        check('lifetime history cost remains unknown',budget['recovery_accounting']['total_lifecycle_actual_cpu'] is None and budget['recovery_accounting']['history_complete'] is False)
        old_budget=await call('get_lean_execution_budget',{'research_id':'NS_INTERACTION_DEV_V01','task_id':'lean_f5955551895840149c958b6348a1e719'})
        check('known external T cost retained separately',old_budget['recovery_accounting']['known_external_charged_cpu']=='31.340226' and old_budget['recovery_accounting']['external_cost_inserted_into_ledger'] is False)
        final_ns=await call('get_research_state',{'research_id':'NS_INTERACTION_DEV_V01'})
        check('NS consumers and root state unchanged after demo',final_ns['head']==ns['head'] and final_ns['candidate_count']==19 and final_ns['debts']==ns['debts'])
        REPORT.update(passed=True,total_MCP_calls=counter,new_Formal_scope='fresh independent BRK_DEMO reflexivity only; no NS claim',history_complete=False);save()
        print(json.dumps({k:v for k,v in REPORT.items() if k!='checks'}),flush=True)

try:asyncio.run(main())
finally:save()
