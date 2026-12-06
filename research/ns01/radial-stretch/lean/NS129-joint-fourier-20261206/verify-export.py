"""Offline byte/statement/evidence audit. No Lean execution or live-current query."""
import argparse,base64,hashlib,json,re,os
from pathlib import Path
ap=argparse.ArgumentParser();ap.add_argument('--output',default='verification.json');a=ap.parse_args()
root=Path(__file__).resolve().parent
if os.name=='nt' and not str(root).startswith('\\\\?\\'):root=Path('\\\\?\\'+str(root))
checks=[]
def read(p):return json.loads((root/p).read_bytes())
def txt(p):return (root/p).read_bytes().decode()
def sha(b):return hashlib.sha256(b).hexdigest()
def ck(n,b):
 if not b:raise AssertionError(n)
 checks.append(n)
m=read('manifest.json')['files'];ck('unique manifest paths',len(m)==len({x['path'] for x in m}))
for x in m:
 b=(root/x['path']).read_bytes();ck('immutable bytes '+x['path'],len(b)==x['bytes'] and sha(b)==x['sha256'])
ix=read('formal-index.json');ck('two exact finite modules',[x['key'] for x in ix['modules']]==['J','O'])
for mod in ix['modules']:
 k=mod['key'];t=read(k+'/formal-readback.json');goal=read(k+'/target.json');body=txt(k+'/proof-body.txt');fr=txt(k+'/FrozenBase.lean');candidate=(root/k/'Candidate.lean').read_bytes()
 ck(k+' actual accepted snapshot',t['state']=='verified-lemma' and t['current'] and t['result']['acceptance_committed'])
 ck(k+' immutable source target binding',t['id']==mod['task_id'] and t['candidate']['revision_hash']==mod['revision_hash'] and t['candidate']['workspace_id']==mod['workspace_id'] and t['result']['target_bundle_digest']==mod['target_digest'])
 ck(k+' actual standard axioms',set(t['result']['actual_axiom_dependencies'])=={'Classical.choice','Quot.sound','propext'})
 ck(k+' actual five successful stages',len(t['result']['stages'])==5 and all(x['run']['exit_code']==0 for x in t['result']['stages']))
 ck(k+' exact proposed source bytes',len(body.encode())==mod['source_bytes'] and sha(body.encode())==mod['source_sha256'])
 ck(k+' source goal import caps',len(body.encode())<=65536 and len(goal['term'].encode())==mod['goal_bytes']<=32768 and len(goal['imports'])<=8)
 raw=re.search(r'let raw : String := ("(?:[^"\\]|\\.)*")',fr)
 ck(k+' actual frozen target text',raw is not None and json.loads(raw.group(1))==goal['term'])
 for name in goal['imports']:ck(k+' frozen import '+name,'import '+name in fr)
 c=candidate.decode();start=c.index(':= by\n')+len(':= by\n');end=c.index('\nend BRKWorkspace',start)
 ck(k+' actual complete candidate body',c[start:end].rstrip('\n')=='\n'.join('  '+x for x in body.splitlines()))
 ck(k+' generated source hash',sha(candidate)==t['result']['generated_source_sha256'])
 ck(k+' no admissions host commands or overrides',re.search(r'\b(sorry|admit|axiom|unsafe)\b',body) is None and 'IO.' not in body and 'set_option' not in body)
 ck(k+' snapshot evidence integrity',all(t['validity'][x] for x in ['package_and_target_current','context_current','evidence_integrity']))
 ck(k+' finite scope no settlement',t['debt_settlement'] is False and t['result']['debt_settlement'] is False and t['result']['consumer_binding_status']=='not-established')
 for x in read(k+'/artifact-hash-checks.json'):
  if x['bundle_path']:
   b=(root/k/x['bundle_path']).read_bytes();ck(k+' actual artifact '+x['file'],len(b)==x['bytes'] and sha(b)==x['sha256'])
 for stage in t['result']['stages']:
  ck(k+' actual stage log '+stage['stage'],sha((root/k/'logs/formal'/(stage['stage']+'.log')).read_bytes())==stage['log_sha256'])
j=read('J/target.json')['term'];o=read('O/target.json')['term']
ck('same complete J conclusion',txt('J-conclusion-term.txt')==j)
ck('same complete O target',txt('O-stem.txt')==o)
ck('closed O actually replays whole J',txt('O/proof-body.txt')=='have fullJ : ('+j+') := by\n'+'\n'.join(' '+x for x in txt('J/proof-body.txt').splitlines())+'\n'+txt('O-suffix.txt'))
ck('joint Schwartz is actual sole outer input',j.startswith('∀ U : SchwartzMap (ℝ×ℝ) ℂ,') and o.startswith('∀ U : SchwartzMap (ℝ×ℝ) ℂ,'))
ck('true radial Schwartz is output','∃ (rows q : ℝ → SchwartzMap ℝ ℂ),' in j)
ck('true source rows are output','∃ (rows q H : ℝ → SchwartzMap ℝ ℂ),' in o)
ck('actual Fourier same-U tie','SchwartzMap.fourierTransformCLM ℂ (rows r)' in j and 'rows r z=U (r,z)' in j)
ck('actual first and second derivatives','deriv (q xi) r=∫' in j and 'deriv (deriv (q xi)) r=∫' in j)
ck('axis is explicit conditional output','((∀ z : ℝ,R1 (0,z)=0) → ∀ xi : ℝ,deriv (q xi) 0=0)' in j and '((∀ z : ℝ,R1 (0,z)=0) →' in o)
ck('operator only positive radius','(∀ r : ℝ,0<r → ∀ xi : ℝ,' in o)
ck('physical source actual radial and axial derivatives','H r z=R2 (r,z)+(3/(r:ℂ))*R1 (r,z)+deriv (deriv (rows r)) z' in o)
ck('correct native frequency sign','-(((2*Real.pi*xi)^2:ℝ):ℂ)*q xi r' in o)
ck('output budget not assumed',all(x not in j+o for x in ['MemLp','≤','Gaussian','gaussian']))
for k in ['J_actual_joint_Schwartz_closed_formal','J_actual_radial_Schwartz_output_formal','J_actual_first_second_derivative_commutation_formal','J_explicit_axis_transfer_formal','O_complete_J_replay_closed_formal','O_same_U_source_rows_and_positive_radius_operator_formal','arbitrary_complex_U','actual_U_axis_condition_still_explicit','prior_B_conditional_scope_preserved']:
 ck('paid finite scope '+k,ix[k] is True)
for k in ['Gaussian_or_separable_premises','original_U_joint_Schwartz_paid','classical_source_axis_extension_formal','H_joint_measurability_formal','H_physical_MemLp_formal','unconditional_whole_prior_chain_replay','full_original_P02_formal','W_full_class_budget_paid','all_class_upper_bound_paid','full_original_minimax_two_sided_formal','whole_original_X_equivalence_formal','whole_paper_formal','NS_formal','absolute_C_with_PiQ_lower_bound','uniform_fixed_epsilon_energy']:
 ck('open or excluded scope '+k,ix[k] is False)
ck('no new payment',ix['new_payment']==0)
bnd=read('research-boundary-readback.json');state=bnd['state']
ck('same research heads',bnd['contract']['head']==bnd['frontier']['head']==state['head'])
ck('production debts open',len(state['debts'])==5 and state['consumers']==[] and state['payments']==[] and state['verified_results']==[])
pred=read('predecessor-current-evidence.json');ck('two predecessor snapshots',len(pred)==2)
for t in pred:
 k='F' if t['id']=='lean_6d78d4df9da84fd39963960331539fba' else 'B';p=read('predecessor-'+k+'-formal-index.json')
 ck('predecessor '+k+' exact current binding',t['state']=='verified-lemma' and t['current'] and t['head']==state['head'] and t['candidate']['revision_hash']==p['revision_hash'] and t['result']['target_bundle_digest']==p['target_digest'])
h=read('execution-history.json');ats=h['all_attempts'];records=h['source_log_records']
ck('ten unique actual attempts',len(ats)==len({x['id'] for x in ats})==10)
ck('six explore two formal two preparations',h['counts']=={'explore':6,'formal':2,'diagnostic':0,'preparation':2})
ck('four failed compilations retained',len([x for x in records if x['state']=='unverified'])==4)
cpu=sum(x['record']['run']['user_cpu_seconds'] for at in ats for x in at['stages'] if x.get('record') and x['record'].get('run',{}).get('measurement_complete'))
ck('actual completed CPU sum',abs(cpu-h['completed_stage_user_cpu_seconds'])<1e-8)
ck('actual charged CPU sum',abs(sum(x['charged_cpu'] for x in ats)-h['charged_cpu_seconds'])<1e-8)
ck('unknown costs not zero',h['model_tokens'] is None and h['parent_cpu_seconds'] is None)
ck('limits and no host Lean',h['limits_unchanged'] and h['host_lean_execution'] is False)
for x in records:
 ck('immutable history source '+x['revision'],sha((root/x['source_path']).read_bytes())==x['source_sha256'])
 ck('immutable actual history log '+x['task_id'],sha((root/x['log_path']).read_bytes())==x['log_sha256'])
audit=read('independent-audit.json');v1=read('independent-audit-v1.json')
ck('independent audit exact finite scope',audit['passed'] and audit['reads_Lean_or_receipts'] is False and len(audit['exact_equalities'])==56 and len(audit['negative_controls'])==12 and len(audit['profiles'])==5 and len(audit['geometric_diagnostics'])==48)
ck('actual moving-centre control cross-checked',any(x['label']=='moving-centre actual Fourier derivative squared norm' for x in audit['exact_equalities']))
ck('prior audit source and results preserved',len(v1['exact_equalities'])==54 and len(v1['negative_controls'])==12 and (root/'independent-audit-v1.py').exists())
lit=read('literature-source-index.json');ck('no originality or external review upgrade',lit['exhaustive_novelty_search'] is False and lit['external_peer_review'] is False)
out={'passed':True,'check_count':len(checks),'checks':checks,'offline_only':True,'live_current_refreshed':False,'new_Lean_runs':0}
Path(a.output).write_text(json.dumps(out,ensure_ascii=False,indent=2)+'\n',encoding='utf-8')
print(json.dumps({k:v for k,v in out.items() if k!='checks'}))
