"""Verify saved bytes and report consistency. Does not run Lean or grant trust."""
from pathlib import Path
import ast,hashlib,json,re

root=Path(__file__).resolve().parent
manifest=json.loads((root/'checksums.json').read_text(encoding='utf-8'))
actual={p.relative_to(root).as_posix() for p in root.rglob('*')
        if p.is_file() and p.name!='checksums.json' and '__pycache__' not in p.parts}
assert actual==set(manifest['files']),'public file set changed'
for name,entry in manifest['files'].items():
    raw=(root/name).read_bytes()
    assert len(raw)==entry['bytes'] and hashlib.sha256(raw).hexdigest()==entry['sha256'],name
    assert not re.search(rb'(?<![A-Za-z0-9])sk-(?:proj-)?[A-Za-z0-9_-]{20,}',raw),name
    if name.endswith('.json'):json.loads(raw)
    if name.endswith('.py'):ast.parse(raw.decode('utf-8'),filename=name)
source=json.loads((root/'source-manifest.json').read_text(encoding='utf-8'))
for entry in source['files']:
    raw=(root/'sources'/entry['file']).read_bytes()
    assert hashlib.sha256(raw).hexdigest()==entry['sha256']
    if 'git_blob' in entry:
        header=('blob '+str(len(raw))+'\0').encode()
        assert hashlib.sha1(header+raw).hexdigest()==entry['git_blob'],entry['file']
for name in ('README.md','REPORT.md','PARSER-HARDENING.md'):
    for link in re.findall(r'\]\(([^)]+)\)',(root/name).read_text(encoding='utf-8')):
        if '://' not in link and not link.startswith('#'):
            assert (root/link.split('#')[0]).exists(),link
read=lambda n:json.loads((root/'results'/n).read_text(encoding='utf-8'))
summary=read('summary.json')
assert summary['passed'] and summary['input_files_unchanged']
assert len(summary['CLI_runs'])==17 and summary['input_files_hash_checked']==27
assert 'Ran 35 tests' in (root/'results/tests.stderr.log').read_text(encoding='utf-8')
for entry in summary['CLI_runs']:
    name=entry['case'] if entry['case'].endswith(('.md','.json')) else entry['case']+'.json'
    if 'stdout_sha256' in entry:
        assert hashlib.sha256((root/'results'/name).read_bytes()).hexdigest()==entry['stdout_sha256']
for f in (root/'results').glob('[0-9][0-9]-*.json'):
    r=json.loads(f.read_text(encoding='utf-8'))
    assert r['formal_acceptance_granted'] is False and r['debt_settlement'] is False
    assert all(a['permission_granted'] is False for a in r['actions'])
    assert r['historical_evidence']['after']['current_now'] is None
old=read('02-real-S-to-joint-old-evidence.json');new=read('03-real-joint-own-evidence.json')
assert not old['mathematical_impact']['declared_evidence_target_matches_proposed_target']
assert new['mathematical_impact']['declared_evidence_target_matches_proposed_target']
assert new['historical_evidence']['after']['recorded_current'] is True
assert summary['new_Lean_runs']==0 and summary['model_API_calls']==0 and summary['live_ledger_writes']==0
revision=read('parser-hardening/summary.json')
assert revision['passed'] and revision['input_files_unchanged'] and revision['input_files_hash_checked']==51
assert len(revision['CLI_runs'])==17
assert 'Ran 36 tests' in (root/'results/parser-hardening/tests.stderr.log').read_text(encoding='utf-8')
assert read('parser-hardening/before-fix.json')['before_fix_accepts_overflow'] is True
comparison=read('parser-hardening/outputs-compare.json')
assert comparison['all_byte_identical'] and comparison['normal_CLI_outputs_compared']==17
for row in comparison['files']:
    assert hashlib.sha256((root/'results'/row['file']).read_bytes()).hexdigest()==row['sha256']
print(json.dumps({'package_files_checked':len(actual),'source_Git_blobs_checked':sum('git_blob' in x for x in source['files']),
                  'saved_results_consistent':True,'new_Lean_runs':0,'debt_settlement':False}))
