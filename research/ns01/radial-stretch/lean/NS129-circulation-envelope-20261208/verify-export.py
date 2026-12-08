"""Verify exported bytes and recorded acceptance; does not execute Lean."""
import hashlib,json
from decimal import Decimal
from pathlib import Path
root=Path(__file__).resolve().parent
read=lambda p:json.loads(p.read_text(encoding='utf-8'))
v=read(root/'verification.json');t=read(root/'WE-target.json')
assert len(t['term'].encode())==v['target_term_bytes']==2102
assert hashlib.sha256(t['term'].encode()).hexdigest()==v['target_term_sha256']
assert t['imports']==v['imports'] and len(t['imports'])==8
for version in v['versions']:
 data=(root/version['source_path']).read_bytes()
 assert len(data)==version['source_bytes']<=65536
 assert hashlib.sha256(data).hexdigest()==version['source_sha256']
count=0
for item in v['tasks']:
 folder=root/'evidence'/item['name'];task=read(folder/'task.json')
 assert task['id']==item['id'] and task['state']==item['state']
 for artifact in read(folder/'artifact-index.json'):
  data=(folder/artifact['path']).read_bytes()
  assert len(data)==artifact['size_bytes'] and hashlib.sha256(data).hexdigest()==artifact['sha256']
  count+=1
a=v['acceptance'];folder=root/a['evidence_dir'];task=read(folder/'task.json');r=task['result']
assert task['id']==a['task_id'] and task['state']=='verified-lemma' and task['current'] is True
assert len(r['stages'])==5 and all(s['run']['exit_code']==0 for s in r['stages'])
assert set(r['actual_axiom_dependencies'])=={'Classical.choice','Quot.sound','propext'}
assert r['consumer_binding_status']=='not-established' and r['debt_settlement'] is False
version=next(x for x in v['versions'] if x['revision_hash']==r['package_binding']['revision_hash'])
assert version['formal_eligible'] and not version['diagnostic_only']
body=(root/version['source_path']).read_text(encoding='utf-8')
assert 'sorry' not in body and 'dbg_trace' not in body
generated='import FrozenBase\nnamespace BRKWorkspace\ntheorem candidate : BRKWorkspace.target := by\n'+'\n'.join('  '+l for l in body.splitlines())+'\nend BRKWorkspace\n'
index=read(folder/'artifact-index.json');candidate=next(x for x in index if x['label']=='Candidate.lean')
assert (folder/candidate['path']).read_text(encoding='utf-8')==generated
assert hashlib.sha256(generated.encode()).hexdigest()==r['generated_source_sha256']
base=next(x for x in index if x['label']=='FrozenBase.lean')
frozen=(folder/base['path']).read_text(encoding='utf-8')
assert t['term'].strip() in frozen
assert all('import '+imp in frozen for imp in t['imports'])
assert sum((Decimal(x['charged_user_cpu_seconds']) for x in v['tasks']),Decimal(0))==Decimal(v['this_module_user_cpu_seconds'])
assert v['new_production_payments']==0 and v['lifetime_cost'] is None
print(json.dumps({'artifact_hashes_checked':count,'exact_source_wrapper':True,'frozen_original_target':True,'five_recorded_stages_exit_zero':True,'lean_reexecuted':False,'new_production_payment':False}))
