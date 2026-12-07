set -euo pipefail
python3 - <<'PY'
from pathlib import Path
from urllib.parse import urlparse
import json,hashlib,urllib.request
data=Path('/local/brk/experiments/platform-recovery-20261207/branch-data')
url=(data/'tunnel-health.url').read_text().strip()
p=urlparse(url)
assert p.scheme=='http' and p.hostname=='127.0.0.1'
with urllib.request.urlopen(url,timeout=6) as r:
    body=r.read()
    result={'health_http_status':r.status,'health_body_bytes':len(body),'health_body_sha256':hashlib.sha256(body).hexdigest(),'private_health_url_not_printed':True,'body_interpreted_as_JSON':False,'history_complete':False}
(data/'tunnel-health-summary.json').write_text(json.dumps(result,indent=2)+'\n')
print(json.dumps(result))
PY
systemctl is-active brk-broker brk-tunnel brk-recovery-backup.timer
