"""Local archive consistency only; no network, reservation, certificate or Lean execution."""
from pathlib import Path
import ast,hashlib,json,re
root=Path(__file__).resolve().parent
manifest=json.loads((root/'checksums.json').read_text(encoding='utf-8'))
assert manifest['schema_version']==1
for name,desc in manifest['files'].items():
 p=(root/name).resolve(strict=True);assert p.is_relative_to(root) and p.is_file()
 raw=p.read_bytes();assert len(raw)==desc['bytes'] and hashlib.sha256(raw).hexdigest()==desc['sha256'],name
 if p.suffix=='.py':
  tree=ast.parse(raw,filename=name)
  for node in tree.body:
   if isinstance(node,ast.Assign) and isinstance(node.value,ast.Constant) and isinstance(node.value.value,str):
    if any(isinstance(t,ast.Name) and t.id in {'source','script'} for t in node.targets):
     ast.parse(node.value.value,filename=name+'::remote-source')
 elif p.suffix=='.json':json.loads(raw)
for p in root.glob('*.md'):
 for target in re.findall(r'\]\(([^)]+)\)',p.read_text(encoding='utf-8')):
  if '://' not in target and not target.startswith('#'):assert (p.parent/target.split('#')[0]).exists(),target
db=json.loads((root/'results/db-store-audit-summary.json').read_text())
assert db['passed'] and len(db['result']['databases'])==3 and not db['result']['queued_or_running_tasks']
assert db['result']['workspaces']==136 and db['result']['modern_tasks']==900 and db['result']['legacy_tasks']==10
last=json.loads((root/'results/final-provider-readback.json').read_text())
reservation=next(x for x in last['results'] if x['name']=='reservation')
assert reservation['approved'] is False and reservation['nodetypes']['nodetypes'][0]['count']==1
assert not next(x for x in last['results'] if x['name']=='experiments')['BRK']
assert next(x for x in last['results'] if x['name']=='original-profile')['original_pin_matches']
for version in ['v2','v3']:
 assert json.loads((root/('results/full-evidence-audit-'+version+'-summary.json')).read_text())['passed'] is False
assert json.loads((root/'results/allocator-replay-control.json').read_text())['fetch_calls']==0
print(json.dumps({'passed':True,'archive_files':len(manifest['files']),'network_calls':0,
 'math_acceptance_granted':False,'deployment_complete':False}))
