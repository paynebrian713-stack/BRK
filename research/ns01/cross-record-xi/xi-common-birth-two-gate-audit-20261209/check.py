"""Auxiliary checks for the same-birth two-gate analytic audit.

Exact rational/symbolic checks and non-interval numerical coarea checks only.
No NS solution history, PDE certification, or Lean acceptance is produced.
Requires sympy and mpmath. Optional first argument is the output JSON path.
"""
from fractions import Fraction as Q
import json
from pathlib import Path
import random
import sys
import sympy as sp
import mpmath as mp

named = {}
def verify(name, proposition):
    named[name] = bool(proposition)
    if not named[name]:
        raise AssertionError(name)

A,a,b = sp.symbols('A a b', positive=True)
theta = 4*a*b/(a+b)**2
verify('coarea_harmonic_weight', sp.simplify(A/(a+b)-A*(1/a+1/b)*theta/4)==0)
verify('endpoint_defect', sp.simplify(A*(1/a+1/b)/4-A/(a+b)-A*(a-b)**2/(4*a*b*(a+b)))==0)
r = sp.symbols('r', positive=True)
F=sp.Function('F')(r)
verify('radial_identity_boundary_term', sp.simplify(r**2*sp.diff(F,r)**2-F**2/4-(r*sp.diff(F,r)+F/2)**2+sp.diff(r*F**2,r)/2)==0)
x,y=sp.symbols('x y', nonnegative=True)
verify('trace_optimization', sp.expand((x*x+sp.Rational(3,4)*y*y)**2-3*x*x*y*y-(x*x-sp.Rational(3,4)*y*y)**2)==0)
xx=sp.symbols('xx',positive=True)
wj=(xx/(1+xx))**3
coef=sp.simplify((sp.diff(wj,xx,2)-3*sp.diff(wj/xx,xx)-2*(sp.diff(wj,xx)-5*wj/xx))/wj)
expected=(-5+17*xx+10*xx**2)/(xx*(1+xx)**2)
verify('fixed_weight_evolution_coefficient',sp.simplify(coef-expected)==0)
verify('fixed_weight_growth_bound',sp.simplify(17-expected-(5+24*xx**2+17*xx**3)/(xx*(1+xx)**2))==0)

rng=random.Random(20261209)
def positive():
    return Q(rng.randint(1,19),rng.randint(1,11))

counts={'endpoint_rational':0,'gate_equivalence':0,'piecewise_support':0,'physical_weights':0,'time_intersection':0,'time_corridor':0}
for _ in range(1500):
    aa,bb=positive(),positive()
    th=4*aa*bb/(aa+bb)**2
    assert 0<th<=1 and ((th==1)==(aa==bb))
    counts['endpoint_rational']+=1
for _ in range(2000):
    rr,MM,ma,cut,gI,gJ,gK,rho,rhop,dt,dtp=[positive() for _ in range(11)]
    chi=min(Q(1),(MM*rr)**2)
    h1=gI*gI*gJ*gJ*chi*chi*rho/(ma*ma*dt*rr)
    h2=gI*gI*gK*gK*chi*chi*rhop/(ma*ma*dtp*rr)
    joint=gI*gI*chi*chi*min(gJ*gJ*rho/dt,gK*gK*rhop/dtp)>ma*ma*cut*cut*rr
    assert ((h1>cut*cut and h2>cut*cut)==joint)
    counts['gate_equivalence']+=1
for xx in [Q(1,5),Q(1,2),Q(3,4),Q(1),Q(5,4),Q(2),Q(5)]:
    for bd in [Q(1,2),Q(1),Q(5,4),Q(2),Q(8),Q(32)]:
        for cap in [Q(1,5),Q(1),Q(5,4),Q(2),Q(8),Q(32)]:
            chi=min(Q(1),xx**2)
            original=xx/(chi*chi)<bd and xx*chi*chi>1/cap
            if xx<1:
                piecewise=(xx**3>1/bd and xx**5>1/cap)
            else:
                piecewise=(xx<bd and xx>1/cap)
            assert original==piecewise
            counts['piecewise_support']+=1
            assert chi*chi/xx<=1 and chi*chi/xx**3<=1
            counts['physical_weights']+=1
verify('unit_radius_boundary_is_kept', Q(1)<Q(2) and Q(1)>1/Q(2))

for _ in range(6000):
    dd=positive(); DD=dd*(4+rng.randint(0,20))
    tt=Q(rng.randint(-20,20),5); ttp=tt+positive()*DD
    low=max(tt-2*dd,ttp-2*DD)
    high=min(tt-dd,ttp-DD)
    if high>low:
        assert high-low<=dd and DD/2<=ttp-tt<=2*DD
    counts['time_intersection']+=1
for _ in range(1000):
    MM,c0,cs,eps=positive(),positive(),positive(),positive()
    # Choose actual lags satisfying the proved source lower/core upper limits.
    dd=c0/(8*MM*MM)*(1+positive())
    th=positive(); DD=cs*cs*th*th/(eps*eps)*Q(rng.randint(1,9),10)
    assert DD/dd <= 8*cs*cs*(MM*th)**2/(c0*eps*eps)
    counts['time_corridor']+=1

# A smooth asymmetric Gaussian under z=L(w+eta log cosh w).
# This checks scalar coarea with common level weights and both high gates,
# not a source-receiver history of NS. eta=0 gives balanced endpoint slopes.
mp.mp.dps=70
cases=[]
def check_coarea(A0,ell0,L0,M0,r0,eta0,vg0,ma0=1,cut0=1,signed=False):
    A0,ell0,L0,M0,r0,eta0,vg0,ma0,cut0=map(mp.mpf,map(str,[A0,ell0,L0,M0,r0,eta0,vg0,ma0,cut0]))
    chi=min(mp.mpf(1),(M0*r0)**2)
    # vg0=min(gJ^2*rho/dt,gJ'^2*rho'/dt') retains both threshold constraints.
    threshold=ma0**2*cut0**2/(r0**3*chi**2*vg0)
    lower=max(ell0**2,threshold)
    if lower>=A0**2:
        return {'empty':True,'lhs':'0','rhs':'0','relative_error':'0'}
    vmax=mp.sqrt(mp.log(A0**2/lower))
    hmax=A0**2-ell0**2; hmin=lower-ell0**2
    def common(v):
        if signed:
            return mp.cos(v)*(mp.sin(v)-mp.mpf('.5'))
        return 1+v/(1+v)  # a nonconstant weight shared by both endpoints
    def lhs(h):
        if h>=hmax:
            return mp.mpf(0)  # the width factor cancels the endpoint singularity
        vv=mp.sqrt(mp.log(A0**2/(ell0**2+h)))
        th=1-eta0**2*mp.tanh(vv)**2
        ww=L0*th/(4*vv)
        qi=min(mp.mpf(1),2*M0*L0*vv)
        return ww*chi**2*qi**2*common(vv)
    hs=[hmin]
    hb=A0**2*mp.exp(-1/(4*M0**2*L0**2))-ell0**2
    if hmin<hb<hmax: hs.append(hb)
    hs.append(hmax)
    left=mp.quad(lhs,hs)
    def rhs(w):
        vv=abs(w)
        qi=min(mp.mpf(1),2*M0*L0*vv)
        th=1-eta0**2*mp.tanh(vv)**2
        jac=L0*(1+eta0*mp.tanh(w))
        return chi**2*A0**2*mp.exp(-w*w)*qi**2*th*jac*common(vv)/4
    ws=[-vmax]
    wb=1/(2*M0*L0)
    if wb<vmax: ws.append(-wb)
    ws.append(mp.mpf(0))
    if wb<vmax: ws.append(wb)
    ws.append(vmax)
    right=mp.quad(rhs,ws)
    rel=abs(left-right)/max(mp.mpf(1),abs(left),abs(right))
    assert rel<mp.mpf('1e-40'), str(rel)
    return {'empty':False,'lhs':mp.nstr(left,24),'rhs':mp.nstr(right,24),'relative_error':mp.nstr(rel,8)}
for config in [(4,1,2,1,1,0,2),(4,1,2,1,1,.3,2),
               (5,1,1,2,.5,.7,16),(5,1,1,2,.5,-.7,16),
               (3,1,3,1,2,.9,.5),(3,1,3,1,2,0,.5),
               (4,1,1,1,.25,.4,10000),(4,1,1,1,.25,.4,.1),
               (2,1,.5,4,.25,.6,200),(2,1,.5,4,.25,0,200)]:
    cases.append({'parameters':config,**check_coarea(*config)})
signed_config=(4,1,2,1,1,.3,2)
cases.append({'parameters':signed_config,'signed_weight':True,**check_coarea(*signed_config,signed=True)})

verify('all_rational_groups_passed', True)
verify('all_numerical_coarea_passed', all(mp.mpf(c['relative_error'])<mp.mpf('1e-40') for c in cases))
result={'passed':all(named.values()),'symbolic_and_named_checks':named,
        'exact_rational_counts':counts,'exact_rational_total':sum(counts.values()),
        'coarea_numeric_dps':mp.mp.dps,'coarea_numeric_cases':cases,
        'scope':'Auxiliary checks only. Numeric quadrature is not an interval certificate. No actual NS history or original budget closure is certified.'}
out=Path(sys.argv[1]) if len(sys.argv)>1 else Path(__file__).with_suffix('.json')
out.write_text(json.dumps(result,ensure_ascii=False,indent=2)+'\n',encoding='utf-8')
print(json.dumps({'passed':result['passed'],'exact_rational_total':result['exact_rational_total'],
                  'coarea_numeric_cases':len(cases),'empty_numeric_cases':sum(c['empty'] for c in cases)},ensure_ascii=False))
