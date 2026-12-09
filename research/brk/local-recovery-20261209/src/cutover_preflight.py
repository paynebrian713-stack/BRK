"""Scheduled Dec 11 check, never redirect to an unprovisioned or unchecked service."""
from pathlib import Path
import datetime,json,subprocess,time
import control
ROOT=Path(__file__).resolve().parent
NODE=Path('C:/Users/lvtao/.cache/codex-runtimes/codex-primary-runtime/dependencies/node/bin/node.exe')
def main():
 now=datetime.datetime.now(datetime.timezone.utc);stamp=now.strftime('%Y%m%dT%H%M%SZ');report={'at':now.isoformat(),'local_health':control.health(),'online_switch_performed':False,'local_writes_frozen':False,'secrets_in_output':False}
 try:
  r=subprocess.run([str(NODE),str(ROOT/'read_reservation.mjs')],capture_output=True,timeout=25)
  if r.returncode:raise RuntimeError('Reservation query failed; see protected local operator log')
  reservation=json.loads(r.stdout);report['reservation']=reservation
  report['next_action']='Resume verified CloudLab restoration, snapshot all new local writes, validate Linux proof policy and remote reads, then switch the single tunnel backend' if reservation['approved'] else 'Reservation not approved; keep local service online and do not change its address'
 except Exception as error:report['reservation_error']=str(error);report['next_action']='Keep local service online; investigate reservation access'
 report['cutover_blockers']=['No restored and independently accepted CloudLab service is registered','No completed transfer and reconciliation of new local writes']
 report['scheduled_check_is_not_automatic_migration']=True
 dest=ROOT/('cutover-preflight-'+stamp+'.json')
 if dest.exists():raise RuntimeError('Existing preflight retained; no overwrite')
 dest.write_bytes((json.dumps(report,ensure_ascii=False,indent=2)+'\n').encode());print(json.dumps(report,ensure_ascii=False))
if __name__=='__main__':main()
