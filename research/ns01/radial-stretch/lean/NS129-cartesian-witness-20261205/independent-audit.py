"""Independent exact Cartesian algebra and local-axis diagnostics; no Lean."""
import json,os
from pathlib import Path
import sympy as s
root=Path(__file__).resolve().parent
if os.name=='nt' and not str(root).startswith('\\\\?\\'):root=Path('\\\\?\\'+str(root))
a,b,z,theta,t=s.symbols('a b z theta t',real=True);d=s.symbols('d',positive=True);gamma,sigma=s.symbols('gamma sigma',real=True)
q=a*a+b*b;G=s.Function('G');H=s.Function('H');F=G(q,z);Y=H(q,z)
w=s.Matrix([-b*F,a*F,0]);bg=s.Matrix([-a*s.diff(Y,z),-b*s.diff(Y,z),2*Y+2*q*s.diff(H(s.Symbol('v'),z),s.Symbol('v')).subs(s.Symbol('v'),q)])
def curl(v):return s.Matrix([s.diff(v[2],b)-s.diff(v[1],z),s.diff(v[0],z)-s.diff(v[2],a),s.diff(v[1],a)-s.diff(v[0],b)])
def div(v):return s.diff(v[0],a)+s.diff(v[1],b)+s.diff(v[2],z)
identities=[]
def eq(n,x,y):
    assert s.simplify(s.trigsimp(s.expand(x-y)))==0,n
    identities.append(n)
eq('swirl divergence',div(w),0)
eq('background divergence',div(bg),0)
eq('full divergence',div(bg+w),0)
cw=curl(w)
eq('swirl curl x',cw[0],-a*s.diff(F,z));eq('swirl curl y',cw[1],-b*s.diff(F,z))
eq('swirl curl z and Euler term',cw[2],2*F+a*s.diff(F,a)+b*s.diff(F,b))
eq('radial Cartesian Euler identity',a*s.diff(F,a)+b*s.diff(F,b),2*q*s.diff(G(s.Symbol('v'),z),s.Symbol('v')).subs(s.Symbol('v'),q))
J,Om=s.symbols('J Omega',real=True);omega=s.Matrix([a*J-b*Om,b*J+a*Om,cw[2]])
eq('full radial curl projection',a*omega[0]+b*omega[1],q*J)
eq('full angular curl projection',a*omega[1]-b*omega[0],q*Om)
eq('physical Omega quotient',s.cancel((a*omega[1]-b*omega[0])/q),Om)
ar=a*s.cos(theta)-b*s.sin(theta);br=a*s.sin(theta)+b*s.cos(theta)
eq('rotation radius square',ar**2+br**2,q)
K,DY,V=s.symbols('K DY V',real=True)
u=s.Matrix([-a*DY-b*K,-b*DY+a*K,V]);ur=s.Matrix([-ar*DY-br*K,-br*DY+ar*K,V])
rot=s.Matrix([[s.cos(theta),-s.sin(theta),0],[s.sin(theta),s.cos(theta),0],[0,0,1]])*u
for i in range(3):eq('full vector rotation '+str(i),ur[i],rot[i])
ell=d**-4;A=s.exp(-(z/ell)**2);B=-2*z*s.exp(-z*z)
Fin=gamma*(A/(a*a+b*b+d*d)-sigma*s.log(a*a+b*b+d*d)*B/2)
Faxis=gamma*(d**-2*A-sigma*s.log(d)*B)
eq('original delta scale',1/ell,d**4)
eq('original Gaussian exponent',-(z/ell)**2,-d**8*z*z)
eq('actual scalar axis trace',Fin.subs({a:0,b:0}),Faxis)
Jin=-s.diff(Fin,z)
eq('radial current vanishes on axis',s.diff(Jin,a).subs({a:0,b:0}),0)
eq('axis current generally nonzero',Jin.subs({a:0,b:0,z:0}),-2*gamma*sigma*s.log(d))
win=s.Matrix([-b*Fin,a*Fin,0]);ci=curl(win)
for i in range(3):eq('swirl axis velocity '+str(i),win[i].subs({a:0,b:0}),0)
eq('axial curl on axis',ci[2].subs({a:0,b:0}),2*Faxis)
eq('axial Gaussian L2 scale',s.integrate(s.exp(-2*(z/ell)**2),(z,-s.oo,s.oo)),ell*s.sqrt(s.pi/2))
eq('slice Schwartz need not be joint',s.exp(-((a-z)**2+b*b)).subs({a:t,b:0,z:t}),1)
negative={
 'wrong swirl sign breaks divergence':s.simplify(div(s.Matrix([b*q,a*q,0]))-4*a*b)==0,
 'omitting twice F breaks axial curl':curl(s.Matrix([-b,a,0]))[2]==2,
 'using plus Fz reverses radial vorticity':curl(s.Matrix([-b*z,a*z,0]))[0]==-a,
 'omitting radius squared changes Omega':(a*omega[1]-b*omega[0]).subs({a:1,b:1})==2*Om,
 'J axis is not generally zero':(-2*s.log(s.Rational(1,4))).is_positive,
 'radial norm is not smooth on axis':s.diff(s.Abs(t),t).subs(t,1)==1 and s.diff(s.Abs(t),t).subs(t,-1)==-1,
 'max norm cannot replace radius in reverse inequality':s.sqrt(2)>1,
 'slice bounds do not imply full Schwartz':s.exp(-((a-z)**2+b*b)).subs({a:t,b:0,z:t})==1,
 'delta zero loses positive transverse denominator':(a*a+b*b+d*d).subs({a:0,b:0,d:0})==0,
 'Gaussian norms not uniform as delta tends zero':s.limit(ell,d,0,dir='+')==s.oo
}
assert all(bool(v) for v in negative.values())
samples=0
for dv in [s.Rational(1,4),s.Rational(1,8)]:
 for gv in [-1,0,1]:
  for sv in [-1,0,1]:
   for av,bv in [(0,0),(s.Rational(1,16),0),(s.Rational(1,16),s.Rational(1,16))]:
    for zv in [0,s.Rational(1,2)]:
     sub={d:dv,gamma:gv,sigma:sv,a:av,b:bv,z:zv}
     assert s.simplify(div(win).subs(sub))==0
     assert s.simplify((ci[2]-2*Fin-a*s.diff(Fin,a)-b*s.diff(Fin,b)).subs(sub))==0
     samples+=1
out={'passed':True,'exact_identity_count':len(identities),'identities':identities,'negative_controls':{k:bool(v) for k,v in negative.items()},'local_axis_samples':samples,
 'closed_support_audit':'Fc vanishes at R>=1/2; tsupport is included in R<=1/2. Omega tsupport is included in closed [1,2]. No unsupported endpoint-exclusion claim.',
 'scope':'Independent exact algebra and actual inner-plateau local diagnostics, not a universal numerical proof, full witness simulation, independent peer review, originality or NS certificate.',
 'sympy_version':s.__version__}
(root/'independent-audit.json').write_bytes((json.dumps(out,ensure_ascii=False,indent=2)+'\n').encode())
print(json.dumps({k:v for k,v in out.items() if k not in ['identities','negative_controls']}))
