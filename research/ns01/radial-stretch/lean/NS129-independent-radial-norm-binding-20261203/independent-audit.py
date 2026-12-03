from pathlib import Path
import sympy as s
import json

z,r,d,c0,c1,gam,sig,ell=s.symbols('z r d C0 C1 gamma sigma ell',real=True)
dp=s.symbols('delta',positive=True)
cut=s.Function('chi')(r)
A=s.exp(-z*z); B=s.diff(A,z); H=-s.diff(B,z)
f=cut/(r*r+dp*dp); g=-cut*s.log(r*r+dp*dp)/2
Al=s.exp(-(dp**4*z)**2)
F=gam*(f*Al+sig*g*B)
checks=[]
def eq(name,a,b):
 q=s.simplify(s.expand(a-b)); assert q==0,(name,q)
 checks.append({'check':name,'result':'exact-zero'})
eq('A derivative',s.diff(A,z),-2*z*s.exp(-z*z))
eq('B derivative',s.diff(B,z),-H)
eq('Actual Jr',s.diff(-s.diff(F,z),r),gam*(-s.diff(f,r)*s.diff(Al,z)+sig*s.diff(g,r)*H))
eq('Actual g derivative',s.diff(g,r),-s.diff(cut,r)*s.log(r*r+dp*dp)/2-r*f)
eq('Derivative scaling',s.diff(Al,z),dp**4*B.subs(z,dp**4*z))
eq('Squared derivative with Jacobian',dp**8/dp**4,dp**4)
eq('Axial derivative odd',s.diff(Al,z).subs(z,-z),-s.diff(Al,z))
eq('H even',H.subs(z,-z),H)
eq('Odd j cross', (s.diff(Al,z)*H).subs(z,-z),-s.diff(Al,z)*H)
q=s.exp(r*r-z*z)*s.cos(2*r*z)
eq('q even in z',q.subs(z,-z),q)
eq('qzz even in z',s.diff(q,z,2).subs(z,-z),s.diff(q,z,2))
eq('Actual axis V',-s.diff(q,z,2).subs(r,0),H)
I=s.sqrt(s.pi/2)
def moment(poly,b):
 p=s.Poly(s.expand(poly),z); ans=0
 for (n,),coef in p.terms():
  if n%2==0:
   k=n//2; ans+=coef*s.sqrt(s.pi/b)*s.factorial2(2*k-1)/(2*b)**k
 return s.simplify(ans)
eq('B square Gaussian',moment((B/s.exp(-z*z))**2,s.Integer(2)),I)
eq('H square Gaussian',moment((H/s.exp(-z*z))**2,s.Integer(2)),3*I)
eq('Z exact',moment(z*z*(2-4*z*z)**2,s.Integer(2)),s.Rational(7,4)*I)
eq('Fourth weighted H exact',moment(z**4*(2-4*z*z)**2,s.Integer(2)),s.Rational(57,16)*I)
Vs=3+4*z*z; Ds=s.Rational(25,2)+28*z*z+8*z**4; W=2+4*z*z
eq('DVs mixed Gaussian',moment(Ds*Vs,s.Integer(2)),104*I)
eq('DW mixed Gaussian',moment(Ds*W,s.Integer(2)),83*I)
eq('BVstar Gaussian',moment(4*z*z*Vs**2,s.Integer(4)),s.Rational(87,8)*s.sqrt(s.pi/4))
primitive=(s.log(r*r+dp*dp)+dp*dp/(r*r+dp*dp))/2
eq('Radial rational primitive',s.diff(primitive,r),r**3/(r*r+dp*dp)**2)
eq('Core g derivative',s.diff(g,r).subs({cut:1,s.diff(cut,r):0}),-r/(r*r+dp*dp))
eq('Tail radial measure',s.integrate(r,(r,s.Rational(1,4),s.Rational(1,2))),s.Rational(3,32))
eq('I3 logarithmic tail',s.integrate(1/r,(r,s.Rational(1,4),s.Rational(1,2))),s.log(2))
eq('J5 radial budget measure',s.integrate(r,(r,0,s.Rational(1,2))),s.Rational(1,8))
eq('Scaled I3 radial budget measure',s.integrate(r**3,(r,0,s.Rational(1,2))),s.Rational(1,64))
u,v=s.symbols('u v',real=True)
eq('Square expansion sigma relation',s.expand((gam*(-u+sig*v))**2-gam**2*(u*u+v*v)+2*gam**2*sig*u*v),gam**2*v*v*(sig*sig-1))
eq('Zero gamma actual j',s.diff(-s.diff(F,z),r).subs(gam,0),0)
eq('h odd component sign', (B*H).subs(z,-z),-B*H)
eq('h error Z coefficient',2*s.Rational(1,64),s.Rational(1,32))
eq('Positive denominator lower product',s.sqrt(s.Rational(1,2))*s.sqrt(2),1)
out={'method':'SymPy exact algebra and Gaussian moment formula; not a Lean certificate or numerical PDE test',
 'sympy':s.__version__,'count':len(checks),'checks':checks,
 'limits':['No floating quadrature is used to prove uniform bounds.','Inequalities and actual V comparison are proved in the accompanying analytic argument and exact scoped certificates.','No new dynamic history or Pc payment is tested.']}
p=Path(__file__).resolve().parent
(p/'independent-audit.json').write_text(json.dumps(out,ensure_ascii=False,indent=2)+'\n',encoding='utf-8',newline='\n')
print(json.dumps({'checks':len(checks),'all_passed':True}))
