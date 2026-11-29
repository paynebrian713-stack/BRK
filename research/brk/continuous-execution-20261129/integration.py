"""Actual local MCP transport to the deployed broker. Not described as a cloud submission."""
from pathlib import Path
import asyncio,json,sys,time,httpx
HERE=Path(__file__).resolve().parent
sys.path.insert(0,str(HERE.parent/'brk_rollout_m5_20261128'))
from common import *
from mcp import ClientSession
from mcp.client.streamable_http import streamable_http_client

async def call(c,name,args):
    r=await c.call_tool(name,args)
    if r.isError:raise RuntimeError(name+': '+str(r.content)[:1000])
    return r.structuredContent or json.loads(r.content[0].text)
async def wait(c,tid):
    end=time.monotonic()+275
    while time.monotonic()<end:
        r=await call(c,'get_lean_task',dict(research_id='BRK_DEMO',task_id=tid))
        if r['state'] not in ('queued','running'):return r
        await asyncio.sleep(1)
    raise TimeoutError(tid)
def summary(row):
    result=row.get('result') or {}
    return dict(task_id=row['task_id'],state=row['state'],current=row['current'],validity=row['validity'],
        result={k:result.get(k) for k in ('verifier_fingerprint','acceptance_policy_id','acceptance_committed',
        'execution_policy_fingerprint','execution_mode','cumulative_limits_enforced','actual_axiom_dependencies',
        'verification_wall_seconds','measured_user_cpu_seconds','generated_source_sha256','acceptance_evidence_identity',
        'reason','diagnostics','stages')},debt_settlement=row['debt_settlement'])

async def main():
    d=config();before=digest((CORE/'data/brk.sqlite3').read_bytes())
    async with httpx.AsyncClient(headers={'Authorization':'Bearer '+d['token']},timeout=60,trust_env=False) as http:
      async with streamable_http_client(d['url'],http_client=http) as (r,w,_):
       async with ClientSession(r,w) as c:
        await c.initialize();tools=(await c.list_tools()).tools;assert len(tools)==33
        cap=await call(c,'get_lean_capabilities',dict(research_id='NS_INTERACTION_DEV_V01'))
        assert cap['execution_policy']['mode']=='continuous-research' and cap['verifier_fingerprint']==expected_fingerprint()
        assert all(cap['execution_limits'][k] is None for k in ('task_attempts','task_wall','task_cpu','batch_attempts','batch_wall','batch_cpu'))
        budget=await call(c,'get_lean_execution_budget',dict(research_id='NS_INTERACTION_DEV_V01',task_id='lean_f338474ee9d24c09a6760b466912b4d2'))
        assert budget['policy']['batch_attempts'] is None
        proofs=[]
        for tid in ('lean_f338474ee9d24c09a6760b466912b4d2','lean_eba257dcd3aa46bfbc4632de85f56310','lean_c58dd4411f1f4c7fb3467a45d6803dd2'):
            row=await call(c,'get_lean_task',dict(research_id='NS_INTERACTION_DEV_V01',task_id=tid));proofs.append(summary(row))
        assert all(p['current'] for p in proofs[:2]) and proofs[2]['state']=='historical-verified-lemma' and not proofs[2]['current']
        save(HERE/'local-readback.json',dict(transport='actual local MCP client to deployed loopback broker; not cloud',capabilities=cap,ns_budget=budget,existing_ns_receipts=proofs))
        print('deployed MCP readback passed; two current NS proofs preserved, old historical proof not upgraded',flush=True)
        state=await call(c,'get_research_state',dict(research_id='BRK_DEMO'));head=state['head']
        ws=await call(c,'create_lean_workspace',dict(research_id='BRK_DEMO',expected_head=head,request_id='CONTINUOUS-20261129-create-01',target=dict(kind='lean_goal',term='∀ n : Nat, n + 0 = n',imports=['Lean'])))
        prepared=await wait(c,ws['preparation_task_id'])
        if prepared['state']=='unverified' and (HERE/'integration-first-failure.json').exists():
            await call(c,'retry_lean_task',dict(research_id='BRK_DEMO',task_id=ws['preparation_task_id'],expected_head=head,request_id='CONTINUOUS-20261129-prepare-retry-02'))
            prepared=await wait(c,ws['preparation_task_id'])
        assert prepared['state']=='goal-prepared',summary(prepared)
        print('real goal preparation passed',flush=True)
        revision=await call(c,'save_lean_revision',dict(research_id='BRK_DEMO',workspace_id=ws['workspace_id'],expected_head=head,request_id='CONTINUOUS-20261129-source-01',expected_parent=None,source='intro n\nrfl'))
        task=await call(c,'run_lean_revision',dict(research_id='BRK_DEMO',workspace_id=ws['workspace_id'],expected_head=head,request_id='CONTINUOUS-20261129-formal-01',revision_hash=revision['revision_hash'],mode='formal'))
        verified=await wait(c,task['task_id']);assert verified['state']=='verified-lemma' and verified['current']
        assert verified['result']['execution_mode']=='continuous-research' and not verified['result']['cumulative_limits_enforced']
        print('real independent formal proof passed: '+task['task_id'],flush=True)
        bad=await call(c,'save_lean_revision',dict(research_id='BRK_DEMO',workspace_id=ws['workspace_id'],expected_head=head,request_id='CONTINUOUS-20261129-bad-source-01',expected_parent=revision['revision_hash'],source='sorry'))
        badtask=await call(c,'run_lean_revision',dict(research_id='BRK_DEMO',workspace_id=ws['workspace_id'],expected_head=head,request_id='CONTINUOUS-20261129-bad-formal-01',revision_hash=bad['revision_hash'],mode='formal'))
        rejected=await wait(c,badtask['task_id']);assert rejected['state']!='verified-lemma' and not rejected['current']
        assert not rejected['result']['acceptance_committed']
        assert digest((CORE/'data/brk.sqlite3').read_bytes())==before
        result=dict(transport='actual local MCP submissions to deployed persistent broker; not cloud submissions',tool_count=len(tools),workspace=ws,
            preparation=summary(prepared),positive_revision=revision,positive=summary(verified),negative_revision=bad,negative=summary(rejected),
            core_sha256=before,core_unchanged=True,ns_contract_unchanged=True,mathematical_debt_settlement=False)
        save(HERE/'integration-result.json',result)
        print('real sorry rejection passed: '+badtask['task_id'],flush=True)
if __name__=='__main__':asyncio.run(main())
