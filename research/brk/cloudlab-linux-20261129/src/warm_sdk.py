"""Read fixed SDK files into host page cache; no Lean code runs on the host.

Measured provisioning cost is separate from attempt cost. Keep the service alive
so temporary verification cgroups do not own the SDK's entire cold page cache.
"""
from pathlib import Path
import time,json,resource,os,socket
started=time.monotonic();count=0;size=0
roots=[Path('/local/brk/sdk/lean/lib/lean'),Path('/local/brk/sdk/mathlib/.lake/build/lib/lean')]
roots+=list(Path('/local/brk/sdk/mathlib/.lake/packages').glob('*/.lake/build/lib/lean'))
for root in roots:
    for p in sorted(root.rglob('*')):
        if p.is_file() and any(str(p).endswith(x) for x in ('.olean','.olean.private','.olean.server','.ir','.ir.sig','.so')):
            with p.open('rb') as f:
                while b:=f.read(1048576):size+=len(b)
            count+=1
    result=dict(files=count,bytes_read=size,wall_seconds=time.monotonic()-started,user_cpu_seconds=resource.getrusage(resource.RUSAGE_SELF).ru_utime,
        mathematical_certificate=False,candidate_code_executed_on_host=False)
    Path('/local/brk/data/sdk-warmup.json').write_text(json.dumps(result,indent=2));print(json.dumps(result),flush=True)
print('SDK-WARMUP-READY',flush=True)
if os.environ.get('NOTIFY_SOCKET'):
    notify=os.environ['NOTIFY_SOCKET']
    if notify.startswith('@'):notify='\0'+notify[1:]
    with socket.socket(socket.AF_UNIX,socket.SOCK_DGRAM) as s:s.connect(notify);s.sendall(b'READY=1')
while True:time.sleep(60)
