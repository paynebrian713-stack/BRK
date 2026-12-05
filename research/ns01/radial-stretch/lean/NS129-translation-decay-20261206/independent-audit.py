"""Independent symbolic recomputation and local original-Gaussian diagnostics.

No candidate source, evidence file, repository helper or Lean is read or executed.
"""
import json
from functools import lru_cache
import sympy as s
import mpmath as mp

r,d,ell=s.symbols('r d ell',positive=True)
z,L,gamma,sigma=s.symbols('z L gamma sigma',real=True)
t=s.symbols('t',nonnegative=True)
lp=s.symbols('Lpositive',positive=True)
identities={};controls={};cases={}

def ck(name,expression):
    h=s.simplify(s.expand(expression))
    if h!=0:raise AssertionError((name,h))
    identities[name]=str(h)

def bad(name,expression):
    h=s.simplify(expression)
    if h==0:raise AssertionError(name)
    controls[name]=True;cases[name]=str(h)

Al=s.exp(-(z/ell)**2);B=-2*z*s.exp(-z*z)
F=gamma*(Al/(r*r+d*d)-sigma*s.log(r*r+d*d)*B/2)
J=-s.diff(F,z);Jr=s.diff(J,r);Jz=s.diff(J,z)
FL=F.subs(z,z-L)
ck('actual J translation',-s.diff(FL,z)-J.subs(z,z-L))
ck('actual Jr translation',s.diff(-s.diff(FL,z),r)-Jr.subs(z,z-L))
ck('actual Jz translation',s.diff(-s.diff(FL,z),z)-Jz.subs(z,z-L))
ck('inverse shift has positive L',FL.subs(z,z+L)-F)
ck('fixed original long scale',Al.subs(ell,d**-4)-s.exp(-d**8*z*z))
ck('actual Jr axis trace',Jr.subs(r,0))
ck('actual regular F axis trace',F.subs(r,0)-gamma*(d**-2*Al-sigma*s.log(d)*B))
ck('actual reflection is sigma reversal',F.subs(z,-z)-F.subs(sigma,-sigma))
ck('J reflection has negative sign',J.subs(sigma,-sigma)+J.subs(z,-z))
ck('Jr reflection has negative sign',Jr.subs(sigma,-sigma)+Jr.subs(z,-z))
ck('Jz reflection has positive sign',Jz.subs(sigma,-sigma)-Jz.subs(z,-z))
ck('Gaussian envelope polynomial expansion',(1+t)**3-(1+3*t+3*t*t+t**3))
ck('Gaussian polynomial envelope tends zero',s.limit((1+t)**3*s.exp(-t),t,s.oo))
ck('Taylor envelope remainder',6*(1+t+t*t/2+t**3/6)-(1+t)**3-(5+3*t))
ck('pointwise shifted envelope tends zero',s.limit((1+(z+L)**2)**3*s.exp(-(z+L)**2),L,s.oo))
ck('fixed original Gaussian tends zero',s.limit(Al.subs(z,z+L),L,s.oo))
ck('fixed actual Jr tends zero',s.limit(Jr.subs(z,z+L),L,s.oo))
ck('fixed actual Jz tends zero',s.limit(Jz.subs(z,z+L),L,s.oo))
a,b,c,p,v,K=s.symbols('a b c p v K',real=True)
aa,bb,cc=s.symbols('aa bb cc',nonnegative=True)
ck('two signed directions retained',a*(b*p-c*v)-(a*b*p-a*c*v))
ck('first domination slack',K*aa*bb-aa*bb*p-aa*bb*(K-p))
ck('square domination slack',K*K*a*a-(a*v)**2-a*a*(K-v)*(K+v))
ck('common T majorant independent of L',s.diff(K*(aa*bb+aa*cc),L))
ck('common Q majorant independent of L',s.diff(K*K*a*a,L))
D=s.symbols('D',positive=True);T=s.symbols('T',real=True)
ck('positive normalized denominator',s.Abs(T/D)-s.Abs(T)/D)
overlap=s.integrate(s.exp(-2*(z-L)**2-2*z*z),(z,-s.oo,s.oo))
ck('scalar fixed-background overlap',overlap-s.sqrt(s.pi)*s.exp(-L*L)/2)
ck('scalar overlap tends zero',s.limit(overlap,L,s.oo))
ck('radial moving example exact mass',s.integrate(r/lp,(r,lp,lp+1))-(1+1/(2*lp)))
ck('radial moving mass limit is one',s.limit(1+1/(2*lp),lp,s.oo)-1)

bad('pointwise convergence alone lacks domination',s.integrate(s.Integer(1),(z,L,L+1)))
bad('wrong background shift sign',s.exp(-(s.Rational(1,2)+1)**2)-s.exp(-(s.Rational(1,2)-1)**2))
bad('moving background together preserves overlap',s.sqrt(s.pi)/2)
bad('fixed R decay alone lacks uniform R decay',s.limit(1+1/(2*lp),lp,s.oo))
assert (s.S.One/s.S.Zero).is_finite is False
controls['positive denominator cannot be omitted']=True
cases['positive denominator cannot be omitted']='D=0: 1/D is not finite; the positive-denominator hypothesis is not paid by an all-gamma Valid result.'
bad('negative initial C requires absolute value',s.Abs(-2)/2-(-2)/2)
bad('reflection alone preserves absolute C',s.Abs(-3))
assert s.Lt(s.S.Zero,s.S.Zero/2) is s.false
controls['positive initial Q required for strict separation']=True
cases['positive initial Q required for strict separation']='Q0=QL=0: desired QL<Q0/2 is false, and the records may agree.'
bad('missing radial measure changes mass',s.integrate(r,(r,0,1))-s.integrate(1,(r,0,1)))
bad('one signed T direction cannot be discarded',(a*c*v).subs({a:2,c:3,v:5}))
base={r:s.Rational(1,8),d:s.Rational(1,8),ell:4096,gamma:1,sigma:1,z:0}
bad('J translation derivative requires positive chain sign',(-s.diff(FL,z)+J.subs(z,z-L)).subs({**base,L:0}))
coupled=s.exp(-1)/(r*r+lp**(-s.Rational(1,2)))
bad('delta varying with L invalidates fixed-signal argument',s.limit(coupled,lp,s.oo))
# The last case uses d=L^(-1/4), ell=L, sigma=0. It diagnoses a quantifier
# change, not a counterexample to any joint delta/L limit of the full NS pair.

mp.mp.dps=40
fd=s.lambdify((r,d,ell,gamma,sigma,z),F,'mpmath')
jrd=s.lambdify((r,d,ell,gamma,sigma,z),Jr,'mpmath')
jzd=s.lambdify((r,d,ell,gamma,sigma,z),Jz,'mpmath')
sv=s.symbols('s',real=True)
q=s.exp(sv*sv-z*z)*s.cos(2*sv*z)
qsz=s.lambdify((sv,z),s.diff(q,sv,z),'mpmath')
qzz=s.lambdify((sv,z),s.diff(q,z,2),'mpmath')
@lru_cache(None)
def background(rv,zv):
    P=-2/mp.pi*mp.quad(lambda th:mp.sin(th)**2*mp.cos(th)*qsz(rv*mp.cos(th),zv),[0,mp.pi])
    V=-2/mp.pi*mp.quad(lambda th:mp.sin(th)**2*qzz(rv*mp.cos(th),zv),[0,mp.pi])
    return P,V

def near(a0,b0):
    if abs(a0-b0)>mp.mpf('1e-28')*max(1,abs(a0),abs(b0)):raise AssertionError((a0,b0))

samples=0;largest_ratio=mp.mpf(0)
# Ktest is checked only for these inner-plateau samples. It is not a claim
# that the global cutoff-dependent E envelope constant equals one.
Ktest=6*2048*mp.exp(4)
for rv in [mp.mpf(1)/16,mp.mpf(1)/8]:
 for dv in [mp.mpf(1)/4,mp.mpf(1)/8]:
  ev=dv**-4;gv=mp.mpf(1)/7
  for sig in [-1,1]:
   for zv in [-mp.mpf(1)/2,mp.mpf(0),mp.mpf(1)/2]:
    for lv in [mp.mpf(0),mp.mpf(1),mp.mpf(3),mp.mpf(6)]:
     aa0=rv*fd(rv,dv,ev,gv,sig,zv)
     bb0=jzd(rv,dv,ev,gv,sig,zv);cc0=jrd(rv,dv,ev,gv,sig,zv)
     pp,vv=background(rv,zv+lv)
     dt=Ktest*(abs(aa0*bb0)+abs(aa0*cc0));dq=Ktest**2*aa0**2
     signed=aa0*(bb0*pp-cc0*vv);square=(aa0*vv)**2
     assert abs(signed)<=dt and square<=dq
     # Original physical translated densities evaluated at z+L.
     uu=rv*fd(rv,dv,ev,gv,sig,(zv+lv)-lv)
     jb=jzd(rv,dv,ev,gv,sig,(zv+lv)-lv);jc=jrd(rv,dv,ev,gv,sig,(zv+lv)-lv)
     near(uu*(jb*pp-jc*vv),signed);near((uu*vv)**2,square)
     largest_ratio=max(largest_ratio,abs(pp)/Ktest,abs(vv)/Ktest)
     samples+=1
result={'passed':True,'exact_identity_count':len(identities),'identities':identities,
 'negative_controls':controls,'negative_control_cases':cases,'local_actual_samples':samples,
 'largest_sample_background_ratio':str(largest_ratio),'sympy_version':s.__version__,
 'local_scope':'Original two-scale inner-plateau signal and original angular Gaussian background; 40-digit non-interval local diagnostics, not a universal or full-domain proof. Ktest does not fix the global cutoff constant.',
 'control_scope':'Moving-indicator/radial/scalar Gaussian examples diagnose invalid inference, not new full-record NS or PiQ counterexamples. Delta-coupling case only diagnoses the fixed-signal quantifier change.',
 'scope':'Standalone symbolic and finite checks. Not independent peer review, originality confirmation, X/image/minimax or NS certification.'}
print(json.dumps(result,ensure_ascii=False,indent=2))
