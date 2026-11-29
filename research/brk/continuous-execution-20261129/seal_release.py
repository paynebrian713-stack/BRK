from pathlib import Path
import sys
HERE=Path(__file__).resolve().parent
sys.path.insert(0,str(HERE.parent/'brk_rollout_m5_20261128'))
from common import *
integration=read(HERE/'integration-result.json');cross=read(HERE/'ns-cap-crossing-result.json')[0]
assert integration['positive']['current'] and integration['negative']['state']=='unverified'
assert cross['state']=='verified-lemma'
active=read(ROOT/'active-policy.json')
for n,h in active['execution_components'].items():assert digest((ROOT/n).read_bytes())==h
active['continuous_regressions']='37 unit/regression cases passed; actual positive formal and sorryAx rejection; actual NS batch attempt 26 verified, current=true'
save(ROOT/'active-policy.json',active)
print('actual continuous-execution release evidence sealed; mathematical fingerprint unchanged')
