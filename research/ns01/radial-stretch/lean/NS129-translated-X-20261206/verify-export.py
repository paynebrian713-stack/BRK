"""Offline immutable byte/interface audit; does not execute Lean or refresh current."""
import argparse,hashlib,json,os,re
from pathlib import Path
ap=argparse.ArgumentParser();ap.add_argument('--output',type=Path);args=ap.parse_args()
p=Path(__file__).resolve().parent
if os.name=='nt' and not str(p).startswith('\\\\?\\'):p=Path('\\\\?\\'+str(p))
def read(n):return json.loads((p/n).read_bytes())
def txt(n):return (p/n).read_bytes().decode()
def sha(b):return hashlib.sha256(b).hexdigest()
checks=[]
def ck(n,b):
    if not b:raise AssertionError(n)
    checks.append(n)
for row in read('manifest.json')['files']:
    b=(p/row['path']).read_bytes();ck('manifest '+row['path'],len(b)==row['bytes'] and sha(b)==row['sha256'])
idx=read('formal-index.json');pred=read('predecessor-current-evidence.json');head=read('T/formal-readback.json')['head'];std={'Classical.choice','Quot.sound','propext'}
def accepted(n,t):
    ck(n+' accepted/current at capture',t['state']=='verified-lemma' and t['current'] and t['result']['acceptance_committed'])
    ck(n+' same research head',t['head']==head)
    ck(n+' five actual stages exit zero',len(t['result']['stages'])==5 and all(x['run']['exit_code']==0 for x in t['result']['stages']))
    ck(n+' actual standard axioms',set(t['result']['actual_axiom_dependencies'])==std)
old={}
for row in pred:
    k=row['key'];accepted('predecessor '+k,row['task']);tp=read('predecessors/'+k+'/target.json');old[k]=tp['term']
    ck(k+' exact workspace target',tp==row['workspace']['target'])
    ck(k+' exact accepted revision',row['task']['candidate']['revision_hash']==row['workspace']['latest_revision'])
ck('five original predecessor/context tasks',set(old)=={'G','X','R','D','N'})
gc=txt('predecessor-G-conclusion.txt');nc=txt('predecessor-N-conclusion.txt');rc=txt('predecessor-R-conclusion.txt');dc=txt('predecessor-D-conclusion.txt')
ck('exact old G conclusion',old['G'].rstrip().endswith('('+gc+')'))
ck('exact old R conclusion',old['R'].rstrip().endswith('('+rc+')'))
ck('exact old D conclusion',old['D'].rstrip().endswith('('+dc+')'))
np=old['N'][:old['N'].index('(1<K0 ∧')]
ck('exact old N conclusion family',nc.startswith(np) and old['N'].rstrip().endswith(nc[len(np):].rstrip()))
ts=txt('T-stem.txt');bs=txt('B-stem.txt');as_=txt('A-stem.txt');to=txt('T-output.txt');bo=txt('B-output.txt');ao=txt('A-output.txt')
tc=txt('T-conclusion-term.txt');bc=txt('B-conclusion-term.txt');ac=txt('A-conclusion-term.txt')
ck('exact T target',read('T/target.json')['term']=='('+gc+') →\n('+tc+')' and tc==ts+to)
ck('exact B target',read('B/target.json')['term']=='('+nc+') →\n('+rc+') →\n('+bc+')' and bc==bs+'('+to+') →\n'+bo)
ck('exact A target',read('A/target.json')['term']=='('+dc+') →\n('+ac+')' and ac==as_+'('+bo+') →\n'+ao)
ck('T to B exact local body',to==txt('B-geometry-input.txt'))
ck('B to A exact local body',bo==txt('A-membership-input.txt'))
oldgs=txt('predecessor-G-stem.txt');oldxs=txt('predecessor-X-stem.txt')
tau=oldxs[oldxs.index('let Tau :'):oldxs.index('let n2 :')]
ck('T original geometric frame plus same Tau',ts==oldgs+tau and gc.startswith(oldgs))
ck('B A same original XC frame',bs==as_==oldxs and ('('+oldxs) in old['X'])
ck('same Geo and FS across T B A',oldgs[oldgs.index('let Rad :'):oldgs.index('let FS :')]==bs[bs.index('let Rad :'):bs.index('let XC :')] and oldgs[oldgs.index('let FS :'):]==bs[bs.index('let FS :'):])
ck('old signed consumers retained on same image','∀ G : IX eps K → ℝ' in old['X'] and '∀ G : IQX eps K → ℝ' in old['X'])
ck('same actual constants',bs[bs.index('let I0 :'):bs.index('let Rad :')]==nc[nc.index('let I0 :'):nc.index('let ell : ℝ → ℝ')])
ck('same full Pi and physical measure energy',all(x in bs for x in ['ENNReal.ofReal r','radial.prod MeasureTheory.volume','∑ i : Fin 3, (velocity F x.1 x.2 i)^2','![energy F,M F,M0 F,M1 F,lam F,n2 (jr F),n2 (jz F),n2 Oz]','fun r k => ‖FT F r.val k‖','Real.sqrt (2*Real.pi)']))
ck('all real geometry and class translations','∀ gamma s L : ℝ' in to and 'Geo (Tau L (FS d gamma s))' in to and '∀ L : ℝ,∃ uL : XC eps K' in bo)
ck('full Pi image energy N D preserved',all(x in bo for x in ['ReadX eps K uL=ReadX eps K u0','energy uL.val=energy u0.val','N uL.val=N u0.val','D eps uL.val=D eps u0.val']))
ck('signed base bound not asserted for all L',bo.index('≤s*C eps u0.val')<bo.index('∀ L : ℝ'))
ck('absolute arbitrary image predictors and original quarter',all(x in ao for x in ['∀ G : IX eps K → ℝ','(csharp/4)*Real.sqrt (Real.log K)','|C eps uL.val| < |C eps u0.val| /2','∃ L0 : ℝ,∀ L : ℝ,L0≤L']))
for k in ['T','B','A']:
    f=read(k+'/formal-readback.json');r=f['result'];ix=read(k+'/formal-index.json');t=read(k+'/target.json');body=txt(k+'/proof-body.txt');accepted(k,f)
    ck(k+' revision/target/acceptance binding',ix['task_id']==f['task_id'] and ix['revision_hash']==f['candidate']['revision_hash']==r['package_binding']['revision_hash'] and ix['target_digest']==r['target_bundle_digest'] and ix['acceptance_evidence_identity']==r['acceptance_evidence_identity'])
    fr=txt(k+'/FrozenBase.lean');m=re.search(r'let raw : String := ("(?:[^"\\]|\\.)*")',fr)
    ck(k+' exact FrozenBase target',m is not None and json.loads(m.group(1))==t['term'])
    c=txt(k+'/Candidate.lean');a=c.index(':= by\n')+len(':= by\n');z=c.index('\nend BRKWorkspace',a)
    ck(k+' exact generated source',c[a:z].rstrip('\n')=='\n'.join('  '+x for x in body.splitlines()) and sha(c.encode())==r['generated_source_sha256'])
    ck(k+' source hash',sha(body.encode())==ix['source_sha256'])
    ck(k+' unchanged source/goal/import limits',len(body.encode())<=65536 and len(t['term'].encode())<=32768 and len(t['imports'])<=8)
    ck(k+' no placeholders or policy escapes',not re.search(r'\b(sorry|admit|axiom|unsafe|done)\b',body) and 'IO.' not in body and 'set_option' not in body)
    for ar in read(k+'/artifact-hash-checks.json'):
        if ar['bundle_path']:
            bb=(p/k/ar['bundle_path']).read_bytes();ck(k+' artifact '+ar['file'],len(bb)==ar['bytes'] and sha(bb)==ar['sha256'])
tb=txt('T/proof-body.txt');bb=txt('B/proof-body.txt');ab=txt('A/proof-body.txt')
ck('actual proper Schwartz composition paid','SchwartzMap.compCLM ℝ ht hu' in tb and 'norm_add_le' in tb and 'let su : SchwartzMap E E := sz+sh (sf-sz)' in tb)
ck('background fixed in exact Cartesian identity','Cart Z x+Cart F (S x)-Cart Z (S x)' in tb)
ck('real derivatives axes supports rotations paid',all(x in tb for x in ['HasDerivAt.comp_sub_const','have Xj','have Yj','have Zj','have recovery','have suppTau','have axes','have rotations']))
ck('T actual zero swirl supplied by old G','family d hd hdmax 0 s' in tb)
ck('B uses actual geometry and budget equivalence','(HT d hd hdmax gamma s L).1' in bb and '(bd eps K).2.mpr hb' in bb)
ck('A pays initial nondegeneracy from B','have cp : 0<C eps u0.val' in ab and 'have dfp : 0<D eps (FS d gamma 1)' in ab and 'normed eps dfp' in ab)
failed=read('A-preparation-v1-target.json');final=read('A/target.json')
old_risk='max (| |C eps u0.val| -G (ReadX eps K u0)|) (| |C eps uL.val| -G (ReadX eps K uL)|)'
new_risk='max (abs (abs (C eps u0.val)-G (ReadX eps K u0))) (abs (abs (C eps uL.val)-G (ReadX eps K uL)))'
ck('A parser repair only nested abs spelling',failed['term'].replace(old_risk,new_risk)==final['term'] and failed['imports']==final['imports'])
ck('new finite result flags',all(idx[k] for k in ['fixed_background_translated_Geo_conditional_formal','all_real_translated_XC_membership_conditional_formal','same_full_Pi_image_energy_N_D_conditional_formal','absolute_consumer_image_two_point_lower_bound_conditional_formal','original_csharp_over_four_and_quantifiers_preserved','initial_D_and_C_positivity_paid_from_calibration','three_subclass_consumers_external_conditional_scope']))
ck('broader scopes open',all(idx[k] is False for k in ['unconditional_combined_replay','whole_original_X_equivalence','full_original_minimax_inf_sup_formal','all_three_minimax_formal','whole_paper_formal','NS_formal','absolute_C_with_PiQ_lower_bound','uniform_delta_decay','uniform_fixed_epsilon_energy']))
h=read('execution-history.json');cnt=h['counts']
ck('all five Explore/three Formal/four preparations',cnt=={'explore':5,'formal':3,'diagnostic':0,'preparation':4} and len(h['all_attempts'])==12 and len(h['proof_attempts'])==8)
ck('unique actual attempts',len({x['id'] for x in h['all_attempts']})==12)
ck('all unsuccessful explores retained',sum(x['phase']=='explore' and x['state'] in ['unverified','resource-limit'] for x in h['source_log_records'])==2)
ck('failed preparation retained',sum(x['state']=='unverified' for x in h['preparations'])==1 and sum(x['state']=='goal-prepared' for x in h['preparations'])==3)
for row in h['source_log_records']:
    bb=(p/row['source_path']).read_bytes();ck('history source '+row['attempt_id'],sha(bb)==row['source_sha256'])
    ck('history log '+row['attempt_id'],sha((p/row['log_path']).read_bytes())==row['log_sha256'] and not row['is_mathematical_counterexample'])
    ck('diagnostic label '+row['attempt_id'],(re.search(rb'\bdone\b',bb) is not None)==row['diagnostic_only'])
ck('A parse failure full log retained','error' in txt('preparation/A-v1/frozen-base-build.log'))
for row in h['preparations']:
    root='preparation/'+row['key']+'/';ck('preparation identity '+row['key'],read(root+'task.json')['task_id']==row['task_id'])
    for ar in read(root+'artifact-hash-checks.json'):
        if ar['bundle_path']:
            bb=(p/root/ar['bundle_path']).read_bytes();ck('preparation artifact '+row['key']+'/'+ar['label'],len(bb)==ar['bytes'] and sha(bb)==ar['sha256'])
cpu=sum(st['record']['run']['user_cpu_seconds'] for at in h['all_attempts'] for st in at['stages'] if st.get('record') and st['record'].get('run',{}).get('measurement_complete'))
ck('actual costs recomputed',abs(cpu-h['completed_stage_user_cpu_seconds'])<1e-8 and abs(sum(x['charged_cpu'] for x in h['all_attempts'])-h['charged_cpu_seconds'])<1e-8)
ck('unknown costs explicit',h['unknown_attempts']==[x['id'] for x in h['all_attempts'] if not x['measurement_complete']] and h['model_tokens'] is None and h['parent_cpu_seconds'] is None)
ck('limits unchanged and no host Lean',h['limits_unchanged'] and not h['host_lean_execution'])
au=read('independent-audit.json')
ck('34 exact identities',au['passed'] and au['exact_identity_count']==len(au['identities'])==34)
ck('12 explicit controls',len(au['negative_controls'])==len(au['negative_control_cases'])==12 and all(au['negative_controls'].values()))
ck('144 actual local diagnostics and fixed background diagnostic',au['local_actual_samples']==144 and 'non-interval' in au['local_scope'] and 'actual_background_omega_shift_diagnostic' in au)
ck('standalone independent audit','from prepare import' not in txt('independent-audit.py') and 'read_bytes' not in txt('independent-audit.py'))
rb=read('research-boundary-readback.json')
ck('same production context',rb['state']['head']==rb['contract']['head']==rb['frontier']['head']==head)
ck('five roots still open',len(rb['frontier']['debts'])==5 and all(x['status']=='not-individually-certified' for x in rb['frontier']['debts']))
ck('no payments or consumer settlement',idx['new_payment']==0 and not rb['state']['consumers'] and not rb['state']['payments'] and not rb['state']['verified_results'])
result={'passed':True,'check_count':len(checks),'checks':checks,'new_lean_runs':0,'fresh_online_current_check':False,'scope':'Three finite conditional goals for actual translated Geo/XC and the absolute consumer on the true Pi image. All three subclass two-point connections retain explicit dependencies; full original-X/inf-sup/upper bounds/NS remain open.'}
if args.output:args.output.write_bytes((json.dumps(result,ensure_ascii=False,indent=2)+'\n').encode())
print(json.dumps({'passed':True,'checks':len(checks),'new_lean_runs':0}))
