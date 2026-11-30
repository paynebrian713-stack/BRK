"""Read-only byte/source verification. Does not run Lean or revalidate cloud policy."""
from pathlib import Path,PurePosixPath
import argparse,hashlib,json,re
ap=argparse.ArgumentParser();ap.add_argument('--directory',type=Path,default=Path(__file__).resolve().parent);ap.add_argument('--prior-repo',type=Path);ap.add_argument('--require-prior',action='store_true');args=ap.parse_args()
p=args.directory.resolve();read=lambda n:json.loads((p/n).read_text(encoding='utf-8'))
sha=lambda b:hashlib.sha256(b).hexdigest()
blob=lambda b:hashlib.sha1(b'blob '+str(len(b)).encode()+b'\0'+b).hexdigest()
meta=read('provenance.json');repo=p.parents[len(PurePosixPath(meta['directory']).parts)-1]
for x in read('artifact-manifest.json')['files']:
    raw=(repo/x['path']).read_bytes();assert len(raw)==x['bytes'] and sha(raw)==x['sha256'],x['path']
    assert blob(raw)==x['git_blob_sha1'],x['path']
canon=lambda x:re.sub(r'\s+','',x)
def let(src,name):
    lines=src.splitlines()
    for i,x in enumerate(lines):
        if re.match(r'\s*let '+re.escape(name)+r'(?=\s|:)',x):
            n=len(x)-len(x.lstrip());out=[x.strip()]
            for z in lines[i+1:]:
                if z.strip() and len(z)-len(z.lstrip())<=n:break
                out.append(z.strip())
            return '\n'.join(out)
    raise ValueError(name)
def term(f):
    m=re.search(r'let raw : String := ("(?:[^"\\]|\\.)*")',f)
    assert m
    return json.loads(m.group(1))
checks={};targets={};sources={}
for k in ['M0','M1','R0','R1']:
    t=read(k+'/target.json');record=read(k+'/formal-readback.json')['record'];res=record['result']
    c=(p/k/'Candidate.lean').read_text(encoding='utf-8');f=(p/k/'FrozenBase.lean').read_text(encoding='utf-8')
    assert record['state']=='verified-lemma' and record['current'] and res['acceptance_committed']
    assert len(res['stages'])==5 and all(x['run']['exit_code']==0 for x in res['stages'])
    assert set(res['actual_axiom_dependencies'])=={'propext','Classical.choice','Quot.sound'}
    assert not res['debt_settlement'] and res['consumer_binding_status']=='not-established'
    assert sha(c.encode())==res['generated_source_sha256']
    prefix='import FrozenBase\nnamespace BRKWorkspace\ntheorem candidate : BRKWorkspace.target := by\n';suffix='end BRKWorkspace\n'
    assert c.startswith(prefix) and c.endswith(suffix)
    raw=c[len(prefix):-len(suffix)];assert all(x.startswith('  ') for x in raw.splitlines())
    body=''.join(x[2:]+'\n' for x in raw.splitlines())
    checks[k+'_exact_body']=sha(body.encode())==meta['proof_body_sha256'][k]
    checks[k+'_exact_frozen_target']=term(f)==t['term']
    checks[k+'_at_most_8_target_imports']=len(t['imports'])<=8
    assert len(body.encode())<=65536 and len(t['term'].encode())<=32768
    assert not re.search(r'\b(sorry|admit|axiom|set_option|run_cmd)\b',body)
    targets[k]=t['term'];sources[k]=c
checks['R0_original_S']= '|K (1/4) d-(-Real.log d)| ≤ Real.log 4+3/2' in targets['R0']
checks['R1_delta4_actual_I3']='d^4*(∫ r : ℝ, (rf chi d r)^2 ∂radial)' in targets['R1']
checks['R1_delta8_actual_I3']='d^8*(∫ r : ℝ, (rf chi d r)^2 ∂radial)' in targets['R1']
checks['R1_actual_J5']='(∫ r : ℝ, (r2f chi d r)^2 ∂radial) ≤ C0^2/8' in targets['R1']
prior=args.prior_repo or repo;old={};missing=[]
for x in meta['prior_sources']:
    file=prior/x['path']
    if not file.exists():missing.append(x['path']);continue
    raw=file.read_bytes();assert sha(raw)==x['sha256'] and blob(raw)==x['git_blob_sha1'],x['path']
    old[x['path']]=raw.decode()
if args.require_prior and missing:raise FileNotFoundError(missing)
base='research/ns01/radial-stretch/lean/'
if not missing:
    oldA=old[base+'NS129-five-residuals-20261201/A/Candidate.lean']
    oldT=term(old[base+'NS129-five-residuals-20261201/A/FrozenBase.lean'])
    oldD=term(old[base+'NS129-five-residuals-20261201/D2/FrozenBase.lean'])
    schwartz=old[base+'NS128-cartesian-schwartz-20261130/Candidate.lean']
    for name in ['N','q','Y','y']:
        checks['actual_Schwartz_A_'+name]=canon(let(oldA,name))==canon(let(schwartz,name))
    for name in ['Hyp','ff','gg','ee','radial']:
        aa=oldA if name=='Hyp' else oldD
        checks['R1_original_'+name]=canon(let(targets['R1'],name))==canon(let(aa,name))
    for name in ['B','H']:
        checks['M0_original_'+name]=canon(let(targets['M0'],name))==canon(let(oldA,name))
    # D,V are legacy names in the accepted mixed Gaussian target; compare their values.
    checks['M1_actual_Ds']=canon(let(targets['M1'],'D').split(':=',1)[1])==canon(let(oldA,'Ds').split(':=',1)[1])
    checks['M1_actual_Vs']=canon(let(targets['M1'],'V').split(':=',1)[1])==canon(let(oldA,'Vs').split(':=',1)[1])
    checks['R1_same_cutoff_quantifier_order']='∀ chi : ℝ → ℝ, ∀ C0 C1 : ℝ, Hyp chi C0 C1 → ∀ d : ℝ, 0 < d → d ≤ a →' in targets['R1']
    checks['old_actual_J_sign']='let J : ℝ → ℝ → ℝ := fun r z => -deriv (F r) z' in oldT
    checks['old_actual_j_derivative']='let j : ℝ → ℝ → ℝ := fun r z => deriv (fun t : ℝ => J t z) r' in oldT
    checks['old_actual_h_definition']='let h : ℝ → ℝ → ℝ := fun r z => (r*F r z)*V r z' in oldT
    checks['old_actual_gamma_sigma_order']=canon('∀ gamma : ℝ, 0 < gamma → ∀ sigma : ℝ, (sigma=1 ∨ sigma= -1) →') in canon(oldT)
    checks['old_D2_only_delta16_output']='d^16 * (∫ r : ℝ, ((rf chi d) r)^2 ∂radial)' in oldD
assert all(checks.values()),[k for k,v in checks.items() if not v]
out={'all_manifest_bytes_matched':True,'definition_check_count':len(checks),'checks':checks,'prior_sources_checked':len(old),'missing_prior_sources':missing,'two_complete_norm_targets_kernel_accepted':False,'lean_executed':False}
print(json.dumps(out,ensure_ascii=False))
