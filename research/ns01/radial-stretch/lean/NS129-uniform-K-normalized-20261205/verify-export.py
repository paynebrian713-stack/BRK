"""Offline bytes and exact six-goal interfaces; no Lean or online current refresh."""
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
idx=read('formal-index.json');pred=read('predecessor-current-evidence.json');head=read('N/formal-readback.json')['head'];std={'Classical.choice','Quot.sound','propext'}
def accepted(n,t):
    ck(n+' accepted/current at capture',t['state']=='verified-lemma' and t['current'] and t['result']['acceptance_committed'])
    ck(n+' exact common research head',t['head']==head)
    ck(n+' five successful actual stages',len(t['result']['stages'])==5 and all(x['run']['exit_code']==0 for x in t['result']['stages']))
    ck(n+' actual standard axioms',set(t['result']['actual_axiom_dependencies'])==std)
old={}
for row in pred:
    k=row['key'];accepted(k,row['task']);tp=read('predecessors/'+k+'/target.json');old[k]=tp['term']
    ck(k+' exact current workspace target',tp==row['workspace']['target'])
    ck(k+' exact accepted revision',row['task']['candidate']['revision_hash']==row['workspace']['latest_revision'])
chain=read('external-chain-current-evidence.json');ck('17 external task identities',len(chain)==17)
for k,t in chain.items():accepted('external '+k,t)
for row in pred:ck(row['key']+' chain acceptance exact',chain[row['key']]['result']['acceptance_evidence_identity']==row['task']['result']['acceptance_evidence_identity'])
stem=txt('shared-stem.txt');prem=read('shared-premises.json');out=txt('shared-output.txt');so=txt('S-conclusion-term.txt')
ck('shared original prefix exact',stem==so[:so.index('∀ d : ℝ')]+txt('new-constants.txt')+txt('shared-families.txt'))
ck('exact five actual family premises',list(prem)==['K','O','j','Jz','T'])
ck('N exact shared stem five premises and output',read('N/target.json')['term']==stem+''.join('('+x+') →\n' for x in prem.values())+'('+out+')')
ck('S exact accepted conclusion',old['S'].endswith('('+so+')'))
maps=[('IK','M','K'),('IO','O','O'),('Ij','j','j'),('IJz','Jz','Jz'),('IT','S','T')]
for k,pk,pr in maps:
    original=old[pk] if k!='IT' else so
    ck(k+' exact original antecedent and N premise',read(k+'/target.json')['term']=='('+original+') →\n('+stem+prem[pr]+')')
constants=txt('new-constants.txt')
ck('original calibration and uniform K formulas',all(x in constants for x in ['let c0 : ℝ := (2*C0)⁻¹','let Cs : ℝ := max 0 ((2/3)*Real.log (c0*CL))','let K0 : ℝ := Real.exp (max ((3/2)*(S0+Cs)) (3*Cs))']))
ck('exact original positive lower coefficient','let csharp : ℝ := c0*m/(2*Real.sqrt 3*O*(Real.sqrt (m+Cj)+CJz))' in constants)
ck('original S0 twice CT retained','let S0 : ℝ := max (max 1 (Real.log 4)) (max (2*max Cj Ch/m) ((Cj+Ch+CR+2*CT)/m))' in stem)
ck('original smooth even profiles and all hypotheses',all(x in stem for x in ['∀ rho : ℝ → ℝ, ContDiff ℝ N rho → Function.Even rho →','∀ chi : ℝ → ℝ, ContDiff ℝ N chi → Function.Even chi →','|r|≤1 → rho r=1','2≤|r| → rho r=0','|r|≤(1/4:ℝ) → chi r=1','(1/2:ℝ)≤|r| → chi r=0','|chi r|≤C0','|deriv chi r|≤C1']))
ck('all epsilon K sigma quantifiers retained',all(x in out for x in ['∀ eps : ℝ, 0<eps → eps≤1 → ∀ K : ℝ, K0≤K → ∀ sigma : ℝ, (sigma=1 ∨ sigma=-1) →','let S : ℝ := (2/3)*Real.log K-Cs','let d : ℝ := Real.exp (-S)','let gamma : ℝ := c0*eps']))
ck('actual same denominator and signed absolute outputs',all(x in out for x in ['let D : ℝ := eps*(n2 (JR d gamma sigma)+n2 (JZ d gamma sigma))*O','let Ceps : ℝ := TT d gamma sigma/D','0<D','D≤eps*gamma*O*(Real.sqrt (m+Cj)+CJz)*Real.sqrt S','csharp*Real.sqrt (Real.log K)≤sigma*Ceps','csharp*Real.sqrt (Real.log K)≤|Ceps|']))
ck('actual M and Lambda budgets in output','MM d gamma sigma≤eps ∧ LL d gamma sigma≤eps*K' in out)
ck('no free scalar field replacements',all(x in stem for x in ['let FF :','gamma*(ff d r*A (z/ell d)+sigma*gg d r*B z)','let JJ :','-deriv (FF d gamma sigma r) z','let JR :','let JZ :','let TF :','JZ d gamma sigma x*deriv (fun r : ℝ => U r x.2) x.1-JR d gamma sigma x*V x.1 x.2','let TT :']))
for k in ['N','IK','IO','Ij','IJz','IT']:
    f=read(k+'/formal-readback.json');r=f['result'];ix=read(k+'/formal-index.json');t=read(k+'/target.json');body=txt(k+'/proof-body.txt');accepted(k,f)
    ck(k+' exact revision target and acceptance binding',ix['task_id']==f['task_id'] and ix['revision_hash']==f['candidate']['revision_hash']==r['package_binding']['revision_hash'] and ix['target_digest']==r['target_bundle_digest'] and ix['acceptance_evidence_identity']==r['acceptance_evidence_identity'])
    fr=txt(k+'/FrozenBase.lean');m=re.search(r'let raw : String := ("(?:[^"\\]|\\.)*")',fr);ck(k+' exact actual frozen target',m is not None and json.loads(m.group(1))==t['term'])
    c=txt(k+'/Candidate.lean');a=c.index(':= by\n')+len(':= by\n');z=c.index('\nend BRKWorkspace',a)
    ck(k+' exact actual generated source',c[a:z].rstrip('\n')=='\n'.join('  '+x for x in body.splitlines()) and sha(c.encode())==r['generated_source_sha256'])
    ck(k+' actual source provenance hash',sha(body.encode())==ix['source_sha256'])
    ck(k+' unchanged source target import bounds',len(body.encode())<=65536 and len(t['term'].encode())<=32768 and len(t['imports'])<=8)
    ck(k+' no placeholders or policy escapes',not re.search(r'\b(sorry|admit|axiom|unsafe)\b',body) and 'IO.' not in body and 'set_option' not in body)
    for ar in read(k+'/artifact-hash-checks.json'):
        if ar['bundle_path']:
            bb=(p/k/ar['bundle_path']).read_bytes();ck(k+' actual artifact '+ar['file'],len(bb)==ar['bytes'] and sha(bb)==ar['sha256'])
nb=txt('N/proof-body.txt');ck('normalization generic helper instantiated with actual fields',all(x in nb for x in ['NORMAL m Cj CJz c0 eps O S (Real.log K) (n2 (JR d gamma sigma)) (n2 (JZ d gamma sigma)) (TT d gamma sigma) sigma','obtain ⟨mj,jabs⟩ := HJ','obtain ⟨mz,zb⟩ := HZ','obtain ⟨it,jpositive,bt⟩ := HT','add_pos_of_pos_of_nonneg jpositive ENNReal.toReal_nonneg']))
ck('explicit positive division and root conversion',all(x in nb for x in ['le_div_iff₀ hd','have roots : Real.sqrt L≤Real.sqrt 3*Real.sqrt S','have product :','have signabs : sigma*Ceps≤|Ceps|']))
ck('conditional and original quantitative flags',all(idx[k] for k in ['actual_normalized_bound_conditional_formal','five_original_function_family_interfaces_formal','original_coefficient_preserved','original_S0_K0_preserved','epsilon_uniform_threshold','actual_positive_denominator_formal','external_seventeen_tasks_current_at_capture']))
ck('open broader scopes explicit',all(idx[k] is False for k in ['unconditional_combined_replay','full_Cartesian_Schwartz_witness_formal','full_record_minimax_formal','whole_paper_formal','all_Schwartz_P02_formal']))
h=read('execution-history.json');ck('all 13 actual proof attempts retained',h['explore_count']==7 and h['formal_count']==6 and len(h['proof_tasks'])==13 and len(h['proof_attempts'])==13)
ck('all 11 preparations and 24 total attempts retained',h['preparation_count']==len(h['preparations'])==11 and len(h['all_attempts'])==24)
ck('all attempt identities unique',len({x['id'] for x in h['all_attempts']})==24)
ck('five failed preparations and six successes retained',sum(x['state']=='unverified' for x in h['preparations'])==5 and sum(x['state']=='goal-prepared' for x in h['preparations'])==6)
for row in h['source_log_records']:
    ck('history actual source '+row['attempt_id'],sha((p/row['source_path']).read_bytes())==row['source_sha256'])
    ck('history actual log '+row['attempt_id'],sha((p/row['log_path']).read_bytes())==row['log_sha256'] and not row['is_mathematical_counterexample'])
for row in h['preparations']:
    root='preparation/'+row['key']+'/';ck('preparation identity '+row['key'],read(root+'task.json')['task_id']==row['task_id'])
    for ar in read(root+'artifact-hash-checks.json'):
        if ar['bundle_path']:
            bb=(p/root/ar['bundle_path']).read_bytes();ck('preparation artifact '+row['key']+'/'+ar['label'],len(bb)==ar['bytes'] and sha(bb)==ar['sha256'])
cpu=sum(s['record']['run']['user_cpu_seconds'] for a in h['all_attempts'] for s in a['stages'] if s.get('record') and s['record'].get('run',{}).get('measurement_complete'))
ck('actual measured costs exact',abs(cpu-h['completed_stage_user_cpu_seconds'])<1e-8 and abs(sum(x['charged_cpu'] for x in h['all_attempts'])-h['charged_cpu_seconds'])<1e-8)
ck('unknown costs explicit',h['unknown_attempts']==[x['id'] for x in h['all_attempts'] if not x['measurement_complete']] and h['model_tokens'] is None and h['parent_cpu_seconds'] is None)
ck('no host Lean and unchanged limits',h['limits_unchanged'] and not h['host_lean_execution'])
au=read('independent-audit.json');ck('18 exact identities',au['passed'] and au['exact_identity_count']==len(au['identities'])==18)
ck('10 concrete error controls',len(au['negative_controls'])==len(au['negative_control_cases'])==10 and all(au['negative_controls'].values()))
ck('512 finite corners and tiny epsilon disclosed',au['diagnostic_corner_cases']==512 and au['epsilon_values']==['1','2^-40'] and 'not assert' in au['diagnostic_scope'])
ck('audit independently runnable', 'from prepare import' not in txt('independent-audit.py'))
ck('norm/squared-norm erratum explicit','两个平方范数' in txt('math-guide.md'))
rb=read('research-boundary-readback.json');ck('same production context',rb['state']['head']==rb['contract']['head']==rb['frontier']['head']==head)
ck('five roots open',len(rb['frontier']['debts'])==5 and all(x['status']=='not-individually-certified' for x in rb['frontier']['debts']))
ck('no production payment or consumer settlement',idx['new_payment']==0 and not rb['state']['consumers'] and not rb['state']['payments'] and not rb['state']['verified_results'])
result={'passed':True,'check_count':len(checks),'checks':checks,'new_lean_runs':0,'fresh_online_current_check':False,'scope':'Exact six conditional function-level goals: original uniform K and normalized coefficient, original five certified interfaces; no unconditional whole-history, Cartesian/record/minimax or NS certification.'}
if args.output:args.output.write_bytes((json.dumps(result,ensure_ascii=False,indent=2)+'\n').encode())
print(json.dumps({'passed':True,'checks':len(checks),'new_lean_runs':0}))
