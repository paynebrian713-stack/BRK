from pathlib import Path
import hashlib, json
root = Path(__file__).resolve().parent
def digest(p): return hashlib.sha256(p.read_bytes()).hexdigest()
for p in (root/'evidence/lean_tasks').iterdir():
    r=json.loads((p/'receipt.json').read_text(encoding='utf-8'))
    for name,key in [('Candidate.lean','generated_source_sha256'),('lean.log','lean_log_sha256')]:
        assert digest(p/name)==r['result'][key], p/name
idx=json.loads((root/'historical_sources/legacy_extraction_index.json').read_text(encoding='utf-8'))
assert len(idx)==63
for x in idx:
    p=root/x['package_path']
    assert p.stat().st_size==x['declared_bytes'] and digest(p)==x['declared_sha256'],p
print('14 modern source/log and 63 historical file digests checked. No Lean execution or debt settlement.')
