"""Offline CT scope and immutable export bytes; no Lean execution or current refresh."""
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
for x in read('manifest.json')['files']:
    b=(p/x['path']).read_bytes();ck('manifest '+x['path'],len(b)==x['bytes'] and sha(b)==x['sha256'])
t=read('target.json');preds=read('predecessor-current-evidence.json');deps=read('P02-antecedent-current-evidence.json');f=read('formal-readback.json');r=f['result'];idx=read('formal-index.json');body=txt('proof-body.txt')
for row in preds:
    k=row['key'];old=read('predecessors/'+k+'/target.json');src=txt('predecessors/'+k+'/proof-body.txt');tk=row['task']
    ck(k+' exact actual frozen target',old==row['workspace']['target'])
    ck(k+' exact actual source',src==row['revision']['source'])
    ck(k+' current accepted at export',tk['state']=='verified-lemma' and tk['current'] and tk['result']['acceptance_committed'])
    ck(k+' same head and revision',tk['head']==f['head'] and tk['candidate']['revision_hash']==row['revision']['hash'])
    ck(k+' five stages and standard axioms',len(tk['result']['stages'])==5 and all(s['run']['exit_code']==0 for s in tk['result']['stages']) and set(tk['result']['actual_axiom_dependencies'])=={'Classical.choice','Quot.sound','propext'})
front=''
for k in ['jets','envelope','physical']:
    row=next(x for x in deps if x['key']==k);old=read('P02-antecedents/'+k+'-target.json');tk=row['task']
    ck(k+' exact P02 antecedent',old==row['workspace']['target'])
    ck(k+' current P02 dependency',tk['state']=='verified-lemma' and tk['current'] and tk['result']['acceptance_committed'] and tk['head']==f['head'])
    ck(k+' actual P02 identity binding',tk['candidate']['workspace_id']==row['workspace']['workspace_id'] and tk['candidate']['revision_hash']==row['workspace']['latest_revision'])
    front+='('+old['term']+') →\n'
ctout=txt('CT-conclusion-term.txt');pout=txt('P02-conclusion-term.txt');p2=read('predecessors/p02/target.json');jz=read('predecessors/Jz/target.json')
ck('exact same three antecedents as P02',p2['term']==front+'('+pout+')')
ck('new target has only same three full antecedents',t['term']==front+'('+ctout+')')
common=jz['term'][:jz['term'].index('∀ chi')];orig=pout[:pout.index('let A3')]
ck('original rho U Omega with original physical measure prefix',ctout.startswith(common+orig))
swirl=jz['term'][jz['term'].index('∀ chi'):jz['term'].index('let NZ')]
ck('original chi F J actual Jz and CJz',swirl in ctout)
ck('original CT and uniform parameter order','let CT : ℝ := 2*C0*CJz*O/Real.sqrt 8' in ctout and ctout.index('let CT')<ctout.index('∀ d : ℝ'))
ck('actual utheta rF product','(x.1*F d gamma sigma x.1 x.2)*Jz d gamma sigma x.1 x.2*p x.1 x.2' in ctout)
ck('actual integrability output','MeasureTheory.Integrable integrand mu ∧' in ctout and 'MeasureTheory.Integrable integrand mu →' not in ctout)
ck('actual gamma squared integral bound','|∫ x : ℝ×ℝ, integrand x ∂mu|≤gamma^2*CT' in ctout)
ck('Jz complete target genuinely included','have JZ : ('+jz['term']+') := by' in body)
ck('Jz complete actual source replay',textwrap.indent(txt('predecessors/Jz/proof-body.txt'),'  ') in body)
ck('P02 actual connection source replay',textwrap.indent(txt('predecessors/p02/proof-body.txt').split('\n',1)[1],' ') in body)
ck('physical multiplier Cauchy and actual integrability used',all(s in body for s in ['have MULT','have HOLDER','MULT mu Gam CC','HOLDER mu JZX v','have actualInt','⟨actualInt,?_⟩']))
ck('current accepted new conditional CT',f['state']=='verified-lemma' and f['current'] and r['acceptance_committed'])
ck('actual revision binding',idx['task_id']==f['task_id'] and idx['revision_hash']==f['candidate']['revision_hash'] and idx['workspace_id']==f['candidate']['workspace_id'])
ck('five successful actual stages',len(r['stages'])==5 and all(s['run']['exit_code']==0 for s in r['stages']))
ck('actual standard axioms',set(r['actual_axiom_dependencies'])=={'Classical.choice','Quot.sound','propext'})
fr=txt('FrozenBase.lean');m=re.search(r'let raw : String := ("(?:[^"\\]|\\.)*")',fr)
ck('exact frozen target',m is not None and json.loads(m.group(1))==t['term'])
c=txt('Candidate.lean');a=c.index(':= by\n')+len(':= by\n');b=c.index('\nend BRKWorkspace',a)
ck('exact submitted source',c[a:b].rstrip('\n')=='\n'.join('  '+x for x in body.splitlines()))
ck('actual generated source hash',sha(c.encode())==r['generated_source_sha256'])
ck('actual source provenance digest',read('source-provenance.json')['new_source_sha256']==sha(body.encode()))
ck('source target imports bounded',len(body.encode())<=65536 and len(t['term'].encode())<=32768 and len(t['imports'])<=8)
ck('no unsupported escape or placeholders',not re.search(r'\b(sorry|admit|axiom|unsafe)\b',body) and 'IO.' not in body and 'set_option' not in body)
ck('actual conditional CT scope flags',all(idx[k] for k in ['actual_CT_integral_conditional_formal','original_Jz_proof_replayed','actual_pointwise_Gamma_derived','actual_product_integrability_derived','same_three_P02_antecedents','external_P02_chain_audited']))
ck('honest remaining boundaries',all(idx[k] is False for k in ['unconditional_original_U_P02_replayed','actual_P02_complete_formal','all_Schwartz_P02_formal','actual_CT_formal','actual_S0_formal','whole_paper_formal']))
h=read('execution-history.json');ck('all actual proof attempts retained',h['proof_task_count']==h['actual_explore_count']+1==len(h['proof_attempts']))
ck('actual preparation retained',len(h['preparations'])>=1)
for row in h['source_log_records']:
    ck('history source '+row['attempt_id'],sha((p/row['source_path']).read_bytes())==row['source_sha256'])
    ck('history log '+row['attempt_id'],sha((p/row['log_path']).read_bytes())==row['log_sha256'])
ck('actual policy unmodified',h['limits_unchanged'] and not h['host_lean_execution'])
ck('unknown costs not zero',h['model_tokens'] is None and h['parent_cpu_seconds'] is None)
au=read('independent-audit.json');ck('20 exact identities',au['passed'] and au['identity_count']==20)
ck('eight negative controls',len(au['negative_controls'])==8 and all(au['negative_controls'].values()))
ck('diagnostic integral and norm bounds',au['diagnostic_gaussian']['Cauchy_Schwarz_passed'] and au['diagnostic_gaussian']['multiplier_M_1_passed'])
rb=read('research-boundary-readback.json');ck('same production head',rb['state']['head']==rb['contract']['head']==rb['frontier']['head']==f['head'])
ck('five production roots open',len(rb['frontier']['debts'])==5 and all(x['status']=='not-individually-certified' for x in rb['frontier']['debts']))
ck('no consumer payment or settlement',not rb['state']['consumers'] and not rb['state']['payments'] and not rb['state']['verified_results'] and idx['new_payment']==0)
out={'passed':True,'check_count':len(checks),'checks':checks,'new_lean_runs':0,'fresh_online_current_check':False,
 'scope':'Actual CT physical integral proved under same three P02 antecedents. Original Jz proof and integrability paid, no unconditional P02/CT, S0, whole paper or NS.'}
if args.output:args.output.write_bytes((json.dumps(out,ensure_ascii=False,indent=2)+'\n').encode())
print(json.dumps({'passed':True,'checks':len(checks),'new_lean_runs':0}))
