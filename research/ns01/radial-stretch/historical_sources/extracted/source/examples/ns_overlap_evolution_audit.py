"""Audit the overlap balance and an exact Stokes viscous contribution.

The Stokes family is tested to fail the nonlinear NS swirl equation.
Only conditional logical/algebraic sublemmas are Lean checked.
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
from examples.ns_joint_location_audit import gaussian_polynomial

ROOT=Path(__file__).resolve().parents[1]
PIN='fc4f59e577feb1a4956671bc04ac18aaaf8cd842'


def sha(data):
    return hashlib.sha256(data).hexdigest()


def symbolic_checks():
    r=sp.Symbol('r',positive=True)
    z,t=sp.symbols('z t',real=True)
    nu=sp.Symbol('nu',positive=True)
    Ug=sp.Function('U')(r,z,t)
    fg=sp.Function('f')(r,z,t)
    wg=sp.Function('u_z')(r,z,t)
    pg=sp.Function('p')(r,z,t)
    def lap(v):
        return sp.diff(v,r,2)+sp.diff(v,r)/r+sp.diff(v,z,2)
    def L5(v):
        return sp.diff(v,r,2)+3*sp.diff(v,r)/r+sp.diff(v,z,2)
    urg=r*Ug
    Vg=sp.diff(Ug,z)
    U_rhs=nu*L5(Ug)-urg*sp.diff(Ug,r)-wg*sp.diff(Ug,z)-Ug**2+fg**2/r**2-sp.diff(pg,r)/r
    radial_ns=sp.diff(urg,t)+urg*sp.diff(urg,r)+wg*sp.diff(urg,z)-fg**2/r+sp.diff(pg,r)-nu*(lap(urg)-urg/r**2)
    U_equation=sp.diff(Ug,t)-U_rhs
    assert sp.simplify(radial_ns/r-U_equation)==0
    V_rhs=nu*L5(Vg)-urg*sp.diff(Vg,r)-wg*sp.diff(Vg,z)+sp.diff(fg**2/r**2,z)-sp.diff(pg,r,z)/r
    V_res=sp.simplify(sp.diff(U_rhs,z)-V_rhs)
    V_res=sp.simplify(V_res.subs(sp.diff(wg,z),-2*Ug-r*sp.diff(Ug,r)))
    assert V_res==0
    # Material derivative of q/2=f^2*V^2/2 from the two PDEs.
    mat_q=fg*Vg**2*(nu*(lap(fg)-fg/r**2)-Ug*fg)+fg**2*Vg*(nu*L5(Vg)+sp.diff(fg**2/r**2,z)-sp.diff(pg,r,z)/r)
    h=fg*Vg
    grad_h2=sp.diff(h,r)**2+sp.diff(h,z)**2
    cross=sp.diff(fg,r)*sp.diff(Vg,r)+sp.diff(fg,z)*sp.diff(Vg,z)
    local_rhs=(nu*lap(h*h/2)-nu*grad_h2-2*nu*h*cross+2*nu*h*fg*sp.diff(Vg,r)/r
               -nu*h*h/r**2-Ug*h*h+h*fg*sp.diff(fg**2/r**2,z)-h*fg*sp.diff(pg,r,z)/r)
    local_res=sp.simplify(mat_q-local_rhs)
    assert local_res==0
    # Exact Stokes heat evolution from candidate #17's initial data.
    s=sp.Symbol('s',positive=True)
    L,w=sp.symbols('L w',real=True)
    a,b=sp.symbols('a b',positive=True)
    phi=a*s**(-sp.Rational(5,2))*sp.exp(-(r*r+z*z)/s)
    ur=-r*sp.diff(phi,z)
    uz=2*phi+r*sp.diff(phi,r)
    U=sp.simplify(ur/r)
    V=sp.diff(U,z)
    f=b*r*s**(-sp.Rational(5,2))*sp.exp(-(r*r+(z-L)**2)/s)
    heat_residuals=[sp.simplify(4*sp.diff(f,s)-(lap(f)-f/r**2)),
                    sp.simplify(4*sp.diff(U,s)-L5(U)),
                    sp.simplify(4*sp.diff(V,s)-L5(V)),
                    sp.simplify(4*sp.diff(uz,s)-lap(uz)),
                    sp.simplify(sp.diff(r*ur,r)/r+sp.diff(uz,z))]
    assert all(v==0 for v in heat_residuals)
    adv_swirl=sp.simplify(ur*sp.diff(f,r)+uz*sp.diff(f,z)+U*f)
    non_ns_witness=sp.simplify(adv_swirl.subs({r:sp.Rational(1,2),z:0,L:4,s:1,a:1,b:1}))
    assert non_ns_witness==6*sp.exp(-sp.Rational(33,2))
    radial=sp.integrate(r**3*sp.exp(-4*r*r/s),(r,0,1))
    axial=gaussian_polynomial((1-2*(w+L/2)**2/s)**2,w,4/s)*sp.exp(-L*L/s)
    Q=sp.simplify(4*a*a*b*b*s**(-12)*radial*axial)
    C=a*a*b*b*sp.sqrt(sp.pi)/256
    P=lambda x:4*x*x-4*x+11
    R=lambda x:8*x**3-100*x*x+106*x-209
    F=1-(1+4/s)*sp.exp(-4/s)
    Q_closed=C*s**(-sp.Rational(19,2))*F*P(L*L/s)*sp.exp(-L*L/s)
    assert sp.simplify(Q-Q_closed)==0
    rate=sp.simplify((4*nu*sp.diff(Q_closed,s)).subs(s,1))
    rate_expected=2*nu*C*sp.exp(-L*L)*((1-5*sp.exp(-4))*R(L*L)-32*sp.exp(-4)*P(L*L))
    assert sp.simplify(rate-rate_expected)==0
    assert R(16)==8655 and P(16)==971
    bracket4=8655-74347*sp.exp(-4)
    assert sp.simplify(rate.subs(L,4)-2*nu*C*sp.exp(-16)*bracket4)==0
    assert 8655*13-74347>0  # exp(4)>1+4+4^2/2=13 by the positive series.
    # Independently integrate the instantaneous viscosity contribution, without using Q_s.
    f0,V0=f.subs(s,1),V.subs(s,1)
    visc_density=(2*f0*V0**2*(lap(f0)-f0/r**2)+2*f0**2*V0*L5(V0))*r
    poly=sp.simplify(visc_density/(a*a*b*b*sp.exp(-4*r*r-2*(z-L)**2-2*z*z)))
    axial_poly=gaussian_polynomial(poly.subs(z,w+L/2),w,sp.Integer(4))
    integrated=0
    for (n,),coeff in sp.Poly(sp.expand(axial_poly),r).terms():
        integrated+=coeff*sp.integrate(r**n*sp.exp(-4*r*r),(r,0,1))
    integrated=sp.simplify(nu*a*a*b*b*sp.exp(-L*L)*integrated)
    assert sp.simplify(integrated-rate)==0
    relative=sp.simplify(rate/Q_closed.subs(s,1))
    relative_limit=sp.limit(relative/L**2,L,sp.oo)
    assert sp.simplify(relative_limit-4*nu)==0, str(relative_limit)
    rows=[]
    for ell in [0,1,2,3,4,6]:
        q0=sp.N(Q_closed.subs({L:ell,s:1,a:1,b:1}),18)
        qrate=sp.N(rate.subs({L:ell,a:1,b:1,nu:1}),18)
        rows.append({'L':ell,'Q_R_at_0':str(q0),'viscous_Q_derivative_at_0_nu_1':str(qrate),
                     'relative_viscous_rate':str(sp.N(qrate/q0,18))})
    assert rate.subs({L:0,a:1,b:1,nu:1})<0
    assert sp.N(rate.subs({L:4,a:1,b:1,nu:1}))>0
    evolution=[]
    for tau in [sp.Integer(0),sp.Rational(1,100),sp.Rational(1,20),sp.Rational(1,10)]:
        val=Q_closed.subs({a:1,b:1,L:4,s:1+4*tau})
        evolution.append({'t_nu_1':str(tau),'Q_R_Stokes':str(sp.N(val,18))})
    return {'sympy_version':sp.__version__,'R':1,
            'radial_NS_to_U_residual':'0','V_material_equation_residual':str(V_res),
            'local_Q_balance_residual':str(local_res),
            'V_equation':'D_t V = nu*L5 V + partial_z(f^2/r^2) - p_rz/r',
            'Q_balance_preserves':['pressure mixed derivative work','swirl gradient source',
                                  'cross diffusion','radial geometry and potential','U-weighted term','finite-R boundary flux'],
            'Stokes_heat_residuals':[str(v) for v in heat_residuals],
            'Stokes_s':'1+4*nu*t','Stokes_f':str(f),'Stokes_U':str(U),'Stokes_V':str(V),
            'Stokes_p':0,'is_exact_stokes_solution':True,'is_full_NS_solution':False,
            'nonlinear_swirl_residual_witness':str(non_ns_witness),
            'Q_R_closed':str(Q_closed),'Q_viscosity_rate_at_0':str(rate_expected),
            'direct_viscosity_integration_matches_rate':True,
            'L_4_positive_rate_bracket':str(bracket4),
            'positive_bracket_analytic_reason':'exp(4)>13 and 8655*13-74347>0',
            'relative_viscous_rate':str(relative),
            'relative_rate_over_L_squared_limit':str(relative_limit),
            'uniform_homogeneous_termwise_Gronwall_from_translation_invariant_norms':'not valid for this Stokes/viscous diagnostic; additive forcing not refuted',
            'rate_samples_a_b_nu_1':rows,'Stokes_L_4_evolution':evolution,
            'full_NS_Q_derivative_sign':'not-computed; pressure and nonlinear terms not evaluated',
            'new_independent_time_budget':False,'consumer_settlement':False}


def run(out,db_path):
    out=Path(out).resolve()
    out.mkdir(parents=True,exist_ok=False)
    started=time.perf_counter()
    store=Store(db_path)
    before=store.state(RESEARCH)
    protected=protected_rows(store)
    with store.connect() as db:
        old=[dict(r) for r in db.execute('SELECT * FROM candidates ORDER BY id')]
    if store.candidate(RESEARCH,17)['payload'].get('record_type')!='ns-same-velocity-axial-location-audit':
        raise ValueError('Unexpected previous audit')
    frozen=out/'FrozenOverlapEvolution.lean'
    frozen.write_bytes((ROOT/'analysis_case/NSOverlapEvolution.lean').read_bytes())
    doc=(ROOT/'NS_OVERLAP_EVOLUTION.md').read_bytes()
    (out/'analytic-proof.md').write_bytes(doc)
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
        raise RuntimeError('Pinned Lean/mathlib mismatch; unverified')
    checked=execute([str(lake),'env','lean',str(frozen)])
    log=checked.stdout+checked.stderr
    (out/'lean.log').write_text(version.stdout+log,encoding='utf-8')
    if checked.returncode or 'error:' in log or 'warning:' in log:
        raise RuntimeError('Lean rejected source; see lean.log')
    axioms={}
    for name in ['explicit_stretch_cancellation','diffusion_cross_identity','rate_polynomial_identity','finite_radius_rate_positive']:
        match=re.search(r"'BRKOverlapEvolution\."+name+r"' depends on axioms: \[([^\]]*)\]",log)
        if not match:
            raise ValueError('Missing axiom output '+name)
        used={v.strip() for v in match[1].split(',') if v.strip()}
        if not used<={'propext','Classical.choice','Quot.sound'}:
            raise ValueError('Unapproved axiom')
        axioms[name]=sorted(used)
    symbolic=symbolic_checks()
    (out/'symbolic.json').write_text(json.dumps(symbolic,indent=2),encoding='utf-8')
    payload={
        'record_type':'ns-overlap-evolution-and-viscosity-audit','parent_candidates':[13,14,15,16,17],
        'evidence_level':'symbolically checked conditional NS balance; exact Stokes heat evolution; real Lean scalar sublemmas',
        'analytic_result':'explicit V self-stretch terms cancel, but Q balance retains pressure, swirl source, cross diffusion, geometry and radial boundary flux',
        'diagnostic_result':'viscous contribution to Q_1 derivative at the previous Gaussian datum with L=4 is strictly positive',
        'exact_time_model':'unforced linear Stokes heat flow only','is_full_NS_time_solution':False,
        'full_NS_derivative_sign_computed':False,'pressure_was_deleted_from_NS_identity':False,
        'viscous_monotonicity_for_Q':'not a valid general termwise assumption',
        'small_overlap_propagation_proved':False,'new_independent_time_budget':False,
        'consumer_activation':'not_authorized','binding_status':'unresolved',
        'domain_compatible_with_active_study':False,'formal_settlement':False,
        'creates_transport_certificate':False,'scc_or_equivalence':False,'excluded_routes':[],
        'formal_scope':'scalar self-stretch cancellation, product-gradient identity, rate polynomial, positivity conditional on E>=13',
        'formalization_gaps':['material derivative and concrete smooth NS PDE bridge',
                              'spatial integration and finite-radius boundary traces',
                              'Gaussian Stokes solution and exact integrals',
                              'Real.exp(4)>=13 instantiated in Lean',
                              'pressure/nonlinear contributions and independent time budget',
                              'typed frozen-consumer binding'],
        'full_NS_or_Stokes_statement_lean_verified':False,
        'remaining_obligations':['joint estimate including pressure work and cross diffusion or direct signed consumer control',
                                  'independent spacetime overlap budget','original exact consumer binding'],
        'symbolic_summary':symbolic,'lean_version':version.stdout.strip(),'mathlib_commit':PIN,
        'actual_axiom_dependencies':axioms,'lean_source_sha256':sha(frozen.read_bytes()),
        'lean_log_sha256':sha((out/'lean.log').read_bytes()),'analytic_proof_sha256':sha(doc),
        'symbolic_sha256':sha((out/'symbolic.json').read_bytes()),
        'equation_reference':'https://web.mit.edu/2.25/www/pdf/viscous_flow_eqn.pdf',
        'operation':'local explicit AUDIT; no automatic router authorization claimed',
        'model_tokens':None,'model_cost_usd':None,'local_wall_seconds_before_registration':time.perf_counter()-started}
    run_hash=sha(json.dumps(payload,sort_keys=True).encode())
    receipt=store.submit(RESEARCH,before['head'],'ns-overlap-evolution-'+run_hash[:24],'note',payload)
    stored=store.candidate(RESEARCH,receipt['candidate_id'])
    after=store.state(RESEARCH)
    with store.connect() as db:
        candidates=[dict(r) for r in db.execute('SELECT * FROM candidates ORDER BY id')]
    checks={'protected_tables_unchanged':protected_rows(store)==protected,
            'prior_candidates_unchanged':all(r in candidates for r in old),
            'core_state_unchanged':{k:v for k,v in before.items() if k!='candidate_count'}==
                                    {k:v for k,v in after.items() if k!='candidate_count'},
            'exact_candidate_readback':stored['payload']==payload,
            'candidate_unverified':stored['evidence_status']=='candidate-unverified',
            'real_lean_passed':checked.returncode==0,'symbolic_checks_passed':True}
    report={'receipt':receipt,'checks':checks,'before':before,'after':after,
            'new_settlements':0,'consumer_changed':False,'is_full_NS_time_solution':False}
    for name,obj in [('candidate.json',payload),('report.json',report)]:
        (out/name).write_text(json.dumps(obj,ensure_ascii=False,indent=2),encoding='utf-8')
    if not all(checks.values()):
        raise AssertionError(checks)
    return {'receipt':receipt,'checks':checks,'new_settlements':0}


if __name__=='__main__':
    p=argparse.ArgumentParser(description=__doc__)
    p.add_argument('--db',default=str(ROOT/'data/brk.sqlite3'))
    p.add_argument('--out',required=True)
    args=p.parse_args()
    print(json.dumps(run(args.out,args.db),indent=2))
