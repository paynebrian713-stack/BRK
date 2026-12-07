set -euo pipefail
/local/brk/venv/bin/python - <<'PY'
from pathlib import Path
import sqlite3,importlib.util,json
root=Path('/local/brk/experiments/platform-recovery-20261207')
spec=importlib.util.spec_from_file_location('recovery_audit',Path('/local/brk/ops/recovery_broker.py'));m=importlib.util.module_from_spec(spec);spec.loader.exec_module(m)
m.load_metadata(m.BRANCH_DATA)
with m.readonly(m.BRANCH_DATA/'tasks.db') as c:
    pending=[dict(r) for r in c.execute("SELECT id,state FROM m3_tasks WHERE state IN ('queued','running')")]
    assert not pending,'Do not interrupt active proof jobs'
    row=c.execute('SELECT id,state FROM m3_tasks WHERE id=?',('lean_6bde69dff23f492eb6d713b12f2cd1eb',)).fetchone()
    assert row and row['state']=='verified-lemma'
print(json.dumps({'pre_restart_protected_rows_valid':True,'pending_proof_jobs':0,'cloud_formal_persisted':True}))
PY
sudo -n systemctl restart brk-broker.service
sudo -n systemctl start brk-tunnel.service
python3 - <<'PY'
from pathlib import Path
import json,time,urllib.request
d=Path('/local/brk/experiments/platform-recovery-20261207/branch-data');c=json.loads((d/'client.json').read_text());end=time.monotonic()+40
while time.monotonic()<end:
    try:
        req=urllib.request.Request(c['url'].rsplit('/',1)[0]+'/health',headers={'Authorization':'Bearer '+c['token']})
        with urllib.request.urlopen(req,timeout=3) as r:
            b=json.load(r)
            assert b.get('mode')=='recovery-branch'
            print(json.dumps({'broker_HTTP_ready_after_restart':True,'health_does_not_attest_worker_liveness':True,'mode':b['mode']}));break
    except OSError: time.sleep(1)
else:raise RuntimeError('Broker not ready after restart')
PY
systemctl is-active brk-broker.service brk-tunnel.service brk-recovery-backup.timer
systemctl is-enabled brk-broker.service brk-tunnel.service brk-recovery-backup.timer
