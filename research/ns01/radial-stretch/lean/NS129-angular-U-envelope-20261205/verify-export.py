"""Offline exported bytes and exact original U envelope scope; no Lean execution."""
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
t=read('target.json');old=read('predecessor-jets-target.json')
prefix=old['term'][:old['term'].index('let L5')]+old['term'][old['term'].index('∀ rho'):old['term'].index('let Omega')]
ck('original quantifiers and actual U jet definitions',t['term'].startswith(prefix))
ck('trusted imports within actual cap',len(t['imports'])<=8)
fr=(p/'FrozenBase.lean').read_bytes().decode();m=re.search(r'let raw : String := ("(?:[^"\\]|\\.)*")',fr)
ck('exact frozen target',m is not None and json.loads(m.group(1))==t['term'])
c=(p/'Candidate.lean').read_bytes().decode();b=(p/'proof-body.txt').read_bytes().decode();a=c.index(':= by\n')+len(':= by\n');e=c.index('\nend BRKWorkspace',a)
ck('exact submitted body',c[a:e].rstrip('\n')=='\n'.join('  '+x for x in b.splitlines()))
ck('bounded genuine source',len(b.encode())<=65536 and not re.search(r'\b(sorry|admit|axiom|unsafe)\b',b) and 'IO.' not in b)
f=read('formal-readback.json');r=f['result'];idx=read('formal-index.json')
ck('accepted current at export',f['state']=='verified-lemma' and f['current'] and r['acceptance_committed'])
ck('actual task revision and workspace',idx['task_id']==f['task_id'] and idx['revision_hash']==f['candidate']['revision_hash'] and idx['workspace_id']==f['candidate']['workspace_id'])
ck('five successful stages',len(r['stages'])==5 and all(x['run']['exit_code']==0 for x in r['stages']))
ck('actual standard axioms',set(r['actual_axiom_dependencies'])=={'Classical.choice','Quot.sound','propext'})
ck('actual generated source',sha(c.encode())==r['generated_source_sha256'])
ck('C chosen before all radii and heights',t['term'].index('∃ C')<t['term'].index('∀ r ∈ Set.Icc'))
ck('explicit nonnegative actual L2 envelope',all(x in t['term'] for x in ['2048*C*Real.exp 4*(1+z^2)^3*Real.exp (-(z^2))','1≤C','0≤W z','MeasureTheory.MemLp W 2 MeasureTheory.volume']))
ck('all six actual jet bounds',all('|'+x+' r z|≤W z' in t['term'] for x in ['p','q','pr','pz','qr','qz']))
ck('no envelope assumption',t['term'].index('MeasureTheory.MemLp')>t['term'].index('∃ C'))
ck('honest remaining scope',idx['actual_U_axial_L2_envelope_formal'] and idx['actual_six_jet_domination_formal'] and all(idx[k] is False for k in ['physical_norm_replayed','actual_P02_complete_formal','actual_CT_formal','actual_S0_formal','whole_paper_formal']))
h=read('execution-history.json');ck('all actual runs retained',h['proof_task_count']==h['actual_explore_count']+1==len(h['proof_attempts']))
ck('actual preparation exists',len(h['preparations'])>=1)
ck('no host execution or limit change',h['limits_unchanged'] and not h['host_lean_execution'])
ck('unknown model and parent costs',h['model_tokens'] is None and h['parent_cpu_seconds'] is None)
au=read('independent-audit.json');ck('31 exact identities',au['passed'] and au['identity_count']==31)
ck('three coefficient certificates',len(au['nonnegative_polynomial_certificates'])==3 and all(x['passed'] for x in au['nonnegative_polynomial_certificates'].values()))
ck('six negative controls',len(au['negative_controls'])==6 and all(au['negative_controls'].values()))
rb=read('research-boundary-readback.json');ck('unchanged production head',rb['state']['head']==rb['contract']['head']==rb['frontier']['head']==f['head'])
ck('five production roots open',len(rb['frontier']['debts'])==5 and all(x['status']=='not-individually-certified' for x in rb['frontier']['debts']))
ck('no consumer or payment settlement',not rb['state']['consumers'] and not rb['state']['payments'] and not rb['state']['verified_results'])
out={'passed':True,'check_count':len(checks),'checks':checks,'new_lean_runs':0,'fresh_online_current_check':False,
 'scope':'Original six actual U jets have one nonnegative axial L2 envelope; complete physical P02/CT/S0 and whole paper remain open.'}
if args.output:args.output.write_bytes((json.dumps(out,ensure_ascii=False,indent=2)+'\n').encode())
print(json.dumps({'passed':True,'checks':len(checks),'new_lean_runs':0}))
