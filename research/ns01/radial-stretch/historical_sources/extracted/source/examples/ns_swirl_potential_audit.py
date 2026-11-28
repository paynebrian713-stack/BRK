"""General swirl-pressure reformulation, mass budget, and NS second-jet test.

No full NS trajectory or PDE settlement certificate is produced.
"""
import argparse, hashlib, json, os, re, subprocess, time
from pathlib import Path
import sympy as sp
import mpmath as mp
from brk_mcp.storage import Store
from examples.register_ns_recovery import RESEARCH, protected_rows

ROOT=Path(__file__).resolve().parents[1]
PIN='fc4f59e577feb1a4956671bc04ac18aaaf8cd842'
def sha(x):return hashlib.sha256(x).hexdigest()


def compute():
    r,s=sp.symbols('r s',positive=True)
    z,L=sp.symbols('z L',real=True)
    v,w=sp.symbols('v w',nonnegative=True)
    chi=sp.Function('chi')(r,z)
    H=sp.Function('H')(r,z)
    def lap(x):return sp.diff(x,r,2)+sp.diff(x,r)/r+sp.diff(x,z,2)
    def L5(x):return sp.diff(x,r,2)+3*sp.diff(x,r)/r+sp.diff(x,z,2)
    # F2=r*chi_r. H=(-Delta)^(-1) chi_zz is the disclosed inverse bridge.
    F2=r*sp.diff(chi,r)
    source=-sp.diff(F2,r)/r
    poisson_res=sp.simplify(-lap(chi)+sp.diff(chi,z,2)-source)
    force_res=sp.simplify(sp.diff(F2/r**2,z)-sp.diff(chi+H,r,z)/r+sp.diff(H,r,z)/r)
    commutator=sp.simplify(L5(sp.diff(H,r)/r)-sp.diff(lap(H),r)/r)
    assert poisson_res==0 and force_res==0 and commutator==0
    # Triangular Tonelli calculation: inner primitive of r is s^2/2.
    triangle=sp.integrate(r,(r,0,s))
    assert triangle==s*s/2
    examples=[]
    for poly in [s, s*(1+s*s)]:
        f_s=poly*sp.exp(-s*s-(z-L)**2)
        chi_r=sp.simplify(-sp.integrate(f_s*f_s/s,(s,r,sp.oo)))
        f_r=f_s.subs(s,r)
        assert sp.simplify(sp.diff(chi_r,r)-f_r*f_r/r)==0
        # Translation removes L before integration, keeping the actual z-profile.
        mass=sp.simplify(sp.integrate(sp.integrate(-chi_r.subs(z,z+L)*r,(r,0,sp.oo)),(z,-sp.oo,sp.oo)))
        energy=sp.simplify(sp.integrate(sp.integrate(f_r.subs(z,z+L)**2*r,(r,0,sp.oo)),(z,-sp.oo,sp.oo)))
        assert sp.simplify(mass-energy/2)==0
        examples.append({'f':str(f_r),'chi':str(chi_r),'primitive_residual':'0',
                         'mass':str(mass),'swirl_squared_L2':str(energy),'mass_identity_residual':'0'})
    # Pure-swirl datum f=r exp(-r^2-z^2), U=V=Omega=0 initially.
    gv=sp.exp(-2*v*v*(r*r+z*z))
    Rkernel=(-12*v**6*z+16*v**8*z**3)*gv
    assert sp.simplify(sp.diff(gv,r,z,3)/(16*r)-Rkernel)==0
    at_point=sp.simplify(Rkernel.subs({r:sp.Rational(1,2),z:sp.Rational(1,2)}))
    assert sp.simplify(at_point-(-6*v**6+2*v**8)*sp.exp(-v*v))==0
    # Gaussian z integral of the squared response, retaining the true finite R=1.
    A=2*(1+v*v+w*w)
    poly=(-12*v**6*z+16*v**8*z**3)*(-12*w**6*z+16*w**8*z**3)
    # Integrate at a strictly positive independent parameter first; integrating
    # the expanded v,w expression directly creates an unnecessary arg(w) branch
    # at w=0 despite A>=2. No branch condition is silently discarded.
    alpha=sp.Symbol('alpha',positive=True)
    z_integral=0
    for (n,),coef in sp.Poly(sp.expand(poly),z).terms():
        moment=sp.integrate(z**n*sp.exp(-alpha*z*z),(z,-sp.oo,sp.oo))
        z_integral+=coef*moment.subs(alpha,A)
    expected=sp.sqrt(sp.pi)*v**6*w**6*(288*(1+v*v+w*w)+480*v*v*w*w)/A**sp.Rational(7,2)
    assert sp.simplify(z_integral-expected)==0
    radial=(1-(1+A)*sp.exp(-A))/(2*A*A)
    radial_moment=sp.integrate(r**3*sp.exp(-alpha*r*r),(r,0,1)).subs(alpha,A)
    assert sp.simplify(radial-radial_moment)==0
    positive_kernel=sp.factor(radial*expected)
    fun=sp.lambdify((v,w),positive_kernel,'mpmath')
    pointfun=sp.lambdify(v,at_point,'mpmath')
    runs=[]
    for digits in [20,35]:
        mp.mp.dps=digits
        source_value=mp.quadgl(pointfun,[0,mp.mpf('.5'),1],maxdegree=5)
        coefficient=mp.quadgl(lambda x:mp.quadgl(lambda y:fun(x,y),[0,mp.mpf('.5'),1],maxdegree=4),[0,mp.mpf('.5'),1],maxdegree=4)
        assert source_value<0 and coefficient>0
        runs.append({'digits':digits,'V_t_at_r_z_half':mp.nstr(source_value,digits),
                     'quadratic_Q_coefficient_C1':mp.nstr(coefficient,digits),
                     'Q_second_derivative_at_zero':mp.nstr(2*coefficient,digits)})
    mp.mp.dps=35
    for key in ['V_t_at_r_z_half','quadratic_Q_coefficient_C1','Q_second_derivative_at_zero']:
        x=mp.mpf(runs[0][key]);y=mp.mpf(runs[1][key])
        assert abs(x-y)<mp.mpf('1e-14')*max(abs(y),mp.mpf('1e-25'))
    return {'sympy_version':sp.__version__,'mpmath_version':mp.__version__,
            'general_poisson_reformulation_residual':str(poisson_res),
            'general_source_pressure_cancellation_residual':str(force_res),
            'radial_elliptic_commutation_residual':str(commutator),
            'primitive':'chi(r,z)=-integral_r^infinity f(s,z)^2 ds/s',
            'pressure_split':'p_swirl=chi+(-Delta)^(-1) chi_zz',
            'remaining_force':'R_chi=-(1/r)*partial_rz[(-Delta)^(-1) chi_zz]',
            'mass_identity':'integral(-chi) dmu = ||f||_L2(dmu)^2/2 <= E0 at basic-energy valid times',
            'mass_scope':'L1 space mass, not a derivative/pressure-work or Gronwall budget',
            'examples':examples,'pure_swirl_initial_f':'r*exp(-r^2-z^2)',
            'pure_swirl_initial_U_V_Omega':'all zero; J generally nonzero',
            'pure_swirl_V_t_kernel':str(Rkernel),'point_kernel_at_half':str(at_point),
            'Q0':0,'Qprime0':0,'Q_second_derivative_formula':'2*integral_(r<1) f^2*R_chi^2 dmu > 0',
            'quadratic_coefficient_positive_integrand':str(positive_kernel),
            'analytic_positivity':'positive compact double-integral kernel; also a pointwise nonzero continuous source',
            'positivity_depends_on_numerical_quadrature':False,'numerical_runs':runs,
            'rigorous_numerical_interval':False,
            'conditional_short_time_conclusion':'for a sufficiently time-smooth local NS solution, Q1(t)=C1*t^2+o(t^2), C1>0',
            'constructed_time_trajectory':False,'independent_acceptable_consumer_payment_proved':False,
            'excluded_general_NS_routes':[],
            'scoped_obstruction':'homogeneous source-free propagation with Q as the sole state cannot preserve zero Q for all such local NS data',
            'not_refuted':'additive forcing, coupling to J/Omega/chi, or the original signed consumer'}


def run(out,db_path):
    out=Path(out).resolve();out.mkdir(parents=True,exist_ok=False)
    started=time.perf_counter();store=Store(db_path);before=store.state(RESEARCH);protected=protected_rows(store)
    with store.connect() as db:old=[dict(x) for x in db.execute('SELECT * FROM candidates ORDER BY id')]
    if store.candidate(RESEARCH,19)['payload']['record_type']!='ns-whole-space-pressure-initial-derivative-audit':raise ValueError('Unexpected parent')
    frozen=out/'FrozenSwirlPotential.lean';frozen.write_bytes((ROOT/'analysis_case/NSSwirlPotential.lean').read_bytes())
    doc=(ROOT/'NS_SWIRL_POTENTIAL.md').read_bytes();(out/'analytic-proof.md').write_bytes(doc)
    env=dict(os.environ);env.pop('LEAN_PATH',None);env.pop('LEAN_SRC_PATH',None)
    lake=Path(os.environ['USERPROFILE'])/'.elan/bin/lake.exe'
    def execute(args):return subprocess.run(args,cwd=ROOT/'analysis_case',env=env,capture_output=True,text=True,encoding='utf-8',timeout=150)
    version=execute([str(lake),'env','lean','--version']);commit=execute(['git','-C',str(ROOT/'analysis_case/.lake/packages/mathlib'),'rev-parse','HEAD'])
    if version.returncode or 'version 4.36.0,' not in version.stdout or commit.returncode or commit.stdout.strip()!=PIN:raise RuntimeError('Pinned toolchain mismatch')
    checked=execute([str(lake),'env','lean',str(frozen)]);log=checked.stdout+checked.stderr
    (out/'lean.log').write_text(version.stdout+log,encoding='utf-8')
    if checked.returncode or 'warning:' in log or 'error:' in log:raise RuntimeError('Lean failed; see log')
    axioms={}
    for name in ['local_source_pressure_cancellation','independent_mass_budget','gaussian_source_nonzero','product_second_jet']:
        m=re.search(r"'BRKSwirlPotential\."+name+r"' depends on axioms: \[([^\]]*)\]",log)
        if not m:raise ValueError('Missing axiom output')
        used={s.strip() for s in m[1].split(',') if s.strip()}
        if not used<={'propext','Classical.choice','Quot.sound'}:raise ValueError('Unapproved axiom')
        axioms[name]=sorted(used)
    result=compute();(out/'calculation.json').write_text(json.dumps(result,indent=2),encoding='utf-8')
    payload={'record_type':'ns-general-swirl-potential-and-overlap-generation-audit','parent_candidates':[17,18,19],
             'evidence_level':'general analytic pressure reformulation, exact symbolic tests, positive second-jet kernel, converged numerical diagnostic and real Lean scalar sublemmas',
             'result':'general local centrifugal-source/pressure cancellation; independent primitive L1 mass; pure swirl generates positive Q quadratic coefficient',
             'new_independent_quantity_bound':'primitive L1 space mass <= E0; does not pay remaining source or consumer',
             'full_consumer_payment_proved':False,'constructed_NS_time_trajectory':False,
             'short_time_conclusion_conditional_on':'sufficiently smooth local NS solution with valid time differentiation and Taylor expansion',
             'consumer_activation':'not_authorized','binding_status':'unresolved','domain_compatible_with_active_study':False,
             'formal_settlement':False,'creates_transport_certificate':False,'scc_or_equivalence':False,'excluded_routes':[],
             'formal_scope':'conditional scalar cancellation, mass budget transfer, kernel polynomial sign, product second-jet algebra',
             'full_potential_Tonelli_or_NS_second_derivative_Lean_verified':False,
             'formalization_gaps':['radial primitive and Tonelli identity','whole-space pressure inverse and regularity','concrete nonzero source and spatial positivity','NS local solution/Taylor instantiation','numerical interval enclosure','typed frozen-consumer binding'],
             'remaining_obligations':['joint spacetime estimate for the remaining nonlocal response','additive or coupled consumer budget','original exact consumer binding'],
             'actual_axiom_dependencies':axioms,'lean_version':version.stdout.strip(),'mathlib_commit':PIN,
             'calculation_summary':result,'lean_source_sha256':sha(frozen.read_bytes()),'lean_log_sha256':sha((out/'lean.log').read_bytes()),
             'analytic_proof_sha256':sha(doc),'calculation_sha256':sha((out/'calculation.json').read_bytes()),
             'operation':'local explicit AUDIT; no automatic router authorization claimed','model_tokens':None,'model_cost_usd':None,
             'wall_seconds_before_registration':time.perf_counter()-started}
    request='ns-swirl-potential-'+sha(json.dumps(payload,sort_keys=True).encode())[:24]
    receipt=store.submit(RESEARCH,before['head'],request,'note',payload);stored=store.candidate(RESEARCH,receipt['candidate_id']);after=store.state(RESEARCH)
    with store.connect() as db:current=[dict(x) for x in db.execute('SELECT * FROM candidates ORDER BY id')]
    checks={'protected_tables_unchanged':protected_rows(store)==protected,'prior_candidates_unchanged':all(x in current for x in old),
            'core_state_unchanged':{k:v for k,v in before.items() if k!='candidate_count'}=={k:v for k,v in after.items() if k!='candidate_count'},
            'exact_candidate_readback':stored['payload']==payload,'candidate_unverified':stored['evidence_status']=='candidate-unverified',
            'real_Lean_passed':checked.returncode==0,'symbolic_and_numerical_checks_passed':True}
    report={'receipt':receipt,'checks':checks,'before':before,'after':after,'consumer_changed':False,'new_settlements':0}
    for name,obj in [('candidate.json',payload),('report.json',report)]: (out/name).write_text(json.dumps(obj,ensure_ascii=False,indent=2),encoding='utf-8')
    if not all(checks.values()):raise AssertionError(checks)
    return {'receipt':receipt,'checks':checks,'new_settlements':0}


if __name__=='__main__':
    p=argparse.ArgumentParser(description=__doc__);p.add_argument('--db',default=str(ROOT/'data/brk.sqlite3'));p.add_argument('--out',required=True)
    args=p.parse_args();print(json.dumps(run(args.out,args.db),indent=2))
