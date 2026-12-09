"""Record the tested local branch as active and redirect the user's existing launcher."""
from pathlib import Path
import hashlib,json,time
import control
ROOT=Path(__file__).resolve().parent;WORKSPACE=ROOT.parent.parent
h=control.health()
if not h or h['branch_id']!='recovery-local-20261209-windows':raise RuntimeError('Tested local service required')
report=json.loads((ROOT/'acceptance-report-03.json').read_text(encoding='utf-8'))
if not report['passed']:raise RuntimeError('Actual Lean positive and negative checks must pass first')
for name in ('BRK_ACTIVE_DEPLOYMENT.json','outputs/brk_rollout_m5_20261128/Start-Gateway.ps1'):
 path=WORKSPACE/name;backup=ROOT/('before-local-'+path.name)
 if backup.exists():raise RuntimeError('Activation already attempted; reconcile before repeating')
 backup.write_bytes(path.read_bytes())
script="""$ErrorActionPreference = 'Stop'
$workspace = [IO.Path]::GetFullPath((Join-Path $PSScriptRoot '..\\..'))
$python = Join-Path $workspace 'outputs\\brk_preview_mcp_20261209\\test-env\\Scripts\\python.exe'
$control = Join-Path $workspace 'outputs\\brk_local_recovery_20261209\\control.py'
& $python $control broker
if ($LASTEXITCODE -ne 0) { throw 'Local recovery service failed to start; original archive was not used.' }
& $python $control tunnel
if ($LASTEXITCODE -ne 0) { throw 'Local broker is retained; tunnel needs diagnosis.' }
"""
(WORKSPACE/'outputs/brk_rollout_m5_20261128/Start-Gateway.ps1').write_bytes(script.encode())
active=dict(active_host='local-windows',deployment='recovery-local-20261209-windows',backend_url='http://127.0.0.1:18763/mcp',local_data='E:/brk-local-1209/data',tunnel_id='tunnel_6b08e81c6d5481919a0793875e0d591a',verifier_fingerprint=h['fingerprint'],acceptance_policy_id=h['acceptance_policy_id'],history_complete=False,all_historical_artifacts_locally_restored=False,historical_Linux_current=False,source_snapshot='snapshot-20261207T092849Z',snapshot_manifest_sha256='efddeee6f9d74a1c1cfd2f470c5d361dd0fafba0da24f9e85998c2e7cd6aaf27',request_prefix='recovery-local-20261209-',cloud_switch_date='2026-12-11',cloud_switch_requires='approved allocation, immutable local backup, full new-tail transfer, no concurrent writers, Linux independent acceptance and remote readback',cloud_reservation='223a857c-2227-4ad1-a608-7fa4c32d5f48',cloud_switch_automatic=False,unix=time.time())
p=WORKSPACE/'BRK_ACTIVE_DEPLOYMENT.json';tmp=p.with_suffix('.local-1209.tmp');tmp.write_bytes((json.dumps(active,ensure_ascii=False,indent=2)+'\n').encode());tmp.replace(p)
(ROOT/'activation-result.json').write_bytes((json.dumps({'passed':True,'active_host':'local-windows','backend_url':active['backend_url'],'old_launcher_and_marker_preserved':True,'old_local_archive_still_blocked':True,'cloud_auto_cutover':False},indent=2)+'\n').encode());print(json.dumps({'active_host':'local-windows','backend_url':active['backend_url'],'launcher_updated':True}))
