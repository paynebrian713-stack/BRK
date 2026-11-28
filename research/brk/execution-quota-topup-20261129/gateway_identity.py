"""Offline gateway identity inspection. Never starts a worker or submits a proof."""
from pathlib import Path
import json,sys
HERE=Path(__file__).resolve().parent
sys.path.insert(0,str(HERE.parent/'brk_rollout_m5_20261128'))
from common import *
g=Gateway(CORE,ReadOnlyStore(CORE/'data/brk.sqlite3'),DATA/'tasks.db',DATA/'artifacts',ALLOWED,
          Registry(M4/'release/catalog',M4/'release/targets'),M5/'security-a04/result.json')
try:
    r=g.guard('NS_INTERACTION_DEV_V01')
    print(json.dumps(dict(fingerprint=g.fingerprint,acceptance_policy_id=g.verifier.policy_id,
                         head=r['head'],contract=r['contract_key'],isolation_available=g.isolation_available)))
finally:g.close()
