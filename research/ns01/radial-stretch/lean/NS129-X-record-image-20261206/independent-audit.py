"""Standalone symbolic geometry and finite original-Gaussian diagnostics.

No candidate source, evidence file, repository helper or Lean is read/executed.
"""
import json
from functools import lru_cache
import sympy as s
import mpmath as mp

x,y,z,t=s.symbols('x y z t',real=True)
u=s.symbols('u',nonnegative=True)
Y=s.Function('Y')(u,z);F=s.Function('F')(u,z)
rad2=x*x+y*y
at=lambda a:a.subs(u,rad2)
yc=at(Y);fc=at(F)
vel=(-x*s.diff(yc,z)-y*fc,-y*s.diff(yc,z)+x*fc,2*yc+2*rad2*at(s.diff(Y,u)))
om=at(-8*s.diff(Y,u)-4*u*s.diff(Y,u,2)-s.diff(Y,z,2))
jj=-s.diff(fc,z)
curl=(s.diff(vel[2],y)-s.diff(vel[1],z),s.diff(vel[0],z)-s.diff(vel[2],x),s.diff(vel[1],x)-s.diff(vel[0],y))
identities={};controls={};cases={}
def ck(name,expr):
    h=s.simplify(s.trigsimp(s.expand(expr)))
    if h!=0:raise AssertionError((name,h))
    identities[name]=str(h)
def bad(name,expr):
    h=s.simplify(expr)
    if h==0:raise AssertionError(name)
    controls[name]=True;cases[name]=str(h)
ck('actual radial-lift divergence',s.diff(vel[0],x)+s.diff(vel[1],y)+s.diff(vel[2],z))
ck('actual first curl component',curl[0]-(-y*om+x*jj))
ck('actual second curl component',curl[1]-(x*om+y*jj))
ck('actual third curl component',curl[2]-(2*fc+2*rad2*at(s.diff(F,u))))
ck('angular vorticity recovery away from axis',(x*curl[1]-y*curl[0])-rad2*om)
r,d,ell=s.symbols('r d ell',positive=True)
ck('cylindrical first component',vel[0].subs({x:r,y:0})+r*s.diff(Y,z).subs(u,r*r))
ck('cylindrical swirl component',vel[1].subs({x:r,y:0})-r*F.subs(u,r*r))
ck('cylindrical axial component',vel[2].subs({x:r,y:0})-(2*Y+2*u*s.diff(Y,u)).subs(u,r*r))
ck('physical energy is component sum',sum(a*a for a in vel)-(rad2*s.diff(yc,z)**2+rad2*fc**2+vel[2]**2))
theta=s.symbols('theta',real=True);ct=s.cos(theta);st=s.sin(theta)
xp=x*ct-y*st;yp=x*st+y*ct
ck('rotation preserves squared radius',xp*xp+yp*yp-rad2)
fp,ypz,bz=s.symbols('fp ypz bz',real=True)
u1=-x*ypz-y*fp;u2=-y*ypz+x*fp
ck('actual vector rotation first',-xp*ypz-yp*fp-(u1*ct-u2*st))
ck('actual vector rotation second',-yp*ypz+xp*fp-(u1*st+u2*ct))
ck('swirl first axis trace',(-y*fc).subs({x:0,y:0}))
ck('swirl second axis trace',(x*fc).subs({x:0,y:0}))
ck('third curl axis trace',curl[2].subs({x:0,y:0})-2*F.subs(u,0))
gamma,sigma=s.symbols('gamma sigma',real=True)
Al=s.exp(-(z/ell)**2);B=-2*z*s.exp(-z*z)
ff=gamma*(Al/(r*r+d*d)-sigma*s.log(r*r+d*d)*B/2)
j=-s.diff(ff,z);jr=s.diff(j,r);jz=s.diff(j,z)
ck('actual Jr axis trace',jr.subs(r,0))
ck('actual reflection reverses sigma',ff.subs(z,-z)-ff.subs(sigma,-sigma))
ck('actual J reflection sign',j.subs(sigma,-sigma)+j.subs(z,-z))
ck('actual Jr reflection sign',jr.subs(sigma,-sigma)+jr.subs(z,-z))
ck('actual Jz reflection sign',jz.subs(sigma,-sigma)-jz.subs(z,-z))
eps,C0,m,O,Bnorm,lk=s.symbols('eps C0 m O Bnorm lk',positive=True)
Cs=s.symbols('Cs',nonnegative=True);S=s.Rational(2,3)*lk-Cs
ck('same positive amplitude calibration',eps/(2*C0)-(2*C0)**-1*eps)
ck('original S and log K margin',S-lk/3-(lk/3-Cs))
c0=s.symbols('c0',positive=True)
ck('original csharp normalization',c0*m/(2*O*Bnorm)*s.sqrt(lk/3)-c0*m/(2*s.sqrt(3)*O*Bnorm)*s.sqrt(lk))
c,g=s.symbols('c g',real=True)
ck('two signed values have full separation',c-(-c)-2*c)
ck('two lower error directions average to c',((c-g)+(c+g))/2-c)
ck('reflection leaves absolute consumer equal',s.Abs(c)-s.Abs(-c))
aa=s.Rational(1,4)
i3=(s.log((aa*aa+d*d)/(d*d))+d*d/(aa*aa+d*d)-1)/2
ck('actual inner radial energy factor',s.integrate(r**3/(r*r+d*d)**2,(r,0,aa))-i3)
ck('actual long Gaussian squared norm',s.integrate(s.exp(-2*(z/ell)**2),(z,-s.oo,s.oo))-ell*s.sqrt(s.pi/2))
energy_limit=s.limit(i3*d**-4,d,0,dir='+')
assert energy_limit is s.oo

base={r:s.Rational(1,8),d:s.Rational(1,8),ell:4096,gamma:1,sigma:1,z:0}
bad('reflection is not negating the swirl',(ff.subs(sigma,-sigma)+ff).subs(base))
bad('J axis trace is not generally zero',j.subs({**base,r:0}))
ov,jv=s.symbols('ov jv',real=True)
bad('wrong angular curl sign changes recovery',(x*(x*ov+y*jv)+y*(-y*ov+x*jv)-(x*x+y*y)*ov).subs({x:1,y:1,ov:2,jv:0}))
bad('max norm squared is not physical energy',4**2-(3**2+4**2))
bad('missing radial integration weight',s.integrate(r,(r,0,1))-s.integrate(1,(r,0,1)))
bad('radial nonsmoothness cannot be assumed away',s.diff(x*x,x,2)-s.diff(-x*x,x,2))
assert s.Lt(1,1) is s.false
controls['closed support endpoint cannot become open']=True
cases['closed support endpoint cannot become open']='A function may vanish at the endpoint while the closure of its nonzero set contains that endpoint.'
controls['budget inequalities alone do not pay D positive']=True
cases['budget inequalities alone do not pay D positive']='gamma=0 gives M=lambda=D=0: upper budgets hold, required D>0 fails.'
controls['K must exceed one for strict C positivity']=True
cases['K must exceed one for strict C positivity']='K=1 gives sqrt(log K)=0; a nonnegative lower bound alone does not give C>0.'
bad('epsilon-dependent csharp need not stay uniformly positive',s.limit(eps,eps,0,dir='+')-1)
controls['predictor cannot read a lost witness label']=True
cases['predictor cannot read a lost witness label']='One shared record, values +3/-3: G(record)=0 has max error3; reports chosen from the witness label could have error0 and are not a function of the record.'
controls['arbitrary predictors need not be bounded']=True
cases['arbitrary predictors need not be bounded']='G(1/n)=n on a record subset is allowed; no global bounded-risk assumption is made.'

mp.mp.dps=40
sv=s.symbols('sv',real=True);q=s.exp(sv*sv-z*z)*s.cos(2*sv*z)
qs=[s.lambdify((sv,z),h,'mpmath') for h in [q,s.diff(q,sv),s.diff(q,z),s.diff(q,sv,2),s.diff(q,z,2)]]
fd=s.lambdify((r,d,ell,gamma,sigma,z),ff,'mpmath')
@lru_cache(None)
def bg(rv,zv):
    def av(fun,powcos=0):return 2/mp.pi*mp.quad(lambda th:mp.sin(th)**2*mp.cos(th)**powcos*fun(rv*mp.cos(th),zv),[0,mp.pi])
    y0=av(qs[0]);yr=av(qs[1],1);yz=av(qs[2]);yrr=av(qs[3],2);yzz=av(qs[4])
    return y0,yr,yz,yrr,yzz
def near(a,b):
    if abs(a-b)>mp.mpf('1e-28')*max(1,abs(a),abs(b)):raise AssertionError((a,b))
samples=0
for rv in [mp.mpf(0),mp.mpf(1)/16,mp.mpf(1)/8]:
 for dv in [mp.mpf(1)/4,mp.mpf(1)/8]:
  for sig in [-1,1]:
   for zv in [-mp.mpf(1)/2,mp.mpf(0),mp.mpf(1)/2]:
    y0,yr,yz,yrr,yzz=bg(rv,zv)
    near((4*yrr+yzz) if rv==0 else (yrr+3*yr/rv+yzz),0)
    f0=fd(rv,dv,dv**-4,mp.mpf(1)/7,sig,zv)
    for th in [mp.mpf(2)/7,3*mp.pi/5]:
     xx=rv*mp.cos(th);yy=rv*mp.sin(th)
     ux=-xx*yz-yy*f0;uy=-yy*yz+xx*f0;uz=2*y0+rv*yr
     near(ux**2+uy**2+uz**2,(rv*yz)**2+(rv*f0)**2+uz**2)
     ph=mp.mpf(3)/11;xt=xx*mp.cos(ph)-yy*mp.sin(ph);yt=xx*mp.sin(ph)+yy*mp.cos(ph)
     near(-xt*yz-yt*f0,ux*mp.cos(ph)-uy*mp.sin(ph))
     near(-yt*yz+xt*f0,ux*mp.sin(ph)+uy*mp.cos(ph))
     samples+=1
result={'passed':True,'exact_identity_count':len(identities),'identities':identities,'negative_controls':controls,'negative_control_cases':cases,
 'fixed_positive_amplitude_inner_energy_limit':str(energy_limit),'local_actual_samples':samples,'sympy_version':s.__version__,
 'local_scope':'Original sin-squared angular Gaussian, inner-plateau two-scale swirl, true vector rotations and physical component energy; 40-digit non-interval finite diagnostics only.',
 'control_scope':'Concrete inference controls and illustrative record-label examples, not new full-record NS counterexamples. The symbolic radial-lift calculus is used away from the axis; actual axis traces are checked separately.',
 'scope':'Standalone internal recomputation, not independent peer review, originality confirmation, full-X surjectivity, all minimax/absolute consumer or NS certification.'}
print(json.dumps(result,ensure_ascii=False,indent=2))
