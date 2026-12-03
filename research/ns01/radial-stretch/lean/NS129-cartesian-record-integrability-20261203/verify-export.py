"""Read-only byte/definition checks. This neither executes Lean nor issues a certificate."""
from pathlib import Path
import argparse
import hashlib
import json
import re
import textwrap
import os

ap=argparse.ArgumentParser()
ap.add_argument('--repo',type=Path,required=True)
ap.add_argument('--output',type=Path,required=True)
args=ap.parse_args()
base=Path(__file__).resolve().parent
if os.name=='nt' and not str(base).startswith('\\\\?\\'):
    base=Path('\\\\?\\'+str(base))
checks=[]
def check(name,value):
    assert value,name
    checks.append({'name':name,'passed':True})
def read(name):return json.loads((base/name).read_text(encoding='utf-8'))
manifest=read('manifest.json')
for row in manifest['files']:
    data=(base/row['path']).read_bytes()
    check('bundle '+row['path'],hashlib.sha256(data).hexdigest()==row['sha256'] and len(data)==row['bytes'])
prov=read('source-provenance.json')
for row in prov['sources']:
    data=(args.repo/row['path']).read_bytes()
    git=hashlib.sha1(b'blob '+str(len(data)).encode()+b'\0'+data).hexdigest()
    check('pinned source '+row['path'],git==row['git_blob'] and hashlib.sha256(data).hexdigest()==row['sha256'])
target=read('target.json')
frozen=(base/'FrozenBase.lean').read_text(encoding='utf-8')
raw=re.search(r'let raw : String := ("(?:[^"\\]|\\.)*")',frozen)
check('actual kernel-frozen target text',raw is not None and json.loads(raw.group(1))==target['term'])
source=(base/'proof-body.txt').read_text(encoding='utf-8')
cand=(base/'Candidate.lean').read_text(encoding='utf-8')
start=cand.index(':= by\n')+len(':= by\n');end=cand.index('\nend BRKWorkspace',start)
check('generated wrapper contains the exact normalized proof body',textwrap.dedent(cand[start:end]).strip()==source.strip())
task=read('formal-readback.json');res=task['result']
check('recorded accepted current snapshot',task['state']=='verified-lemma' and task['current'] is True and res['acceptance_committed'] is True)
check('recorded axioms',set(res['actual_axiom_dependencies'])=={'propext','Classical.choice','Quot.sound'})
check('recorded no consumer or debt replacement',res['consumer_binding_status']=='not-established' and res['debt_settlement'] is False)
check('actual generated source digest',hashlib.sha256((base/'Candidate.lean').read_bytes()).hexdigest()==res['generated_source_sha256'])
stages=res['stages'];check('five real formal stages',len(stages)==5 and all(v['run']['exit_code']==0 for v in stages))
hashes=read('artifact-hash-checks.json')
for row in hashes:
    if row.get('bundle_path'):
        check('original artifact '+row['label'],hashlib.sha256((base/row['bundle_path']).read_bytes()).hexdigest()==row['sha256'])
check('receipt pagination reassembled and hashed at acquisition',next(v for v in hashes if v['label']=='receipt.json')['pages']==8)
hist=read('execution-history.json')
check('all real runs retained',len(hist['tasks'])==5 and [t['state'] for t in hist['tasks']]==['goal-prepared','unverified','unverified','exploration-compiled','verified-lemma'])
check('raw submitted body digest',hashlib.sha256((base/'proof-body.txt').read_bytes()).hexdigest()==prov['submitted_source']['sha256'])
check('raw body within unchanged bound',len((base/'proof-body.txt').read_bytes())<=65536)
check('same trusted imports as original #189',target['imports']==json.loads((args.repo/'research/brk/ns129-joint-record-20261202/TARGET.json').read_text(encoding='utf-8'))['imports'])
result={'kind':'offline export/definition verification only','passed':True,'checks':checks,'check_count':len(checks),
        'new_lean_runs':0,'fresh_online_current_check':False,
        'limitations':['Saved current=true is only a dated snapshot; refresh BRK before relying on it.',
                      'This byte check does not certify Cartesian class, quantitative minimax, originality, or root debts.',
                      'Full remote receipt and dependency graph are referenced in formal-index.json; they are not all bundled.']}
args.output.write_text(json.dumps(result,ensure_ascii=False,indent=2)+'\n',encoding='utf-8',newline='\n')
print(json.dumps({'passed':True,'checks':len(checks),'new_lean_runs':0}))
