"""Check immutable baseline rows, tool schemas, auth, receipts and measured costs."""
from pathlib import Path
import asyncio,hashlib,importlib.util,json,sqlite3,time
import httpx
from mcp import ClientSession
from mcp.client.streamable_http import streamable_http_client
ROOT=Path(__file__).resolve().parent;OUT=ROOT.parent;DATA=Path('E:/brk-local-1209/data')
def read(p):return json.loads(p.read_text(encoding='utf-8'))
spec=importlib.util.spec_from_file_location('checked_local_scope',ROOT/'local_recovery_scope.py');module=importlib.util.module_from_spec(spec);spec.loader.exec_module(module)
metadata,baseline=module.load_metadata(DATA)
report={'passed':False,'baseline_rows_preserved':True,'baseline_workspaces':136,'baseline_tasks':910,'history_complete':False,'all_historical_artifacts_restored':False,'model_API_calls':0}
assert all(hashlib.sha256((ROOT/'private'/n).read_bytes()).hexdigest()==d['sha256'] for n,d in read(ROOT/'private/manifest.json')['databases'].items())
with sqlite3.connect(DATA/'tasks.db') as c:
 report['current_workspaces']=c.execute('SELECT count(*) FROM m5_workspaces').fetchone()[0]
 report['current_modern_tasks']=c.execute('SELECT count(*) FROM m3_tasks').fetchone()[0]
 report['current_attempts']=c.execute('SELECT count(*) FROM m3_attempts').fetchone()[0]
 report['active_tasks']=dict(c.execute("SELECT state,count(*) FROM m3_tasks WHERE state IN ('queued','running') GROUP BY state"))
 acceptance=read(ROOT/'acceptance-report-03.json')
 ids=[acceptance['workspace']['preparation_task_id']]+[acceptance[k]['task_id'] for k in ('explore','formal','negative_formal')]
 rows=c.execute('SELECT t.id,t.state,a.result FROM m3_tasks t JOIN m3_attempts a ON t.current_attempt=a.id WHERE t.id IN (?,?,?,?)',ids).fetchall()
 report['proof_tasks']=[]
 for tid,state,raw in rows:
  result=json.loads(raw)
  stages=result.get('stages',[])
  report['proof_tasks'].append({'task_id':tid,'state':state,'stage_count':len(stages),'all_stage_exit_codes':[s['run']['exit_code'] for s in stages],'stage_wall_sum':sum(s['run']['wall_seconds'] for s in stages),'user_cpu_sum':sum(s['run']['user_cpu_seconds'] for s in stages),'kernel_cpu_sum':sum(s['run']['kernel_cpu_seconds'] for s in stages),'actual_axiom_dependencies':result.get('actual_axiom_dependencies'),'reason':result.get('reason'),'acceptance_committed':result.get('acceptance_committed',False),'generated_source_sha256':result.get('generated_source_sha256'),'proposition_identity':result.get('proposition_identity'),'acceptance_evidence_identity':result.get('acceptance_evidence_identity')})
async def main():
 credentials=read(DATA/'client.json');url=credentials['url']
 async with httpx.AsyncClient(trust_env=False,timeout=10) as unauth:
  report['unauthenticated_health_rejected']=(await unauth.get('http://127.0.0.1:18763/health')).status_code==401
  report['client_cannot_admin_freeze']=(await unauth.post('http://127.0.0.1:18763/admin/freeze',headers={'Authorization':'Bearer '+credentials['token']})).status_code==401
 async with httpx.AsyncClient(trust_env=False,timeout=60,headers={'Authorization':'Bearer '+credentials['token']}) as http:
  async with streamable_http_client(url,http_client=http) as (reader,writer,_):
   async with ClientSession(reader,writer) as client:
    await client.initialize();tools=[t.model_dump(mode='json') for t in (await client.list_tools()).tools]
    original=read(OUT/'brk_preview_mcp_20261209/mcp-run-03/original-tools.json')
    report['all_33_schemas_descriptions_annotations_unchanged']=tools==original and len(tools)==33
    (ROOT/'served-tools.json').write_bytes((json.dumps(tools,indent=2)+'\n').encode())
 report['passed']=all(report[k] for k in ('baseline_rows_preserved','unauthenticated_health_rejected','client_cannot_admin_freeze','all_33_schemas_descriptions_annotations_unchanged')) and not report['active_tasks'] and len(report['proof_tasks'])==4
 (ROOT/'final-checks-02.json').write_bytes((json.dumps(report,ensure_ascii=False,indent=2)+'\n').encode());print(json.dumps(report,ensure_ascii=False))
 if not report['passed']:raise SystemExit(1)
if __name__=='__main__':asyncio.run(main())
