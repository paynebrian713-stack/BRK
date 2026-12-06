"""Offline byte/interface audit only. Does not execute Lean or refresh live current."""
from pathlib import Path
import json,hashlib,re,argparse,os
ROOT=Path(__file__).resolve().parent
if os.name=='nt' and not str(ROOT).startswith('\\\\?\\'):ROOT=Path('\\\\?\\'+str(ROOT))
def read(p):return json.loads((ROOT/p).read_bytes().decode())
def txt(p):return (ROOT/p).read_bytes().decode()
def sha(b):return hashlib.sha256(b).hexdigest()
checks=[]
def ck(n,b):
 if not b:raise AssertionError(n)
 checks.append(n)
def verify():
 manifest=read('manifest.json')['files']
 ck('unique manifest paths',len({x['path'] for x in manifest})==len(manifest))
 for row in manifest:
  b=(ROOT/row['path']).read_bytes();ck('immutable bytes '+row['path'],len(b)==row['bytes'] and sha(b)==row['sha256'])
  if row['path'].endswith('.json'):json.loads(b)
 ix=read('formal-index.json');pro=read('source-provenance.json')
 ck('two finite modules',[m['key'] for m in ix['modules']]==['F','B'])
 for key in ['F','B']:
  t=read(key+'/target.json');f=read(key+'/formal-readback.json');i=read(key+'/formal-index.json');s=txt(key+'/proof-body.txt');r=f['result']
  ck(key+' accepted snapshot',f['state']=='verified-lemma' and f['current'] and r['acceptance_committed'])
  ck(key+' exact frozen source and target',f['id']==i['task_id'] and f['candidate']['revision_hash']==i['revision_hash']==r['package_binding']['revision_hash'] and i['target_digest']==r['target_bundle_digest'])
  ck(key+' actual standard axioms',set(r['actual_axiom_dependencies'])=={'Classical.choice','Quot.sound','propext'}==set(i['actual_axiom_dependencies']))
  ck(key+' five actual exits',len(r['stages'])==5 and all(x['run']['exit_code']==0 for x in r['stages']))
  ck(key+' exact source bytes',sha(s.encode())==i['source_sha256'] and len(s.encode())==i['source_bytes'])
  ck(key+' source goal import limits',len(s.encode())<=65536 and len(t['term'].encode())==i['goal_bytes']<=32768 and len(t['imports'])<=8)
  fr=txt(key+'/FrozenBase.lean');c=txt(key+'/Candidate.lean');m=re.search(r'let raw : String := ("(?:[^"\\]|\\.)*")',fr)
  ck(key+' actual frozen target text',m is not None and json.loads(m.group(1))==t['term'])
  ck(key+' actual imports',all(('import '+imp+'\n') in fr for imp in t['imports']))
  a=c.index(':= by\n')+len(':= by\n');z=c.index('\nend BRKWorkspace',a)
  ck(key+' actual candidate body',c[a:z].rstrip('\n')=='\n'.join('  '+x for x in s.splitlines()))
  ck(key+' generated source hash',sha(c.encode())==r['generated_source_sha256'])
  ck(key+' no admissions or execution',not re.search(r'\b(sorry|admit|axiom|unsafe|done)\b',s) and 'IO.' not in s and 'set_option' not in s)
  ck(key+' actual scope',r['formal_scope']=='independent proposed mathematical proposition only; no existing consumer/debt replacement' and not f['debt_settlement'])
  ck(key+' snapshot integrity',all(f['validity'][n] for n in ['context_current','package_and_target_current','evidence_integrity']))
  for ar in read(key+'/artifact-hash-checks.json'):
   if ar['bundle_path']:
    b=(ROOT/key/ar['bundle_path']).read_bytes();ck(key+' actual artifact '+ar['file'],len(b)==ar['bytes'] and sha(b)==ar['sha256'])
  log=txt(key+'/logs/formal/candidate-build.log');ck(key+' complete successful build log','error:' not in log and 'error(' not in log)
 ft=read('F/target.json')['term'];ct=read('predecessor-C-target.json')['term'];bt=read('B/target.json')['term']
 ck('F exact whole family',ft==txt('F-stem.txt')+txt('F-output.txt')==txt('F-conclusion-term.txt'))
 ck('C exact whole old family',ct==txt('C-conclusion-term.txt'))
 ck('B complete F/C premises and physical interface',bt=='('+ft+') →\n('+ct+') →\n'+txt('B-stem.txt')+txt('B-output.txt'))
 ck('actual native Fourier and derivative','SchwartzMap.fourierTransformCLM ℂ' in ft and 'Complex.I*M xi' in ft and '((2*Real.pi*xi:ℝ):ℂ)' in ft and '‖deriv f z‖^2' in ft)
 ck('actual same-U derivative consumer','let V : ℝ → ℝ → ℂ := fun r z => deriv (U r) z' in bt)
 ck('actual same-source physical measure','radial.prod MeasureTheory.volume' in bt and 'MemLp HP 2 mu →' in bt)
 ck('only positive-radius operator input','(∀ r : ℝ,0<r → ∀ xi : ℝ,fh r xi=L xi r) →' in bt)
 ck('all nonnegative output radii','∀ r : ℝ,0≤r →' in txt('B-output.txt'))
 ck('output spectral membership not assumed','MemLp HS 2 mu ∧' in txt('B-output.txt') and 'MemLp HS' not in txt('B-stem.txt'))
 ck('output trace not an input','nz (V r)≤n2 HP/Real.sqrt 3' in txt('B-output.txt') and 'nz (V r)≤' not in txt('B-stem.txt'))
 pred=read('predecessor-current-evidence.json');pi=read('predecessor-C-formal-index.json')
 ck('external C actual current snapshot',pred['state']=='verified-lemma' and pred['current'] and pred['id']==pi['task_id'] and pred['candidate']['revision_hash']==pi['revision_hash'] and pred['result']['target_bundle_digest']==pi['target_digest'])
 for field in ['F_actual_Schwartz_Fourier_closed_formal','F_native_2pi_multiplier_formal','F_actual_Plancherel_formal','B_complete_F_C_conditional_formal','B_actual_source_partial_Fourier_isometry_conditional_formal','B_actual_every_radius_Uz_trace_conditional_formal','source_L2_and_joint_measurability_explicit_inputs','operator_link_only_positive_radius','all_nonnegative_radii_in_output']:
  ck('paid finite scope '+field,ix[field] is True)
 for field in ['original_U_interfaces_paid','unconditional_combined_replay','full_original_P02_formal','W_full_class_budget_paid','all_class_upper_bound_paid','full_original_minimax_two_sided_formal','whole_original_X_equivalence_formal','whole_paper_formal','NS_formal','absolute_C_with_PiQ_lower_bound','uniform_fixed_epsilon_energy']:
  ck('open scope '+field,ix[field] is False)
 ck('no payment',ix['new_payment']==0)
 boundary=read('research-boundary-readback.json');state=boundary['state']
 ck('same heads',boundary['contract']['head']==boundary['frontier']['head']==state['head'] and all(read(k+'/formal-readback.json')['head']==state['head'] for k in ['F','B']) and pred['head']==state['head'])
 ck('production five roots open',len(state['debts'])==5 and all(x['status']=='not-individually-certified' for x in state['debts']))
 ck('production objects unchanged',state['consumers']==[] and state['payments']==[] and state['verified_results']==[])
 ex=read('execution-history.json');ats=ex['all_attempts']
 ck('nine unique actual attempts',len(ats)==len({a['id'] for a in ats})==9)
 ck('five explore two formal two prep',ex['counts']=={'explore':5,'formal':2,'diagnostic':0,'preparation':2})
 cpu=sum(st['record']['run']['user_cpu_seconds'] for at in ats for st in at['stages'] if st.get('record') and st['record'].get('run',{}).get('measurement_complete'))
 ck('completed CPU sum',abs(cpu-ex['completed_stage_user_cpu_seconds'])<1e-8)
 ck('charged CPU sum',abs(sum(a['charged_cpu'] for a in ats)-ex['charged_cpu_seconds'])<1e-8)
 ck('unknown costs remain unknown',ex['model_tokens'] is None and ex['parent_cpu_seconds'] is None)
 ck('limits and host boundary',ex['limits_unchanged'] and ex['host_lean_execution'] is False)
 for row in ex['source_log_records']:
  ck('history source '+row['revision'],sha((ROOT/row['source_path']).read_bytes())==row['source_sha256'])
  ck('history log '+row['task_id'],sha((ROOT/row['log_path']).read_bytes())==row['log_sha256'])
 failed=[x for x in ex['source_log_records'] if x['state']=='unverified']
 ck('all three failed compilations retained',len(failed)==3 and all(not x['is_mathematical_counterexample'] for x in failed))
 ck('both preparations retained',len(ex['preparations'])==2 and all(x['state']=='goal-prepared' for x in ex['preparations']))
 au=read('independent-audit.json')
 ck('independent audit properly scoped',au['status']=='passed' and au['exact_equalities']==39 and au['specific_error_controls']==15 and au['profile_cases']==4 and au['numerical_point_diagnostics']==28 and not au['reads_candidate_or_receipts'])
 ctrl=next(x for x in au['error_controls'] if x['label']=='replace actual derivative consumer by U')
 ck('consumer control uses actual functions','exp(-2 z^2)' in ctrl['meaning'])
 ck('prior weak control preserved',read('independent-audit-v1.json')['status']=='passed' and 'freely rescaled' in txt('independent-audit-v1.py'))
 ck('no novelty or peer review upgrade',not read('literature-source-index.json')['exhaustive_novelty_search'] and not read('literature-source-index.json')['external_peer_review'])
 return {'passed':True,'check_count':len(checks),'checks':checks,'offline_only':True,'live_current_refreshed':False,'new_Lean_runs':0}
if __name__=='__main__':
 ap=argparse.ArgumentParser();ap.add_argument('--output');a=ap.parse_args();out=verify()
 if a.output:Path(a.output).write_text(json.dumps(out,ensure_ascii=False,indent=2)+'\n',encoding='utf-8')
 print(json.dumps({k:v for k,v in out.items() if k!='checks'}))
