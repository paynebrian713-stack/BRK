"""Independent exact formulas and local actual Gaussian diagnostics; no Lean execution."""
import json
from functools import lru_cache
from pathlib import Path
import sympy as s
import mpmath as mp

r,d,ell=s.symbols('r d ell',positive=True)
z,L,k,gamma,sigma=s.symbols('z L k gamma sigma',real=True)
identities={};controls={};control_cases={}
def ck(name,expression):
    h=s.simplify(s.expand(expression))
    if h!=0:raise AssertionError((name,h))
    identities[name]=str(h)
def bad(name,expression):
    h=s.simplify(expression)
    if h==0:raise AssertionError(name)
    controls[name]=True;control_cases[name]=str(h)

A=s.exp(-(z/ell)**2);B=-2*z*s.exp(-z*z)
f=1/(r*r+d*d);g=-s.log(r*r+d*d)/2
F=gamma*(f*A+sigma*g*B)
J=-s.diff(F,z);jr=s.diff(J,r);jz=s.diff(J,z)
Fm=F.subs(sigma,-sigma);FL=F.subs(z,z-L)
ck('actual two-scale reflection',F.subs(z,-z)-Fm)
ck('actual J reflection',-s.diff(Fm,z)+J.subs(z,-z))
ck('actual Jr reflection',s.diff(-s.diff(Fm,z),r)+jr.subs(z,-z))
ck('actual Jz reflection',s.diff(-s.diff(Fm,z),z)-jz.subs(z,-z))
ck('actual J translation',-s.diff(FL,z)-J.subs(z,z-L))
ck('actual Jr translation',s.diff(-s.diff(FL,z),r)-jr.subs(z,z-L))
ck('actual Jz translation',s.diff(-s.diff(FL,z),z)-jz.subs(z,z-L))
ck('inverse translation',FL.subs(z,z+L)-F)
ck('original long Gaussian scale',A.subs(ell,d**-4)-s.exp(-d**8*z*z))
q_s=s.symbols('s',real=True);q=s.exp(q_s*q_s-z*z)*s.cos(2*q_s*z)
ck('original real Gaussian q even in z',q.subs(z,-z)-q)
ck('original qz odd',s.diff(q,z).subs(z,-z)+s.diff(q,z))
ck('original qzz even',s.diff(q,z,2).subs(z,-z)-s.diff(q,z,2))
ck('original qsz odd',s.diff(q,z,q_s).subs(z,-z)+s.diff(q,z,q_s))
P,V,ff,jrr,jzz,ut,br,bz,theta=s.symbols('P V ff jrr jzz ut br bz theta',real=True)
core=r*ff*(jzz*P-jrr*V)
ck('both directions reverse under reflection',r*ff*(jzz*(-P)-(-jrr)*V)+core)
ck('all radial square overlaps reflect', (r*ff*(-V))**2-(r*ff*V)**2)
ck('orthogonal physical energy',s.trigsimp((br*s.cos(theta)-ut*s.sin(theta))**2+(br*s.sin(theta)+ut*s.cos(theta))**2+bz*bz-(br*br+ut*ut+bz*bz)))
hatA=ell/s.sqrt(2)*s.exp(-ell*ell*k*k/4)
hatB=s.I*k/s.sqrt(2)*s.exp(-k*k/4)
rawA=s.integrate(s.exp(-(z/ell)**2)*s.exp(-s.I*k*z),(z,-s.oo,s.oo))/s.sqrt(2*s.pi)
rawB=s.integrate(-2*z*s.exp(-z*z)*s.exp(-s.I*k*z),(z,-s.oo,s.oo))/s.sqrt(2*s.pi)
ck('unitary angular-frequency Gaussian transform',rawA-hatA)
ck('unitary angular-frequency B transform',rawB-hatB)
hat=gamma*(f*hatA+sigma*g*hatB)
ck('actual Fourier conjugate reflection',hat.subs(sigma,-sigma)-s.conjugate(hat))
ck('actual Fourier reflection magnitude square',s.expand_complex(hat*s.conjugate(hat)-(hat.subs(sigma,-sigma))*s.conjugate(hat.subs(sigma,-sigma))))
phase=s.exp(-s.I*k*L)
ck('translation phase has unit modulus squared',phase*s.conjugate(phase)-1)
ck('actual Fourier translated magnitude square',(phase*hat)*s.conjugate(phase*hat)-hat*s.conjugate(hat))
ck('phase group law',s.exp(-s.I*k*(L+z))-s.exp(-s.I*k*L)*s.exp(-s.I*k*z))
ck('actual axial F value',F.subs(r,0)-gamma*(d**-2*s.exp(-z*z/ell**2)-sigma*s.log(d)*B))
ck('actual Jr axis trace',jr.subs(r,0))

base={r:s.Rational(1,8),d:s.Rational(1,8),ell:4096,gamma:1,sigma:1,z:0}
bad('reflected F is not minus F',(Fm+F).subs(base))
bad('J reflection needs minus sign',(J.subs(sigma,-sigma)-J.subs(z,-z)).subs(base))
bad('Jr reflection needs minus sign',(jr.subs(sigma,-sigma)-jr.subs(z,-z)).subs(base))
bad('Jz reflection has no minus sign',(jz.subs(sigma,-sigma)+jz.subs(z,-z)).subs(base))
bad('translation derivative has positive chain sign',(-s.diff(FL,z)+J.subs(z,z-L)).subs({**base,L:0}))
bad('wrong Fourier phase direction',(s.exp(-s.I*k*L)-s.exp(s.I*k*L)).subs({k:s.pi/2,L:1}))
bad('complex reflection need not preserve same-frequency modulus',(1-s.exp(-1))/s.sqrt(2))
bad('max norm square differs from physical energy',max(3,4)**2-(3**2+4**2))
overlap=s.integrate(s.exp(-2*(z-L)**2-2*z*z),(z,-s.oo,s.oo))
ck('fixed scalar Gaussian overlap exact',overlap-s.sqrt(s.pi)/2*s.exp(-L*L))
bad('translation can change overlap with fixed weight',(overlap-overlap.subs(L,0)).subs(L,1))
bad('wrong cyclic-frequency normalization at zero',s.sqrt(s.pi)-s.Rational(1,1)/s.sqrt(2))

mp.mp.dps=40
fd=s.lambdify((r,d,ell,gamma,sigma,z),F,'mpmath')
jd=s.lambdify((r,d,ell,gamma,sigma,z),jr,'mpmath')
zd=s.lambdify((r,d,ell,gamma,sigma,z),jz,'mpmath')
qv=s.lambdify((q_s,z),q,'mpmath')
qz=s.lambdify((q_s,z),s.diff(q,z),'mpmath')
qs=s.lambdify((q_s,z),s.diff(q,q_s),'mpmath')
qzz=s.lambdify((q_s,z),s.diff(q,z,2),'mpmath')
qsz=s.lambdify((q_s,z),s.diff(q,q_s,z),'mpmath')
@lru_cache(None)
def background(rv,zv):
    def avg(fun,factor=lambda t:1):
        return 2/mp.pi*mp.quad(lambda t:mp.sin(t)**2*factor(t)*fun(rv*mp.cos(t),zv),[0,mp.pi])
    y=avg(qv);yz=avg(qz);yr=avg(qs,mp.cos)
    return -avg(qsz,mp.cos),-avg(qzz),-rv*yz,2*y+rv*yr
def near(a,b):
    if abs(a-b)>mp.mpf('1e-28')*max(1,abs(a),abs(b)):raise AssertionError((a,b))
samples=0
for rv in [mp.mpf(1)/16,mp.mpf(1)/8]:
 for dv in [mp.mpf(1)/16,mp.mpf(1)/8]:
  ev=dv**-4;gv=mp.mpf(1)/7
  for sv in [-1,1]:
   for zv in [-mp.mpf(1)/2,mp.mpf(0),mp.mpf(1)/2]:
    for lv in [mp.mpf(0),mp.mpf(1),mp.mpf(3)]:
     def fields(t,sign=sv):return fd(rv,dv,ev,gv,sign,t),jd(rv,dv,ev,gv,sign,t),zd(rv,dv,ev,gv,sign,t)
     def tcore(vals,bg):return rv*vals[0]*(vals[2]*bg[0]-vals[1]*bg[1])
     bp=background(rv,zv);bm=background(rv,-zv)
     near(tcore(fields(zv,-sv),bp),-tcore(fields(-zv),bm))
     near((rv*fields(zv,-sv)[0]*bp[1])**2,(rv*fields(-zv)[0]*bm[1])**2)
     shifted=background(rv,zv+lv)
     near(tcore(fields((zv+lv)-lv),shifted),tcore(fields(zv),shifted))
     eb=bp[2]**2+bp[3]**2;es=shifted[2]**2+shifted[3]**2
     e_orig=eb+(rv*fields(zv)[0])**2;e_shift=es+(rv*fields(zv)[0])**2
     near(e_shift-e_orig,es-eb)
     samples+=1
assert abs(background(mp.mpf(1)/8,0)[2]-background(mp.mpf(1)/8,1)[2])>mp.mpf('1e-5')
result={'passed':True,'exact_identity_count':len(identities),'identities':identities,
 'negative_controls':controls,'negative_control_cases':control_cases,'local_actual_samples':samples,
 'local_scope':'Actual inner-plateau two-scale F and original sin-squared angular Gaussian background; 40-digit non-interval diagnostics only, not a universal proof or whole-domain simulation.',
 'scalar_overlap_control_scope':'Illustrative scalar Gaussian overlap, not a new certified PiQ counterexample for the original complete NS witness.',
 'scope':'Independent symbolic formulas and finite diagnostics; not independent peer review, originality, large-translation dominated convergence, X/image/minimax or NS certification.',
 'sympy_version':s.__version__}
print(json.dumps(result,ensure_ascii=False,indent=2))
