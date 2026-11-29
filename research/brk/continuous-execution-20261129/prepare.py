from pathlib import Path
import json,sys
HERE=Path(__file__).resolve().parent
sys.path.insert(0,str(HERE.parent/'brk_rollout_m5_20261128'))
from common import *
from continuous_execution import CORE_PATHS
baseline=HERE/'baseline';baseline.mkdir(exist_ok=True)
p=ROOT/'broker.py';dest=baseline/'broker.py'
assert not dest.exists(),'baseline already exists; do not overwrite'
dest.write_bytes(p.read_bytes())
(baseline/'control.py').write_bytes((ROOT/'control.py').read_bytes())
payload=dict(schema_version=1,mode='continuous-research-v1',research_ids=ALLOWED,
    proof_verifier_fingerprint=expected_fingerprint(),authorized_by='2026-11-29: user explicitly requested removal of cumulative quotas for dense ongoing research',
    sources={rel:digest((OUT/rel).read_bytes()) for rel in CORE_PATHS})
document=dict(payload=payload,sha256=digest(canonical(payload)))
save(HERE/'execution-profile.json',document)
print(json.dumps(dict(profile_sha256=document['sha256'],proof_fingerprint=payload['proof_verifier_fingerprint'],core_files=len(payload['sources']))))
