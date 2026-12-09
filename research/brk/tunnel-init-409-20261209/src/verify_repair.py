from pathlib import Path
import ast,hashlib,json,sqlite3
ROOT=Path(__file__).resolve().parent;OUT=ROOT.parent;DATA=Path('E:/brk-local-1209/data');DEPLOY=OUT/'brk_local_recovery_20261209'
def read(p):return json.loads(p.read_text(encoding='utf-8'))
rows=read(ROOT/'remote-readback.json');checks=[]
def check(name,value):
 checks.append({'check':name,'passed':bool(value)})
 if not value:raise AssertionError(name)
def data(r):
 return r.get('structuredContent') or json.loads(next(c['text'] for c in r['content'] if c['type']=='text'))
normal=[x for x in rows if not x.get('expected_rejection')];negative=[x for x in rows if x.get('expected_rejection')]
check('three real cloud waves, six parallel reads each, zero errors',len(normal)==18 and len({x['wave'] for x in normal})==3 and all(not x.get('error') and not x['result'].get('isError') for x in normal))
check('two invalid read requests still rejected',len(negative)==2 and all(x['result'].get('isError') for x in negative))
for wave in (1,2,3):
 calls=[x for x in normal if x['wave']==wave]
 state=next(data(x['result']) for x in calls if x['tool']=='get_research_state')
 contract=next(data(x['result']) for x in calls if x['tool']=='get_record' and x['args']['record_type']=='contract')
 frontier=next(data(x['result']) for x in calls if x['tool']=='get_frontier')
 formal=next(data(x['result']) for x in calls if x['tool']=='get_lean_task')
 cap=next(data(x['result']) for x in calls if x['tool']=='get_workspace_capabilities')
 preview=next(data(x['result']) for x in calls if x['tool']=='get_record' and x['args']['record_type']=='change_preview')
 check('head and unresolved NS obligations preserved, wave '+str(wave),state['head']==contract['head']==frontier['head']=='945c0429521d99cc33b9e1b22ea51b3ea9e52d7ba4ad25ea9816d952790feda9' and state['candidate_count']==19 and len(frontier['debts'])==5)
 check('existing exact formal certificate remains current, wave '+str(wave),formal['current'] and formal['state']=='verified-lemma' and formal['result']['actual_axiom_dependencies']==[])
 check('Windows policy and preview boundaries preserved, wave '+str(wave),cap['verifier_fingerprint']=='79db2a2c18e419176db2f4b09806b35162f8f4192ebd0e205b6e91709d66d6f5' and preview['current_now'] is None and not preview['formal_acceptance_granted'] and not preview['permission_granted'])
old=read(OUT/'brk_plugin_refresh_test_20261209/after.json')
check('all three DBs and recovery scope byte-identical to pre-repair',all(hashlib.sha256((DATA/n).read_bytes()).hexdigest()==h for n,h in old['databases_and_scope_sha256'].items()))
with sqlite3.connect((DATA/'tasks.db').as_uri()+'?mode=ro&immutable=1',uri=True) as c:
 counts={t:c.execute('SELECT count(*) FROM '+t).fetchone()[0] for t in old['counts']}
 check('task/attempt/stage/workspace/revision counts unchanged',counts==old['counts'])
generation=(DEPLOY/'prepare_entries.py').read_text(encoding='utf-8');tree=ast.parse(generation)
node=next(n for n in tree.body if isinstance(n,ast.Assign) and isinstance(n.value,ast.Call) and isinstance(n.value.func,ast.Attribute) and n.value.func.attr=='replace' and n.value.args and isinstance(n.value.args[0],ast.Constant) and n.value.args[0].value=="    PROFILE.write_text(profile,encoding='utf-8')")
namespace={'launcher':(ROOT/'before-launch_tunnel.py').read_text(encoding='utf-8')}
exec(compile(ast.Module(body=[node],type_ignores=[]),'<reviewed generator transform>','exec'),namespace)
check('rebuild generator reproduces the exact deployed repair',namespace['launcher'].encode()==(DEPLOY/'launch_tunnel.py').read_bytes())
deployment=read(ROOT/'deployment-result.json');check('only tunnel changed, broker and proof policy retained',deployment['ready'] and deployment['broker_not_restarted'] and deployment['database_and_credentials_unchanged'] and deployment['proof_fingerprint_before']==deployment['proof_fingerprint_after'])
report={'passed':True,'real_client_fixture':read(ROOT/'real-client-fixture-summary.json'),'cloud_parallel_calls':18,'cloud_expected_rejections':2,'cloud_unexpected_errors':0,'remote_write_calls':0,'new_Lean_runs':0,'broker_pid':deployment['broker_pid_after'],'proof_policy_unchanged':True,'databases_and_scope_unchanged':True,'fixed_client_version':'0.0.21+714f2d67844b660af25754f1d19b0360b346b13b','shim_enabled':True,'checks':checks}
(ROOT/'verification-result.json').write_bytes((json.dumps(report,indent=2)+'\n').encode());print(json.dumps({k:v for k,v in report.items() if k not in ('checks','real_client_fixture')}))
