"""Verify this archival package; does not run Lean or contact the live server."""
from pathlib import Path
import ast,hashlib,json,re
root=Path(__file__).resolve().parent
manifest=json.loads((root/'checksums.json').read_text(encoding='utf-8'))
actual={p.relative_to(root).as_posix() for p in root.rglob('*') if p.is_file() and p.name!='checksums.json' and '__pycache__' not in p.parts}
assert actual==set(manifest['files']),'unexpected or missing public files'
for name,desc in manifest['files'].items():
    p=root/name;raw=p.read_bytes()
    assert len(raw)==desc['bytes'] and hashlib.sha256(raw).hexdigest()==desc['sha256'],name
    if p.suffix=='.json':json.loads(raw)
    if p.suffix=='.py':ast.parse(raw.decode('utf-8-sig'),filename=name)
    assert not re.search(rb'(?<![A-Za-z0-9])sk-(?:proj-)?[A-Za-z0-9_-]{20,}',raw),name
for link in re.findall(r'\]\(([^)]+)\)',(root/'README.md').read_text(encoding='utf-8')):
    if '://' not in link and not link.startswith('#'):assert (root/link.split('#')[0]).exists(),link
read=lambda n:json.loads((root/'evidence'/n).read_text(encoding='utf-8'))
formal=read('cloud-formal-receipt.json');report=read('loopback-test-report.json');audit=read('branch-final-audit.json')
assert report['passed'] and report['total_MCP_calls']==61 and len(report['checks'])==19 and all(c['passed'] for c in report['checks'])
assert formal['state']=='verified-lemma' and formal['current'] is True
assert formal['recovery']['history_complete'] is False and formal['debt_settlement'] is False
assert formal['result']['actual_axiom_dependencies']==[]
assert len(formal['result']['stages'])==5 and all(s['run']['exit_code']==0 for s in formal['result']['stages'])
assert read('cloud-after-restart-explore.json')['state']=='exploration-compiled'
assert audit['protected_historical_rows_checked']==18473 and audit['original_global_LATEST_unchanged']
assert audit['backup']['databases_hash_and_integrity_verified']==3 and audit['backup']['credentials_included'] is False
print(json.dumps({'public_files_hash_checked':len(actual),'archive_evidence_consistency':'passed','Lean_executed_by_this_command':False,'history_complete':False,'NS_debt_settlement':False}))
