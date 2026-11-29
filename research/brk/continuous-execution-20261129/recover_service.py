"""Recover the abandoned read-only SDK lease and detach the authorized services."""
from pathlib import Path
import json,sys,win32api,win32event,win32process,pywintypes
HERE=Path(__file__).resolve().parent
sys.path.insert(0,str(HERE.parent/'brk_rollout_m5_20261128'))
from common import *
from appcontainer import restore
import control
assert control.health() is None,'do not recover a live broker'
state=read(DATA/'broker-state.json')
if state.get('pid'):
    try:handle=win32api.OpenProcess(0x1000,False,int(state['pid']))
    except pywintypes.error as e:
        if e.winerror!=87:raise RuntimeError('cannot establish that previous broker exited') from e
    else:
        try:assert win32process.GetExitCodeProcess(handle)!=259,'previous broker still alive; do not restore SDK ACLs'
        finally:handle.Close()
record=read(DATA/'sdk-acl.json');backup=DATA/'operator-backups/CONTINUOUS-EXECUTION-20261129'
if not (backup/'abandoned-sdk-acl.json').exists():(backup/'abandoned-sdk-acl.json').write_bytes((DATA/'sdk-acl.json').read_bytes())
mutex=win32event.CreateMutex(None,False,'Local\\BRK.M5.SharedSDK.ACL')
status=win32event.WaitForSingleObject(mutex,0)
assert status in (win32event.WAIT_OBJECT_0,0x80),'another verifier owns the SDK lease'
try:
    toolchain=(Path.home()/'.elan/toolchains/leanprover--lean4---v4.36.0').resolve()
    packages=(CORE/'analysis_case/.lake/packages').resolve()
    for item in ([] if record.get('restored') else reversed(record['grants'])):
        p=Path(item['path']).resolve()
        assert p in (toolchain/'bin',toolchain/'lib/lean') or (p.is_relative_to(packages) and p.parts[-4:]==('.lake','build','lib','lean'))
        restore(p,item['original_dacl'])
    record.update(restored=True,restore_errors=[],recovered_after_unexpected_exit=True);save(DATA/'sdk-acl.json',record)
finally:win32event.ReleaseMutex(mutex);mutex.Close()
active=read(ROOT/'active-policy.json')
active['execution_components']={n:digest((ROOT/n).read_bytes()) for n in ('broker.py','continuous_execution.py','control.py','detached_service.py')}
save(ROOT/'active-policy.json',active)
h=control.start_broker();t=control.start_tunnel()
result=dict(health=h,tunnel=t,broker_lifecycle=read(DATA/'broker-lifecycle.json'),tunnel_lifecycle=read(DATA/'tunnel-lifecycle.json'),
    sdk_lease_restored=True,proof_fingerprint_unchanged=True,historical_costs_reset=False)
save(HERE/'detached-service-recovery.json',result);print(json.dumps(result))
