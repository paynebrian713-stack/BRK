"""Verify exported bytes and recorded target/source correspondence; does not run Lean."""
import hashlib
import json
from decimal import Decimal
from pathlib import Path

root=Path(__file__).resolve().parent
read=lambda p:json.loads(p.read_text(encoding='utf-8'))
v=read(root/'verification.json')
for key,meta in v['targets'].items():
    t=read(root/f'{key}-target.json')
    assert len(t['term'].encode())==meta['term_bytes']
    assert hashlib.sha256(t['term'].encode()).hexdigest()==meta['term_sha256']
    assert t['imports']==meta['imports']
a=read(root/'A-target.json')['term']
b=read(root/'B-target.json')['term']
assert a.split('∃ f :')[0]==b.split('∃ f v :')[0]
for version in v['versions']:
    data=(root/version['source_path']).read_bytes()
    assert len(data)==version['source_bytes']<=65536
    assert hashlib.sha256(data).hexdigest()==version['source_sha256']
count=0
for task in v['tasks']:
    folder=root/'evidence'/task['name']
    meta=read(folder/'task.json')
    assert meta['id']==task['id'] and meta['state']==task['state']
    for artifact in read(folder/'artifact-index.json'):
        data=(folder/artifact['path']).read_bytes()
        assert len(data)==artifact['size_bytes']
        assert hashlib.sha256(data).hexdigest()==artifact['sha256']
        count+=1
acceptance=v['acceptance']
folder=root/acceptance['evidence_dir']
formal=read(folder/'task.json')
r=formal['result']
assert formal['id']==acceptance['task_id'] and formal['state']=='verified-lemma' and formal['current'] is True
assert len(r['stages'])==5 and all(s['run']['exit_code']==0 for s in r['stages'])
assert set(r['actual_axiom_dependencies'])=={'Classical.choice','Quot.sound','propext'}
assert r['consumer_binding_status']=='not-established' and r['debt_settlement'] is False
version=next(x for x in v['versions'] if x['revision_hash']==r['package_binding']['revision_hash'])
body=(root/version['source_path']).read_text(encoding='utf-8')
wrapper='import FrozenBase\nnamespace BRKWorkspace\ntheorem candidate : BRKWorkspace.target := by\n'
generated=wrapper+'\n'.join('  '+line for line in body.splitlines())+'\nend BRKWorkspace\n'
index=read(folder/'artifact-index.json')
candidate=next(x for x in index if x['label']=='Candidate.lean')
assert (folder/candidate['path']).read_text(encoding='utf-8')==generated
assert hashlib.sha256(generated.encode()).hexdigest()==r['generated_source_sha256']
assert sum((Decimal(t['charged_user_cpu_seconds']) for t in v['tasks']),Decimal(0))==Decimal(v['this_module_user_cpu_seconds'])
print(json.dumps({'artifacts_hash_checked':count,'same_A_B_inputs':True,'five_recorded_stages_exit_zero':True,'exact_candidate_wrapper':True,'lean_reexecuted':False,'new_production_payment':False}))
