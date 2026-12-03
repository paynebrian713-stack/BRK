"""Exact symbolic recomputation of this turn's actual j formulas; not Lean."""
from pathlib import Path
import json
import sympy as s

r,z=s.symbols('r z',real=True)
d=s.symbols('delta',positive=True)
gam,sig,C0,C1=s.symbols('gamma sigma C0 C1',real=True)
chi=s.Function('chi')(r);Q=r*r+d*d
f=chi/Q;g=-chi*s.log(Q)/2
A=s.exp(-z*z);B=-2*z*A;H=(2-4*z*z)*A
Al=A.subs(z,d**4*z);Ad=s.diff(Al,z)
F=gam*(f*Al+sig*g*B);J=-s.diff(F,z);j=s.diff(J,r)
checks=[]
def eq(name,lhs,rhs):
    residual=s.simplify(s.expand(lhs-rhs))
    assert residual==0,(name,residual)
    checks.append({'check':name,'result':'exact-zero'})
eq('f derivative',s.diff(f,r),s.diff(chi,r)/Q-2*r*chi/Q**2)
eq('g derivative',s.diff(g,r),-s.diff(chi,r)*s.log(Q)/2-r*f)
eq('B derivative has minus H',s.diff(B,z),-H)
eq('actual J sign',J,gam*(-f*Ad+sig*g*H))
eq('actual Jr sign',j,gam*(-s.diff(f,r)*Ad+sig*s.diff(g,r)*H))
eq('axial derivative scale',Ad,d**4*B.subs(z,d**4*z))
eq('squared scale with Jacobian',d**8/d**4,d**4)
eq('axial derivative odd',Ad.subs(z,-z),-Ad)
eq('H even',H.subs(z,-z),H)
eq('actual cross odd', (s.diff(f,r)*Ad*s.diff(g,r)*H).subs(z,-z),
   -s.diff(f,r)*Ad*s.diff(g,r)*H)
eq('zero gamma remains included',j.subs(gam,0),0)
P=(s.log(Q)+d*d/Q)/2
eq('actual radial primitive',s.diff(P,r),r**3/Q**2)
eq('f prime kernel primitive',s.diff(-1/(4*Q**2),r),r/Q**3)
eq('inner g square density',r*(-r/Q)**2,r**3/Q**2)
eq('annular weight',s.integrate(r,(r,s.Rational(1,4),s.Rational(1,2))),s.Rational(3,32))
u,v=s.symbols('u v',real=True)
eq('sigma square obligation explicit',(gam*(-u+sig*v))**2-
   gam**2*(u*u+v*v)+2*gam**2*sig*u*v,gam**2*v*v*(sig*sig-1))
I=s.sqrt(s.pi/2)
def moment(poly):
    ans=0
    for (n,),coef in s.Poly(s.expand(poly),z).terms():
        if n%2==0:
            ans+=coef*I*s.factorial2(n-1)/4**(n//2)
    return s.simplify(ans)
eq('B square moment',moment(4*z*z),I)
eq('H square moment',moment((2-4*z*z)**2),3*I)
eq('f prime original Bf coefficients',2*s.Rational(3,32)*C1**2+8*C0**2*s.Rational(1,4),
   2*C0**2+s.Rational(3,16)*C1**2)
df2,ig2,S,E2,Bf=s.symbols('DF2 I2 S E2 Bf',real=True)
Cj=Bf*I+3*I*E2
N=gam**2*(d**4*I*df2+3*I*ig2)
eq('original norm error decomposition',N-gam**2*3*I*S,
   gam**2*(I*d**4*df2+3*I*(ig2-S)))
eq('original Cj combination',gam**2*(I*Bf+3*I*E2),gam**2*Cj)
eq('positivity half-budget identity',gam**2*3*I*S/2-gam**2*(3*I*S-Cj),
   gam**2*(2*Cj-3*I*S)/2)
out={'method':'independent SymPy exact identities and Gaussian moment recurrence',
     'sympy':s.__version__,'count':len(checks),'checks':checks,
     'scope':'actual j signs, scales, parity, core and original constants only',
     'limitations':['Not a Lean certificate or an independent peer review.',
       'Uniform inequalities, measurability and norm identification require the actual formal proof.',
       'No h, full denominator, production consumer, dynamic history or Pc payment is tested.']}
p=Path(__file__).resolve().parent
(p/'independent-audit.json').write_text(json.dumps(out,ensure_ascii=False,indent=2)+'\n',encoding='utf-8',newline='\n')
print(json.dumps({'checks':len(checks),'all_passed':True}))
