from pathlib import Path
import sympy as s,json,os
r,z=s.symbols('r z',real=True);d=s.symbols('delta',positive=True)
gamma,sigma=s.symbols('gamma sigma',real=True)
rho=s.Function('rho')(r);Y=s.Function('Y')(r,z)
q=s.exp(r*r-z*z)*s.cos(2*r*z);checks=[]
def eq(label,a,b):
    c=s.simplify(s.expand(a-b));assert c==0,(label,c)
    checks.append({'check':label,'result':'exact-zero'})
S=s.exp(r*r-z*z)*(2*r*s.cos(2*r*z)-2*z*s.sin(2*r*z))
Z=s.exp(r*r-z*z)*(-2*z*s.cos(2*r*z)-2*r*s.sin(2*r*z))
X=s.exp(r*r-z*z)*(-8*r*z*s.cos(2*r*z)+(4*z*z-4*r*r-2)*s.sin(2*r*z))
eq('actual q_s',s.diff(q,r),S);eq('actual q_z',s.diff(q,z),Z)
eq('actual q_sz',s.diff(q,r,z),X);eq('q harmonic',s.diff(q,r,2)+s.diff(q,z,2),0)
L=lambda f:s.diff(f,r,2)+3/r*s.diff(f,r)+s.diff(f,z,2)
prod=(s.diff(rho,r,2)+3/r*s.diff(rho,r))*Y+2*s.diff(rho,r)*s.diff(Y,r)
eq('actual cutoff product modulo actual L5Y',L(rho*Y)-rho*L(Y),prod)
eq('actual Oz from product',s.diff(-prod,z),
   -(s.diff(rho,r,2)+3/r*s.diff(rho,r))*s.diff(Y,z)-2*s.diff(rho,r)*s.diff(Y,r,z))
eq('weighted critical derivative',s.diff(r**3*s.diff(rho,r),r),r*r*(r*s.diff(rho,r,2)+3*s.diff(rho,r)))
Q=r*r+d*d;f=1/Q;g=-s.log(Q)/2
Al=s.exp(-d**8*z*z);B=-2*z*s.exp(-z*z)
F=gamma*(f*Al+sigma*g*B);J=-s.diff(F,z)
eq('original ell inverse square',(d**-4)**-2,d**8)
eq('Aell second value',s.diff(Al,z,2).subs(z,0),-2*d**8)
eq('B second value',s.diff(B,z,2).subs(z,0),0)
eq('actual Jz on inner core',s.diff(J,z).subs(z,0),2*gamma*d**8/Q)
eq('actual Jz at r0',s.diff(J,z).subs({z:0,r:s.Rational(1,8)}),
   2*gamma*d**8/(s.Rational(1,8)**2+d*d))
eq('actual Jr inner point',s.diff(J,r).subs(z,0),-2*gamma*sigma*r/Q)
eq('gamma zero point',s.diff(J,z).subs({z:0,gamma:0}),0)
eq('polynomial envelope margin',32*(1+z*z)-(26+12*z*z),6+20*z*z)
eq('first derivative envelope margin',32*(1+z*z)-(5+z*z),27+31*z*z)
eq('mixed envelope allocation',16*(1+z*z)/2+4*z*z+18,26+12*z*z)
E=64*s.exp(4)*(1+z*z)*s.exp(-z*z)
eq('common envelope square',E**2,4096*s.exp(8)*(1+2*z*z+z**4)*s.exp(-2*z*z))
theta=s.symbols('theta',real=True)
eq('angular normalization',s.Rational(2)/s.pi*s.integrate(s.sin(theta)**2,(theta,0,s.pi)),1)
eq('original positive angular moment',s.Rational(2)/s.pi*s.integrate(s.sin(theta)**2*s.cos(theta)**2,(theta,0,s.pi)),s.Rational(1,4))
c0,eps=s.symbols('C0 eps',positive=True)
eq('original amplitude calibration',(2*c0)**-1*eps,eps/(2*c0))
out={'method':'independent exact symbolic identities; no numerical NS simulation','sympy':s.__version__,'count':len(checks),'checks':checks,
     'limits':['L2 membership, measure support and strict positivity require actual proofs.','The inner-core calculation is used only where chi is locally identically one.','No whole-paper, minimax, production or independent peer review claim.']}
p=Path(__file__).resolve().parent
if os.name=='nt' and not str(p).startswith('\\\\?\\'):p=Path('\\\\?\\'+str(p))
(p/'independent-audit.json').write_text(json.dumps(out,ensure_ascii=False,indent=2)+'\n',encoding='utf-8',newline='\n')
print(json.dumps({'passed':True,'checks':len(checks)}))
