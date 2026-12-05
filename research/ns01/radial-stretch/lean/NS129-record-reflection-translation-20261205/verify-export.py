"""Offline byte/interface audit of the two finite targets; no Lean or live-current refresh."""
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
idx=read('formal-index.json');pred=read('predecessor-current-evidence.json');head=read('L/formal-readback.json')['head'];std={'Classical.choice','Quot.sound','propext'}
def accepted(n,t):
    ck(n+' accepted/current at capture',t['state']=='verified-lemma' and t['current'] and t['result']['acceptance_committed'])
    ck(n+' same research head',t['head']==head)
    ck(n+' five successful actual stages',len(t['result']['stages'])==5 and all(x['run']['exit_code']==0 for x in t['result']['stages']))
    ck(n+' actual standard axioms',set(t['result']['actual_axiom_dependencies'])==std)
old={}
for row in pred:
    k=row['key'];accepted(k,row['task']);tp=read('predecessors/'+k+'/target.json');old[k]=tp['term']
    ck(k+' exact workspace target',tp==row['workspace']['target'])
    ck(k+' exact accepted revision',row['task']['candidate']['revision_hash']==row['workspace']['latest_revision'])
ck('eight predecessor/context tasks',set(old)=={'B','Sw','RF','IT','S','C','D','F'})
prefix=txt('record-prefix.txt');params=txt('translation-params.txt');tr=txt('translation-result.txt');ao=txt('A-conclusion-term.txt')
gate='MeasureTheory.MemLp (fun x : ℝ×ℝ => br x.1 x.2) 2 mu →\n'
rfprefix=old['RF'][:old['RF'].index(gate)]
ck('entire original record prefix preserved',prefix==rfprefix.replace('let n2 :','let Tau : ℝ → (ℝ → ℝ → ℝ) → ℝ → ℝ → ℝ := fun L F r z => F r (z-L)\nlet n2 :',1))
lt=read('L/target.json')['term'];at=read('A/target.json')['term']
ck('L exact generic target',lt==prefix+params+tr)
ck('A exact five complete antecedents and actual conclusion',at==''.join('('+x+') →\n' for x in [old['B'],old['Sw'],old['RF'],old['IT'],lt])+'('+ao+')')
ck('original eight actual scalars and complete Pi',all(x in prefix for x in ['![energy F,M F,M0 F,M1 F,lam F,n2 (jr F),n2 (jz F),n2 Oz]','(fun r => W F r.val, fun r z => Omega r.val z, fun r k => ‖FT F r.val k‖, N F)','Rec × ({radius : ℝ // 0 < radius} → ℝ)']))
ck('true original physical energy',all(x in prefix for x in ['![br r z,r*F r z,bz r z]','∑ i : Fin 3, (velocity F x.1 x.2 i)^2','radial.prod MeasureTheory.volume']))
ck('original unitary angular frequency','Real.sqrt (2*Real.pi)' in prefix and 'Complex.exp (((-k*z:ℝ):ℂ)*Complex.I)' in prefix)
ck('translation keeps full record and budget',all(x in tr for x in ['Valid (Tau L F)','energy (Tau L F)=energy F','N (Tau L F)=N F','Pi (Tau L F)=Pi F','D eps (Tau L F)=D eps F','Budget eps K (Tau L F) ↔ Budget eps K F']))
ck('translation retains both shifted background factors',all(x in tr for x in ['jz F x.1 x.2*P x.1 (x.2+L)-jr F x.1 x.2*V x.1 (x.2+L)','if x.1<radius then ((x.1*F x.1 x.2)*V x.1 (x.2+L))^2 else 0']))
ck('no false translation PiQ or T invariance','PiQ (Tau L F)=PiQ F' not in tr and 'T (Tau L F)=T F' not in tr)
ck('original profiles and all parameter scope',all(x in ao for x in ['Function.Even rho','Function.Even chi','|r|≤a → chi r=1','b≤|r| → chi r=0','∀ C0 C1 : ℝ, 0≤C0 → 0≤C1 →','∀ d : ℝ, 0<d → d≤a → ∀ gamma sigma : ℝ,','let ell : ℝ := (d^4)⁻¹']))
ck('same actual two-scale reflection',all(x in ao for x in ['gamma*(f r*Al z+s*g r*B z)','let Fp : ℝ → ℝ → ℝ := FS sigma','let Fm : ℝ → ℝ → ℝ := FS (-sigma)','R Fp=Fm']))
ck('actual W bounded and real integral legitimacy',all(x in ao for x in ['BddAbove (Set.range (fun z : ℝ => |r^2*Fp r z|))','BddAbove (Set.range (fun z : ℝ => |r^2*Fm r z|))','Legit Fp ∧ Legit Fm','Integrable (fun x : ℝ×ℝ => (x.1*G x.1 x.2)*jz G x.1 x.2*P x.1 x.2)','Integrable (fun x : ℝ×ℝ => (x.1*G x.1 x.2)*jr G x.1 x.2*V x.1 x.2)']))
ck('all real predictors and both records',all(x in ao for x in ['∀ G : Rec → ℝ','∀ G : RecQ → ℝ','PiQ Fm=PiQ Fp','T Fm= -T Fp','C eps Fm= -C eps Fp']))
for k in ['L','A']:
    f=read(k+'/formal-readback.json');r=f['result'];ix=read(k+'/formal-index.json');t=read(k+'/target.json');body=txt(k+'/proof-body.txt');accepted(k,f)
    ck(k+' exact revision/target/acceptance',ix['task_id']==f['task_id'] and ix['revision_hash']==f['candidate']['revision_hash']==r['package_binding']['revision_hash'] and ix['target_digest']==r['target_bundle_digest'] and ix['acceptance_evidence_identity']==r['acceptance_evidence_identity'])
    fr=txt(k+'/FrozenBase.lean');m=re.search(r'let raw : String := ("(?:[^"\\]|\\.)*")',fr)
    ck(k+' exact FrozenBase target',m is not None and json.loads(m.group(1))==t['term'])
    c=txt(k+'/Candidate.lean');a=c.index(':= by\n')+len(':= by\n');z=c.index('\nend BRKWorkspace',a)
    ck(k+' exact generated candidate',c[a:z].rstrip('\n')=='\n'.join('  '+x for x in body.splitlines()) and sha(c.encode())==r['generated_source_sha256'])
    ck(k+' source hash',sha(body.encode())==ix['source_sha256'])
    ck(k+' unchanged bounds',len(body.encode())<=65536 and len(t['term'].encode())<=32768 and len(t['imports'])<=8)
    ck(k+' no placeholders or policy escapes',not re.search(r'\b(sorry|admit|axiom|unsafe|done)\b',body) and 'IO.' not in body and 'set_option' not in body)
    for ar in read(k+'/artifact-hash-checks.json'):
        if ar['bundle_path']:
            bb=(p/k/ar['bundle_path']).read_bytes();ck(k+' artifact '+ar['file'],len(bb)==ar['bytes'] and sha(bb)==ar['sha256'])
hid=read('replayed-helper-identity.json');chunk=txt('replayed-DFI.txt')
ck('actual DFI proof replay exact',sha(chunk.encode())==hid['chunk_sha256'] and chunk in txt('L/proof-body.txt') and all('have component'+k+' :' in chunk for k in ['D','F','I']))
ck('DFI current source identity',hid['source_sha256']==next(x['task']['result']['generated_source_sha256'] for x in pred if x['key']=='RF'))
ck('A proof transports equality without predictor shadowing','fun otherSwirl =>' in txt('A/proof-body.txt') and 'Eq.mp (congrArg Pair refEq) hPair' in txt('A/proof-body.txt'))
failed=read('A-preparation-v1-target.json');final=read('A/target.json')
ck('failed preparation same mathematics',failed['term']==final['term'] and len(failed['imports'])==len(final['imports'])==8)
ck('necessary import replacement only',set(final['imports'])-set(failed['imports'])=={'Mathlib.Analysis.Calculus.IteratedDeriv.Lemmas'} and set(failed['imports'])-set(final['imports'])=={'Mathlib.MeasureTheory.Measure.Haar.Unique'})
ck('new finite result flags',all(idx[k] for k in ['complete_Pi_translation_formal','actual_Pi_PiQ_reflection_conditional_formal','actual_Valid_energy_T_Q_binding_conditional_formal','actual_all_fixed_translations_Pi_conditional_formal','original_quantifiers_and_eight_fields_preserved']))
ck('broader scopes open',all(idx[k] is False for k in ['unconditional_combined_replay','large_translation_limit_formal','all_translated_T_Q_integrability_formal','full_X_subtype_record_image_minimax_formal','whole_paper_formal','all_Schwartz_P02_formal','NS_formal']))
h=read('execution-history.json');cnt=h['counts']
ck('all seven Explore/two Formal/three preparations',cnt=={'explore':7,'formal':2,'diagnostic':1,'preparation':3} and len(h['all_attempts'])==12 and len(h['proof_attempts'])==9)
ck('unique actual attempts',len({x['id'] for x in h['all_attempts']})==12)
ck('failed and successful preparations retained',sum(x['state']=='unverified' for x in h['preparations'])==1 and sum(x['state']=='goal-prepared' for x in h['preparations'])==2)
for row in h['source_log_records']:
    bb=(p/row['source_path']).read_bytes();ck('history source '+row['attempt_id'],sha(bb)==row['source_sha256'])
    ck('history log '+row['attempt_id'],sha((p/row['log_path']).read_bytes())==row['log_sha256'] and not row['is_mathematical_counterexample'])
    ck('marked diagnostic '+row['attempt_id'],(b'done' in bb)==row['diagnostic_only'])
for row in h['preparations']:
    root='preparation/'+row['key']+'/';ck('preparation identity '+row['key'],read(root+'task.json')['task_id']==row['task_id'])
    for ar in read(root+'artifact-hash-checks.json'):
        if ar['bundle_path']:
            bb=(p/root/ar['bundle_path']).read_bytes();ck('preparation artifact '+row['key']+'/'+ar['label'],len(bb)==ar['bytes'] and sha(bb)==ar['sha256'])
cpu=sum(s['record']['run']['user_cpu_seconds'] for a in h['all_attempts'] for s in a['stages'] if s.get('record') and s['record'].get('run',{}).get('measurement_complete'))
ck('actual cost sums',abs(cpu-h['completed_stage_user_cpu_seconds'])<1e-8 and abs(sum(x['charged_cpu'] for x in h['all_attempts'])-h['charged_cpu_seconds'])<1e-8)
ck('unknown costs explicit',h['unknown_attempts']==[x['id'] for x in h['all_attempts'] if not x['measurement_complete']] and h['model_tokens'] is None and h['parent_cpu_seconds'] is None)
ck('limits unchanged/no host Lean',h['limits_unchanged'] and not h['host_lean_execution'])
au=read('independent-audit.json');ck('26 exact identities',au['passed'] and au['exact_identity_count']==len(au['identities'])==26)
ck('10 concrete controls',len(au['negative_controls'])==len(au['negative_control_cases'])==10 and all(au['negative_controls'].values()))
ck('72 actual local diagnostics and scalar control scope',au['local_actual_samples']==72 and 'not a new certified PiQ counterexample' in au['scalar_overlap_control_scope'])
ck('standalone audit','from prepare import' not in txt('independent-audit.py'))
rb=read('research-boundary-readback.json');ck('same production context',rb['state']['head']==rb['contract']['head']==rb['frontier']['head']==head)
ck('five roots open',len(rb['frontier']['debts'])==5 and all(x['status']=='not-individually-certified' for x in rb['frontier']['debts']))
ck('no payment/consumer settlement',idx['new_payment']==0 and not rb['state']['consumers'] and not rb['state']['payments'] and not rb['state']['verified_results'])
result={'passed':True,'check_count':len(checks),'checks':checks,'new_lean_runs':0,'fresh_online_current_check':False,'scope':'Complete fixed-background Pi translation and actual two-scale reflection under five exact complete premises. No large-translation limit, complete X/image/minimax or whole-paper/NS certification.'}
if args.output:args.output.write_bytes((json.dumps(result,ensure_ascii=False,indent=2)+'\n').encode())
print(json.dumps({'passed':True,'checks':len(checks),'new_lean_runs':0}))
