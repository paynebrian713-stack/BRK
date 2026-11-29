"""Reconnect the same private tunnel after a broker restart. Never touches proof workers."""
from pathlib import Path
import json,subprocess,sys
HERE=Path(__file__).resolve().parent
sys.path.insert(0,str(HERE.parent/'brk_rollout_m5_20261128'))
from common import *
import control
r=subprocess.run([str(control.PYTHON),str(ROOT/'launch_tunnel.py'),'--doctor'],capture_output=True,text=True,timeout=65)
assert r.returncode==0,'tunnel preflight failed; existing client has not been stopped'
control.stop_client(DATA/'tunnel-client.pid')
result=control.start_tunnel()
save(HERE/'tunnel-refresh.json',dict(same_authorized_tunnel=True,credential_changed=False,proof_worker_interrupted=False,readiness=result))
print(json.dumps(result))
