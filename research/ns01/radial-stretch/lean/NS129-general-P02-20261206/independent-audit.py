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

report={'status':'passed','kind':'internal independent symbolic recomputation; not general analytic proof or external peer review',
 'reads_candidate_or_receipts':False,'exact_equalities':len(checks),'specific_error_controls':len(controls),'profile_frequency_cases':len(cases),
 'checks':checks,'error_controls':controls,'cases':cases,
 'not_certified':['whole P02','all-radius sqrt2 trace','Fourier/Plancherel connection','original all-class minimax upper bound','PDE or Navier-Stokes']}
Path(args.output).write_text(json.dumps(report,ensure_ascii=False,indent=2)+'\n',encoding='utf-8')
print(json.dumps({k:report[k] for k in ['status','exact_equalities','specific_error_controls','profile_frequency_cases']}))
