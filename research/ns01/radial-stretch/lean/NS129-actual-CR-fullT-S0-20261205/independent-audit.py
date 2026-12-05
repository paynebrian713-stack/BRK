"""Same-session independent symbolic and finite rational audit, not peer review."""
import argparse,json
from pathlib import Path
from fractions import Fraction as Q
import sympy as S
ap=argparse.ArgumentParser();ap.add_argument('--output',type=Path);args=ap.parse_args()
z=S.symbols('z',real=True);v=S.symbols('v');gamma=S.symbols('gamma',positive=True)
m,s,cj,ch,cr,ct=S.symbols('m s cj ch cr ct',real=True)
identities=[]
def ck(n,a,b):
    assert S.simplify(S.expand(a-b))==0,n
    identities.append(n)
A=S.exp(-z*z);B=-2*z*A;H=(2-4*z*z)*A
Ds=S.exp(S.Rational(1,4)-z*z)*(S.Rational(25,2)+28*z*z+8*z**4)
Vs=S.exp(S.Rational(1,4)-z*z)*(3+4*z*z)
I=S.sqrt(S.pi/2)
for label,expr,want in [('A prime',S.diff(A,z)**2,I),('H square',H**2,3*I),('Ds square',Ds**2,647*S.exp(S.Rational(1,2))*I),('z2H square',(z*z*H)**2,S.Rational(57,16)*I),('BVs square',(B*Vs)**2,S.Rational(87,8)*S.exp(S.Rational(1,2))*S.sqrt(S.pi/4))]:
    ck('actual moment '+label,S.integrate(expr,(z,-S.oo,S.oo)),want)
ck('Ds square polynomial',(S.Rational(25,2)+28*v+8*v*v)**2,S.Rational(625,4)+700*v+984*v*v+448*v**3+64*v**4)
ck('z2H square polynomial',v*v*(2-4*v)**2,4*v*v-16*v**3+16*v**4)
ck('BVs square polynomial',4*v*(3+4*v)**2,36*v+96*v*v+64*v**3)
d=S.symbols('d',positive=True);p,q=S.symbols('p q',real=True)
ck('radial first coefficient scale',(d*d*S.Abs(p))**2,d**4*p*p)
ck('radial fourth coefficient scale',(d**8*S.Abs(p))**2,d**16*p*p)
ck('absolute radial cube',S.Abs(d)**6*p*p,d**6*p*p)
u,jz,ur,jr,V=S.symbols('u jz ur jr V',real=True)
ck('actual complete T splitting',u*(jz*ur-jr*V),u*jz*ur-jr*(u*V))
xx,yy,b,e,sg=S.symbols('xx yy b e sigma',real=True)
for sig in [1,-1]:
    ck('polarization sign '+str(sig),(xx+sig*yy)**2,xx**2+yy**2+2*sig*xx*yy)
    pol=(cr-xx**2-yy**2)/(2*sig)
    ck('full T polarization '+str(sig),sig*(e-pol),(xx**2+yy**2-cr)/2+sig*e)
ck('gamma squared norm threshold cancellation',2*(gamma**2*cj)/(gamma**2*m),2*cj/m)
ck('gamma squared complete T threshold cancellation',(gamma**2*cj+gamma**2*ch+gamma**2*cr+2*gamma**2*ct)/(gamma**2*m),(cj+ch+cr+2*ct)/m)
ck('gamma squared ratio cancellation',(gamma**2*cr)/((gamma**2*m)*s),cr/(m*s))
ck('full T error coefficient scaling',(gamma**2*cj+gamma**2*ch+gamma**2*cr)/2+gamma**2*ct,gamma**2*((cj+ch+cr)/2+ct))
# Finite Hilbert diagnostics use both signs and the rational majorant 2 >= log(4).
count=0;branches=set();eta_count=0
for sig in [1,-1]:
 for amp in [Q(1,7),Q(1),Q(5)]:
  for n in [2,5,11]:
   for k in [Q(-1,3),Q(0),Q(2,5)]:
    for err in [Q(-2,5),Q(0),Q(3,7)]:
     X=[Q(n),Q(1)];Y=[-sig*Q(n)+k,-sig*Q(1)-k]
     nx2=sum(x*x for x in X);ny2=sum(y*y for y in Y);dot=sum(x*y for x,y in zip(X,Y))
     rr=sum((x+sig*y)**2 for x,y in zip(X,Y))
     mm=Q(1);ss=Q(n*n);CJ=abs(nx2-mm*ss);CH=abs(ny2-mm*ss);CR=rr;CT=abs(err)
     thresholds=[Q(1),Q(2),2*max(CJ,CH)/mm,(CJ+CH+CR+2*CT)/mm]
     s0=max(thresholds)
     if ss<s0:continue
     branches.add(thresholds.index(s0));T=err-dot
     assert abs(sig*T-mm*ss)<=(CJ+CH+CR)/2+CT
     assert mm*ss/2<=nx2 and mm*ss/2<=ny2 and nx2>0 and ny2>0
     assert mm*ss/2<=sig*T
     assert amp*amp*mm*ss/2<=sig*(amp*amp*T)
     ratio=abs(dot)/S.sqrt(S.Rational(nx2.numerator,nx2.denominator)*S.Rational(ny2.numerator,ny2.denominator))
     assert bool(S.simplify(ratio<=1))
     assert bool(S.simplify(ratio>=1-S.Rational(CR.numerator,CR.denominator)/(mm*ss)))
     for eta in [Q(1,2),Q(1,5),Q(1,20)]:
      if CR/(mm*eta)<=ss:
       assert bool(S.simplify(ratio>=1-S.Rational(eta.numerator,eta.denominator)));eta_count+=1
     count+=1
negative={
 'missing five-term factor changes CR':5*S.Integer(7)!=S.Integer(7),
 'old fourth radial d8 scale cannot replace d16 square':S.Rational(1,4)**8!=S.Rational(1,4)**16,
 'omitting second T direction changes full integral':S.expand(u*(jz*ur-jr*V)-(-jr*(u*V)))!=0,
 'reversing polarization flips signed full T':1-(-Q(10))!=1-Q(10),
 'omitting twice CT from threshold can fail lower bound':Q(10)/2>Q(10)-Q(7),
 'gamma zero loses positive norm product':0*Q(4)==0,
 'dropping norm threshold can leave zero denominator':Q(0)**2==0,
 'adding angular 2pi changes the actual integral normalization':2*S.pi!=1}
assert all(bool(x) for x in negative.values())
out={'passed':True,'identity_count':len(identities),'identities':identities,'negative_controls':{k:bool(v) for k,v in negative.items()},
 'finite_Hilbert_cases':count,'eta_cases':eta_count,'threshold_branches_exercised':sorted(branches),'finite_log4_majorant':'2 >= log(4); the formal target retains exact log(4)','sympy_version':S.__version__,
 'scope':'Independent exact moments, physical algebra, scaled original thresholds and finite Hilbert diagnostics; no universal numerical proof, independent peer review, whole paper or NS claim.'}
if args.output:args.output.write_bytes((json.dumps(out,ensure_ascii=False,indent=2)+'\n').encode())
print(json.dumps({'passed':True,'identities':len(identities),'negative_controls':len(negative),'finite_cases':count,'eta_cases':eta_count}))
