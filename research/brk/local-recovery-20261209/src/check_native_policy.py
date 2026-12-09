from pathlib import Path
import json,sys
ROOT=Path(__file__).resolve().parent;OUT=ROOT.parent
sys.path[:0]=[str(OUT/p) for p in ('brk_rollout_m5_20261128','brk_arch_m5_20261128','brk_arch_m3_20261128','brk_arch_m2_20261128','brk_arch_m1_20261128','brk_v02','brk_lean_gateway')]
from common import Gateway,ReadOnlyStore,Registry,ALLOWED,CORE,M4,M5,read
from continuous_execution import install
from compile_budget import install as compile_install
data=Path('E:/brk-local-1209/native-policy-probe')
g=Gateway(CORE,ReadOnlyStore(CORE/'data/brk.sqlite3'),data/'tasks.db',data/'artifacts',ALLOWED,Registry(M4/'release/catalog',M4/'release/targets'),M5/'security-local-20261209/result.json')
try:
 execution=install(g,read(OUT/'brk_live/data/execution-profile.json'),ALLOWED,OUT)
 compiler=compile_install(g,read(OUT/'brk_live/data/compiler-profile.json'),ALLOWED,OUT)
 result={'fingerprint':g.fingerprint,'acceptance_policy_id':g.verifier.policy_id,'execution_policy_fingerprint':execution.fingerprint,'compiler_policy_fingerprint':compiler.fingerprint,'reviewed_Windows_fingerprint_matches':g.fingerprint==read(OUT/'brk_rollout_m5_20261128/active-policy.json')['fingerprint'],'isolation_available':g.isolation_available,'Linux_acceptance_inherited':False,'Lean_version':g.version,'proof_run':False}
 (ROOT/'native-policy-preflight.json').write_bytes((json.dumps(result,indent=2)+'\n').encode());print(json.dumps(result))
finally:g.close()
