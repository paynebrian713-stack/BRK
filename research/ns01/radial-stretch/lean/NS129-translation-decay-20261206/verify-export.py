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
ck('four predecessor/context tasks',set(old)=={'J','E','A','L'})
gt=read('G/target.json')['term'];at=read('A/target.json')['term'];ac=txt('A-conclusion-term.txt');oldac=txt('predecessor-A-conclusion.txt');prefix=txt('A-prefix.txt')
ck('exact generic G target',gt==txt('G-prefix.txt')+txt('G-result.txt'))
ck('old actual A conclusion exact complete suffix',old['A'].endswith('('+oldac+')'))
ck('actual A prefix unchanged',oldac.startswith(prefix) and oldac[len(prefix):].startswith('let Legit :'))
ck('exact A actual conclusion',ac==prefix+txt('A-extra.txt')+txt('A-result.txt'))
ck('exact four complete A premises',at==''.join('('+x+') →\n' for x in [old['J'],old['E'],oldac,gt])+'('+ac+')')
ck('original weighted measure',all(x in prefix for x in ['Set.Ioi (0:ℝ)','ENNReal.ofReal r','radial.prod MeasureTheory.volume']))
ck('original full Pi and eight scalars',all(x in prefix for x in ['![energy F,M F,M0 F,M1 F,lam F,n2 (jr F),n2 (jz F),n2 Oz]','(fun r => W F r.val, fun r z => Omega r.val z, fun r k => ‖FT F r.val k‖, N F)','Rec × ({radius : ℝ // 0 < radius} → ℝ)']))
ck('original physical energy and Fourier convention',all(x in prefix for x in ['![br r z,r*F r z,bz r z]','∑ i : Fin 3, (velocity F x.1 x.2 i)^2','Real.sqrt (2*Real.pi)','Complex.exp (((-k*z:ℝ):ℂ)*Complex.I)']))
ck('original profiles bounds and quantifiers',all(x in prefix for x in ['Function.Even rho','Function.Even chi','|r|≤a → chi r=1','b≤|r| → chi r=0','∀ C0 C1 : ℝ, 0≤C0 → 0≤C1 →','∀ d : ℝ, 0<d → d≤a → ∀ gamma sigma : ℝ,','let ell : ℝ := (d^4)⁻¹','gamma*(f r*Al z+s*g r*B z)']))
ck('generic genuine two common L1 dominants',all(x in gt for x in ['∀ mu : MeasureTheory.Measure (ℝ×ℝ)','MemLp a 2 mu','MemLp b 2 mu','MemLp c 2 mu','M*(|a x*b x| + |a x*c x|)','M^2*(a x)^2','Integrable DT mu ∧ MeasureTheory.Integrable DQ mu']))
ck('actual all-L T Q integrability',all(x in ac for x in ['∀ L : ℝ, MeasureTheory.Integrable (TF L) mu','MeasureTheory.Integrable (QF R L) mu','Q R (Tau L Fp)≤Qinf L']))
ck('real-filter whole overlap and all-R outputs',all(x in ac for x in ['Filter.Tendsto Qinf Filter.atTop (nhds 0)','∀ R : ℝ,Q R (Tau L Fp)<eta','∃ L0 : ℝ, ∀ L : ℝ, L0≤L →']))
ck('explicit denominator and initial nondegeneracy',all(x in ac for x in ['0<D eps Fp →','C eps Fp≠0 → 0<Q 1 Fp →','Pi (Tau L Fp)=Pi Fp','PiQ (Tau L Fp)≠PiQ Fp']))
for k in ['G','A']:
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
ab=txt('A/proof-body.txt');gb=txt('G/proof-body.txt')
ck('actual envelope is derived and not extra premise',all(x in ab for x in ['GAUSS cenv hcenv','2048*cenv*Real.exp 4*(1+z^2)^3*Real.exp (-(z^2))','Filter.tendsto_id','Filter.tendsto_pow_atTop']))
ck('actual physical L2 and shifted background bound',all(x in ab for x in ['HG mu (aa H) (bb H) (cc H)','P x.1 (x.2+L)','V x.1 (x.2+L)','mask (Tau L Fp) (zeroTau L) 0']))
ck('generic real-filter dominated convergence used twice',gb.count('tendsto_integral_filter_of_dominated_convergence')==2)
ck('PiQ separated by actual R1 coordinate','fun rec : RecQ => rec.2 ⟨1,by norm_num⟩' in ab)
failed=read('A-preparation-v1-target.json');final=read('A/target.json')
ck('failed target only whitespace correction',failed['term']!=final['term'] and re.sub(r'\s','',failed['term'])==re.sub(r'\s','',final['term']) and failed['imports']==final['imports'])
ck('new finite flags',all(idx[k] for k in ['explicit_common_L1_dominants_formal','large_translation_limit_conditional_formal','all_translated_T_Q_integrability_conditional_formal','uniform_all_R_threshold_conditional_formal','normalized_C_decay_requires_positive_D','same_Pi_different_PiQ_requires_initial_nondegeneracy','original_quantifiers_and_eight_fields_preserved']))
ck('broader scopes open',all(idx[k] is False for k in ['unconditional_combined_replay','uniform_delta_limit','full_X_subtype_record_image_minimax_formal','whole_paper_formal','all_Schwartz_P02_formal','NS_formal','absolute_C_with_PiQ_lower_bound']))
h=read('execution-history.json');cnt=h['counts']
ck('all seven Explore/two Formal/three preparations',cnt=={'explore':7,'formal':2,'diagnostic':2,'preparation':3} and len(h['all_attempts'])==12 and len(h['proof_attempts'])==9)
ck('unique actual attempts',len({x['id'] for x in h['all_attempts']})==12)
ck('all unsuccessful explores retained',sum(x['phase']=='explore' and x['state']=='unverified' for x in h['source_log_records'])==5)
ck('failed preparation retained',sum(x['state']=='unverified' for x in h['preparations'])==1 and sum(x['state']=='goal-prepared' for x in h['preparations'])==2)
for row in h['source_log_records']:
    bb=(p/row['source_path']).read_bytes();ck('history source '+row['attempt_id'],sha(bb)==row['source_sha256'])
    ck('history log '+row['attempt_id'],sha((p/row['log_path']).read_bytes())==row['log_sha256'] and not row['is_mathematical_counterexample'])
    ck('diagnostic label '+row['attempt_id'],(re.search(rb'\bdone\b',bb) is not None)==row['diagnostic_only'])
ck('tagged compiler errors retained in full logs',any('error(lean.unknownIdentifier)' in txt(x['log_path']) for x in h['source_log_records']))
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
ck('96 actual local diagnostics and disclosed limits',au['local_actual_samples']==96 and 'non-interval' in au['local_scope'] and 'quantifier' in au['control_scope'])
ck('standalone independent audit','from prepare import' not in txt('independent-audit.py') and 'read_bytes' not in txt('independent-audit.py'))
rb=read('research-boundary-readback.json')
ck('same production context',rb['state']['head']==rb['contract']['head']==rb['frontier']['head']==head)
ck('five roots still open',len(rb['frontier']['debts'])==5 and all(x['status']=='not-individually-certified' for x in rb['frontier']['debts']))
ck('no payments or consumer settlement',idx['new_payment']==0 and not rb['state']['consumers'] and not rb['state']['payments'] and not rb['state']['verified_results'])
result={'passed':True,'check_count':len(checks),'checks':checks,'new_lean_runs':0,'fresh_online_current_check':False,'scope':'Two explicit finite conditional targets: fixed-parameter original translated T/Q integrability, limits and conditional normalized/record separation. Original X/image/minimax join and whole-paper/NS remain open.'}
if args.output:args.output.write_bytes((json.dumps(result,ensure_ascii=False,indent=2)+'\n').encode())
print(json.dumps({'passed':True,'checks':len(checks),'new_lean_runs':0}))
