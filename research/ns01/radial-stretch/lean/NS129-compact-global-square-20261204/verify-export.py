"""Offline integrity and finite-goal scope checks; does not execute Lean."""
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
t=read('target.json');old=read('target-v1.json')
ck('same mathematical target after import correction',t['term']==old['term'] and len(t['imports'])==7 and len(old['imports'])==6)
fr=(p/'FrozenBase.lean').read_bytes().decode();m=re.search(r'let raw : String := ("(?:[^"\\]|\\.)*")',fr)
ck('actual frozen goal',m is not None and json.loads(m.group(1))==t['term'])
c=(p/'Candidate.lean').read_bytes().decode();b=(p/'proof-body.txt').read_bytes().decode()
a=c.index(':= by\n')+len(':= by\n');e=c.index('\nend BRKWorkspace',a)
ck('exact submitted body',c[a:e].rstrip('\n')=='\n'.join('  '+x for x in b.splitlines()))
ck('bounded genuine source',len(b.encode())<=65536 and not re.search(r'\b(sorry|admit|axiom|unsafe)\b',b) and 'IO.' not in b)
f=read('formal-readback.json');r=f['result'];idx=read('formal-index.json')
ck('dated actual acceptance',f['state']=='verified-lemma' and f['current'] and r['acceptance_committed'])
ck('same task and revision',idx['task_id']==f['task_id'] and idx['revision_hash']==f['candidate']['revision_hash'])
ck('actual compact-global workspace',idx['workspace_id']==f['candidate']['workspace_id']=='ws_56638bdac4ce4aed959c32ca616add6e')
ck('five actual successful stages',len(r['stages'])==5 and all(x['run']['exit_code']==0 for x in r['stages']))
ck('actual standard axioms',set(r['actual_axiom_dependencies'])=={'Classical.choice','Quot.sound','propext'})
ck('actual generated source',sha(c.encode())==r['generated_source_sha256'])
ck('actual derivatives and compatibility',all(s in t['term'] for s in ['deriv (fun s : ℝ => p s z) r','deriv (p r) z','deriv (fun s : ℝ => q s z) r','deriv (q r) z','pz r z=qr r z']))
ck('original support/axis/envelope interface',all(x in t['term'] for x in ['0<R','MeasureTheory.MemLp W 2 MeasureTheory.volume','p 0 z=0','R≤r','Set.Icc 0 R','|pr r z|≤W z','Set.Ioi (0:ℝ)','8*Csq≤Lsq']))
ck('compact global scope remains explicit',idx['compact_global_energy_formal'] is True and idx['actual_U_binding_formal'] is False and idx['Lp_norm_transport_formal'] is False and idx['actual_CT_formal'] is False and idx['whole_paper_formal'] is False)
ck('no production settlement',not r['debt_settlement'] and r['consumer_binding_status']=='not-established')
for x in read('artifact-hash-checks.json'):
 if x.get('bundle_path'):
  v=(p/x['bundle_path']).read_bytes();ck('artifact '+x['file'],len(v)==x['bytes'] and sha(v)==x['sha256'])
h=read('execution-history.json')
ck('all actual tasks retained',len(h['tasks'])==h['proof_task_count'] and len({x['task_id'] for x in h['tasks']})==len(h['tasks']))
ck('one actual formal result',sum(x['state']=='verified-lemma' for x in h['tasks'])==1)
ck('all actual preparations retained',len(h['preparations'])==2 and all(x['state']=='goal-prepared' for x in h['preparations']))
for row in h['source_and_logs']:
 for k in ['source','log']:ck('history '+k+' '+row['attempt_id'],sha((p/row[k+'_path']).read_bytes())==row[k+'_sha256'])
ck('all attempts retained',len(h['source_and_logs'])==len(h['proof_attempts']))
ck('unknown model/parent cost',h['model_tokens'] is None and h['parent_cpu_seconds'] is None)
au=read('independent-audit.json')
ck('54 finite exact checks',au['passed'] and au['identity_count']==54)
ck('five explicit error controls',len(au['negative_controls'])==5 and all(au['negative_controls'].values()))
rb=read('research-boundary-readback.json')
ck('same research head',rb['state']['head']==rb['contract']['head']==rb['frontier']['head']==f['head'])
ck('five roots remain open',len(rb['frontier']['debts'])==5 and all(x['status']=='not-individually-certified' for x in rb['frontier']['debts']))
ck('no production consumer or payment',not rb['state']['consumers'] and not rb['state']['payments'] and not rb['state']['verified_results'])
out={'passed':True,'check_count':len(checks),'checks':checks,'new_lean_runs':0,'fresh_online_current_check':False,
 'scope':'Compact radial C1 jets with L2 axial envelope: global weighted energy only; actual U, Lp transport and C_T/whole-paper binding remain unaccepted.'}
if args.output:args.output.write_bytes((json.dumps(out,ensure_ascii=False,indent=2)+'\n').encode())
print(json.dumps({'passed':True,'checks':len(checks),'new_lean_runs':0}))
