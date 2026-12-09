"""Check candidate bytes and audit metadata; never executes or certifies Lean."""
import argparse,hashlib,json,re
from pathlib import Path
root=Path(__file__).resolve().parent
read=lambda p:json.loads(p.read_text(encoding='utf-8'))
manifest=read(root/'candidate-manifest.json')
for x in manifest['files']:
 b=(root/x['path']).read_bytes();assert len(b)==x['bytes'] and hashlib.sha256(b).hexdigest()==x['sha256']
t=read(root/'PS-proposed-target.json');v=read(root/'candidate-evidence.json');src=(root/'PS-candidate-proof-body.txt').read_bytes()
assert len(t['term'].encode())==v['proposed_target_term_bytes']==3705
assert hashlib.sha256(t['term'].encode()).hexdigest()==v['proposed_target_term_sha256']
assert len(src)==v['source_bytes']==64307 and len(src)<=v['last_read_source_limit_bytes']==65536
assert hashlib.sha256(src).hexdigest()==v['source_sha256']
assert not re.search(r'\b(sorry|admit|axiom|unsafe)\b',src.decode())
parser=argparse.ArgumentParser(description=__doc__)
parser.add_argument('--rq-target',type=Path,default=root.parent/'NS129-radial-quotient-20261208/RQ-target.json')
args=parser.parse_args()
old=read(args.rq_target)
assert t['term'].startswith(old['term'].rstrip()) and t['imports']==old['imports']==v['imports']
assert hashlib.sha256(old['term'].rstrip().encode()).hexdigest()==v['base_RQ_target_term_sha256']
assert v['formal_status'].startswith('not-submitted') and v['task_id'] is None and v['workspace_id'] is None
assert v['current'] is None and v['live_head'] is None and v['new_measured_Lean_cpu'] is None
assert v['full_original_field_P02_Lean'] is False and v['new_Lean_mutation_requests']==0
ops=read(root/'service-recovery-summary.json')
assert ops['formal_service_available'] is False and ops['cleanup']['readback_http']==404
assert ops['boundaries']['new_resource_cost'] is None and ops['boundaries']['Lean_executed'] is False
a=read(root/'agent-math-audit.json');assert a['status']=='passed' and a['checks_passed']==270
print(json.dumps({'manifest_files_checked':len(manifest['files']),'original_RQ_target_prefix_preserved':True,'candidate_within_last_read_source_limit':True,'formal_executed':False,'kernel_acceptance_established':False}))
