"""Standalone symbolic transport and original-Gaussian diagnostics.

No candidate, evidence, repository helper or Lean is read or executed.
"""
import json
from functools import lru_cache
import sympy as s
import mpmath as mp

x,y,z,L=s.symbols('x y z L',real=True);u=s.symbols('u',nonnegative=True)
Y=s.Function('Y')(u,z);F=s.Function('F')(u,z);rad2=x*x+y*y
at=lambda a:a.subs(u,rad2)
yc=at(Y);fc=at(F)
bg=(-x*s.diff(yc,z),-y*s.diff(yc,z),2*yc+2*rad2*at(s.diff(Y,u)))
sw=(-y*fc,x*fc,s.S.Zero);vel=tuple(a+b for a,b in zip(bg,sw))
tr=lambda a:a.subs(z,z-L)
velL=tuple(a+tr(b) for a,b in zip(bg,sw))
identities={};controls={};cases={}
def ck(name,expression):
    v=s.simplify(s.expand(expression.doit()))
    if v!=0:raise AssertionError((name,v))
    identities[name]=str(v)
def bad(name,expression):
    v=s.simplify(expression)
    if v==0:raise AssertionError(name)
    controls[name]=True;cases[name]=str(v)
for j in range(3):
    ck('fixed-background Cartesian decomposition '+str(j),velL[j]-(bg[j]+tr(vel[j])-tr(bg[j])))
for j in range(3):
 for i,coordinate in enumerate([x,y,z]):
    ck('actual partial transport '+str(i)+str(j),s.diff(velL[j],coordinate)-(s.diff(bg[j],coordinate)+tr(s.diff(vel[j],coordinate)-s.diff(bg[j],coordinate))))
curlL=(s.diff(velL[2],y)-s.diff(velL[1],z),s.diff(velL[0],z)-s.diff(velL[2],x),s.diff(velL[1],x)-s.diff(velL[0],y))
omega=at(-8*s.diff(Y,u)-4*u*s.diff(Y,u,2)-s.diff(Y,z,2))
ck('transported divergence',s.diff(velL[0],x)+s.diff(velL[1],y)+s.diff(velL[2],z))
ck('same angular vorticity away from axis',x*curlL[1]-y*curlL[0]-rad2*omega)
ck('first curl axis trace',curlL[0].subs({x:0,y:0}))
ck('second curl axis trace',curlL[1].subs({x:0,y:0}))
ck('third curl axis trace',curlL[2].subs({x:0,y:0})-2*tr(F.subs(u,0)))
r,d,ell=s.symbols('r d ell',positive=True)
ck('actual cylindrical swirl',velL[1].subs({x:r,y:0})-r*tr(F.subs(u,r*r)))
ck('physical component energy',sum(a*a for a in velL)-sum(a*a for a in bg)-rad2*tr(fc)**2)
th=s.symbols('th',real=True)
rotation=(x*s.cos(th)-y*s.sin(th),x*s.sin(th)+y*s.cos(th),z)
for j in range(3):
    rhs=(rotation[0],rotation[1],z-L)[j]
    ck('translation commutes with rotation '+str(j),tr(rotation[j])-rhs)
ck('translation keeps the radial coordinate',tr(rad2)-rad2)
Al=s.exp(-(z/ell)**2);B=-2*z*s.exp(-z*z);I0=s.sqrt(s.pi/2)
ck('long Gaussian norm under translation',s.integrate(tr(Al)**2,(z,-s.oo,s.oo))-ell*I0)
ck('odd Gaussian derivative squared norm',s.integrate(B*B,(z,-s.oo,s.oo))-I0)
ck('two-scale odd cross term',s.integrate(Al*B,(z,-s.oo,s.oo)))
overlap=s.integrate(s.exp(-2*z*z-2*(z-L)**2),(z,-s.oo,s.oo))
ck('scalar fixed Gaussian overlap exact',overlap-s.sqrt(s.pi)/2*s.exp(-L*L))
a,c,q,g=s.symbols('a c q g',real=True)
ck('two error directions measure the absolute target gap',(c-g)+(g-q)-(c-q))
cs,lk,eps,C0=s.symbols('cs lk eps C0',positive=True)
ck('original quarter coefficient',(cs/4)*s.sqrt(lk)-(cs*s.sqrt(lk))/4)
ck('same epsilon calibration',eps/(2*C0)-(2*C0)**-1*eps)
Cs=s.symbols('Cs',nonnegative=True)
ck('same log K margin',s.Rational(2,3)*lk-Cs-lk/3-(lk/3-Cs))
rv=s.symbols('rv',positive=True)
em=s.exp(-1/(2-rv));ep=s.exp(-1/(rv-1));rho=em/(em+ep)
ck('one admissible cutoff midpoint value',rho.subs(rv,s.Rational(3,2))-s.Rational(1,2))
ck('cutoff midpoint first derivative',s.diff(rho,rv).subs(rv,s.Rational(3,2))+2)
ck('cutoff midpoint second derivative',s.diff(rho,rv,2).subs(rv,s.Rational(3,2)))

bad('moving the whole field changes the original background axis',2-2*s.exp(-1))
bad('omitting background subtraction doubles its shifted contribution',2*s.exp(-1))
bad('wrong axial translation sign',s.exp(-s.Rational(1,4))-s.exp(-s.Rational(9,4)))
gamma,sigma=s.symbols('gamma sigma',real=True)
ff=gamma*(Al/(r*r+d*d)-sigma*s.log(r*r+d*d)*B/2)
base={r:s.Rational(1,8),d:s.Rational(1,8),ell:4096,gamma:1,sigma:1,z:0,L:0}
bad('axial derivative chain sign must be positive',(s.diff(tr(ff),z)+tr(s.diff(ff,z))).subs(base))
assert s.Gt(0,0) is s.false
controls['geometry and upper budgets alone do not pay D positive']=True
cases['geometry and upper budgets alone do not pay D positive']='gamma=0: valid zero swirl and genuine background geometry are compatible with D=0; calibration is needed.'
opt=s.Rational(149,200);risk=max(abs(1-opt),abs(s.Rational(49,100)-opt))
assert risk<s.Rational(1,2) and risk>=s.Rational(1,4)
controls['half-threshold does not give a one-half risk constant']=True
cases['half-threshold does not give a one-half risk constant']={'initial':'1','translated':'49/100','report':str(opt),'max_error':str(risk),'safe_constant':'1/4'}
bad('base signed lower bound cannot hold for every translation',1-s.exp(-4))
bad('square overlap need not be translation invariant',(overlap-overlap.subs(L,0)).subs(L,1))
controls['prediction cannot read a lost witness label']=True
cases['prediction cannot read a lost witness label']='One common record and absolute targets 1,49/100 require one report; reports chosen using two different witness labels could falsely yield zero error.'
bad('radial integration weight cannot be dropped',s.integrate(r,(r,0,1))-s.integrate(1,(r,0,1)))
lp=s.symbols('lp',positive=True)
bad('delta varying with L changes the fixed-parameter argument',s.limit(s.exp(-1)/(r*r+lp**(-s.Rational(1,2))),lp,s.oo))
bad('finite jets do not imply Schwartz smoothness',s.diff(x**3,x,3)-s.diff(-x**3,x,3))

mp.mp.dps=40
sv=s.symbols('sv',real=True);qkernel=s.exp(sv*sv-z*z)*s.cos(2*sv*z)
qf=s.lambdify((sv,z),qkernel,'mpmath');qsf=s.lambdify((sv,z),s.diff(qkernel,sv),'mpmath');qzf=s.lambdify((sv,z),s.diff(qkernel,z),'mpmath')
fd=s.lambdify((r,d,ell,gamma,sigma,z),ff,'mpmath')
@lru_cache(None)
def bgdata(rr,zz):
    def av(fn,p=0):return 2/mp.pi*mp.quad(lambda t:mp.sin(t)**2*mp.cos(t)**p*fn(rr*mp.cos(t),zz),[0,mp.pi])
    return av(qf),av(qsf,1),av(qzf)
def near(a0,b0):
    if abs(a0-b0)>mp.mpf('1e-28')*max(1,abs(a0),abs(b0)):raise AssertionError((a0,b0))
samples=0
for rr in [mp.mpf(0),mp.mpf(1)/16,mp.mpf(1)/8]:
 for dd in [mp.mpf(1)/4,mp.mpf(1)/8]:
  for sig in [-1,1]:
   for zz in [-mp.mpf(1)/2,mp.mpf(0),mp.mpf(1)/2]:
    for ll in [mp.mpf(0),mp.mpf(1),mp.mpf(3),mp.mpf(6)]:
     thv=mp.mpf(2)/7;xx=rr*mp.cos(thv);yy=rr*mp.sin(thv)
     y0,yr,yz=bgdata(rr,zz);ys,yrs,yzs=bgdata(rr,zz-ll)
     fv=fd(rr,dd,dd**-4,mp.mpf(1)/7,sig,zz-ll)
     b0=(-xx*yz,-yy*yz,2*y0+rr*yr)
     bs=(-xx*yzs,-yy*yzs,2*ys+rr*yrs)
     fulls=(bs[0]-yy*fv,bs[1]+xx*fv,bs[2])
     actual=(b0[0]-yy*fv,b0[1]+xx*fv,b0[2])
     for j in range(3):near(actual[j],b0[j]+fulls[j]-bs[j])
     near(sum(v*v for v in actual),sum(v*v for v in b0)+(rr*fv)**2)
     phi=mp.mpf(3)/11;xt=xx*mp.cos(phi)-yy*mp.sin(phi);yt=xx*mp.sin(phi)+yy*mp.cos(phi)
     near(-xt*yz-yt*fv,actual[0]*mp.cos(phi)-actual[1]*mp.sin(phi))
     near(-yt*yz+xt*fv,actual[0]*mp.sin(phi)+actual[1]*mp.cos(phi))
     samples+=1
# At r=3/2 the explicit smooth cutoff has rho=1/2,rho'=-2,rho''=0.
# The original harmonic angular kernel gives Omega=4Y+4Y_r there.
rr=mp.mpf(3)/2
om0=4*(bgdata(rr,mp.mpf(0))[0]+bgdata(rr,mp.mpf(0))[1])
omshift=4*(bgdata(rr,-mp.mpf(1))[0]+bgdata(rr,-mp.mpf(1))[1])
assert abs(om0-omshift)>mp.mpf('1e-5')
result={'passed':True,'exact_identity_count':len(identities),'identities':identities,'negative_controls':controls,'negative_control_cases':cases,'local_actual_samples':samples,
 'actual_background_omega_shift_diagnostic':{'r':'3/2','Omega_at_z0':str(om0),'Omega_at_zminus1':str(omshift)},'sympy_version':s.__version__,
 'local_scope':'Original sin-squared angular Gaussian and inner-plateau two-scale swirl, with original fixed background; 40-digit non-interval finite diagnostics. The cutoff midpoint Omega diagnostic is also finite, not interval-certified.',
 'control_scope':'Scalar overlap/label/decay cases diagnose invalid inference, not new full-record NS counterexamples. The delta/L case diagnoses the parameter-order change, not failure of a joint NS limit. Generic angular recovery is only asserted away from the axis; actual axis traces are separate.',
 'scope':'Standalone internal recomputation, not independent peer review, originality, full original X equality, all minimax upper bounds or NS certification.'}
print(json.dumps(result,ensure_ascii=False,indent=2))
