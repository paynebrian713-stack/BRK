"""Exact same-velocity instantaneous audit of lost axial co-location.

This is not a computed NS time trajectory or a closure certificate.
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

ROOT=Path(__file__).resolve().parents[1]
PIN='fc4f59e577feb1a4956671bc04ac18aaaf8cd842'


def sha(data):
    return hashlib.sha256(data).hexdigest()


def gaussian_polynomial(poly,var,alpha):
    result=0
    for (n,),coef in sp.Poly(sp.expand(poly),var).terms():
        if n%2==0:
            result+=coef*sp.gamma(sp.Rational(n+1,2))/alpha**sp.Rational(n+1,2)
    return sp.simplify(result)


def symbolic_checks():
    r=sp.Symbol('r',positive=True)
    z,L,w=sp.symbols('z L w',real=True)
    a,b=sp.symbols('a b',positive=True)
    phi=a*sp.exp(-r*r-z*z)
    ur=-r*sp.diff(phi,z)
    uz=2*phi+r*sp.diff(phi,r)
    f=b*r*sp.exp(-r*r-(z-L)**2)
    U=sp.simplify(ur/r)
    Uz=sp.diff(U,z)
    Omega=sp.simplify((sp.diff(ur,z)-sp.diff(uz,r))/r)
    J=sp.simplify(-sp.diff(f,z)/r)
    Jr=sp.diff(J,r)
    div=sp.simplify(sp.diff(r*ur,r)/r+sp.diff(uz,z))
    elliptic=sp.simplify(sp.diff(U,r,2)+3/r*sp.diff(U,r)+sp.diff(U,z,2)-sp.diff(Omega,z))
    assert div==0 and elliptic==0
    assert sp.simplify(Omega-a*(10-4*r*r-4*z*z)*sp.exp(-r*r-z*z))==0
    assert sp.diff(Omega,L)==0
    W2=b*b*r**4*sp.exp(-2*r*r)  # attained at z=L, with f>=0 for a,b,r>0
    assert sp.simplify((r*f).subs(z,L)**2-W2)==0
    assert sp.diff(W2,L)==0
    qpoly=(1-2*z*z)**2
    tpoly=(z-L)*(1-2*z*z)
    fullpoly=tpoly-z*(1-2*(z-L)**2)
    qexpected=4*a*a*b*b*r**3*qpoly*sp.exp(-4*r*r-2*(z-L)**2-2*z*z)
    texpected=8*a*b*b*r**3*tpoly*sp.exp(-3*r*r-2*(z-L)**2-z*z)
    fullexpected=8*a*b*b*r**3*fullpoly*sp.exp(-3*r*r-2*(z-L)**2-z*z)
    assert sp.simplify(f*f*Uz*Uz*r-qexpected)==0
    assert sp.simplify(-f*Jr*Uz*r-texpected)==0
    assert sp.simplify(f*(sp.diff(J,z)*sp.diff(U,r)-Jr*Uz)*r-fullexpected)==0
    # The completions of squares are checked, not silently assumed.
    assert sp.expand(2*(z-L)**2+2*z*z-4*(z-L/2)**2-L*L)==0
    assert sp.expand(2*(z-L)**2+z*z-3*(z-2*L/3)**2-sp.Rational(2,3)*L*L)==0
    rq=sp.integrate(r**3*sp.exp(-4*r*r),(r,0,1))
    rt=sp.integrate(r**3*sp.exp(-3*r*r),(r,0,1))
    qz=gaussian_polynomial(qpoly.subs(z,w+L/2),w,sp.Integer(4))*sp.exp(-L*L)
    tz=gaussian_polynomial(tpoly.subs(z,w+2*L/3),w,sp.Integer(3))*sp.exp(-2*L*L/3)
    fullz=gaussian_polynomial(fullpoly.subs(z,w+2*L/3),w,sp.Integer(3))*sp.exp(-2*L*L/3)
    Q=sp.factor(4*a*a*b*b*rq*qz)
    T=sp.factor(8*a*b*b*rt*tz)
    fullT=sp.factor(8*a*b*b*rt*fullz)
    Qbar=sp.simplify(4*a*a*b*b*rq*gaussian_polynomial(qpoly,z,sp.Integer(2)))
    ratio=sp.simplify(Q/Q.subs(L,0))
    assert sp.simplify(ratio-(4*L**4-4*L**2+11)*sp.exp(-L*L)/11)==0
    assert T.subs(L,0)==0 and fullT.subs(L,0)==0
    assert sp.simplify(T.subs(L,-1)+T.subs(L,1))==0 and T.subs(L,1)!=0
    assert sp.simplify(Q.subs(L,-1)-Q.subs(L,1))==0
    assert sp.simplify(ratio.subs(L,1)-sp.exp(-1))==0
    assert sp.limit(Q,L,sp.oo)==0 and sp.limit(T,L,sp.oo)==0
    # Axial translation invariance of swirl/J norms is verified by change of variable.
    shifted_f=sp.simplify(f.subs(z,w+L))
    shifted_J=sp.simplify(J.subs(z,w+L))
    assert sp.diff(shifted_f,L)==0 and sp.diff(shifted_J,L)==0
    # Cartesian regularity at the axis can be read directly in this expression.
    x,y=sp.symbols('x y',real=True)
    smooth_cartesian=[2*a*x*z*sp.exp(-x*x-y*y-z*z)-b*y*sp.exp(-x*x-y*y-(z-L)**2),
                      2*a*y*z*sp.exp(-x*x-y*y-z*z)+b*x*sp.exp(-x*x-y*y-(z-L)**2),
                      2*a*(1-x*x-y*y)*sp.exp(-x*x-y*y-z*z)]
    cart_div=sp.simplify(sum(sp.diff(v,c) for v,c in zip(smooth_cartesian,[x,y,z])))
    assert cart_div==0
    samples=[]
    for ell in [0,1,2,4,8]:
        q=sp.N(Q.subs({L:ell,a:1,b:1}),18)
        qb=sp.N(Qbar.subs({a:1,b:1}),18)
        assert 0<q<=qb
        samples.append({'L':ell,'Q_R':str(q),'Q_over_Q_at_zero':str(sp.N(ratio.subs(L,ell),18)),
                        'Q_over_axial_sup_bound':str(sp.N((Q/Qbar).subs({L:ell}),18)),
                        'T_R_z':str(sp.N(T.subs({L:ell,a:1,b:1}),18))})
    return {'sympy_version':sp.__version__,'R':1,'parameters':'a,b>0, L real',
            'u_r':str(ur),'u_theta':str(f),'u_z':str(uz),'U':str(U),
            'Omega':str(Omega),'J':str(J),'W_squared':str(W2),
            'cylindrical_divergence_residual':str(div),'cartesian_divergence_residual':str(cart_div),
            'elliptic_residual':str(elliptic),'Q_R':str(Q),'T_R_z':str(T),
            'full_two_term_stretching_restricted_r_less_1':str(fullT),
            'axial_sup_bound_Qbar_R':str(Qbar),'Q_over_Q_at_zero':str(ratio),
            'Q_limit_at_infinite_shift':'0','T_limit_at_infinite_shift':'0',
            'fixed_across_L':['W(r)','Omega(r,z)','B_R','m_R','M_R','||u||_2','||grad u||_2',
                              '||J||_2','||grad J||_2','||Omega||_2','||grad Omega||_2','A_lambda'],
            'reason_M_is_fixed':'both W and Omega are identical pointwise across L; no numerical quadrature needed',
            'same_velocity_consistency':True,'smooth_cartesian_axis_extension':True,
            'is_ns_time_trajectory':False,'all_time_estimate_or_regularity_result':False,
            'samples_a_b_equal_1':samples,
            'exact_recovery_failure':'L=0,1 have the same (W,Omega) and different Q_R; L=+1,-1 have opposite T_R_z',
            'upper_bound_invalidated':False,'novelty_claim':False}


def run(out,db_path):
    out=Path(out).resolve()
    out.mkdir(parents=True,exist_ok=False)
    started=time.perf_counter()
    store=Store(db_path)
    before=store.state(RESEARCH)
    protected=protected_rows(store)
    with store.connect() as db:
        old_candidates=[dict(r) for r in db.execute('SELECT * FROM candidates ORDER BY id')]
    parent=store.candidate(RESEARCH,16)
    if parent['payload'].get('record_type')!='ns-moving-band-payment-audit':
        raise ValueError('Unexpected parent audit')
    frozen=out/'FrozenJointLocation.lean'
    frozen.write_bytes((ROOT/'analysis_case/NSJointLocation.lean').read_bytes())
    doc=(ROOT/'NS_JOINT_LOCATION.md').read_bytes()
    (out/'analytic-proof.md').write_bytes(doc)
    env=dict(os.environ)
    env.pop('LEAN_PATH',None)
    env.pop('LEAN_SRC_PATH',None)
    lake=Path(os.environ['USERPROFILE'])/'.elan/bin/lake.exe'
    def execute(args):
        return subprocess.run(args,cwd=ROOT/'analysis_case',env=env,capture_output=True,text=True,
                              encoding='utf-8',timeout=150)
    version=execute([str(lake),'env','lean','--version'])
    commit=execute(['git','-C',str(ROOT/'analysis_case/.lake/packages/mathlib'),'rev-parse','HEAD'])
    if version.returncode or 'version 4.36.0,' not in version.stdout or commit.returncode or commit.stdout.strip()!=PIN:
        raise RuntimeError('Pinned Lean/mathlib unavailable; no verification claimed')
    compiled=execute([str(lake),'env','lean',str(frozen)])
    log=compiled.stdout+compiled.stderr
    (out/'lean.log').write_text(version.stdout+log,encoding='utf-8')
    if compiled.returncode or 'warning:' in log or 'error:' in log:
        raise RuntimeError('Lean check failed; see lean.log')
    axioms={}
    for name in ['overlap_polynomial_identity','overlap_polynomial_positive','no_exact_recovery','signed_zero_precludes_positive_lower_bound']:
        match=re.search(r"'BRKJointLocation\."+name+r"' depends on axioms: \[([^\]]*)\]",log)
        if not match and "'BRKJointLocation."+name+"' does not depend on any axioms" not in log:
            raise ValueError('Missing axiom output '+name)
        used={x.strip() for x in match[1].split(',') if x.strip()} if match else set()
        if not used<={'propext','Classical.choice','Quot.sound'}:
            raise ValueError('Unexpected axiom')
        axioms[name]=sorted(used)
    symbolic=symbolic_checks()
    (out/'symbolic.json').write_text(json.dumps(symbolic,indent=2),encoding='utf-8')
    payload={
        'record_type':'ns-same-velocity-axial-location-audit','parent_candidates':[13,14,15,16],
        'evidence_level':'exact symbolic same-velocity instantaneous calculation plus real Lean conditional logical/algebraic lemmas',
        'research_result':'axial supremum envelope loses relative axial co-location even for one smooth divergence-free velocity field',
        'same_velocity_consistency':True,'is_ns_time_trajectory':False,
        'abstract_projection':'(W(r),Omega(r,z))','exact_Q_or_signed_T_recovery':'impossible on this explicitly specified instantaneous class',
        'upper_bounds_or_all_envelope_routes_refuted':False,
        'concrete_consumer_relation':'Q varies by (4L^4-4L^2+11)*exp(-L^2)/11 at fixed envelope; T_R_z can vanish or change sign',
        'new_independent_time_budget_proved':False,'new_assumptions_frozen':False,
        'consumer_activation':'not_authorized','binding_status':'unresolved',
        'domain_compatible_with_active_study':False,'formal_settlement':False,
        'creates_transport_certificate':False,'scc_or_equivalence':False,'excluded_routes':[],
        'formal_scope':'quartic identity/positivity and generic exact-recovery obstruction and scalar signed-zero lemma',
        'full_gaussian_field_or_pde_statement_lean_verified':False,
        'formalization_gaps':['concrete Gaussian fields, vorticity and integrals',
                              'actual projection collision instantiated in Lean',
                              'NS time evolution and independent overlap budget',
                              'typed frozen-consumer binding'],
        'next_obligation':'derive a noncircular spacetime estimate for actual swirl-response overlap or signed interaction; radial-only envelope refinements do not restore axial location',
        'symbolic_summary':symbolic,'lean_version':version.stdout.strip(),'mathlib_commit':PIN,
        'actual_axiom_dependencies':axioms,'lean_source_sha256':sha(frozen.read_bytes()),
        'lean_log_sha256':sha((out/'lean.log').read_bytes()),'analytic_proof_sha256':sha(doc),
        'symbolic_sha256':sha((out/'symbolic.json').read_bytes()),
        'operation':'local explicit AUDIT; no automatic router execution claimed',
        'model_tokens':None,'model_cost_usd':None,'local_wall_seconds_before_registration':time.perf_counter()-started}
    run_hash=sha(json.dumps(payload,sort_keys=True).encode())
    receipt=store.submit(RESEARCH,before['head'],'ns-joint-location-'+run_hash[:24],'note',payload)
    stored=store.candidate(RESEARCH,receipt['candidate_id'])
    after=store.state(RESEARCH)
    with store.connect() as db:
        all_candidates=[dict(r) for r in db.execute('SELECT * FROM candidates ORDER BY id')]
    checks={'protected_tables_unchanged':protected_rows(store)==protected,
            'prior_candidates_unchanged':all(r in all_candidates for r in old_candidates),
            'core_state_unchanged':{k:v for k,v in before.items() if k!='candidate_count'}==
                                    {k:v for k,v in after.items() if k!='candidate_count'},
            'exact_candidate_readback':stored['payload']==payload,
            'candidate_unverified':stored['evidence_status']=='candidate-unverified',
            'real_lean_passed':compiled.returncode==0,'symbolic_checks_passed':True}
    report={'receipt':receipt,'checks':checks,'before':before,'after':after,
            'new_settlements':0,'consumer_changed':False,'is_ns_time_trajectory':False}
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
