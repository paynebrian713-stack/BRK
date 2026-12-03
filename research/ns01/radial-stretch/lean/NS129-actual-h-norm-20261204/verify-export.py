"""Offline byte and scope checks. Does not execute Lean or refresh validity."""
from pathlib import Path
import json,hashlib,re,argparse,os
ap=argparse.ArgumentParser();ap.add_argument('--output',type=Path);args=ap.parse_args()
p=Path(__file__).resolve().parent
if os.name=='nt' and not str(p).startswith('\\\\?\\'):p=Path('\\\\?\\'+str(p))
def read(n):return json.loads((p/n).read_bytes())
checks=[]
def ck(n,b):
    assert b,n
    checks.append({'check':n,'passed':True})
for x in read('manifest.json')['files']:
    b=(p/x['path']).read_bytes()
    ck('manifest '+x['path'],len(b)==x['bytes'] and hashlib.sha256(b).hexdigest()==x['sha256'])
t=read('target.json');f=(p/'FrozenBase.lean').read_bytes().decode()
m=re.search(r'let raw : String := ("(?:[^"\\]|\\.)*")',f)
ck('exact frozen original goal',m is not None and json.loads(m.group(1))==t['term'])
body=(p/'proof-body.txt').read_bytes().decode();c=(p/'Candidate.lean').read_bytes().decode()
a=c.index(':= by\n')+len(':= by\n');b=c.index('\nend BRKWorkspace',a)
ck('exact generated wrapper',c[a:b].rstrip('\n')=='\n'.join('  '+x for x in body.splitlines()))
ck('actual proof without placeholders or candidate IO',not re.search(r'\b(sorry|admit|axiom|unsafe)\b',body) and 'IO.' not in body)
tr=read('formal-readback.json');r=tr['result'];idx=read('formal-index.json')
ck('dated formal acceptance snapshot',tr['state']=='verified-lemma' and tr['current'] and r['acceptance_committed'])
ck('original actual h workspace','ws_1b4b1df9948a47d0908eb19b3e2133b5'==tr['candidate']['workspace_id']==idx['workspace_id'])
ck('immutable formal binding',idx['task_id']==tr['task_id'] and idx['revision_hash']==tr['candidate']['revision_hash'])
ck('standard actual axioms',set(r['actual_axiom_dependencies'])=={'Classical.choice','Quot.sound','propext'})
ck('five formal stages exit zero',len(r['stages'])==5 and all(s['run']['exit_code']==0 for s in r['stages']))
ck('generated source hash',hashlib.sha256(c.encode()).hexdigest()==r['generated_source_sha256'])
ck('original signed cutoff and scale',all(x in t['term'] for x in ['|chi r| ≤ C0','|deriv chi r| ≤ C1','sigma^2=1','(d^4)⁻¹','radial.prod MeasureTheory.volume']))
ck('original Ch and positivity threshold',all(x in t['term'] for x in ['m*E3+(C0^2/8)*KDV+(C0^2/32)*Z+(C0^2/8)*KB','max 1 (2*Ch/m)','gamma ≠ 0']))
ck('unchanged source byte limit',len(body.encode())<=65536)
ck('no production settlement',not r['debt_settlement'] and r['consumer_binding_status']=='not-established')
prov=read('source-provenance.json')
ck('exact submitted source',hashlib.sha256(body.encode()).hexdigest()==prov['accepted_submitted_source']['sha256'])
for row in read('artifact-hash-checks.json'):
    if row['bundle_path']:
        b=(p/row['bundle_path']).read_bytes()
        ck('actual artifact '+row['file'],len(b)==row['bytes'] and hashlib.sha256(b).hexdigest()==row['sha256'])
h=read('execution-history.json');ts=h['tasks'];rows=h['source_and_logs']
ck('all recorded proof executions retained',len(ts)==len(rows)==h['proof_task_count'] and len({x['task_id'] for x in ts})==len(ts))
ck('one formal acceptance',sum(x['state']=='verified-lemma' for x in ts)==1)
ck('all placeholders and IO are Explore only',all((not x['contains_sorry'] and not x['contains_candidate_io']) or next(y for y in ts if y['task_id']==x['task_id'])['candidate']['mode']=='explore' for x in rows))
for row in rows:
    for field in ['source','log']:
        ck('history '+field+' '+row['label'],hashlib.sha256((p/row[field+'_path']).read_bytes()).hexdigest()==row[field+'_sha256'])
ck('actual completed CPU sum',abs(sum(x['result']['measured_user_cpu_seconds'] for x in ts)+h['preparation']['result']['measured_user_cpu_seconds']-h['measured_completed_stage_user_cpu_seconds'])<1e-8)
ck('unknown model and parent costs retained',h['model_tokens'] is None and h['parent_cpu_seconds'] is None)
au=read('independent-audit.json')
ck('29 exact recomputations',au['count']==29 and all(x['result']=='exact-zero' for x in au['checks']))
out={'passed':True,'check_count':len(checks),'checks':checks,'new_lean_runs':0,'fresh_online_current_check':False,
     'scope':'Offline export checks for actual h only; not full denominator, whole paper, PDE or production acceptance.'}
if args.output:args.output.write_text(json.dumps(out,ensure_ascii=False,indent=2)+'\n',encoding='utf-8',newline='\n')
print(json.dumps({'passed':True,'checks':len(checks),'new_lean_runs':0}))
