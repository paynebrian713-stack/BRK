"""Offline integrity and exact conditional certificate join; no Lean execution."""
import argparse,hashlib,json,os,re
from pathlib import Path
ap=argparse.ArgumentParser();ap.add_argument('--output',type=Path);args=ap.parse_args()
p=Path(__file__).resolve().parent
if os.name=='nt' and not str(p).startswith('\\\\?\\'):p=Path('\\\\?\\'+str(p))
def read(n):return json.loads((p/n).read_bytes())
def sha(b):return hashlib.sha256(b).hexdigest()
checks=[]
def ck(n,b):
    if not b:raise AssertionError(n)
    checks.append(n)
for x in read('manifest.json')['files']:
    b=(p/x['path']).read_bytes();ck('manifest '+x['path'],len(b)==x['bytes'] and sha(b)==x['sha256'])
t=read('target.json');pred=read('predecessor-current-evidence.json');terms=[]
head=read('formal-readback.json')['head']
for row in pred:
    name=row['key'];target=read('predecessors/'+name+'/target.json');body=(p/('predecessors/'+name+'/proof-body.txt')).read_bytes().decode()
    ck(name+' exact actual frozen target',row['workspace']['target']==target)
    ck(name+' exact actual proof source',row['revision']['source']==body)
    tk=row['task'];rev=row['revision']
    ck(name+' current verified at export',tk['state']=='verified-lemma' and tk['current'] and tk['result']['acceptance_committed'])
    ck(name+' actual revision binding',tk['candidate']['revision_hash']==rev['hash'] and row['workspace']['workspace_id']==tk['candidate']['workspace_id'])
    ck(name+' same research head',row['workspace']['head']==tk['head']==head)
    ck(name+' five successful stages',len(tk['result']['stages'])==5 and all(s['run']['exit_code']==0 for s in tk['result']['stages']))
    ck(name+' standard axioms',set(tk['result']['actual_axiom_dependencies'])=={'Classical.choice','Quot.sound','propext'})
    terms.append(target['term'])
out=(p/'conclusion-term.txt').read_bytes().decode()
ck('exactly three complete literal antecedents and original conclusion',t['term']=='('+terms[0]+') →\n('+terms[1]+') →\n('+terms[2]+') →\n('+out+')')
prefix=terms[0][:terms[0].index('ContDiff ℝ N (Function.uncurry U)')]
ck('original quantifiers actual U jets and Omega',out.startswith(prefix))
ck('physical density without angular factor','withDensity (fun r => ENNReal.ofReal r)' in out and '2*Real.pi' not in out)
ck('a.e. actual L5/Omega link','((fun x : ℝ×ℝ => L5 U x.1 x.2)=ᵐ[phys] Oz)' in out)
ck('positive twice trace','+2*Tr' in out and '0≤Tr' in out)
ck('all actual norm members',all('MeasureTheory.MemLp '+n+' 2 phys' in out for n in ['Oz','AA','CC']))
ck('trusted source limits',len(t['imports'])<=8 and len(t['term'].encode())<=32768)
fr=(p/'FrozenBase.lean').read_bytes().decode();m=re.search(r'let raw : String := ("(?:[^"\\]|\\.)*")',fr)
ck('exact new frozen target',m is not None and json.loads(m.group(1))==t['term'])
c=(p/'Candidate.lean').read_bytes().decode();b=(p/'proof-body.txt').read_bytes().decode();a=c.index(':= by\n')+len(':= by\n');e=c.index('\nend BRKWorkspace',a)
ck('exact submitted body',c[a:e].rstrip('\n')=='\n'.join('  '+x for x in b.splitlines()))
ck('genuine bounded proof source',len(b.encode())<=65536 and not re.search(r'\b(sorry|admit|axiom|unsafe)\b',b) and 'IO.' not in b)
f=read('formal-readback.json');r=f['result'];idx=read('formal-index.json')
ck('new verified current at export',f['state']=='verified-lemma' and f['current'] and r['acceptance_committed'])
ck('task workspace revision binding',idx['task_id']==f['task_id'] and idx['revision_hash']==f['candidate']['revision_hash'] and idx['workspace_id']==f['candidate']['workspace_id'])
ck('five actual successful stages',len(r['stages'])==5 and all(x['run']['exit_code']==0 for x in r['stages']))
ck('actual standard axioms',set(r['actual_axiom_dependencies'])=={'Classical.choice','Quot.sound','propext'})
ck('generated source actual hash',sha(c.encode())==r['generated_source_sha256'])
ck('honest conditional certificate scope',idx['conditional_P02_join_formal'] and idx['external_certificate_chain_audited'] and all(idx[k] is False for k in ['unconditional_original_U_P02_replayed','actual_P02_complete_formal','all_Schwartz_P02_formal','actual_CT_formal','actual_S0_formal','whole_paper_formal']))
h=read('execution-history.json');ck('all proof runs retained',h['proof_task_count']==h['actual_explore_count']+1==len(h['proof_attempts']))
ck('preparation retained',len(h['preparations'])>=1)
ck('no host Lean or limit change',h['limits_unchanged'] and not h['host_lean_execution'])
ck('unknown model and parent costs retained',h['model_tokens'] is None and h['parent_cpu_seconds'] is None)
for row in h['source_log_records']:
    ck('actual history source '+row['attempt_id'],sha((p/row['source_path']).read_bytes())==row['source_sha256'])
    ck('actual history log '+row['attempt_id'],sha((p/row['log_path']).read_bytes())==row['log_sha256'])
au=read('independent-audit.json');ck('19 exact identities',au['passed'] and au['identity_count']==19)
ck('eight negative controls',len(au['negative_controls'])==8 and all(au['negative_controls'].values()))
rb=read('research-boundary-readback.json');ck('unchanged research head',rb['state']['head']==rb['contract']['head']==rb['frontier']['head']==head)
ck('five production roots open',len(rb['frontier']['debts'])==5 and all(x['status']=='not-individually-certified' for x in rb['frontier']['debts']))
ck('no consumers payments or settlement',not rb['state']['consumers'] and not rb['state']['payments'] and not rb['state']['verified_results'] and idx['new_payment']==0)
result={'passed':True,'check_count':len(checks),'checks':checks,'new_lean_runs':0,'fresh_online_current_check':False,
 'scope':'Exact conditional P02 join and separately accepted predecessor chain. No unconditional replay, all-Schwartz P02, CT/S0 or whole paper.'}
if args.output:args.output.write_bytes((json.dumps(result,ensure_ascii=False,indent=2)+'\n').encode())
print(json.dumps({'passed':True,'checks':len(checks),'new_lean_runs':0}))
