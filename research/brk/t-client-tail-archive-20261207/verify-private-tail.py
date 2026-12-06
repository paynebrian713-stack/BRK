"""Read-only verification of the separately stored client evidence; no ledger import or Lean."""
from pathlib import Path
from decimal import Decimal
import hashlib,json,time
parent=Path('/proj/NYU-NetSec/lvtao-brk/20261129')
archive_id='T-client-tail-20261207-b09c748643d786e23718'
root=parent/'client-recovery-evidence'/archive_id
assert root.is_dir() and not root.is_symlink() and root.resolve().is_relative_to(parent.resolve())
raw=(root/'inventory.json').read_bytes();m=json.loads(raw)
canonical=lambda x:json.dumps(x,sort_keys=True,separators=(',',':'),ensure_ascii=False).encode()
sha=lambda x:hashlib.sha256(x).hexdigest()
assert m['archive_id']==archive_id
identity={k:v for k,v in m.items() if k not in ['archive_id','identity_digest_before_archive_id']}
assert sha(canonical(identity))==m['identity_digest_before_archive_id']
files=[]
for name,meta in sorted(m['files'].items()):
 assert Path(name).name==name
 p=root/name;assert not p.is_symlink()
 body=p.read_bytes();assert sha(body)==meta['sha256'] and len(body)==meta['bytes']
 files.append({'name':name,**meta})
v3=json.loads((root/'T-execution-v3.json').read_bytes());rev=v3['revision'];a=v3['attempts']['attempts'][0]
assert sha(canonical({k:rev[k] for k in ['workspace','parent','format','source']}))==m['known_v3_revision_hash']
assert v3['task']['id']==m['known_v3_task_id'] and a['id']==m['known_v3_attempt_id']
assert a['measurement_complete']==1 and Decimal(str(a['charged_cpu']))==Decimal(m['known_v3_cpu_seconds'])
latest=(parent/'LATEST').read_text().strip()
assert latest==m['old_checkpoint']
assert sha((parent/latest/'manifest.json').read_bytes())==m['old_checkpoint_manifest_sha256']
print(json.dumps({'verified_at_utc':time.strftime('%Y-%m-%dT%H:%M:%SZ',time.gmtime()),'archive_id':archive_id,'inventory_sha256':sha(raw),'files':files,'total_file_bytes':sum(x['bytes'] for x in files),'content_address_and_known_cpu_match':True,'original_LATEST_and_manifest_unchanged':True,'verification_read_only':True,'server_history_imported':False,'current_acceptance_established':False,'new_Lean_execution':False},indent=2))
