"""Audit a moving-band payment using exact envelope integrals and real Lean.

The countermodel is not a Navier-Stokes solution trajectory. No settlement adapter.
"""
import argparse
import hashlib
import json
import os
from pathlib import Path
import re
import subprocess
import time

import sympy as sp
from brk_mcp.storage import Store
from examples.register_ns_recovery import RESEARCH, protected_rows

ROOT = Path(__file__).resolve().parents[1]
PIN = 'fc4f59e577feb1a4956671bc04ac18aaaf8cd842'


def sha(data):
    return hashlib.sha256(data).hexdigest()


def symbolic_checks():
    r,k,d = sp.symbols('r k d',positive=True)
    N = sp.Symbol('N',integer=True,positive=True)
    B = sp.integrate(4*d/r**2,(r,1/N,2/N))
    # On the spectral support N<=abs(k)<=2N and radial support r>=1/N,
    # abs(k)*r>=1, so the actual min in m is exactly 1/(abs(k)*r).
    m = sp.integrate(4*d/(k*r**2),(r,1/N,2/N))
    radial_norm = sp.integrate((2*sp.exp(-r*r))**2*r,(r,0,sp.oo))
    # Both real-symmetric axial frequency bands; each has density 1/(2N).
    X2 = 2*sp.integrate(1/(2*N),(k,N,2*N))
    Y2 = 2*sp.integrate(k**2/(2*N),(k,N,2*N))
    first_moment = 2*sp.integrate(k/(2*N),(k,N,2*N))
    M = 2*sp.integrate(k**2*m/(2*N),(k,N,2*N))
    assert radial_norm==1 and X2==1
    assert sp.simplify(m-B/k)==0
    assert sp.simplify(M-3*d*N*N)==0
    residual = sp.simplify(M-d*Y2)
    duration=1/N
    totals={'B_integral':sp.simplify(B*duration),
            'B_squared_integral':sp.simplify(B**2*duration),
            'M_integral':sp.simplify(M*duration),
            'Omega_z_squared_integral':sp.simplify(Y2*duration),
            'residual_integral':sp.simplify(residual*duration)}
    assert sp.simplify(totals['B_integral']-2*d)==0
    assert sp.limit(totals['residual_integral'],N,sp.oo)==sp.oo
    cs_gap=sp.factor(B**2*X2*Y2-M**2)
    young_gap=sp.factor(d*Y2+B**2*X2/(4*d)-M)
    assert sp.simplify(cs_gap-d**2*N**4/3)==0
    assert sp.simplify(young_gap-d*N**2/3)==0
    x,y,b,eps=sp.symbols('x y b eps',positive=True)
    square_identity=sp.simplify(eps*y**2+b**2*x**2/(4*eps)-b*x*y-(2*eps*y-b*x)**2/(4*eps))
    assert square_identity==0
    ej,eo,lam,nu=sp.symbols('eta_J eta_Omega lambda nu',positive=True)
    delta=ej*eo*lam*nu**2/6
    coefficient=sp.simplify((6/(ej*nu))/(4*delta))
    assert sp.simplify(coefficient-9/(ej**2*eo*lam*nu**3))==0
    A_coefficient=sp.simplify(coefficient/lam)
    # For K0=1, N>=2: max(K0,B/d)=2N, not a fixed cutoff.
    adaptive_cost=sp.simplify((B/d)*B*duration)
    fixed_cost=sp.simplify(B*duration)
    ratio=sp.simplify(adaptive_cost/fixed_cost)
    rows=[]
    for n in [2,8,32,128]:
        values={key:sp.simplify(value.subs({N:n,d:1})) for key,value in totals.items()}
        assert values['B_integral']==2
        assert values['residual_integral']==sp.Rational(2*n,3)
        assert (ratio.subs(N,n))==2*n
        rows.append({'N':n,**{key:str(value) for key,value in values.items()},
                     'adaptive_cutoff_cost':str(adaptive_cost.subs({N:n,d:1})),
                     'fixed_cutoff_cost':str(fixed_cost.subs(d,1))})
    return {'sympy_version':sp.__version__, 'R':1,'N_domain':'integers N>=2','d_domain':'d>0',
            'W_squared':'4*d*indicator_[1/N,2/N](r)*indicator_(0,1/N)(t)',
            'Omega_hat':'2*exp(-r^2)*indicator_(N<=abs(k)<=2N)/sqrt(2*N), active only on (0,1/N)',
            'radial_norm_squared':str(radial_norm),'B':str(B),'m_on_band':str(m),
            'Omega_norm_squared':str(X2),'Omega_z_norm_squared':str(Y2),
            'first_frequency_moment':str(first_moment),'M':str(M),'residual_rate':str(residual),
            'time_integrals':{key:str(value) for key,value in totals.items()},
            'residual_integral_limit':'infinity','cs_gap':str(cs_gap),'young_gap':str(young_gap),
            'young_square_identity_residual':str(square_identity),
            'B_squared_Omega_squared_coefficient':str(coefficient),
            'B_squared_A_lambda_coefficient':str(A_coefficient),
            'automatic_cutoff':'2*N (K0=1)', 'automatic_cutoff_time_cost':str(adaptive_cost),
            'automatic_vs_fixed_cutoff_cost_ratio':str(ratio),'exact_sample_rows':rows,
            'is_ns_trajectory':False,'W_and_Omega_are_from_same_velocity':False,
            'ns_regularity_counterexample':False,
            'scope':'exact measurable envelope data and scalar implications only; not a true PDE counterexample'}


def run(out,db_path):
    out=Path(out).resolve()
    out.mkdir(parents=True,exist_ok=False)
    started=time.perf_counter()
    store=Store(db_path)
    before=store.state(RESEARCH)
    protected=protected_rows(store)
    with store.connect() as db:
        prior_candidates=[dict(r) for r in db.execute('SELECT * FROM candidates ORDER BY id')]
    parents=[store.candidate(RESEARCH,n) for n in [13,14,15]]
    if parents[-1]['payload'].get('record_type')!='ns-radial-resolvent-analytic-audit':
        raise ValueError('Unexpected radial estimate parent')
    frozen=out/'FrozenMovingBand.lean'
    frozen.write_bytes((ROOT/'analysis_case/NSMovingBand.lean').read_bytes())
    proof_bytes=(ROOT/'NS_MOVING_BAND.md').read_bytes()
    (out/'analytic-proof.md').write_bytes(proof_bytes)
    env=dict(os.environ)
    env.pop('LEAN_PATH',None)
    env.pop('LEAN_SRC_PATH',None)
    lake=Path(os.environ['USERPROFILE'])/'.elan/bin/lake.exe'
    def execute(args):
        return subprocess.run(args,cwd=ROOT/'analysis_case',env=env,capture_output=True,
                              text=True,encoding='utf-8',timeout=150)
    version=execute([str(lake),'env','lean','--version'])
    commit=execute(['git','-C',str(ROOT/'analysis_case/.lake/packages/mathlib'),'rev-parse','HEAD'])
    if version.returncode or 'version 4.36.0,' not in version.stdout or commit.returncode or commit.stdout.strip()!=PIN:
        raise RuntimeError('Pinned Lean/mathlib mismatch; no verification claimed')
    compiled=execute([str(lake),'env','lean',str(frozen)])
    log=compiled.stdout+compiled.stderr
    (out/'lean.log').write_text(version.stdout+log,encoding='utf-8')
    if compiled.returncode or 'error:' in log or 'warning:' in log:
        raise RuntimeError('Lean rejected source; see lean.log')
    axioms={}
    for name in ['young_payment','moving_split','absorption_composition','countermodel_residual','positive_residual']:
        match=re.search(r"'BRKMovingBand\."+name+r"' depends on axioms: \[([^\]]*)\]",log)
        if not match:
            raise ValueError('Missing axiom output '+name)
        used={s.strip() for s in match[1].split(',') if s.strip()}
        if not used<={'propext','Classical.choice','Quot.sound'}:
            raise ValueError('Unapproved axiom')
        axioms[name]=sorted(used)
    symbolic=symbolic_checks()
    (out/'symbolic.json').write_text(json.dumps(symbolic,indent=2),encoding='utf-8')
    payload={
        'record_type':'ns-moving-band-payment-audit','parent_candidates':[13,14,15],
        'source_sha256':parents[0]['payload']['source']['sha256'],
        'evidence_level':'analytic Fourier/Young reduction; exact symbolic envelope countermodel; real Lean scalar lemmas',
        'analytic_bound':'M_R <= B_R*||Omega||_2*||Omega_z||_2 <= d*||Omega_z||_2^2+B_R^2/(4*d)*||Omega||_2^2',
        'conditional_interaction_bound':'|T_R_z| <= eta_J*nu*||grad J||_2^2+eta_Omega*lambda*nu*||grad Omega||_2^2+9/(eta_J^2*eta_Omega*lambda*nu^3)*B_R^2*||Omega||_2^2',
        'new_budget_proved':False,'B_squared_independent_budget':'not-established',
        'moving_cutoff_condition':'m_R(K(t),t)<=d and independent integral K(t)*B_R(t) required by this sufficient route',
        'abstract_implication_refuted':'uniform payment of M-d*||Omega_z||^2 from only a shared L1(B) budget and bounded Omega L2 over all independent envelope data',
        'countermodel_exact_definitions':True,'countermodel_is_ns_trajectory':False,
        'countermodel_W_Omega_consistency_with_one_velocity':'not-established',
        'ns_consumer_or_signed_interaction_disproved':False,
        'excluded_routes':[],
        'consumer_information_loss':'W envelope and independent spectra discard actual joint dynamics and signed cancellation',
        'consumer_activation':'not_authorized','binding_status':'unresolved',
        'domain_compatible_with_active_study':False,'formal_settlement':False,
        'creates_transport_certificate':False,'scc_or_equivalence':False,
        'formal_scope':'scalar Young inequality, scalar split/absorption arithmetic, residual identity and positivity',
        'full_pde_or_spectral_countermodel_lean_verified':False,
        'formalization_gaps':['Fourier-Plancherel and fractional frequency Cauchy-Schwarz bridge',
                              'measurability and time integration of the concrete spectral data',
                              'unbounded countermodel family theorem in real analysis',
                              'typed bridge from analytic fields to the frozen target'],
        'remaining_obligations':['independent actual moving-cutoff cost or sharper joint response estimate',
                                  'exact original consumer binding and pointwise/cumulative acceptance',
                                  'joint dissipation allocation across all nonlinear terms'],
        'new_assumptions_frozen':False,'B_L2_is_new_required_consumer':False,
        'symbolic_summary':symbolic,
        'lean_version':version.stdout.strip(),'mathlib_commit':PIN,'actual_axiom_dependencies':axioms,
        'lean_source_sha256':sha(frozen.read_bytes()),'lean_log_sha256':sha((out/'lean.log').read_bytes()),
        'analytic_proof_sha256':sha(proof_bytes),'symbolic_sha256':sha((out/'symbolic.json').read_bytes()),
        'operation':'local explicit AUDIT; no automatic router authorization claimed',
        'model_tokens':None,'model_cost_usd':None,'local_wall_seconds_before_registration':time.perf_counter()-started}
    run_hash=sha(json.dumps(payload,sort_keys=True).encode())
    receipt=store.submit(RESEARCH,before['head'],'ns-moving-band-'+run_hash[:24],'note',payload)
    stored=store.candidate(RESEARCH,receipt['candidate_id'])
    after=store.state(RESEARCH)
    with store.connect() as db:
        after_candidates=[dict(r) for r in db.execute('SELECT * FROM candidates ORDER BY id')]
    checks={'protected_tables_unchanged':protected_rows(store)==protected,
            'prior_candidates_unchanged':all(r in after_candidates for r in prior_candidates),
            'core_state_unchanged':{k:v for k,v in before.items() if k!='candidate_count'}==
                                    {k:v for k,v in after.items() if k!='candidate_count'},
            'exact_candidate_readback':stored['payload']==payload,
            'candidate_unverified':stored['evidence_status']=='candidate-unverified',
            'real_lean_passed':compiled.returncode==0,'exact_symbolic_checks_passed':True}
    report={'receipt':receipt,'checks':checks,'before':before,'after':after,
            'consumer_changed':False,'new_settlements':0,'ns_counterexample':False}
    for name,obj in [('candidate.json',payload),('report.json',report)]:
        (out/name).write_text(json.dumps(obj,ensure_ascii=False,indent=2),encoding='utf-8')
    if not all(checks.values()):
        raise AssertionError(checks)
    return {'receipt':receipt,'checks':checks,'new_settlements':0,'ns_counterexample':False}


if __name__=='__main__':
    p=argparse.ArgumentParser(description=__doc__)
    p.add_argument('--db',default=str(ROOT/'data/brk.sqlite3'))
    p.add_argument('--out',required=True)
    args=p.parse_args()
    print(json.dumps(run(args.out,args.db),indent=2))
