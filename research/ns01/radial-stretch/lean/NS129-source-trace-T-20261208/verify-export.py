"""Check exported bytes and recorded evidence identities; does not run Lean."""
import hashlib
import json
from decimal import Decimal
from pathlib import Path

root = Path(__file__).resolve().parent
read = lambda p: json.loads(p.read_text(encoding='utf-8'))
v = read(root / 'verification.json')
goal = read(root / 'T-target.json')
assert hashlib.sha256(goal['term'].encode()).hexdigest() == v['goal_term_sha256']
assert len(goal['term'].encode()) == 2214 and len(goal['imports']) == 8
for version in v['versions']:
    source = (root / f"T-proof-body-{version['version']}.txt").read_bytes()
    assert len(source) == version['source_bytes'] <= 65536
    assert hashlib.sha256(source).hexdigest() == version['source_sha256']

count = 0
for task in v['tasks']:
    folder = root / 'evidence' / task['name']
    meta = read(folder / 'task.json')
    assert meta['id'] == task['id'] and meta['state'] == task['state']
    for artifact in read(folder / 'artifact-index.json'):
        data = (folder / artifact['path']).read_bytes()
        assert len(data) == artifact['size_bytes']
        assert hashlib.sha256(data).hexdigest() == artifact['sha256']
        count += 1

formal_root = root / 'evidence/T-formal-v3'
formal = read(formal_root / 'task.json')
result = formal['result']
assert formal['state'] == 'verified-lemma' and formal['current'] is True
assert len(result['stages']) == 5 and all(s['run']['exit_code'] == 0 for s in result['stages'])
assert set(result['actual_axiom_dependencies']) == {'Classical.choice', 'Quot.sound', 'propext'}
assert result['consumer_binding_status'] == 'not-established' and result['debt_settlement'] is False
index = read(formal_root / 'artifact-index.json')
candidate = next(a for a in index if a['label'] == 'Candidate.lean')
body = (root / 'T-proof-body-v3.txt').read_text(encoding='utf-8')
wrapper = 'import FrozenBase\nnamespace BRKWorkspace\ntheorem candidate : BRKWorkspace.target := by\n'
generated = wrapper + '\n'.join('  ' + line if line else '' for line in body.splitlines()) + '\nend BRKWorkspace\n'
assert (formal_root / candidate['path']).read_text(encoding='utf-8') == generated
assert hashlib.sha256(generated.encode()).hexdigest() == result['generated_source_sha256']
assert result['package_binding']['revision_hash'] == v['versions'][-1]['revision_hash']
assert result['package_binding']['target_digest'] == v['acceptance']['package_binding']['target_digest']
assert sum((Decimal(t['charged_cpu_seconds']) for t in v['tasks']), Decimal(0)) == Decimal(v['this_branch_known_user_cpu_seconds'])
print(json.dumps({'artifact_hashes_checked': count, 'five_recorded_stages_exit_zero': True, 'exact_source_wrapper': True, 'lean_reexecuted': False, 'new_production_debt_settlement': False}))
