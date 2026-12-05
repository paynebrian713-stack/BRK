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
idx=read('formal-index.json');pred=read('predecessor-current-evidence.json');head=read('G/formal-readback.json')['head'];std={'Classical.choice','Quot.sound','propext'}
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
ck('five predecessor/context tasks',set(old)=={'N','S','C','R','D'})
nc=txt('N-conclusion-term.txt');sc=txt('S-conclusion-term.txt');cc=txt('C-conclusion-term.txt');rc=txt('R-conclusion-term.txt')
gt=read('G/target.json')['term'];xt=read('X/target.json')['term'];gc=txt('G-conclusion-term.txt');xc=txt('X-conclusion-term.txt')
ck('exact complete S conclusion suffix',old['S'].rstrip().endswith('('+sc+')'))
ck('exact complete C conclusion suffix',old['C'].rstrip().endswith('('+cc+')'))
ck('exact complete R conclusion suffix',old['R'].rstrip().endswith('('+rc+')'))
nprefix=old['N'][:old['N'].index('(1<K0 ∧')];nout=nc[len(nprefix):]
ck('exact N complete conclusion family',nc.startswith(nprefix) and old['N'].rstrip().endswith(nout.rstrip()))
ck('exact G complete inputs and conclusion',gt=='('+sc+') →\n('+cc+') →\n('+gc+')')
ck('exact X complete inputs and conclusion',xt=='('+nc+') →\n('+rc+') →\n('+xc+')')
gs=txt('G-stem.txt');xs=txt('X-stem.txt');go=txt('G-output.txt');xo=txt('X-output.txt')
ck('exact G local output and X input',go==txt('X-geometry-input.txt') and gc==gs+go and xc==xs+'('+go+') →\n'+xo)
ck('same actual geometry and FS definitions',gs[gs.index('let Rad :'):gs.index('let FS :')]==xs[xs.index('let Rad :'):xs.index('let XC :')] and gs[gs.index('let FS :'):]==xs[xs.index('let FS :'):])
ck('original record prefix preserved',xs.startswith(rc[:rc.index('∀ d : ℝ, 0<d →')]))
ck('original quantitative constants preserved',xs[xs.index('let I0 :'):xs.index('let Rad :')]==nc[nc.index('let I0 :'):nc.index('let ell : ℝ → ℝ')])
ck('original physical measure energy and full records',all(x in xs for x in ['ENNReal.ofReal r','radial.prod MeasureTheory.volume','![br r z,r*F r z,bz r z]','∑ i : Fin 3, (velocity F x.1 x.2 i)^2','![energy F,M F,M0 F,M1 F,lam F,n2 (jr F),n2 (jz F),n2 Oz]','fun r k => ‖FT F r.val k‖','Real.sqrt (2*Real.pi)','Complex.exp (((-k*z:ℝ):ℂ)*Complex.I)']))
ck('genuine actual geometry requirements',all(x in gs for x in ['∃ su : SchwartzMap','∃ so : SchwartzMap','0<Rad a b →','tsupport (Fc F)','tsupport Oc','curl3 F 0 0 z=2*F 0 z','Cart F ((r,0),z)=((br r z,r*F r z),bz r z)']))
ck('real XC and range subtypes',all(x in xs for x in ['{F : ℝ → ℝ → ℝ // Valid F ∧ Geo F ∧ Budget eps K F}','Set.range (PX eps K)','Set.range (PQX eps K)','Set.mem_range_self u']))
ck('original uniform quantifiers and two actual members',all(x in xo for x in ['0<csharp ∧ 1<K0','∀ eps : ℝ,0<eps → eps≤1 → ∀ K : ℝ,K0≤K →','(2/3)*Real.log K-Cs','c0*eps','FS d gamma 1','FS d gamma (-1)','∃ xp xm : XC eps K']))
ck('both arbitrary real image predictors',all(x in xo for x in ['∀ G : IX eps K → ℝ','∀ G : IQX eps K → ℝ','csharp*Real.sqrt (Real.log K)≤','C eps xm.val= -C eps xp.val','0<C eps xp.val']))
for k in ['G','X']:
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
gb=txt('G/proof-body.txt');xb=txt('X/proof-body.txt')
ck('explicit second derivative bridges in both modules',all('iteratedDeriv_succ,iteratedDeriv_one' in z for z in [gb,xb]) and 'simp only [id2] at os recovery suppO axis' in gb and 'simp only [id2] at hnorms' in xb)
ck('actual support bridge from Cartesian tsupport','subset_closure' in gb and 'abs_of_nonneg hr' in gb)
ck('actual geometric input instantiated in X','(HG d hd hdmax gamma s).1' in xb and '(HG d hd hdmax gamma s).2' in xb)
ck('proof transports actual image equality','apply Subtype.ext' in xb and 'rw [←pix,cs]' in xb and 'rw [←pqix,cs]' in xb)
v1=read('X-preparation-v1-target.json');v2=read('X-preparation-v2-target.json');gf=read('G-preparation-v1-target.json')
v2bare=re.sub(r'let (u[123]|curl[123]) : \(ℝ → ℝ → ℝ\) → ℝ → ℝ → ℝ → ℝ :=',r'let \1 :=',v2['term'])
ck('flat preparation annotation-only revision',v2bare==v1['term'] and v1['imports']==v2['imports'])
ck('G preparation restores original a b definitions',gt.replace('let a : ℝ := 1/4\nlet b : ℝ := 1/2\n','',1)==gf['term'] and gf['imports']==read('G/target.json')['imports'])
ck('new exact finite flags',all(idx[k] for k in ['actual_geometry_and_Omega_support_conditional_formal','actual_XC_membership_conditional_formal','actual_record_image_subtypes_formal','two_signed_consumer_two_point_bounds_conditional_formal','original_csharp_K0_and_quantifiers_preserved','explicit_iterated_derivative_bridge_formal']))
ck('broader scopes remain open',all(idx[k] is False for k in ['unconditional_combined_replay','whole_original_X_equivalence','full_X_subtype_record_image_minimax_formal','all_three_minimax_formal','absolute_consumer_cartesian_translation_formal','whole_paper_formal','NS_formal','absolute_C_with_PiQ_lower_bound','uniform_fixed_epsilon_energy']))
h=read('execution-history.json');cnt=h['counts']
ck('all seven Explore/two Formal/five preparations',cnt=={'explore':7,'formal':2,'diagnostic':1,'preparation':5} and len(h['all_attempts'])==14 and len(h['proof_attempts'])==9)
ck('unique actual attempts',len({x['id'] for x in h['all_attempts']})==14)
ck('all unsuccessful explores retained',sum(x['phase']=='explore' and x['state'] in ['unverified','resource-limit'] for x in h['source_log_records'])==5)
ck('failed preparation retained',sum(x['state']=='unverified' for x in h['preparations'])==3 and sum(x['state']=='goal-prepared' for x in h['preparations'])==2)
for row in h['source_log_records']:
    bb=(p/row['source_path']).read_bytes();ck('history source '+row['attempt_id'],sha(bb)==row['source_sha256'])
    ck('history log '+row['attempt_id'],sha((p/row['log_path']).read_bytes())==row['log_sha256'] and not row['is_mathematical_counterexample'])
    ck('diagnostic label '+row['attempt_id'],(re.search(rb'\bdone\b',bb) is not None)==row['diagnostic_only'])
ck('tagged preparation errors retained','error(lean.unknownIdentifier)' in txt('preparation/G-v1/frozen-base-build.log'))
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
ck('28 exact identities',au['passed'] and au['exact_identity_count']==len(au['identities'])==28)
ck('12 explicit controls',len(au['negative_controls'])==len(au['negative_control_cases'])==12 and all(au['negative_controls'].values()))
ck('72 actual local diagnostics and fixed-epsilon energy limit',au['local_actual_samples']==72 and 'non-interval' in au['local_scope'] and au['fixed_positive_amplitude_inner_energy_limit']=='oo')
ck('standalone independent audit','from prepare import' not in txt('independent-audit.py') and 'read_bytes' not in txt('independent-audit.py'))
rb=read('research-boundary-readback.json')
ck('same production context',rb['state']['head']==rb['contract']['head']==rb['frontier']['head']==head)
ck('five roots still open',len(rb['frontier']['debts'])==5 and all(x['status']=='not-individually-certified' for x in rb['frontier']['debts']))
ck('no payments or consumer settlement',idx['new_payment']==0 and not rb['state']['consumers'] and not rb['state']['payments'] and not rb['state']['verified_results'])
result={'passed':True,'check_count':len(checks),'checks':checks,'new_lean_runs':0,'fresh_online_current_check':False,'scope':'Two finite conditional goals for original geometry and calibrated XC witnesses with two signed-consumer bounds on actual record images. Full original X equivalence, absolute translation and all-three-minimax/NS remain open.'}
if args.output:args.output.write_bytes((json.dumps(result,ensure_ascii=False,indent=2)+'\n').encode())
print(json.dumps({'passed':True,'checks':len(checks),'new_lean_runs':0}))
