from pathlib import Path
import sympy as s,json,os
r,z,theta=s.symbols('r z theta',real=True)
d=s.symbols('delta',positive=True)
gamma,sigma=s.symbols('gamma sigma',real=True)
chi=s.Function('chi')(r);rho=s.Function('rho')(r)
q=s.exp(r*r-z*z)*s.cos(2*r*z)
Q=r*r+d*d;f=chi/Q;g=-chi*s.log(Q)/2
Al=s.exp(-d**8*z*z);B=-2*z*s.exp(-z*z);H=(2-4*z*z)*s.exp(-z*z)
Vs=s.exp(s.Rational(1,4)-z*z)*(3+4*z*z)
D=s.exp(s.Rational(1,4)-z*z)*(s.Rational(25,2)+28*z*z+8*z**4)
W=(2+4*z*z)*s.exp(-z*z);I=s.sqrt(s.pi/2)
checks=[]
def eq(n,a,b):
    residual=s.simplify(s.expand(a-b));assert residual==0,(n,residual)
    checks.append({'check':n,'result':'exact-zero'})
eq('q real even in z',q.subs(z,-z),q)
eq('q second axial derivative',s.diff(q,z,2),s.exp(r*r-z*z)*
   ((4*z*z-2-4*r*r)*s.cos(2*r*z)+8*r*z*s.sin(2*r*z)))
eq('qzz even in z',s.diff(q,z,2).subs(z,-z),s.diff(q,z,2))
eq('axis V equals H',-s.diff(q,z,2).subs(r,0),H)
eq('axis radial derivative is zero',s.diff(q,r,z,2).subs(r,0),0)
eq('angle mass',s.Rational(2)/s.pi*s.integrate(s.sin(theta)**2,(theta,0,s.pi)),1)
eq('actual V rho factor',s.diff(-s.diff(rho*q,z),z),-rho*s.diff(q,z,2))
eq('Al even',Al.subs(z,-z),Al)
eq('B odd',B.subs(z,-z),-B)
eq('Al square scaling',Al**2,s.exp(-2*d**8*z*z))
v=s.symbols('v',real=True)
F=gamma*(f*Al+sigma*g*B)
eq('actual h split',r*F*v,gamma*(r*f*Al*v+sigma*r*g*B*v))
u,w=s.symbols('u w',real=True)
eq('sigma square remainder',(gamma*(u+sigma*w))**2-
   gamma**2*(u*u+w*w)-2*gamma**2*sigma*u*w,gamma**2*w*w*(sigma*sigma-1))
eq('zero gamma included',(r*F*v).subs(gamma,0),0)
eq('radial r2f density',(r*r*f)**2,r*r*(r*f)**2)
primitive=(s.log(Q)+d*d/Q)/2
eq('original radial primitive',s.diff(primitive,r),r**3/Q**2)
eq('radial scaled budget kernel',d**4*(r*f)**2*Q**2,r*r*chi*chi*d**4)
eq('radial measure constants',s.integrate(r,(r,0,s.Rational(1,2))),s.Rational(1,8))
eq('radial cubic measure',s.integrate(r**3,(r,0,s.Rational(1,2))),s.Rational(1,64))
eq('radial logarithmic tail',s.integrate(1/r,(r,s.Rational(1,4),s.Rational(1,2))),s.log(2))
def moment(poly,b):
    ans=0
    for (n,),coef in s.Poly(s.expand(poly),z).terms():
        if n%2==0:ans+=coef*s.sqrt(s.pi/b)*s.factorial2(n-1)/(2*b)**(n//2)
    return s.simplify(ans)
eq('H square m',moment((2-4*z*z)**2,2),3*I)
eq('correct Z weighted moment',moment(z*z*(2-4*z*z)**2,2),s.Rational(7,4)*I)
eq('distinct fourth weighted moment',moment(z**4*(2-4*z*z)**2,2),s.Rational(57,16)*I)
eq('DVs polynomial integral',moment((s.Rational(25,2)+28*z*z+8*z**4)*(3+4*z*z),2),104*I)
eq('DW polynomial integral',moment((s.Rational(25,2)+28*z*z+8*z**4)*(2+4*z*z),2),83*I)
eq('BVs square moment',moment(4*z*z*(3+4*z*z)**2,4),s.Rational(87,8)*s.sqrt(s.pi/4))
eq('DVs exponential factor',D*Vs,
   s.exp(s.Rational(1,2))*s.exp(-2*z*z)*(s.Rational(75,2)+134*z*z+136*z**4+32*z**6))
eq('DW exponential factor',D*W,
   s.exp(s.Rational(1,4))*s.exp(-2*z*z)*(25+106*z*z+128*z**4+32*z**6))
eq('square comparison decomposition',Al**2*v*v-H*H,
   Al**2*(v*v-H*H)+(Al**2-1)*H*H)
eq('slow error coefficient',2*s.Rational(1,64),s.Rational(1,32))
out={'method':'independent exact SymPy identities and Gaussian moment recurrence','sympy':s.__version__,
     'count':len(checks),'checks':checks,
     'limits':['No floating quadrature or NS trajectory simulation.','Uniform inequalities and actual integrability require the formal proof.',
               'No production consumer/debt, full denominator or independent peer review is certified by this script.']}
p=Path(__file__).resolve().parent
if os.name=='nt' and not str(p).startswith('\\\\?\\'):p=Path('\\\\?\\'+str(p))
(p/'independent-audit.json').write_text(json.dumps(out,ensure_ascii=False,indent=2)+'\n',encoding='utf-8',newline='\n')
print(json.dumps({'checks':len(checks),'passed':True}))
