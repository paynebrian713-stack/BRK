"""Verify exported bytes and source identity; never execute Lean."""
from pathlib import Path
import json,re,textwrap,hashlib,argparse
ap=argparse.ArgumentParser();ap.add_argument('--prior-repo',type=Path);ap.add_argument('--write-identity',action='store_true');args=ap.parse_args()
p=Path(__file__).resolve().parent
read=lambda n:json.loads((p/n).read_text(encoding='utf-8'))
sha=lambda b:hashlib.sha256(b).hexdigest()
blob=lambda b:hashlib.sha1(b'blob '+str(len(b)).encode()+b'\0'+b).hexdigest()
checks=[]
def check(n,v):
    assert v,n
    checks.append({'name':n,'passed':True})
def body(s):return textwrap.dedent(s.split('theorem candidate : BRKWorkspace.target := by\n',1)[1].rsplit('\nend BRKWorkspace',1)[0])
def raw(s):return json.loads(re.search(r'let raw : String := ("(?:[^"\\]|\\.)*")',s).group(1))
rec=read('formal-readback.json')['record'];r=rec['result'];t=read('target.json')
candidate=(p/'Candidate.lean').read_bytes();frozen=(p/'FrozenBase.lean').read_bytes();source=body(candidate.decode())+'\n'
check('accepted current proposition',rec['state']=='verified-lemma' and rec['current'] and r['acceptance_committed'])
check('generated source identity',sha(candidate)==r['generated_source_sha256'])
check('exact frozen raw target',raw(frozen.decode())==t['term'])
check('same independent scope',not r['debt_settlement'] and r['consumer_binding_status']=='not-established')
check('standard actual axioms',set(r['actual_axiom_dependencies'])=={'propext','Classical.choice','Quot.sound'})
check('five formal stages',len(r['stages'])==5 and all(x['run']['exit_code']==0 for x in r['stages']))
check('unchanged compiler policy',r['execution_policy_fingerprint']=='04bca636edb36278f7748a9480826e5349ad2e2f512cfd6fdeacf85b253b6250')
for x in read('artifact-hash-checks.json'):
    b=(p/x['label']).read_bytes();check('artifact '+x['label'],len(b)==x['bytes'] and sha(b)==x['sha256'])
prov=read('provenance.json')
if args.prior_repo:
    for x in prov['prior_sources']:
        b=(args.prior_repo/x['path']).read_bytes();check('prior bytes '+x['path'],sha(b)==x['sha256'] and blob(b)==x['git_blob_sha1'])
    base=args.prior_repo/'research/ns01/radial-stretch/lean/NS129-record-fibers-20261201'
    for n in ['D','F','I']:
        oldterm=json.loads((base/n/'target.json').read_text(encoding='utf-8'))['term']
        oldbody=body((base/n/'Candidate.lean').read_text(encoding='utf-8'))
        snippet='have component'+n+' : ('+oldterm+') := by\n'+textwrap.indent(oldbody,'  ')+'\n'
        check('exact old proof replay '+n,textwrap.indent(snippet,'  ') in source)
        for name in (['q','Y','J','jr','jz'] if n=='D' else ['radial','mu'] if n=='I' else []):
            line=next(l.strip() for l in oldterm.splitlines() if l.strip().startswith('let '+name+' :'))
            check('original '+n+' '+name,line in [l.strip() for l in t['term'].splitlines()])
s=t['term']
check('actual physical three components','![br r z,r*F r z,bz r z]' in s)
check('energy is integral of squared components','∑ i : Fin 3, (velocity F x.1 x.2 i)^2 ∂mu' in s)
check('energy split integrability paid','MeasureTheory.integral_add (hbr.integrable_sq.add hbz.integrable_sq) hG.integrable_sq' in source)
check('actual eight fields in original order','![energy F,M F,M0 F,M1 F,lam F,n2 (jr F),n2 (jz F),n2 Oz]' in s)
check('full Omega field present','fun r z => Omega r.val z' in s)
check('correct M1 and M0','(1+M F)*Real.sqrt (energy F)' in s and '(n2 (J F)+n2 Omega)*(M1 F)^3' in s)
check('lambda actual scalar norms','Real.sqrt (n2 F*n2 (J F))' in s)
check('physical positive radial weight','Set.Ioi (0:ℝ)' in s and 'ENNReal.ofReal r' in s and 'radial.prod MeasureTheory.volume' in s)
check('Gamma actual Linfinity','x.1^2*F x.1 x.2) ⊤ mu' in s)
check('all nonnegative radii','{r : ℝ // 0 ≤ r}' in s)
check('all positive Q indices','{radius : ℝ // 0 < radius}' in s)
check('original Fourier normalization and kernel','Real.sqrt (2*Real.pi)' in s and 'Complex.exp (((-k*z:ℝ):ℂ)*Complex.I)' in s)
check('full two-direction consumer','jz F x.1 x.2*P x.1 x.2-jr F x.1 x.2*V x.1 x.2' in s)
check('original denominator','eps*(n2 (jr F)+n2 (jz F))*n2 Oz' in s)
check('exact normalized antisymmetry conclusion','C eps (R F)= -C eps F' in s)
check('positive denominator budget retained','0 < D eps F' in s and '(Budget eps K (R F) ↔ Budget eps K F)' in s)
check('both arbitrary real predictor classes','∀ G : Rec → ℝ' in s and '∀ G : RecQ → ℝ' in s)
check('explicit finite norm domain','MeasureTheory.MemLp (fun x : ℝ×ℝ => jz F x.1 x.2) 2 mu' in s and 'MeasureTheory.Integrable (F r) MeasureTheory.volume' in s)
check('input conditions themselves reflected','Valid (R F)' in s)
check('physical axis value and negative L5','if r=0 then 0 else' in s and '(3/r)*deriv (fun t : ℝ => y t z) r' in s)
hist=read('history-readback.json');hs=read('history-sources.json')
check('all four actual tasks',len(hist['tasks'])==4)
check('no resource failure or incomplete measurement',all(x['record']['state']!='resource-limit' for x in hist['tasks']) and all(a['measurement_complete'] for x in hist['tasks'] for a in x['attempts']))
for x in hs:
    wrapped=('import FrozenBase\nnamespace BRKWorkspace\ntheorem candidate : BRKWorkspace.target := by\n'+'\n'.join('  '+l for l in x['source'].splitlines())+'\nend BRKWorkspace\n').encode()
    check('explore wrapper v'+str(x['version']),sha(wrapped)==x['wrapper_sha256'])
    check('target unchanged v'+str(x['version']),x['target']==t)
check('accepted final body matches explored body',source==hs[-1]['source'])
for x in read('history-compiler-logs.json'):
    b=x['text'].encode();check('raw compiler bytes v'+str(x['version']),sha(b)==x['index']['sha256'] and len(b)==x['index']['size_bytes'])
a=read('independent-reflection-audit.json')
check('independent audit bytes',a['script_sha256']==sha((p/'independent-reflection-audit.py').read_bytes()))
check('all exact recomputations',a['exact_symbolic_check_count']==21 and all(x['passed'] for x in a['exact_symbolic_checks']) and a['pair_error_rational_cases']==1353)
out={'check_count':len(checks),'checks':checks,'formal_stages':5,'prior_source_bytes_checked':bool(args.prior_repo),'record_reflection_accepted_under_explicit_inputs':True,'full_cartesian_class_binding_kernel_accepted':False,'original_record_image_instantiation_kernel_accepted':False,'translation_decay_kernel_accepted':False,'whole_paper_lean_accepted':False,'source_identity_is_not_kernel_transport':True,'lean_executed':False}
if args.write_identity:(p/'definition-identity.json').write_text(json.dumps(out,ensure_ascii=False,indent=2)+'\n',encoding='utf-8',newline='\n')
print(json.dumps(out,ensure_ascii=False))

