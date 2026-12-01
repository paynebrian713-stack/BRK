"""Verify scoped exports and text identities. No Lean process or original-object transport."""
from pathlib import Path
import json,re,hashlib,argparse
ap=argparse.ArgumentParser();ap.add_argument('--prior-repo',type=Path);ap.add_argument('--write-identity',action='store_true');args=ap.parse_args()
p=Path(__file__).resolve().parent
read=lambda n:json.loads((p/n).read_text(encoding='utf-8'))
sha=lambda b:hashlib.sha256(b).hexdigest()
blob=lambda b:hashlib.sha1(b'blob '+str(len(b)).encode()+b'\0'+b).hexdigest()
def rawtarget(file):return json.loads(re.search(r'let raw : String := ("(?:[^"\\]|\\.)*")',file.read_text(encoding='utf-8')).group(1))
checks=[]
def check(n,v):
    assert v,n
    checks.append({'name':n,'passed':True})
idx=read('formal-index.json');terms={};stages=0
for x in idx['components']:
    n=x['label'];base=p/n;t=json.loads((base/'target.json').read_text(encoding='utf-8'))
    rec=json.loads((base/'formal-readback.json').read_text(encoding='utf-8'))['record'];r=rec['result']
    check(n+' accepted and current',rec['state']=='verified-lemma' and rec['current'] and r['acceptance_committed'])
    check(n+' exact frozen raw target',rawtarget(base/'FrozenBase.lean')==t['term']);terms[n]=t['term']
    check(n+' source digest',(sha((base/'Candidate.lean').read_bytes())==r['generated_source_sha256']==x['candidate_sha256']))
    check(n+' target identity',r['target_bundle_digest']==x['target_digest'])
    check(n+' policy scope',not r['debt_settlement'] and r['consumer_binding_status']=='not-established')
    check(n+' axioms',set(r['actual_axiom_dependencies'])=={'propext','Classical.choice','Quot.sound'})
    check(n+' five stages',len(r['stages'])==5 and all(y['run']['exit_code']==0 for y in r['stages']));stages+=len(r['stages'])
    for item in json.loads((base/'artifact-hash-checks.json').read_text(encoding='utf-8')):
        b=(base/item['label']).read_bytes();check(n+' artifact '+item['label'],len(b)==item['bytes'] and sha(b)==item['sha256'])
prov=read('provenance.json')
if args.prior_repo:
    for x in prov['prior_sources']:
        b=(args.prior_repo/x['path']).read_bytes();check('prior '+x['path'],sha(b)==x['sha256'] and blob(b)==x['git_blob_sha1'])
    a=rawtarget(args.prior_repo/'research/ns01/radial-stretch/lean/NS129-five-residuals-20261201/A/FrozenBase.lean')
    for name in ['q','Y']:
        old=next(l for l in a.splitlines() if l.startswith('let '+name+' :'))
        check('original '+name+' exact definition',old in terms['D'].splitlines())
    for name in ['y','U','V']:
        old=next(l for l in a.splitlines() if l.startswith('let '+name+' :'))
        check('original '+name+' after whitespace and binder renaming',old.strip() in [l.strip() for l in terms['D'].replace('rho','ρ').splitlines()])
    for name in ['radial','mu']:
        old=next(l for l in a.splitlines() if l.startswith('let '+name+' :'))
        check('original '+name+' exact definition',old in terms['I'].splitlines())
for name in ['J','jr','jz']:
    line=next(l for l in terms['D'].splitlines() if l.startswith('let '+name+' :'))
    check('D/I '+name+' identical',line in terms['I'].splitlines())
check('I complete T both terms','jz F x.1 x.2*P x.1 x.2-jr F x.1 x.2*V x.1 x.2' in terms['I'])
check('I explicit background parity','P r (-z)= -P r z' in terms['I'] and 'V r (-z)=V r z' in terms['I'])
check('I radial Q and MemLp','if x.1<R then' in terms['I'] and 'MeasureTheory.MemLp f 2 mu →' in terms['I'])
check('F angular kernel','Complex.exp (((-k*z:ℝ):ℂ)*Complex.I)' in terms['F'])
check('F unitary normalization','Real.sqrt (2*Real.pi)' in terms['F'])
check('F real L1 slices','∀ f : ℝ → ℝ, MeasureTheory.Integrable f MeasureTheory.volume →' in terms['F'])
check('M full predictor class and extended supremum','let risk : (R → ℝ) → ENNReal := fun G => ⨆ u : X' in terms['M'])
check('M absolute target','ENNReal.ofReal (|c x|/4)' in terms['M'] and 'abs (abs (c u)-G (record u))' in terms['M'])
hist=read('history-readback.json');source=read('history-sources.json');byid={x['task']:x for x in hist['tasks']}
for x in source:
    if x['group']=='explore':
        body=x['source'];wrapped=('import FrozenBase\nnamespace BRKWorkspace\ntheorem candidate : BRKWorkspace.target := by\n'+'\n'.join('  '+l for l in body.splitlines())+'\nend BRKWorkspace\n').encode()
        check('explore exact '+x['task'],sha(body.encode())==x['source_sha256'] and sha(wrapped)==x['wrapper_sha256']==byid[x['task']]['record']['result']['generated_source_sha256'])
for x in read('history-compiler-logs.json'):
    b=x['text'].encode();check('compiler bytes '+x['task'],sha(b)==x['index']['sha256'] and len(b)==x['index']['size_bytes'])
check('all tasks retained',len(hist['tasks'])==36 and len(byid)==36)
check('resource cases retained',sum(x['record']['state']=='resource-limit' for x in hist['tasks'])==8)
check('five prepare failures',sum(x['group']=='prepare' and x['record']['state']=='unverified' for x in hist['tasks'])==5)
audit=read('independent-fiber-audit.json')
check('symbolic audit source',audit['exact_check_count']==31 and all(x['passed'] for x in audit['exact_checks']) and audit['script_sha256']==sha((p/'independent-fiber-audit.py').read_bytes()))
out={'definition_check_count':len(checks),'checks':checks,'formal_components':4,'formal_stages':stages,'prior_source_bytes_checked':bool(args.prior_repo),'source_identity_is_not_kernel_transport':True,'full_record_assembly_kernel_accepted':False,'translation_decay_kernel_accepted':False,'lean_executed':False}
if args.write_identity:(p/'definition-identity.json').write_text(json.dumps(out,ensure_ascii=False,indent=2)+'\n',encoding='utf-8',newline='\n')
print(json.dumps(out,ensure_ascii=False))

