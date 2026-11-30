"""Read-only artifact and source identity verification. Never executes Lean."""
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
    m=re.search(r'let raw : String := ("(?:[^"\\]|\\.)*")',f);assert m
    return json.loads(m.group(1))
checks={};targets={};sources={}
for k in ['G','R','H']:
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
    checks[k+'_target_imports_at_most_8']=len(t['imports'])<=8
    assert len(body.encode())<=65536 and len(t['term'].encode())<=32768
    assert not re.search(r'\b(sorry|admit|axiom|set_option|run_cmd)\b',body)
    targets[k]=t['term'];sources[k]=c
checks['G_actual_B_second_derivative']='deriv (deriv B) z=D3 z' in targets['G']
checks['G_B_second_integral_15I']='(∫ z : ℝ, (deriv (deriv B) z)^2)=15*I0' in targets['G']
checks['G_actual_Al_second_integral']='(∫ z : ℝ, (deriv (deriv Al) z)^2)=ell⁻¹^3*(3*I0)' in targets['G']
checks['R_actual_f_budget']='(∫ r : ℝ, (ff chi d r)^2 ∂radial) ≤ C0^2/(2*d^2)' in targets['R']
checks['R_actual_g_budget']='(∫ r : ℝ, (gg chi d r)^2 ∂radial) ≤ Lg C0' in targets['R']
checks['H_is_explicitly_conditional']='|‖x‖^2-m*S| ≤ Cj → |‖y‖^2-m*S| ≤ Ch →' in targets['H']
checks['H_original_S0_formula']=canon('max (max 1 (Real.log 4)) (max (2*max Cj Ch/m) ((Cj+Ch+CR+2*CT)/m))') in canon(targets['H'])
checks['H_arbitrary_eta_positive']='∀ eta : ℝ, 0 < eta → CR/(m*eta) ≤ S →' in targets['H']
checks['H_complete_signed_expression']='|sigma*(e-inner ℝ x y)-m*S|' in targets['H']
prior=args.prior_repo or repo;old={};missing=[]
for x in meta['prior_sources']:
    f=prior/x['path']
    if not f.exists():missing.append(x['path']);continue
    raw=f.read_bytes();assert sha(raw)==x['sha256'] and blob(raw)==x['git_blob_sha1'],x['path'];old[x['path']]=raw.decode()
if args.require_prior and missing:raise FileNotFoundError(missing)
base='research/ns01/radial-stretch/lean/'
if not missing:
    oldA=old[base+'NS129-five-residuals-20261201/A/Candidate.lean']
    oldT=term(old[base+'NS129-five-residuals-20261201/A/FrozenBase.lean'])
    oldD=term(old[base+'NS129-five-residuals-20261201/D2/FrozenBase.lean'])
    schwartz=old[base+'NS128-cartesian-schwartz-20261130/Candidate.lean']
    for name in ['N','q','Y','y']:checks['actual_Schwartz_A_'+name]=canon(let(oldA,name))==canon(let(schwartz,name))
    for name in ['Hyp','ff','gg','radial']:
        aa=oldA if name=='Hyp' else oldD
        checks['R_original_'+name]=canon(let(targets['R'],name))==canon(let(aa,name))
    for name in ['A','B','H']:checks['G_original_'+name]=canon(let(targets['G'],name))==canon(let(oldA,name))
    checks['old_actual_F']=canon('let F : ℝ → ℝ → ℝ := fun r z => gamma*(f r*Al z+sigma*g r*B z)') in canon(oldT)
    checks['old_actual_J']=canon('let J : ℝ → ℝ → ℝ := fun r z => -deriv (F r) z') in canon(oldT)
    checks['old_actual_U']=canon('let U : ℝ → ℝ → ℝ := fun r z => -deriv (y r) z') in canon(oldT)
    checks['old_actual_V']=canon('let V : ℝ → ℝ → ℝ := fun r z => deriv (U r) z') in canon(oldT)
    checks['old_actual_h']=canon('let h : ℝ → ℝ → ℝ := fun r z => (r*F r z)*V r z') in canon(oldT)
    checks['old_gamma_sigma_order']=canon('∀ gamma : ℝ, 0 < gamma → ∀ sigma : ℝ, (sigma=1 ∨ sigma=-1) →') in canon(oldT)
assert all(checks.values()),[k for k,v in checks.items() if not v]
out={'all_manifest_bytes_matched':True,'definition_check_count':len(checks),'checks':checks,'prior_sources_checked':len(old),'missing_prior_sources':missing,'full_actual_T_kernel_accepted':False,'hilbert_interface_is_conditional':True,'lean_executed':False}
print(json.dumps(out,ensure_ascii=False))
