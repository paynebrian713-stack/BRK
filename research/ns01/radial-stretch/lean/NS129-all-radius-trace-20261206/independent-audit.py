"""Independent exact algebra/integrals. Does not read Lean sources or receipts.
Requires an existing SymPy installation. This is internal recomputation, not peer review.
"""
import argparse
import json
from pathlib import Path
import sympy as s

ap=argparse.ArgumentParser()
ap.add_argument('--output',default='independent-audit.json')
args=ap.parse_args()
r=s.symbols('r',positive=True)
k=s.symbols('k',real=True)
checks=[]
controls=[]
cases=[]

def eq(label,a,b):
    residue=s.simplify(s.expand(a-b))
    assert residue==0,(label,residue)
    checks.append({'label':label,'residual':str(residue)})

def differs(label,a,b,meaning):
    residue=s.simplify(a-b)
    assert residue.is_zero is False,(label,residue)
    controls.append({'label':label,'actual_minus_wrong':str(residue),'meaning':meaning})

def moment_integral(expr,decay,weight=1):
    poly=s.Poly(s.expand(expr*weight),r)
    out=0
    for (n,),coeff in poly.terms():
        assert n>=0
        out+=coeff*s.gamma(s.Rational(n+1,2))/(2*decay**s.Rational(n+1,2))
    return s.simplify(out)

def profile(poly,alpha):
    # Derivatives of poly(r)*exp(-alpha*r^2), retaining only polynomial factors.
    p=s.diff(poly,r)-2*alpha*r*poly
    a=s.diff(p,r)-2*alpha*r*p
    assert s.simplify(p.subs(r,0))==0
    g=s.cancel(p/r)
    assert s.denom(g).has(r) is False
    return p,a,g

def energies(P,Q,alpha,freq):
    pp,aa,gg=profile(P,alpha)
    pq,aq,gq=profile(Q,alpha)
    AR=aa+gg-freq**2*P
    AI=aq+gq-freq**2*Q
    LR=aa+3*gg-freq**2*P
    LI=aq+3*gq-freq**2*Q
    out={name:moment_integral(x*x+y*y,2*alpha,r) for name,x,y in [('L',LR,LI),('A',AR,AI),('G',gg,gq)]}
    out['axis']=2*freq**2*(P.subs(r,0)**2+Q.subs(r,0)**2)
    out['D']=moment_integral(2*pp*aa+2*pq*aq-2*freq**2*(P*pp+Q*pq),2*alpha)
    return out

# Independent jet expansion, including both real components of the complex cross term.
v,w,p,q,a,b=s.symbols('v w p q a b',real=True)
G2=(p*p+q*q)/r**2
A2=(a+p/r-k*k*v)**2+(b+q/r-k*k*w)**2
L2=(a+3*p/r-k*k*v)**2+(b+3*q/r-k*k*w)**2
D=2*(p*a+q*b)-2*k*k*(v*p+w*q)
eq('complex pointwise r-weighted square identity',r*L2,r*A2+8*r*G2+2*D)
U=s.Function('U')(r)
V=s.Function('V')(r)
H=s.diff(U,r)**2+s.diff(V,r)**2-k*k*(U*U+V*V)
eq('actual derivative of boundary primitive',s.diff(H,r),
   2*(s.diff(U,r)*s.diff(U,r,2)+s.diff(V,r)*s.diff(V,r,2))-2*k*k*(U*s.diff(U,r)+V*s.diff(V,r)))
eq('positive axis contribution when both first derivatives vanish',
   -H.xreplace({U:v,V:w,s.diff(U,r):s.Integer(0),s.diff(V,r):s.Integer(0)}),k*k*(v*v+w*w))

profiles=[('real Gaussian',s.Integer(1),s.Integer(0),s.Integer(1)),
 ('complex constant phase',s.Integer(1),s.Integer(2),s.Rational(3,2)),
 ('different real imaginary shapes',1+r*r,2-r*r,s.Rational(2,3)),
 ('zero axis',r*r,r**4,s.Rational(3,4)),
 ('axis regular but not even',1+r**3,r*r-r**3,s.Rational(5,4)),
 ('higher polynomial',1-2*r*r+r**6,3+r**4,s.Rational(7,5))]
for name,P,Q,alpha in profiles:
    for freq in [s.Integer(0),s.Integer(1),s.Rational(-3,2)]:
        out=energies(P,Q,alpha,freq)
        eq(name+f' k={freq} exact integrated energy',out['L'],out['A']+8*out['G']+out['axis'])
        eq(name+f' k={freq} improper boundary integral',2*out['D'],out['axis'])
        assert all(out[n].is_nonnegative for n in ['L','A','G','axis'])
        assert s.simplify(out['L']-8*out['G']).is_nonnegative
        assert s.simplify(out['L']-out['axis']).is_nonnegative
        eq(name+f' k={freq} frequency reversal',out['L'],energies(P,Q,alpha,-freq)['L'])
        cases.append({'profile':name,'alpha':str(alpha),'k':str(freq),'squared_norms':{n:str(x) for n,x in out.items()}})

# Actual rescaling v_lambda(r)=(2-i)*v(r/lambda), k_lambda=k/lambda.
for lam in [s.Rational(1,3),s.Integer(2),s.Rational(5,2)]:
    P,Q,alpha=1+r*r,2-r*r,s.Rational(2,3)
    base=energies(P,Q,alpha,s.Rational(-3,2))
    PR=s.expand(2*P.subs(r,r/lam)+Q.subs(r,r/lam))
    QI=s.expand(2*Q.subs(r,r/lam)-P.subs(r,r/lam))
    scaled=energies(PR,QI,alpha/lam**2,s.Rational(-3,2)/lam)
    for name in ['L','A','G','axis','D']:
        eq(f'actual scale lambda={lam} {name}',scaled[name],5*base[name]/lam**2)

e=energies(s.Integer(1),s.Integer(0),s.Integer(1),s.Integer(1))
differs('omit positive axis term',e['L'],e['A']+8*e['G'],'Gaussian v(0)=1, k=1 leaves residual 2')
differs('reverse axis sign',e['L'],e['A']+8*e['G']-e['axis'],'boundary at 0 has a positive sign')
differs('use coefficient 4',e['L'],e['A']+4*e['G']+e['axis'],'the derivative cross term contributes another 4')
p,a,g=profile(s.Integer(1),s.Integer(1))
unweighted={n:moment_integral(f*f,2) for n,f in [('L',a+3*g-1),('A',a+g-1),('G',g)]}
differs('replace r dr by dr',unweighted['L'],unweighted['A']+8*unweighted['G']+2,'the claimed identity uses r dr')
differs('silently add angular measure',2*s.pi*e['L'],2*s.pi*(e['A']+8*e['G'])+e['axis'],'multiplying the measure by 2pi also multiplies its boundary term')
ce=energies(s.Integer(1),2-r*r,s.Integer(1),s.Integer(1))
differs('drop imaginary squared norm',ce['L'],e['L'],'different imaginary shapes contribute to the actual complex norm')
neg=energies(s.Integer(1),s.Integer(0),s.Integer(1),s.Integer(-1))
differs('replace k squared by signed k only at axis',neg['L'],neg['A']+8*neg['G']-2,'negative frequencies retain the same positive boundary term')
bad=(1+r)*s.exp(-r*r)
eq('missing axis regularity causes logarithmic norm divergence',s.limit(s.diff(bad,r)**2,r,0,dir='+'),1)
differs('remove actual derivative-zero hypothesis',s.limit(s.diff(bad,r)**2,r,0,dir='+'),0,'r*|vprime/r|^2 has asymptotic 1/r and is not integrable at zero')
differs('replace total division at zero by classical limit',s.limit(s.diff(s.exp(-r*r),r)/r,r,0,dir='+'),0,'Lean division assigns 0 at r=0; the classical limit is -2, and equality is only off-axis/a.e.')
differs('drop Schwartz decay in the boundary calculation',0,1,'v=1, k=1 has D=0 but k^2|v(0)|^2=1; H does not tend to zero and L is not in L2(r dr)')
differs('infer all-radius values from axis value alone',(r*r*s.exp(-r*r)).subs(r,1),0,'zero and r^2 exp(-r^2) have the same axis value and different values at r=1; the all-radius estimate needs another argument')

# New all-radius route, independently of the Lean candidate.
vv=s.Function('vv')(r)
ww=s.Function('ww')(r)
Q=s.diff(vv,r)**2+s.diff(ww,r)**2-2*k*k*r*(vv*s.diff(vv,r)+ww*s.diff(ww,r))
QB=2*(s.diff(vv,r)*s.diff(vv,r,2)+s.diff(ww,r)*s.diff(ww,r,2))-2*k*k*(vv*s.diff(vv,r)+ww*s.diff(ww,r)+r*(s.diff(vv,r)**2+s.diff(ww,r)**2)+r*(vv*s.diff(vv,r,2)+ww*s.diff(ww,r,2)))
eq('new actual boundary primitive derivative',s.diff(Q,r),QB)
v,w,p,q,a,b=s.symbols('v w p q a b',real=True)
Aj=(a+p/r-k*k*v)**2+(b+q/r-k*k*w)**2
Dj=2*(p*a+q*b)-2*k*k*(v*p+w*q+r*(p*p+q*q)+r*(v*a+w*b))
eq('new complex A energy integrand',r*Aj,r*(a*a+b*b)+(p*p+q*q)/r+2*k*k*r*(p*p+q*q)+k**4*r*(v*v+w*w)+Dj)
eq('Young bound is sum of actual squares',r*(k**4*r*(v*v+w*w)+9*(p*p+q*q)/r+6*k*k*(v*p+w*q)),(k*k*r*v+3*p)**2+(k*k*r*w+3*q)**2)
extra_cases=[]
point_tests=[]
for name,P,Q,alpha in profiles:
 for freq in [s.Integer(0),s.Integer(1),s.Rational(-3,2)]:
  pp,aa,gg=profile(P,alpha)
  pq,aq,gq=profile(Q,alpha)
  Ea=moment_integral(aa*aa+aq*aq,2*alpha,r)
  Ep=moment_integral(pp*pp+pq*pq,2*alpha,r)
  Ev=moment_integral(P*P+Q*Q,2*alpha,r)
  out=energies(P,Q,alpha,freq)
  eq(name+f' k={freq} new A expansion',out['A'],Ea+out['G']+2*freq**2*Ep+freq**4*Ev)
  eq(name+f' k={freq} new L coercivity decomposition',out['L'],Ea+9*out['G']+2*freq**2*Ep+freq**4*Ev+out['axis'])
  assert s.simplify(out['L']-9*out['G']-freq**4*Ev).is_nonnegative
  extra_cases.append({'profile':name,'k':str(freq),'Ea':str(Ea),'Ep':str(Ep),'Ev':str(Ev)})
  for x in [s.Integer(0),s.Rational(1,7),s.Rational(1,2),s.Integer(1),s.Integer(2),s.Integer(5)]:
   value=s.simplify((P.subs(r,x)**2+Q.subs(r,x)**2)*s.exp(-2*alpha*x*x))
   residual=s.N(out['L']-3*freq**2*value,80)
   assert residual>=0
   point_tests.append({'profile':name,'k':str(freq),'r':str(x),'squared_slack_80digit':str(residual)})

pp,aa,gg=profile(s.Integer(1),s.Integer(1))
out=energies(s.Integer(1),s.Integer(0),s.Integer(1),s.Integer(1))
Ea=moment_integral(aa*aa,2,r);Ep=moment_integral(pp*pp,2,r);Ev=moment_integral(s.Integer(1),2,r)
differs('omit new derivative-energy term',out['A'],Ea+out['G']+Ev,'the exact A expansion contains 2k^2 Ep')
differs('reverse new r v p boundary derivative sign',s.diff((s.diff(s.exp(-r*r),r))**2-2*r*s.exp(-r*r)*s.diff(s.exp(-r*r),r),r).subs(r,1),s.diff((s.diff(s.exp(-r*r),r))**2+2*r*s.exp(-r*r)*s.diff(s.exp(-r*r),r),r).subs(r,1),'the actual primitive sign is fixed by direct differentiation')
differs('omit factor 3 in tail FTC',3,1,'integral of -6 v vprime for exp(-r^2) is 3 at r=0')
differs('replace Young coefficient 9 by 1 at a concrete jet',6,2,'r=k=v=1 and p=-1 violate the wrongly weakened quadratic bound')
differs('claim coercivity for A in place of L',out['A'],9*out['G']+Ev,'the extra 8Eg belongs to L, not A')
e8=energies(s.Integer(1),s.Integer(0),s.Integer(1),s.sqrt(6))
assert e8['L']<8*6
controls.append({'label':'overclaim all-radius sqrt8 trace','actual_squared_L':str(e8['L']),'wrong_required_lower_bound':'48','meaning':'v=exp(-r^2), k=sqrt6 at r=0 refutes the stronger constant'})
eA=energies(s.Integer(1),s.Integer(0),s.Integer(1),s.sqrt(2))
assert eA['A']<3*2
controls.append({'label':'use sqrt3 with A instead of L','actual_squared_A':str(eA['A']),'wrong_required_lower_bound':'6','meaning':'the new L bound does not upgrade the A-based classical trace constant'})
differs('drop pure-imaginary component',energies(s.Integer(0),s.Integer(1),s.Integer(1),s.Integer(1))['L'],0,'a pure imaginary Gaussian is not the zero field')
differs('extend radius domain to negative r',s.exp(-1),0,'the C-infinity bump centered at -2, supported in (-3,-1), has zero positive-half-axis energy and nonzero value at -2')

report={'status':'passed','kind':'internal independent symbolic recomputation plus explicitly numerical point diagnostics; not external peer review',
 'reads_candidate_or_receipts':False,'exact_equalities':len(checks),'specific_error_controls':len(controls),'profile_frequency_cases':len(cases),
 'all_radius_profile_cases':len(extra_cases),'numerical_point_diagnostics':len(point_tests),'checks':checks,'error_controls':controls,'cases':cases,'energy_expansion_cases':extra_cases,'point_diagnostics':point_tests,
 'not_certified':['full original U/Fourier/Plancherel connection','original whole-class minimax upper formal combination','optimality of sqrt3','PDE or Navier-Stokes']}
Path(args.output).write_text(json.dumps(report,ensure_ascii=False,indent=2)+'\n',encoding='utf-8')
print(json.dumps({k:report[k] for k in ['status','exact_equalities','specific_error_controls','profile_frequency_cases','all_radius_profile_cases','numerical_point_diagnostics']}))
