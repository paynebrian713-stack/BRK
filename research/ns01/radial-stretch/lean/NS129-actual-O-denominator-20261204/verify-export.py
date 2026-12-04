"""Offline byte and exact-scope checks. No Lean execution or online validity refresh."""
from pathlib import Path
import json,hashlib,re,argparse,os
ap=argparse.ArgumentParser();ap.add_argument('--output',type=Path);args=ap.parse_args()
p=Path(__file__).resolve().parent
if os.name=='nt' and not str(p).startswith('\\\\?\\'):p=Path('\\\\?\\'+str(p))
def read(n):return json.loads((p/n).read_bytes())
checks=[]
def ck(n,b):assert b,n;checks.append({'check':n,'passed':True})
for x in read('manifest.json')['files']:
    b=(p/x['path']).read_bytes()
    ck('manifest '+x['path'],len(b)==x['bytes'] and hashlib.sha256(b).hexdigest()==x['sha256'])
t=read('target.json');f=(p/'FrozenBase.lean').read_bytes().decode()
m=re.search(r'let raw : String := ("(?:[^"\\]|\\.)*")',f)
ck('exact frozen actual target',m is not None and json.loads(m.group(1))==t['term'])
body=(p/'proof-body.txt').read_bytes().decode();c=(p/'Candidate.lean').read_bytes().decode()
a=c.index(':= by\n')+len(':= by\n');b=c.index('\nend BRKWorkspace',a)
ck('exact generated wrapper',c[a:b].rstrip('\n')=='\n'.join('  '+x for x in body.splitlines()))
ck('actual proof has no placeholders or candidate IO',not re.search(r'\b(sorry|admit|axiom|unsafe)\b',body) and 'IO.' not in body)
tr=read('formal-readback.json');r=tr['result'];idx=read('formal-index.json')
ck('dated formal acceptance',tr['state']=='verified-lemma' and tr['current'] and r['acceptance_committed'])
ck('original actual O/D workspace',idx['workspace_id']==tr['candidate']['workspace_id']=='ws_a6e61011bc124ba3b88f60435766cb13')
ck('immutable task/revision',idx['task_id']==tr['task_id'] and idx['revision_hash']==tr['candidate']['revision_hash'])
ck('actual standard axioms',set(r['actual_axiom_dependencies'])=={'Classical.choice','Quot.sound','propext'})
ck('five formal stages succeeded',len(r['stages'])==5 and all(x['run']['exit_code']==0 for x in r['stages']))
ck('generated source hash',hashlib.sha256(c.encode()).hexdigest()==r['generated_source_sha256'])
ck('original quantifiers and measure',all(x in t['term'] for x in ['Function.Even rho','|chi r| ≤ C0','|deriv chi r| ≤ C1','sigma^2=1','d≤a','radial.prod MeasureTheory.volume']))
ck('physical axis extension and actual derivative',all(x in t['term'] for x in ['if r=0 then 0 else -L5 y r z','deriv (Omega x.1) x.2','MeasureTheory.MemLp Oz 2 mu ∧ 0<O']))
ck('actual derivative denominator',all(x in t['term'] for x in ['deriv (fun r : ℝ => J r x.2) x.1','deriv (J x.1) x.2','eps*((MeasureTheory.eLpNorm jr 2 mu).toReal+(MeasureTheory.eLpNorm jz 2 mu).toReal)*O']))
ck('original nonzero/calibrated amplitude',all(x in t['term'] for x in ['gamma ≠ 0 → 0<D eps','gamma=eps/(2*C0) → 0<D eps','2*gamma*d^8/((1/8:ℝ)^2+d^2)']))
ck('source limit unchanged',len(body.encode())<=65536)
ck('no production settlement',not r['debt_settlement'] and r['consumer_binding_status']=='not-established')
prov=read('source-provenance.json')
ck('exact immutable source',hashlib.sha256(body.encode()).hexdigest()==prov['accepted_submitted_source']['sha256'])
for row in read('artifact-hash-checks.json'):
    if row['bundle_path']:
        b=(p/row['bundle_path']).read_bytes();ck('artifact '+row['file'],len(b)==row['bytes'] and hashlib.sha256(b).hexdigest()==row['sha256'])
h=read('execution-history.json');ts=h['tasks'];rows=h['source_and_logs']
ck('all actual proof tasks retained',len(ts)==len(rows)==h['proof_task_count'] and len({x['task_id'] for x in ts})==len(ts))
ck('one accepted proof record',sum(x['state']=='verified-lemma' for x in ts)==1)
for row in rows:
    for key in ['source','log']:
        ck('history '+key+' '+row['label'],hashlib.sha256((p/row[key+'_path']).read_bytes()).hexdigest()==row[key+'_sha256'])
    if row['contains_sorry'] or row['contains_candidate_io']:
        ck('diagnostics only '+row['label'],next(x for x in ts if x['task_id']==row['task_id'])['candidate']['mode']=='explore')
ck('actual completed CPU sum',abs(sum(x['result']['measured_user_cpu_seconds'] for x in ts)+h['preparation']['result']['measured_user_cpu_seconds']-h['measured_completed_stage_user_cpu_seconds'])<1e-8)
ck('unknown costs retained',h['model_tokens'] is None and h['parent_cpu_seconds'] is None)
au=read('independent-audit.json');ck('21 exact recomputations',au['count']==21 and all(x['result']=='exact-zero' for x in au['checks']))
out={'passed':True,'check_count':len(checks),'checks':checks,'new_lean_runs':0,'fresh_online_current_check':False,
     'scope':'Actual O and Dε only; not M/lambda budgets, full minimax, whole paper, PDE or production settlement.'}
if args.output:args.output.write_text(json.dumps(out,ensure_ascii=False,indent=2)+'\n',encoding='utf-8',newline='\n')
print(json.dumps({'passed':True,'checks':len(checks),'new_lean_runs':0}))
