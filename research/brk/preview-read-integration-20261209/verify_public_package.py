"""Check this published source/result package, not proofs or service currentness."""
from pathlib import Path
import ast,hashlib,json,re
root=Path(__file__).resolve().parent
m=json.loads((root/'checksums.json').read_text(encoding='utf-8'))
assert m['schema_version']==1
for name,item in m['files'].items():
    p=(root/name).resolve(strict=True)
    assert p.is_relative_to(root) and p.is_file()
    raw=p.read_bytes()
    assert len(raw)==item['bytes'] and hashlib.sha256(raw).hexdigest()==item['sha256'],name
    if p.suffix=='.py':ast.parse(raw,filename=name)
    elif p.suffix=='.json':json.loads(raw)
for p in root.glob('*.md'):
    for target in re.findall(r'\]\(([^)]+)\)',p.read_text(encoding='utf-8')):
        if '://' not in target and not target.startswith('#'):
            assert (p.parent/target.split('#')[0]).exists(),(p.name,target)
report=json.loads((root/'results/mcp/report.json').read_text())
assert report['passed'] and report['total_calls']==36 and report['expected_rejections']==12
assert all(row['passed'] for row in report['calls'])
assert all(row['passed'] for row in report['checks'])
assert json.loads((root/'results/mcp/original-tools.json').read_text())==json.loads((root/'results/mcp/served-tools.json').read_text())
print(json.dumps({'package_files_checked':len(m['files']),'passed':True,
                  'Lean_rerun':False,'cloud_acceptance':False}))
