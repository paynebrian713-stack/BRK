"""Offline integrity and exact conditional interfaces; no Lean execution/current refresh."""
import argparse,hashlib,json,os,re,textwrap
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
preds=read('predecessor-current-evidence.json');terms={}
head=read('R/formal-readback.json')['head'];std={'Classical.choice','Quot.sound','propext'}
def accepted(n,t):
    ck(n+' current accepted at capture',t['state']=='verified-lemma' and t['current'] and t['result']['acceptance_committed'])
    ck(n+' same research head',t['head']==head)
    ck(n+' five actual successful stages',len(t['result']['stages'])==5 and all(x['run']['exit_code']==0 for x in t['result']['stages']))
    ck(n+' actual standard axioms',set(t['result']['actual_axiom_dependencies'])==std)
ck('nine exact predecessor identities',len(preds)==9 and len({x['key'] for x in preds})==9)
for row in preds:
    k=row['key'];t=read('predecessors/'+k+'/target.json');terms[k]=t['term'];accepted(k,row['task'])
    ck(k+' exact live workspace target',t==row['workspace']['target'])
    ck(k+' target/revision binding',row['task']['candidate']['workspace_id']==row['workspace']['workspace_id'] and row['task']['candidate']['revision_hash']==row['workspace']['latest_revision'])
    if 'revision' in row:
        ck(k+' exact accepted source',txt('predecessors/'+k+'/proof-body.txt')==row['revision']['source'] and row['revision']['hash']==row['task']['candidate']['revision_hash'])
for k,t in read('P02-chain-readback.json').items():accepted(k,t)
rt=read('R/target.json');st=read('S/target.json');ro=txt('R-conclusion-term.txt');so=txt('S-conclusion-term.txt');co=txt('CT-conclusion-term.txt')
ck('R exact five full antecedents and actual conclusion',rt['term']==''.join('('+terms[k]+') →\n' for k in ['A','B','C','D1','D2'])+'('+ro+')')
ck('S exact four full function-family antecedents',st['term']==''.join('('+x+') →\n' for x in [terms['jnorm'],terms['hnorm'],ro,co])+'('+so+')')
ck('actual CT dependency conclusion exact',terms['CT'].endswith('('+co+')'))
ck('CT still has three function-family antecedents',terms['CT'][:-len('('+co+')')].count(') →\n(')>=2 and not terms['CT'].startswith(co))
for k,out in [('R',ro),('S',so)]:
    ck(k+' original smooth even profiles',all(x in out for x in ['∀ rho : ℝ → ℝ, ContDiff ℝ N rho → Function.Even rho →','∀ chi : ℝ → ℝ, ContDiff ℝ N chi → Function.Even chi →']))
    ck(k+' all original plateau/support and amplitude hypotheses',all(x in out for x in ['|r|≤1 → rho r=1','2≤|r| → rho r=0','|r|≤(1/4:ℝ) → chi r=1','(1/2:ℝ)≤|r| → chi r=0','|chi r|≤C0','|deriv chi r|≤C1']))
    ck(k+' original parameter quantifiers',all(x in out for x in ['∀ d : ℝ, 0<d → d≤(1/4:ℝ) → ∀ gamma : ℝ, 0<gamma →','∀ sigma : ℝ, (sigma=1 ∨ sigma=-1) →']))
    ck(k+' original actual residual and numeric CR',all(x in out for x in ['fun x => j x+sigma*h x','let CR : ℝ := 5*(Bf*I0+(3/8:ℝ)*C1^2*m+(C0^2/64)*KD+(C0^2/64)*KZ+(C0^2/8)*KB)']))
    ck(k+' constants before witness scale',out.index('let CR')<out.index('∀ d : ℝ'))
ck('R actual integrability and gamma-squared residual bound','MeasureTheory.MemLp R 2 mu ∧' in ro and '(MeasureTheory.eLpNorm R 2 mu).toReal^2≤gamma^2*CR' in ro)
ck('S original S0 and twice CT', 'let S0 : ℝ := max (max 1 (Real.log 4)) (max (2*max Cj Ch/m) ((Cj+Ch+CR+2*CT)/m))' in so and so.index('let S0')<so.index('∀ d : ℝ'))
ck('S actual complete T integrand', 'fun x => (x.1*F x.1 x.2)*(Jz x*Ur x-j x*V x.1 x.2)' in so)
ck('S signed bound and strictly positive norm product',all(x in so for x in ['MeasureTheory.Integrable Tfun mu ∧','gamma^2*m*S/2≤sigma*T ∧ m*S/2≤sigma*T/gamma^2','0<n2 j ∧ 0<n2 h ∧ 0<n2 j*n2 h']))
ck('S original actual ratio and eta quantifiers',all(x in so for x in ['1-CR/(m*S)≤|cross|/(n2 j*n2 h)','|cross|/(n2 j*n2 h)≤1','∀ eta : ℝ, 0<eta → CR/(m*eta)≤S → 1-eta≤|cross|/(n2 j*n2 h)']))
idx=read('formal-index.json')
for k in ['R','S']:
    f=read(k+'/formal-readback.json');r=f['result'];ix=read(k+'/formal-index.json');t=read(k+'/target.json');body=txt(k+'/proof-body.txt');accepted(k,f)
    ck(k+' actual revision binding',ix['task_id']==f['task_id'] and ix['revision_hash']==f['candidate']['revision_hash'] and ix['workspace_id']==f['candidate']['workspace_id'])
    ck(k+' accepted target identity',ix['target_digest']==r['target_bundle_digest'] and ix['acceptance_evidence_identity']==r['acceptance_evidence_identity'])
    fr=txt(k+'/FrozenBase.lean');m=re.search(r'let raw : String := ("(?:[^"\\]|\\.)*")',fr)
    ck(k+' exact actual frozen target',m is not None and json.loads(m.group(1))==t['term'])
    c=txt(k+'/Candidate.lean');a=c.index(':= by\n')+len(':= by\n');b=c.index('\nend BRKWorkspace',a)
    ck(k+' exact generated actual source',c[a:b].rstrip('\n')=='\n'.join('  '+x for x in body.splitlines()))
    ck(k+' actual generated source hash',sha(c.encode())==r['generated_source_sha256'])
    ck(k+' source target import bounds',len(body.encode())<=65536 and len(t['term'].encode())<=32768 and len(t['imports'])<=8)
    ck(k+' no placeholder or policy escape',not re.search(r'\b(sorry|admit|axiom|unsafe)\b',body) and 'IO.' not in body and 'set_option' not in body)
    for ar in read(k+'/artifact-hash-checks.json'):
        if ar['bundle_path']:
            bb=(p/k/ar['bundle_path']).read_bytes();ck(k+' actual artifact '+ar['file'],len(bb)==ar['bytes'] and sha(bb)==ar['sha256'])
rb=txt('R/proof-body.txt');sb=txt('S/proof-body.txt');g=txt('reused-Gaussian-recurrence.txt');sp=read('source-provenance.json')
ck('exact reused Gaussian recurrence',textwrap.indent(g,'  ') in rb and sha(g.encode())==sp['original_h_proof']['reused_dedented_G_sha256'])
ck('original Hilbert entire proof replay',textwrap.indent(txt('predecessors/Hilbert/proof-body.txt'),' ') in sb and 'have HH : ('+terms['Hilbert']+') := by' in sb)
ck('actual full T integrability and identity paid',all(x in sb for x in ['mj.integrable_mul mh','have iT : MeasureTheory.Integrable Tfun mu','have TE : T=err-inner ℝ x y','MeasureTheory.integral_sub ierr icross','HH (MeasureTheory.Lp ℝ 2 mu) x y']))
ck('original scaled threshold cancellation proved',all(x in sb for x in ['have cmax','have rn :','have rt :','have hsScaled','have gp : 0<gamma^2','mul_pos px\' py\'']))
ck('conditional actual scope explicit',all(idx[k] for k in ['actual_residual_CR_conditional_formal','actual_fullT_S0_conditional_formal','actual_integrable_T_derived','original_S0_preserved','actual_positive_norm_product_formal','actual_eta_nearsaturation_conditional_formal']))
ck('open broader boundaries explicit',all(idx[k] is False for k in ['actual_S0_formal','unconditional_component_replay','all_Schwartz_P02_formal','whole_paper_formal','full_normalized_K_witness_formal']))
h=read('execution-history.json');ck('eleven Explore and two Formal tasks retained',h['actual_explore_count']==11 and h['formal_count']==2 and h['proof_task_count']==13 and len(h['proof_attempts'])==13 and len(h['proof_tasks'])==13)
ck('two preparations and all fifteen attempts retained',len(h['preparations'])==2 and len(h['all_attempts'])==15)
ck('all task and attempt identities distinct',len({x['task_id'] for x in h['proof_tasks']})==13 and len({x['id'] for x in h['all_attempts']})==15)
ck('all sources logs retained',len(h['source_log_records'])==13 and {x['attempt_id'] for x in h['source_log_records']}=={x['id'] for x in h['proof_attempts']})
for row in h['source_log_records']:
    ck('actual history source '+row['attempt_id'],sha((p/row['source_path']).read_bytes())==row['source_sha256'])
    ck('actual history log '+row['attempt_id'],sha((p/row['log_path']).read_bytes())==row['log_sha256'])
ck('intentional prefix diagnostics disclosed',any(x['diagnostic_only'] for x in h['source_log_records']) and all(not x['is_mathematical_counterexample'] for x in h['source_log_records']))
cpu=sum(s['record']['run']['user_cpu_seconds'] for a in h['all_attempts'] for s in a['stages'] if s.get('record') and s['record'].get('run',{}).get('measurement_complete'))
ck('actual stage cost and unknown accounting',abs(cpu-h['completed_stage_user_cpu_seconds'])<1e-8 and abs(sum(a['charged_cpu'] for a in h['all_attempts'])-h['charged_cpu_seconds'])<1e-8 and h['unknown_attempts']==[a['id'] for a in h['all_attempts'] if not a['measurement_complete']])
ck('no host Lean and unchanged policy',h['limits_unchanged'] and not h['host_lean_execution'])
ck('unknown model and parent costs null',h['model_tokens'] is None and h['parent_cpu_seconds'] is None)
au=read('independent-audit.json');ck('20 exact independent identities',au['passed'] and au['identity_count']==20 and len(au['identities'])==20)
ck('eight negative controls',len(au['negative_controls'])==8 and all(au['negative_controls'].values()))
ck('finite Hilbert and eta counts',au['finite_Hilbert_cases']==153 and au['eta_cases']==432)
ck('finite threshold coverage disclosed',au['threshold_branches_exercised']==[1,2,3] and au['finite_log4_majorant']=='2 >= log(4); the formal target retains exact log(4)')
bd=read('research-boundary-readback.json');ck('same production head',bd['state']['head']==bd['contract']['head']==bd['frontier']['head']==head)
ck('five production roots remain open',len(bd['frontier']['debts'])==5 and all(x['status']=='not-individually-certified' for x in bd['frontier']['debts']))
ck('no consumer settlement or payment',not bd['state']['consumers'] and not bd['state']['payments'] and not bd['state']['verified_results'] and idx['new_payment']==0)
out={'passed':True,'check_count':len(checks),'checks':checks,'new_lean_runs':0,'fresh_online_current_check':False,'scope':'Two exact conditional actual-function connections for original numeric CR and complete T/S0/positive product/eta saturation. No unconditional whole-component replay, whole-paper or NS settlement.'}
if args.output:args.output.write_bytes((json.dumps(out,ensure_ascii=False,indent=2)+'\n').encode())
print(json.dumps({'passed':True,'checks':len(checks),'new_lean_runs':0}))
