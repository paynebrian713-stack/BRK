"""Offline byte and frozen-scope checks; no Lean run and no online refresh."""
from pathlib import Path
import os,json,re,hashlib,argparse
ap=argparse.ArgumentParser();ap.add_argument('--output',type=Path);args=ap.parse_args()
p=Path(__file__).resolve().parent
if os.name=='nt' and not str(p).startswith('\\\\?\\'):p=Path('\\\\?\\'+str(p))
def read(n):return json.loads((p/n).read_bytes())
checks=[]
def ck(name,b):assert b,name;checks.append(name)
def sha(b):return hashlib.sha256(b).hexdigest()
for x in read('manifest.json')['files']:
    b=(p/x['path']).read_bytes();ck('manifest '+x['path'],len(b)==x['bytes'] and sha(b)==x['sha256'])
t=read('target.json');f=(p/'FrozenBase.lean').read_bytes().decode()
m=re.search(r'let raw : String := ("(?:[^"\\]|\\.)*")',f)
ck('exact frozen goal',m is not None and json.loads(m.group(1))==t['term'])
body=(p/'proof-body.txt').read_bytes().decode();c=(p/'Candidate.lean').read_bytes().decode()
a=c.index(':= by\n')+len(':= by\n');b=c.index('\nend BRKWorkspace',a)
ck('exact generated proof body',c[a:b].rstrip('\n')=='\n'.join('  '+x for x in body.splitlines()))
ck('genuine proof without placeholders/IO',not re.search(r'\b(sorry|admit|axiom|unsafe)\b',body) and 'IO.' not in body)
ck('original source limit',len(body.encode())<=65536)
tr=read('formal-readback.json');r=tr['result'];idx=read('formal-index.json')
ck('dated formal acceptance',tr['state']=='verified-lemma' and tr['current'] and r['acceptance_committed'])
ck('same immutable task and source',idx['task_id']==tr['task_id'] and idx['revision_hash']==tr['candidate']['revision_hash'])
ck('actual M/lambda/K workspace',idx['workspace_id']==tr['candidate']['workspace_id']=='ws_f6db2026f84c4d5f97d9bdf984bc71d2')
ck('five actual successful stages',len(r['stages'])==5 and all(x['run']['exit_code']==0 for x in r['stages']))
ck('actual standard axioms',set(r['actual_axiom_dependencies'])=={'Classical.choice','Quot.sound','propext'})
ck('generated source hash',sha(c.encode())==r['generated_source_sha256'])
ck('original signed cutoff domain',all(x in t['term'] for x in ['ContDiff ℝ 1 chi','|chi r| ≤ C0','|deriv chi r| ≤ C1','sigma^2=1','d≤a']))
ck('actual measure and functions',all(x in t['term'] for x in ['radial.prod MeasureTheory.volume','-deriv (F d gamma sigma r) z','x.1^2*F d gamma sigma x.1 x.2']))
ck('actual norms and lambda',all(x in t['term'] for x in ['MeasureTheory.eLpNorm p 2 mu','Real.sqrt (NF d gamma sigma*NJ d gamma sigma)','MeasureTheory.MemLp (Gam d gamma sigma) ⊤ mu']))
ck('original constants',all(x in t['term'] for x in ['(C0^2*b^2/2)*((Real.log b)^2-Real.log b+1/2)','Real.sqrt (C0^2*I0/2+I0*Lg)','Real.sqrt (C0^2*I0/2+3*I0*Lg)','Real.sqrt (CF*CJ)']))
ck('original calibration and K formula',all(x in t['term'] for x in ['gamma=eps/(2*C0)','max 0 ((2/3)*Real.log (c0*CL))','Real.exp (max ((3/2)*(S0+Cs)) (3*Cs))','max 1 (Real.log 4)≤S0','(2/3)*Real.log K-Cs']))
ck('no production settlement',not r['debt_settlement'] and r['consumer_binding_status']=='not-established')
for row in read('artifact-hash-checks.json'):
    if row.get('bundle_path'):
        b=(p/row['bundle_path']).read_bytes();ck('artifact '+row['file'],len(b)==row['bytes'] and sha(b)==row['sha256'])
h=read('execution-history.json');rows=h['source_and_logs'];ts=h['tasks']
ck('all actual proof tasks retained',len(ts)==len(rows)==h['proof_task_count'] and len({x['task_id'] for x in ts})==len(ts))
ck('one formal proof accepted',sum(x['state']=='verified-lemma' for x in ts)==1)
for row in rows:
    for key in ['source','log']:
        ck('history '+key+' '+row['label'],sha((p/row[key+'_path']).read_bytes())==row[key+'_sha256'])
    if row['contains_sorry'] or row['contains_candidate_io']:
        ck('diagnostics only '+row['label'],next(x for x in ts if x['task_id']==row['task_id'])['candidate']['mode']=='explore')
ck('both actual preparations retained',len(h['preparations'])==2 and {x['state'] for x in h['preparations']}=={'unverified','goal-prepared'})
cpu=sum(x['result']['measured_user_cpu_seconds'] for x in ts+h['preparations'])
ck('actual completed CPU sum',abs(cpu-h['measured_completed_stage_user_cpu_seconds'])<1e-8)
ck('unknown cost retained',h['model_tokens'] is None and h['parent_cpu_seconds'] is None)
au=read('independent-audit.json')
ck('18 independent exact identities',au['count']==18 and all(x['result']=='exact-zero' for x in au['checks']))
out={'passed':True,'check_count':len(checks),'checks':checks,'new_lean_runs':0,'fresh_online_current_check':False,
     'scope':'Actual M/lambda budgets and uniform K choice only; no full T, whole minimax, PDE or production settlement.'}
if args.output:args.output.write_text(json.dumps(out,ensure_ascii=False,indent=2)+'\n',encoding='utf-8',newline='\n')
print(json.dumps({'passed':True,'checks':len(checks),'new_lean_runs':0}))
