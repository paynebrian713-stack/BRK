"""Offline bytes and compact physical L2 scope checks; does not execute Lean."""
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
t=read('target.json');old=read('predecessor-target.json')
ck('same exact input and predecessor conclusions',t['term'].startswith(old['term'].rstrip()+' ∧\n'))
ck('same seven imports',t['imports']==old['imports'] and len(t['imports'])==7)
fr=(p/'FrozenBase.lean').read_bytes().decode();m=re.search(r'let raw : String := ("(?:[^"\\]|\\.)*")',fr)
ck('actual frozen extended goal',m is not None and json.loads(m.group(1))==t['term'])
c=(p/'Candidate.lean').read_bytes().decode();b=(p/'proof-body.txt').read_bytes().decode()
a=c.index(':= by\n')+len(':= by\n');e=c.index('\nend BRKWorkspace',a)
ck('exact submitted body',c[a:e].rstrip('\n')=='\n'.join('  '+x for x in b.splitlines()))
prior=(p/'predecessor-proof-body.txt').read_bytes().decode()
ck('full predecessor proof replay',prior.rstrip().removesuffix('exact ⟨iFL,iFA,iFC,iTrace,energy,aPos,cPos,tPos,bound⟩')==b.split('refine ⟨iFL,iFA,iFC,iTrace,energy,aPos,cPos,tPos,bound,?_⟩')[0])
ck('bounded genuine source',len(b.encode())<=65536 and not re.search(r'\b(sorry|admit|axiom|unsafe)\b',b) and 'IO.' not in b)
f=read('formal-readback.json');r=f['result'];idx=read('formal-index.json')
ck('actual accepted result',f['state']=='verified-lemma' and f['current'] and r['acceptance_committed'])
ck('same task and revision',idx['task_id']==f['task_id'] and idx['revision_hash']==f['candidate']['revision_hash'])
ck('actual physical L2 workspace',idx['workspace_id']==f['candidate']['workspace_id']=='ws_e046883c6d254c90bb1aa67d7db1763f')
ck('five successful stages',len(r['stages'])==5 and all(x['run']['exit_code']==0 for x in r['stages']))
ck('actual standard axioms',set(r['actual_axiom_dependencies'])=={'Classical.choice','Quot.sound','propext'})
ck('actual generated source',sha(c.encode())==r['generated_source_sha256'])
ck('actual physical measure and norm',all(x in t['term'] for x in ['withDensity (fun r => ENNReal.ofReal r)','radial.prod MeasureTheory.volume','MeasureTheory.eLpNorm f 2 phys','MeasureTheory.MemLp LL 2 phys','MeasureTheory.MemLp AA 2 phys','MeasureTheory.MemLp CC 2 phys','n2 LL^2=Lsq','n2 AA^2=Asq','n2 CC^2=Csq','n2 CC≤n2 LL/Real.sqrt 8']))
ck('physical bridge scope explicit',idx['compact_global_energy_formal'] and idx['Lp_norm_transport_formal'] and idx['physical_sqrt8_bound_formal'] and not idx['actual_U_binding_formal'] and not idx['actual_Omega_binding_formal'] and not idx['actual_CT_formal'] and not idx['actual_S0_formal'] and not idx['whole_paper_formal'])
ck('no production settlement',not r['debt_settlement'] and r['consumer_binding_status']=='not-established')
for x in read('artifact-hash-checks.json'):
    if x.get('bundle_path'):
        v=(p/x['bundle_path']).read_bytes();ck('artifact '+x['file'],len(v)==x['bytes'] and sha(v)==x['sha256'])
h=read('execution-history.json')
ck('all three proof tasks retained',len(h['tasks'])==h['proof_task_count']==3 and len({x['task_id'] for x in h['tasks']})==3)
ck('one formal acceptance',sum(x['state']=='verified-lemma' for x in h['tasks'])==1)
ck('one actual preparation',len(h['preparations'])==1 and h['preparations'][0]['state']=='goal-prepared')
for row in h['source_and_logs']:
    for k in ['source','log']:ck('history '+k+' '+row['attempt_id'],sha((p/row[k+'_path']).read_bytes())==row[k+'_sha256'])
ck('all attempts retained',len(h['source_and_logs'])==len(h['proof_attempts']))
ck('unknown model/parent cost',h['model_tokens'] is None and h['parent_cpu_seconds'] is None)
au=read('independent-audit.json')
ck('58 finite exact identities',au['passed'] and au['identity_count']==58)
ck('five error controls',len(au['negative_controls'])==5 and all(au['negative_controls'].values()))
rb=read('research-boundary-readback.json')
ck('same research head',rb['state']['head']==rb['contract']['head']==rb['frontier']['head']==f['head'])
ck('five roots remain open',len(rb['frontier']['debts'])==5 and all(x['status']=='not-individually-certified' for x in rb['frontier']['debts']))
ck('no production consumer/payment',not rb['state']['consumers'] and not rb['state']['payments'] and not rb['state']['verified_results'])
out={'passed':True,'check_count':len(checks),'checks':checks,'new_lean_runs':0,'fresh_online_current_check':False,
 'scope':'Compact C1 jets with axial L2 envelope: actual physical L2 transport and sqrt8 bound; original angular U/Omega, C_T/S0 and whole-paper binding remain open.'}
if args.output:args.output.write_bytes((json.dumps(out,ensure_ascii=False,indent=2)+'\n').encode())
print(json.dumps({'passed':True,'checks':len(checks),'new_lean_runs':0}))
