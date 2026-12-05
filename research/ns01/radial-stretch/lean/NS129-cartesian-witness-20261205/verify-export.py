"""Offline exact byte/scope/interface audit; never executes Lean or refreshes current."""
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
idx=read('formal-index.json');pred=read('predecessor-current-evidence.json');head=read('S/formal-readback.json')['head'];std={'Classical.choice','Quot.sound','propext'}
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
so=txt('S-conclusion-term.txt');co=txt('C-conclusion-term.txt');common=txt('common.txt')
ck('exact whole bgS/bgA to S',read('S/target.json')['term']=='('+old['bgS']+') →\n('+old['bgA']+') →\n('+so+')')
ck('exact whole bgD and S conclusion to C',read('C/target.json')['term']=='('+old['bgD']+') →\n('+so+') →\n('+co+')')
ck('shared exact original field prefix',so.startswith(common) and co.startswith(common))
ck('original smooth even profiles without positivity additions',all(x in common for x in ['∀ rho : ℝ → ℝ, ContDiff ℝ N rho → Function.Even rho →','∀ chi : ℝ → ℝ, ContDiff ℝ N chi → Function.Even chi →','|r|≤1 → rho r=1','2≤|r| → rho r=0','|r|≤(1/4:ℝ) → chi r=1','(1/2:ℝ)≤|r| → chi r=0']))
ck('original delta and arbitrary real gamma/sigma', '∀ d : ℝ, 0<d → d≤(1/4:ℝ) → ∀ gamma sigma : ℝ,' in common)
ck('actual original Gaussian/scales/field definitions',all(x in common for x in ['let ell : ℝ := (d^4)⁻¹','Real.exp (-(z^2))','-2*z*Real.exp (-(z^2))','chi r/(r^2+d^2)','-(chi r*Real.log (r^2+d^2))/2','gamma*(f r*A (z/ell)+sigma*g r*B z)','((-x.1.2*Fc x,x.1.1*Fc x),0)','bc x+wc x','if r=0 then 0 else -L5 y r z']))
ck('four full Cartesian Schwartz witnesses',all(x in so for x in ['∃ sf : SchwartzMap ((ℝ×ℝ)×ℝ) ℝ','∃ sw su : SchwartzMap ((ℝ×ℝ)×ℝ) ((ℝ×ℝ)×ℝ)','∃ so : SchwartzMap ((ℝ×ℝ)×ℝ) ℝ','sf x=Fc x','sw x=wc x','su x=uc x','so x=Oc x']))
ck('actual full smoothness support and axis',all(x in so for x in ['ContDiff ℝ N Fc ∧ ContDiff ℝ N wc ∧ ContDiff ℝ N uc','(1/2:ℝ)≤R x.1.1 x.1.2 → Fc x=0 ∧ wc x=0','iteratedFDeriv ℝ n Fc x=0','uc ((0,0),z)=((0,0),2*Real.exp (-(z^2)))']))
ck('actual full curl signs and vertical twice F',all(x in co for x in ['let J : ℝ → ℝ → ℝ := fun r z => -deriv (F r) z','curl1 a b z= -b*Oc ((a,b),z)+a*J (R a b) z','curl2 a b z= a*Oc ((a,b),z)+b*J (R a b) z','curl3 a b z=2*F (R a b) z+R a b*deriv (fun r : ℝ => F r z) (R a b)']))
ck('physical Omega divides radius squared only off axis','0<R a b → (a*curl2 a b z-b*curl1 a b z)/(R a b)^2=Oc ((a,b),z)' in co)
ck('closed radial supports exact',all(x in co for x in ['tsupport Fc ⊆ {x : (ℝ×ℝ)×ℝ | R x.1.1 x.1.2≤(1/2:ℝ)}','tsupport Oc ⊆ {x : (ℝ×ℝ)×ℝ | 1≤R x.1.1 x.1.2 ∧ R x.1.1 x.1.2≤2}']))
ck('actual axis and arbitrary rotations',all(x in co for x in ['Oc ((0,0),z)=0 ∧ curl1 0 0 z=0 ∧ curl2 0 0 z=0 ∧ curl3 0 0 z=2*F 0 z','∀ a b z theta : ℝ','a*Real.cos theta-b*Real.sin theta','a*Real.sin theta+b*Real.cos theta']))
for k in ['S','C']:
    f=read(k+'/formal-readback.json');r=f['result'];ix=read(k+'/formal-index.json');t=read(k+'/target.json');body=txt(k+'/proof-body.txt');accepted(k,f)
    ck(k+' exact revision target acceptance',ix['task_id']==f['task_id'] and ix['revision_hash']==f['candidate']['revision_hash']==r['package_binding']['revision_hash'] and ix['target_digest']==r['target_bundle_digest'] and ix['acceptance_evidence_identity']==r['acceptance_evidence_identity'])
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
sb=txt('S/proof-body.txt')
for row in read('reused-helper-identities.json'):
    bb=(p/row['file']).read_bytes();ck('replayed helper '+row['file'],sha(bb)==row['sha256'] and bb.decode() in sb)
ck('full weighted Frechet product constructed',all(x in sb for x in ['norm_iteratedFDeriv_mul_le','one_add_le_sup_seminorm_apply (𝕜:=ℝ)','let A0 : SchwartzMap ℝ ℝ','PROD rf crf','PROD rg crg','let Al : SchwartzMap ℝ ℝ']))
ck('finite conditional scopes explicit',all(idx[k] for k in ['full_Cartesian_Schwartz_witness_conditional_formal','full_field_geometry_conditional_formal','closed_radial_supports_conditional_formal','original_profile_and_parameter_quantifiers_preserved']))
ck('broader scopes still open',all(idx[k] is False for k in ['unconditional_combined_replay','full_record_minimax_formal','whole_paper_formal','all_Schwartz_P02_formal','NS_formal']))
h=read('execution-history.json');cnt=h['counts'];n=cnt['explore']+cnt['formal']+cnt['preparation']
ck('all two formal and two preparation attempts',cnt['formal']==2 and cnt['preparation']==2 and len(h['preparations'])==2)
ck('actual proof and all attempt totals',len(h['proof_tasks'])==len(h['proof_attempts'])==cnt['explore']+2 and len(h['all_attempts'])==n)
ck('unique actual attempts',len({x['id'] for x in h['all_attempts']})==n)
ck('all diagnostic checkpoints counted',sum(x['diagnostic_only'] for x in h['source_log_records'])==cnt['diagnostic'])
for row in h['source_log_records']:
    b=(p/row['source_path']).read_bytes();ck('history source '+row['attempt_id'],sha(b)==row['source_sha256'])
    ck('history log '+row['attempt_id'],sha((p/row['log_path']).read_bytes())==row['log_sha256'] and not row['is_mathematical_counterexample'])
    ck('diagnostic placeholder limited to marked history '+row['attempt_id'],(b'done' in b)==row['diagnostic_only'])
for row in h['preparations']:
    root='preparation/'+row['key']+'/';ck('preparation identity '+row['key'],read(root+'task.json')['task_id']==row['task_id'] and row['state']=='goal-prepared')
    for ar in read(root+'artifact-hash-checks.json'):
        if ar['bundle_path']:
            bb=(p/root/ar['bundle_path']).read_bytes();ck('preparation artifact '+row['key']+'/'+ar['label'],len(bb)==ar['bytes'] and sha(bb)==ar['sha256'])
cpu=sum(s['record']['run']['user_cpu_seconds'] for a in h['all_attempts'] for s in a['stages'] if s.get('record') and s['record'].get('run',{}).get('measurement_complete'))
ck('actual costs exact',abs(cpu-h['completed_stage_user_cpu_seconds'])<1e-8 and abs(sum(x['charged_cpu'] for x in h['all_attempts'])-h['charged_cpu_seconds'])<1e-8)
ck('unknown costs explicit',h['unknown_attempts']==[x['id'] for x in h['all_attempts'] if not x['measurement_complete']] and h['model_tokens'] is None and h['parent_cpu_seconds'] is None)
ck('unchanged limits and no host Lean',h['limits_unchanged'] and not h['host_lean_execution'])
au=read('independent-audit.json');ck('25 exact identities',au['passed'] and au['exact_identity_count']==len(au['identities'])==25)
ck('10 concrete error controls',len(au['negative_controls'])==10 and all(au['negative_controls'].values()))
ck('108 local axis samples disclosed',au['local_axis_samples']==108 and 'not a universal' in au['scope'])
ck('audit independently runnable','from prepare import' not in txt('independent-audit.py'))
rb=read('research-boundary-readback.json');ck('same production context',rb['state']['head']==rb['contract']['head']==rb['frontier']['head']==head)
ck('five roots open',len(rb['frontier']['debts'])==5 and all(x['status']=='not-individually-certified' for x in rb['frontier']['debts']))
ck('no production payment/consumer settlement',idx['new_payment']==0 and not rb['state']['consumers'] and not rb['state']['payments'] and not rb['state']['verified_results'])
result={'passed':True,'check_count':len(checks),'checks':checks,'new_lean_runs':0,'fresh_online_current_check':False,'scope':'Two exact conditional same-field Cartesian Schwartz and geometry goals. No unconditional whole history, final record/minimax, whole paper or NS certification.'}
if args.output:args.output.write_bytes((json.dumps(result,ensure_ascii=False,indent=2)+'\n').encode())
print(json.dumps({'passed':True,'checks':len(checks),'new_lean_runs':0}))
