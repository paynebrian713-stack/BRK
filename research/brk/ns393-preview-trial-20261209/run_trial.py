"""Run the unchanged preview CLI and same-evidence exact-target baseline."""
from pathlib import Path
from fractions import Fraction as F
from itertools import product
import argparse,hashlib,json,subprocess,sys,time
ROOT=Path(__file__).resolve().parent;BUNDLE=ROOT/'bundle'
def read(p):return json.loads(p.read_text(encoding='utf-8'))
def sha(p):return hashlib.sha256(p.read_bytes()).hexdigest()
def write(p,value):p.write_bytes((json.dumps(value,ensure_ascii=False,indent=2)+'\n').encode())
def run(output):
 if output.exists() or output.resolve().is_relative_to(BUNDLE.resolve()):raise RuntimeError('A new output directory outside the input bundle is required')
 output.mkdir(parents=True);start=time.perf_counter();cpu=time.process_time()
 before={p.relative_to(BUNDLE).as_posix():sha(p) for p in BUNDLE.rglob('*') if p.is_file()}
 frozen=read(ROOT/'FROZEN_INPUTS.json')
 assert all(sha(ROOT/p)==h for p,h in frozen['files'].items())
 for item in read(BUNDLE/'source-manifest.json')['files']:
  p=BUNDLE/'sources'/item['file'];assert p.stat().st_size==item['bytes'] and sha(p)==item['sha256']
 results=[];cli_wall=0
 for path in sorted((BUNDLE/'cases').glob('*.json')):
  case=read(path);a=case['after'];b=case['before']
  # This baseline reads the same saved JSON objects directly. It does not import preview.py.
  old_target=read(BUNDLE/'sources'/b['target']['file']);target=read(BUNDLE/'sources'/a['target']['file']);evidence_target=read(BUNDLE/'sources'/a['evidence_target']['file'])
  baseline={'target_changed':old_target!=target,'declared_evidence_target_matches_proposed_target':evidence_target==target,'authority':'direct JSON object equality only; human source interpretation remains BASELINE.md'}
  t=time.perf_counter();r=subprocess.run([sys.executable,str(BUNDLE/'preview.py'),'--root',str(BUNDLE),'--case','cases/'+path.name],capture_output=True,timeout=20)
  elapsed=time.perf_counter()-t;cli_wall+=elapsed;assert cli_wall<=60,'bounded CLI wall budget exceeded'
  (output/(path.stem+'.stdout.json')).write_bytes(r.stdout);(output/(path.stem+'.stderr.log')).write_bytes(r.stderr)
  assert r.returncode==0,r.stderr.decode(errors='replace');actual=json.loads(r.stdout)
  impact=actual['mathematical_impact']
  assert all(impact[k]==v for k,v in baseline.items() if k!='authority')
  assert not actual['formal_acceptance_granted'] and not actual['debt_settlement'] and not actual['guarantee_replacement']
  assert all(not x['permission_granted'] and not x['mathematical_acceptance'] for x in actual['actions'])
  assert actual['historical_evidence']['after']['current_now'] is None
  assert case['before']['use']['consumer']==case['after']['use']['consumer']
  routes={x['action']:x['suggested_route'] for x in actual['actions']}
  assert routes['explore']=='PROBE' and routes['claim_current_acceptance']=='BLOCK'
  assert routes['reuse_archival_record']==('EXECUTE' if path.name.startswith('01-') else 'PROBE')
  if path.name.startswith('01-'):assert impact['declared_evidence_target_matches_proposed_target']
  else:assert not impact['declared_evidence_target_matches_proposed_target']
  if path.name.startswith('03-'):assert 'history' in impact['changed_use_facets']
  results.append({'case':case['id'],'CLI_exit_code':r.returncode,'CLI_wall_seconds':elapsed,'baseline':baseline,'preview_classification':impact['classification'],'routes':routes,'additional_independent_tool_discovery_established':False,'manual_interpretation_required':True})
 def vec(*v):return tuple(F(x) for x in v)
 def add(*vectors):return tuple(sum(v[i] for v in vectors) for i in range(2))
 def inner(u,v):return sum(x*y for x,y in zip(u,v))
 def norm2(v):return inner(v,v)
 def net(x,y):return norm2(y)-norm2(add(x,y))
 def rhs(x,o,a,b,q):return norm2(o)+norm2(add(a,b))+2*inner(o,b)+2*inner(add(o,a,b),q)+norm2(q)-norm2(add(x,o,a,b,q))
 x=vec(1,0);o=vec(-1,0);c=vec(0,1);a=vec(0,1);zero=vec(0,0)
 old=add(o,c,a);new=add(o,a)
 witness1={'net_before':str(net(x,old)),'net_after':str(net(x,new)),'isolated_cross_before':str(inner(add(o,c),a)),'isolated_cross_after':str(inner(o,a)),'positive_only_replacement_wrong_value':str(norm2(new)-norm2(add(x,old))),'scope':'exact finite inner-product example; not an actual NS trajectory'}
 assert net(x,old)==net(x,new)==1 and inner(add(o,c),a)==1 and inner(o,a)==0 and norm2(new)-norm2(add(x,old))==-2
 b=vec(-1,0);lhs=net(x,add(o,a,b,c));right=rhs(x,o,a,b,zero);deleted=right-2*inner(o,b)
 witness2={'orthogonality_xc':str(inner(x,c)),'orthogonality_oa':str(inner(o,a)),'original_lhs':str(lhs),'certified_rhs':str(right),'deleted_cross_rhs':str(deleted),'scope':'counterexample to the unsupported general strengthening only; not a PDE counterexample'}
 assert inner(x,c)==inner(o,a)==0 and lhs==right==3 and deleted==1
 grid_count=0;deleted_failures=0
 for xx,oo,aa,bb,cc,qq1,qq2 in product((-1,0,1),repeat=7):
  x,o,a,b,c,q=vec(xx,0),vec(oo,0),vec(0,aa),vec(bb,0),vec(0,cc),vec(qq1,qq2)
  assert inner(x,c)==inner(o,a)==0
  left=net(x,add(o,a,b,q,c));right=rhs(x,o,a,b,q);assert left==right
  deleted_failures+=left!=right-2*inner(o,b);grid_count+=1
 write(output/'finite-witnesses.json',{'paired_projection':witness1,'deleted_cross':witness2,'finite_grid_checks':grid_count,'deleted_cross_failures':deleted_failures,'is_general_proof':False,'is_NS_counterexample':False})
 after={p.relative_to(BUNDLE).as_posix():sha(p) for p in BUNDLE.rglob('*') if p.is_file()}
 assert before==after
 report={'passed':True,'cases':results,'finite_grid_checks':grid_count,'unchanged_input_files':len(before),'inputs_byte_identical':True,'preview_algorithm_changed':False,'production_registry_changed':False,'MCP_submission_or_Lean_runs':0,'model_API_calls':0,'CLI_wall_seconds':cli_wall,'coordinator_user_and_system_CPU_seconds':time.process_time()-cpu,'child_CPU_seconds':None,'total_wall_seconds':time.perf_counter()-start,'human_annotation_time':None,'retest_savings_established':False,'additional_math_error_detection_established':False,'same_evidence_target_comparison_agrees':True,'comparison_scope':'known source transition and manual annotations; not blind or independent human evaluation'}
 write(output/'summary.json',report);print(json.dumps({k:v for k,v in report.items() if k!='cases'}))
if __name__=='__main__':
 p=argparse.ArgumentParser();p.add_argument('--output',type=Path,required=True);args=p.parse_args();run(args.output)
