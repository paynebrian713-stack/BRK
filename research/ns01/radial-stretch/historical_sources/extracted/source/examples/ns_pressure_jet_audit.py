"""Whole-space pressure and NS-consistent first derivative at fixed Gaussian data.

No periodic grid, finite-box pressure solve, time trajectory, or settlement adapter.
"""
import argparse, hashlib, json, os, re, subprocess, time
from pathlib import Path
import sympy as sp
import mpmath as mp
from brk_mcp.storage import Store
from examples.register_ns_recovery import RESEARCH, protected_rows
from examples.ns_joint_location_audit import gaussian_polynomial

ROOT=Path(__file__).resolve().parents[1]
PIN='fc4f59e577feb1a4956671bc04ac18aaaf8cd842'
def sha(data): return hashlib.sha256(data).hexdigest()


def compute():
    r=sp.Symbol('r',positive=True)
    z,L,w=sp.symbols('z L w',real=True)
    v=sp.Symbol('v',nonnegative=True)
    G=sp.exp(-2*(r*r+z*z))
    GL=sp.exp(-2*(r*r+(z-L)**2))
    ur=2*r*z*sp.exp(-r*r-z*z)
    uz=2*(1-r*r)*sp.exp(-r*r-z*z)
    f=r*sp.exp(-r*r-(z-L)**2)
    def lap(g): return sp.diff(g,r,2)+sp.diff(g,r)/r+sp.diff(g,z,2)
    def dperp(g): return sp.diff(g,r,2)+sp.diff(g,r)/r
    Sp=sp.simplify(sp.diff(ur,r)**2+(ur/r)**2+sp.diff(uz,z)**2+2*sp.diff(ur,z)*sp.diff(uz,r))
    Ss=sp.simplify(-2*f*sp.diff(f,r)/r)
    assert sp.simplify(Sp-(16*r**4+16*r*r*z*z-32*r*r+24*z*z)*G)==0
    assert sp.simplify(Ss-(-2+4*r*r)*GL)==0
    pG=(sp.Rational(1,4)-r*r)*G
    # -Delta H=G; hence p_pol=(7/4)H_zz+pG, p_swirl=-(GL+HL_zz)/4.
    assert sp.simplify(sp.Rational(7,4)*sp.diff(G,z,2)-lap(pG)-Sp)==0
    assert sp.simplify(dperp(GL)/4-Ss)==0
    gv=sp.exp(-2*v*v*(r*r+z*z))
    assert sp.simplify(-lap(gv/4)-sp.diff(v**3*gv,v))==0
    # This proves -Delta (1/4 integral_0^1 gv dv)=G by endpoint evaluation.
    pol_kernel=r*(-84*v**6*z+112*v**8*z**3)*gv
    assert sp.simplify(sp.Rational(7,16)*sp.diff(gv,r,z,3)-pol_kernel)==0
    gvl=sp.exp(-2*v*v*(r*r+(z-L)**2))
    swirl_kernel=r*(12*v**6*(z-L)-16*v**8*(z-L)**3)*gvl
    assert sp.simplify(-sp.diff(gvl,r,z,3)/16-swirl_kernel)==0
    # Independent Cartesian computation of the pressure source.
    x,y=sp.symbols('x y',real=True)
    e0=sp.exp(-x*x-y*y-z*z)
    eL=sp.exp(-x*x-y*y-(z-L)**2)
    u=[2*x*z*e0-y*eL,2*y*z*e0+x*eL,2*(1-x*x-y*y)*e0]
    coords=[x,y,z]
    cartsource=sum(sp.diff(u[j],coords[i])*sp.diff(u[i],coords[j]) for i in range(3) for j in range(3))
    assert sp.simplify(cartsource.subs({x:r,y:0})-Sp-Ss)==0
    def moment(poly,p,q):
        A=p+q
        return gaussian_polynomial(poly.subs(z,w+q*L/A),w,A)*sp.exp(-p*q*L*L/A)
    c5=(1-6*sp.exp(-5))/50
    d5=(2-37*sp.exp(-5))/250
    assert sp.simplify(c5-sp.integrate(r**3*sp.exp(-5*r*r),(r,0,1)))==0
    assert sp.simplify(d5-sp.integrate(r**5*sp.exp(-5*r*r),(r,0,1)))==0
    Z2=moment(z*(1-2*z*z)**2,sp.Integer(3),sp.Integer(2))
    Z1=moment(z*(1-2*z*z),sp.Integer(3),sp.Integer(2))
    Zs=moment((z-L)*(1-2*z*z),sp.Integer(1),sp.Integer(4))
    terms={'transport_boundary':-8*sp.exp(-5)*Z2,
           'U_stretch':-16*c5*Z2,
           'swirl_source':-16*c5*Zs,
           'pressure_pol_local':-4*(12*c5-16*d5)*Z1,
           'pressure_swirl_local':16*c5*Zs}
    assert sp.simplify(terms['swirl_source']+terms['pressure_swirl_local'])==0
    A=3+2*v*v
    cr=(1-(1+A)*sp.exp(-A))/(2*A*A)
    polH=-4*cr*moment((1-2*z*z)*(-84*v**6*z+112*v**8*z**3),1+2*v*v,sp.Integer(2))
    swH=-4*cr*moment((1-2*z*z)*(12*v**6*(z-L)-16*v**8*(z-L)**3),sp.Integer(1),2+2*v*v)
    for expr in list(terms.values())+[polH,swH]:
        assert sp.simplify(expr.subs(L,-L)+expr)==0
    P=lambda x:4*x*x-4*x+11
    R=lambda x:8*x**3-100*x*x+106*x-209
    D=sp.sqrt(sp.pi)/128*sp.exp(-L*L)*((1-5*sp.exp(-4))*R(L*L)-32*sp.exp(-4)*P(L*L))
    assert sp.simplify(D.subs(L,-L)-D)==0
    # Non-pressure terms also checked directly against the local NS Q derivative.
    U=ur/r
    V=sp.diff(U,z)
    adv_density=(-ur*sp.diff(f*f*V*V,r)-uz*sp.diff(f*f*V*V,z))*r
    flux_identity=sp.simplify(adv_density+sp.diff(r*ur*f*f*V*V,r)+sp.diff(r*uz*f*f*V*V,z))
    assert flux_identity==0
    exact={'source_polynomial_poloidal':str(sp.simplify(Sp/G)),
           'source_polynomial_swirl':str(sp.simplify(Ss/GL)),
           'pressure_poisson_and_kernel_residuals':'all zero',
           'pressure_representation':'H(r,z)=1/4*integral_0^1 exp(-2*v^2*(r^2+z^2)) dv; p=a^2*((7/4)*H_zz+(1/4-r^2)*G)-b^2/4*(G_L+H_L_zz)',
           'local_terms_a_b_1':{name:str(sp.factor(expr)) for name,expr in terms.items()},
           'pressure_pol_nonlocal_integrand':str(polH),
           'pressure_swirl_nonlocal_integrand':str(swH),
           'viscous_coefficient_D':str(D),
           'local_swirl_source_pressure_cancellation':True,
           'nonlinear_terms_odd_in_L':True,'viscous_term_even_in_L':True,
           'analytic_sign_result':'Qprime(+4)+Qprime(-4)=2*nu*D(4)>0, hence at least one NS-consistent initial derivative is positive',
           'sign_result_needs_quadrature':False}
    funcs={name:sp.lambdify(L,expr,'mpmath') for name,expr in terms.items()}
    fp=sp.lambdify((v,L),polH,'mpmath')
    fs=sp.lambdify((v,L),swH,'mpmath')
    fd=sp.lambdify(L,D,'mpmath')
    runs=[]
    for digits in [25,45]:
        mp.mp.dps=digits
        rows=[]
        for ell in [0,4,-4]:
            values={name:fun(ell) for name,fun in funcs.items()}
            values['pressure_pol_nonlocal']=mp.quadgl(lambda q:fp(q,ell),[0,mp.mpf('.25'),mp.mpf('.5'),mp.mpf('.75'),1],maxdegree=6)
            values['pressure_swirl_nonlocal']=mp.quadgl(lambda q:fs(q,ell),[0,mp.mpf('.25'),mp.mpf('.5'),mp.mpf('.75'),1],maxdegree=6)
            values['viscosity']=fd(ell)  # a=b=nu=1
            values['total_NS_initial_Q_derivative']=mp.fsum(values.values())
            assert abs(values['swirl_source']+values['pressure_swirl_local'])<mp.mpf('1e-20')
            rows.append({'L':ell,'terms':{name:mp.nstr(val,digits) for name,val in values.items()}})
        runs.append({'digits':digits,'rows':rows})
    mp.mp.dps=45
    for row0,row1 in zip(runs[0]['rows'],runs[1]['rows']):
        for name in row0['terms']:
            x0=mp.mpf(row0['terms'][name]);x1=mp.mpf(row1['terms'][name])
            assert abs(x0-x1)<=mp.mpf('1e-18')*max(abs(x1),mp.mpf('1e-30'))
    rows=runs[1]['rows']
    plus=mp.mpf(rows[1]['terms']['total_NS_initial_Q_derivative'])
    minus=mp.mpf(rows[2]['terms']['total_NS_initial_Q_derivative'])
    d4=mp.mpf(rows[1]['terms']['viscosity'])
    assert abs(plus+minus-2*d4)<mp.mpf('1e-35')
    return {'sympy_version':sp.__version__,'mpmath_version':mp.__version__,
            'exact_symbolic':exact,'numerical_runs':runs,
            'quadrature_convergence_check':True,'rigorous_numerical_interval':False,
            'unbounded_R3_pressure':True,'periodic_or_finite_box_pressure_used':False,
            'a_b_nu':1,'R':1,'is_NS_consistent_first_time_derivative':True,
            'is_constructed_NS_time_trajectory':False,'global_regularity_result':False}


def run(out,db_path):
    out=Path(out).resolve();out.mkdir(parents=True,exist_ok=False)
    started=time.perf_counter();store=Store(db_path)
    before=store.state(RESEARCH);protected=protected_rows(store)
    with store.connect() as db: old=[dict(r) for r in db.execute('SELECT * FROM candidates ORDER BY id')]
    if store.candidate(RESEARCH,18)['payload']['record_type']!='ns-overlap-evolution-and-viscosity-audit':raise ValueError('Unexpected parent')
    frozen=out/'FrozenPressureJet.lean';frozen.write_bytes((ROOT/'analysis_case/NSPressureJet.lean').read_bytes())
    doc=(ROOT/'NS_PRESSURE_JET.md').read_bytes();(out/'analytic-proof.md').write_bytes(doc)
    env=dict(os.environ);env.pop('LEAN_PATH',None);env.pop('LEAN_SRC_PATH',None)
    lake=Path(os.environ['USERPROFILE'])/'.elan/bin/lake.exe'
    def execute(args):return subprocess.run(args,cwd=ROOT/'analysis_case',env=env,capture_output=True,text=True,encoding='utf-8',timeout=150)
    version=execute([str(lake),'env','lean','--version'])
    commit=execute(['git','-C',str(ROOT/'analysis_case/.lake/packages/mathlib'),'rev-parse','HEAD'])
    if version.returncode or 'version 4.36.0,' not in version.stdout or commit.returncode or commit.stdout.strip()!=PIN:raise RuntimeError('Pinned toolchain mismatch')
    result=execute([str(lake),'env','lean',str(frozen)]);log=result.stdout+result.stderr
    (out/'lean.log').write_text(version.stdout+log,encoding='utf-8')
    if result.returncode or 'error:' in log or 'warning:' in log:raise RuntimeError('Lean failed; see log')
    axioms={}
    for name in ['reversal_pair_sum','positive_member_of_reversal_pair']:
        m=re.search(r"'BRKPressureJet\."+name+r"' depends on axioms: \[([^\]]*)\]",log)
        if not m:raise ValueError('Missing axiom audit')
        used={s.strip() for s in m[1].split(',') if s.strip()}
        if not used<={'propext','Classical.choice','Quot.sound'}:raise ValueError('Unexpected axiom')
        axioms[name]=sorted(used)
    calculated=compute();(out/'calculation.json').write_text(json.dumps(calculated,indent=2),encoding='utf-8')
    payload={'record_type':'ns-whole-space-pressure-initial-derivative-audit','parent_candidates':[17,18],
             'evidence_level':'analytic whole-space pressure construction, exact symbolic identities, converged numerical diagnostic and real Lean scalar pair lemma',
             'result':'NS-consistent Q_1 first derivative includes pressure; reversal pair has positive mean at L=4',
             'pressure_normalization':'smooth unbounded-R3 decaying Newton pressure, up to irrelevant constant',
             'is_constructed_NS_time_trajectory':False,'global_regularity_result':False,
             'numerical_signs_are_interval_certified':False,'pair_positive_mean_requires_quadrature':False,
             'consumer_activation':'not_authorized','binding_status':'unresolved','domain_compatible_with_active_study':False,
             'formal_settlement':False,'creates_transport_certificate':False,'scc_or_equivalence':False,'excluded_routes':[],
             'new_independent_time_budget':False,'new_assumptions_frozen':False,
             'formal_scope':'scalar reversal-pair sum and positive-member implication only',
             'full_pressure_or_NS_first_derivative_Lean_verified':False,
             'formalization_gaps':['concrete Gaussian pressure inverse and PDE bridge','space integrals, parity and initial-time derivative','precise numerical intervals','typed frozen-consumer binding'],
             'remaining_obligations':['joint spacetime estimate beyond one initial derivative','independent consumer budget','original consumer binding'],
             'actual_axiom_dependencies':axioms,'lean_version':version.stdout.strip(),'mathlib_commit':PIN,
             'calculation_summary':calculated,'lean_source_sha256':sha(frozen.read_bytes()),
             'lean_log_sha256':sha((out/'lean.log').read_bytes()),'analytic_proof_sha256':sha(doc),
             'calculation_sha256':sha((out/'calculation.json').read_bytes()),
             'operation':'local explicit AUDIT; no automatic router authorization claimed','model_tokens':None,'model_cost_usd':None,
             'wall_seconds_before_registration':time.perf_counter()-started}
    request='ns-pressure-jet-'+sha(json.dumps(payload,sort_keys=True).encode())[:24]
    receipt=store.submit(RESEARCH,before['head'],request,'note',payload)
    stored=store.candidate(RESEARCH,receipt['candidate_id']);after=store.state(RESEARCH)
    with store.connect() as db: current=[dict(r) for r in db.execute('SELECT * FROM candidates ORDER BY id')]
    checks={'protected_tables_unchanged':protected_rows(store)==protected,'prior_candidates_unchanged':all(r in current for r in old),
            'core_state_unchanged':{k:v for k,v in before.items() if k!='candidate_count'}=={k:v for k,v in after.items() if k!='candidate_count'},
            'exact_candidate_readback':stored['payload']==payload,'candidate_unverified':stored['evidence_status']=='candidate-unverified',
            'real_Lean_passed':result.returncode==0,'symbolic_and_numerical_checks_passed':True}
    report={'receipt':receipt,'checks':checks,'before':before,'after':after,'new_settlements':0,'consumer_changed':False}
    for name,obj in [('candidate.json',payload),('report.json',report)]: (out/name).write_text(json.dumps(obj,ensure_ascii=False,indent=2),encoding='utf-8')
    if not all(checks.values()):raise AssertionError(checks)
    return {'receipt':receipt,'checks':checks,'new_settlements':0}


if __name__=='__main__':
    p=argparse.ArgumentParser(description=__doc__);p.add_argument('--db',default=str(ROOT/'data/brk.sqlite3'));p.add_argument('--out',required=True)
    args=p.parse_args();print(json.dumps(run(args.out,args.db),indent=2))
