"""Offline byte, frozen-target and evidence checks; never invokes Lean."""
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
for row in read('manifest.json')['files']:
    b=(p/row['path']).read_bytes()
    ck('manifest '+row['path'],len(b)==row['bytes'] and hashlib.sha256(b).hexdigest()==row['sha256'])
target=read('target.json');f=(p/'FrozenBase.lean').read_bytes().decode()
m=re.search(r'let raw : String := ("(?:[^"\\]|\\.)*")',f)
ck('exact frozen original target',m is not None and json.loads(m.group(1))==target['term'])
body=(p/'proof-body.txt').read_bytes().decode();c=(p/'Candidate.lean').read_bytes().decode()
a=c.index(':= by\n')+len(':= by\n');b=c.index('\nend BRKWorkspace',a)
ck('exact generated proof wrapper',c[a:b].rstrip('\n')=='\n'.join('  '+l for l in body.splitlines()))
ck('no final proof placeholders or candidate IO',not re.search(r'\b(sorry|admit|axiom|unsafe)\b',body) and 'IO.' not in body)
tr=read('formal-readback.json');r=tr['result'];idx=read('formal-index.json')
ck('dated actual formal acceptance',tr['state']=='verified-lemma' and tr['current'] and r['acceptance_committed'])
ck('original workspace and revision',idx['workspace_id']==tr['candidate']['workspace_id']=='ws_ae6d0b3a34d3430ca53f27e71de04fde' and idx['revision_hash']==tr['candidate']['revision_hash'])
ck('formal current locator snapshot',idx['task_id']==tr['task_id']=='lean_111ba07d8c944927a609c72f9315d850')
ck('actual standard axioms',set(r['actual_axiom_dependencies'])=={'Classical.choice','Quot.sound','propext'})
ck('all five formal stages exit zero',len(r['stages'])==5 and all(x['run']['exit_code']==0 for x in r['stages']))
ck('actual generated source hash',hashlib.sha256(c.encode()).hexdigest()==r['generated_source_sha256'])
ck('source byte bound and original constants',len(body.encode())<=65536 and all(s in target['term'] for s in ['|chi r| ≤ C0','|deriv chi r| ≤ C1','sigma^2=1','let Cj : ℝ := Bf*I0+3*I0*E2']))
ck('no production settlement',not r['debt_settlement'] and r['consumer_binding_status']=='not-established')
prov=read('source-provenance.json')
ck('exact accepted submitted source',hashlib.sha256(body.encode()).hexdigest()==prov['accepted_submitted_source']['sha256'])
for row in read('artifact-hash-checks.json'):
    if row['bundle_path']:
        b=(p/row['bundle_path']).read_bytes()
        ck('actual artifact '+row['file'],len(b)==row['bytes'] and hashlib.sha256(b).hexdigest()==row['sha256'])
hist=read('execution-history.json');ts=hist['tasks'];rows=hist['source_and_logs']
ck('all 29 new tasks retained',len(ts)==len(rows)==29 and len({x['task_id'] for x in ts})==29)
ck('one actual formal acceptance',sum(x['state']=='verified-lemma' for x in ts)==1)
ck('diagnostic placeholders never formal',all(not x['contains_sorry'] or next(t for t in ts if t['task_id']==x['task_id'])['candidate']['mode']=='explore' for x in rows))
for row in rows:
    ck('history source '+row['label'],hashlib.sha256((p/row['source_path']).read_bytes()).hexdigest()==row['source_sha256'])
    ck('history log '+row['label'],hashlib.sha256((p/row['log_path']).read_bytes()).hexdigest()==row['log_sha256'])
ck('actual cost sum',abs(sum(x['result']['measured_user_cpu_seconds'] for x in ts)-hist['measured_completed_stage_user_cpu_seconds'])<1e-8)
ck('unknown model costs preserved',hist['model_tokens'] is None and hist['parent_cpu_seconds'] is None)
audit=read('independent-audit.json')
ck('22 exact symbolic recomputations',audit['count']==22 and all(x['result']=='exact-zero' for x in audit['checks']))
out={'passed':True,'check_count':len(checks),'checks':checks,'kind':'offline source and export audit','new_lean_runs':0,'fresh_online_current_check':False,
    'limits':['Saved current validity must be refreshed online before reuse.','This is not h, denominator, whole-paper, PDE or production settlement.']}
if args.output:args.output.write_text(json.dumps(out,ensure_ascii=False,indent=2)+'\n',encoding='utf-8',newline='\n')
print(json.dumps({'passed':True,'checks':len(checks),'new_lean_runs':0}))
