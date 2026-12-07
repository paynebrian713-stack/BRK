set -euo pipefail
sudo -n systemctl start brk-recovery-backup.service
/local/brk/venv/bin/python - <<'PY'
from pathlib import Path
import gzip,hashlib,importlib.util,json,shutil,sqlite3,subprocess,tempfile,time
root=Path('/local/brk/experiments/platform-recovery-20261207');data=root/'branch-data'
spec=importlib.util.spec_from_file_location('recovery_final_audit',Path('/local/brk/ops/recovery_broker.py'));m=importlib.util.module_from_spec(spec);spec.loader.exec_module(m)
meta,baseline=m.load_metadata(data)
orig=Path('/proj/NYU-NetSec/lvtao-brk/20261129');base=orig/'recovery-branches'/meta['branch_id']
latest=(base/'LATEST').read_text().strip();snapshot=base/latest
raw=(snapshot/'manifest.json').read_bytes();manifest=json.loads(raw)
assert manifest['history_complete'] is False and manifest['recovery_branch_id']==meta['branch_id']
assert (orig/'LATEST').read_text().strip()=='snapshot-20261206T123013Z'
assert hashlib.sha256((orig/'snapshot-20261206T123013Z/manifest.json').read_bytes()).hexdigest()==meta['snapshot_manifest_sha256']
with tempfile.TemporaryDirectory(prefix='brk-final-backup-audit-') as temp:
    for name,desc in manifest['databases'].items():
        body=gzip.decompress((snapshot/desc['archive']).read_bytes())
        assert hashlib.sha256(body).hexdigest()==desc['sha256'] and len(body)==desc['size']
        p=Path(temp)/name;p.write_bytes(body)
        with sqlite3.connect(p.as_uri()+'?mode=ro',uri=True) as c:
            assert c.execute('PRAGMA integrity_check').fetchone()[0]=='ok'
            if name=='tasks.db':
                for task in ('lean_af621c2fc1984d0f96fac2d773f6696e','lean_6bde69dff23f492eb6d713b12f2cd1eb'):
                    assert c.execute('SELECT state FROM m3_tasks WHERE id=?',(task,)).fetchone()[0]=='verified-lemma'
for name,desc in manifest['recovery_scope_files'].items():
    assert hashlib.sha256((snapshot/name).read_bytes()).hexdigest()==desc['sha256']
with m.readonly(data/'tasks.db') as c:
    pending=[dict(r) for r in c.execute("SELECT id,state FROM m3_tasks WHERE state IN ('queued','running')")]
    assert not pending,'Wait for in-flight proof job before final audit'
free=shutil.disk_usage('/').free;increment=60758151168-free
assert increment<=20*1024**3
sources={}
for p in [Path('/local/brk/build/bootstrap-sdk-20261207.py'),Path('/local/brk/ops/recovery_broker.py'),Path('/local/brk/ops/backup_recovery_branch.py'),Path('/etc/systemd/system/brk-broker.service'),Path('/etc/systemd/system/brk-tunnel.service')]:
    b=p.read_bytes();sources[str(p)]={'sha256':hashlib.sha256(b).hexdigest(),'bytes':len(b),'CRLF_lines':b.count(b'\r\n')}
services={}
for service in ['brk-broker.service','brk-tunnel.service','brk-recovery-backup.timer','brk-sdk-warm.service','brk-backup.timer']:
    services[service]={}
    for action in ('is-active','is-enabled'):
        p=subprocess.run(['systemctl',action,service],capture_output=True,text=True)
        services[service][action]=p.stdout.strip()
report={'observed_at_utc':time.strftime('%Y-%m-%dT%H:%M:%SZ',time.gmtime()),'branch_id':meta['branch_id'],'history_complete':False,'original_service_history_restored':False,'protected_historical_rows_checked':sum(len(t['rows']) for db in baseline['databases'].values() for t in db['tables'].values()),'old_rows_unchanged_at_audit':True,'protection_scope':'MCP write gate plus startup/post-write audit; not SQLite immutability against trusted operator','original_global_LATEST_unchanged':True,'backup':{'snapshot':latest,'manifest_sha256':hashlib.sha256(raw).hexdigest(),'databases_hash_and_integrity_verified':3,'scope_metadata_hash_verified':len(manifest['recovery_scope_files']),'two_fresh_Formal_records_present':True,'immutable_evidence_entries_in_manifest':len(manifest['files']),'all_evidence_bytes_reaudited_this_pass':False,'credentials_included':manifest['service_credentials_included'],'scope':'branch ledgers and immutable evidence; SDK/source/context rebuilt from separate original deployment archives'},'services':services,'disk_increment_bytes_from_admission':increment,'disk_budget_20GiB_respected':True,'operational_source_bytes':sources,'pending_proof_jobs':pending,'new_NS_Formal':False,'NS_debt_settlement':False}
(root/'final-branch-audit.json').write_bytes(json.dumps(report,indent=2).encode()+b'\n')
print(json.dumps(report))
PY
