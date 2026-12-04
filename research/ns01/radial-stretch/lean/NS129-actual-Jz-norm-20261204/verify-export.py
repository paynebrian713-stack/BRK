"""Offline integrity and exact frozen-scope checks. Does not execute Lean."""
import argparse
import hashlib
import json
import os
from pathlib import Path
import re

parser=argparse.ArgumentParser()
parser.add_argument('--output',type=Path)
args=parser.parse_args()
p=Path(__file__).resolve().parent
if os.name=='nt' and not str(p).startswith('\\\\?\\'):
    p=Path('\\\\?\\'+str(p))
def read(n):return json.loads((p/n).read_bytes())
def sha(b):return hashlib.sha256(b).hexdigest()
checks=[]
def ck(n,b):
    if not b:raise AssertionError(n)
    checks.append(n)

for x in read('manifest.json')['files']:
    b=(p/x['path']).read_bytes()
    ck('manifest '+x['path'],len(b)==x['bytes'] and sha(b)==x['sha256'])
t=read('target.json')
fr=(p/'FrozenBase.lean').read_bytes().decode()
m=re.search(r'let raw : String := ("(?:[^"\\]|\\.)*")',fr)
ck('exact frozen target',m is not None and json.loads(m.group(1))==t['term'])
body=(p/'proof-body.txt').read_bytes().decode()
c=(p/'Candidate.lean').read_bytes().decode()
a=c.index(':= by\n')+len(':= by\n');b=c.index('\nend BRKWorkspace',a)
ck('exact submitted proof body',c[a:b].rstrip('\n')=='\n'.join('  '+x for x in body.splitlines()))
ck('genuine proof and original source cap',len(body.encode())<=65536 and not re.search(r'\b(sorry|admit|axiom|unsafe)\b',body) and 'IO.' not in body)
f=read('formal-readback.json');r=f['result'];i=read('formal-index.json')
ck('dated formal acceptance',f['state']=='verified-lemma' and f['current'] and r['acceptance_committed'])
ck('immutable source and task',i['task_id']==f['task_id'] and i['revision_hash']==f['candidate']['revision_hash'])
ck('actual J_z workspace',i['workspace_id']==f['candidate']['workspace_id']=='ws_c51f5eb6225c412cbce1c00f5f9982a4')
ck('five successful stages',len(r['stages'])==5 and all(x['run']['exit_code']==0 for x in r['stages']))
ck('actual standard axioms',set(r['actual_axiom_dependencies'])=={'Classical.choice','Quot.sound','propext'})
ck('generated source hash',sha(c.encode())==r['generated_source_sha256'])
ck('original cutoff and parameters',all(x in t['term'] for x in ['ContDiff ℝ 1 chi','|chi r| ≤ C0','|deriv chi r| ≤ C1','sigma^2=1','d≤a']))
ck('actual measure and repeated derivative',all(x in t['term'] for x in ['radial.prod MeasureTheory.volume','-deriv (F d gamma sigma r) z','deriv (J d gamma sigma r) z']))
ck('original constants and exact powers',all(x in t['term'] for x in ['(C0^2*b^2/2)*((Real.log b)^2-Real.log b+1/2)','Real.sqrt (C0^2*(3*I0)/2+15*I0*Lg)','d^12*(3*I0)','*d^10+15*I0*Lg','≤|gamma| *CJz']))
ck('no production settlement',not r['debt_settlement'] and r['consumer_binding_status']=='not-established')
for x in read('artifact-hash-checks.json'):
    if x.get('bundle_path'):
        b=(p/x['bundle_path']).read_bytes()
        ck('actual artifact '+x['file'],len(b)==x['bytes'] and sha(b)==x['sha256'])
h=read('execution-history.json')
ck('all proof tasks unique',len(h['tasks'])==h['proof_task_count']==3 and len({x['task_id'] for x in h['tasks']})==3)
ck('all attempts retained',len(h['proof_attempts'])==4 and len(h['source_and_logs'])==4)
ck('one formal result',sum(x['state']=='verified-lemma' for x in h['tasks'])==1)
for row in h['source_and_logs']:
    for k in ['source','log']:
        ck('history '+k+' '+row['attempt_id'],sha((p/row[k+'_path']).read_bytes())==row[k+'_sha256'])
ck('interruption preserved with unknown measured cost',len(h['unknown_cpu_attempts'])==1 and h['measured_total_user_cpu_seconds'] is None)
ck('unknown model and parent costs',h['model_tokens'] is None and h['parent_cpu_seconds'] is None)
ck('preparation retained',h['preparation']['state']=='goal-prepared' and not h['preparation']['result']['acceptance_committed'])
au=read('independent-audit.json')
ck('25 exact symbolic checks',au['passed'] and au['identity_count']==25)
ck('three explicit error controls',len(au['negative_controls'])==3 and all(au['negative_controls'].values()))
boundary=read('research-boundary-readback.json')
ck('same production head',boundary['state']['head']==boundary['contract']['head']==boundary['frontier']['head']==f['head'])
ck('no production payment or consumer',not boundary['state']['payments'] and not boundary['state']['consumers'] and not boundary['state']['verified_results'])
ck('five roots still open',len(boundary['frontier']['debts'])==5 and all(x['status']=='not-individually-certified' for x in boundary['frontier']['debts']))
out={'passed':True,'check_count':len(checks),'checks':checks,'new_lean_runs':0,'fresh_online_current_check':False,
     'scope':'Actual J_z original C_Jz only; no full T, whole-paper Lean or production settlement.'}
if args.output:args.output.write_bytes((json.dumps(out,ensure_ascii=False,indent=2)+'\n').encode())
print(json.dumps({'passed':True,'checks':len(checks),'new_lean_runs':0}))
