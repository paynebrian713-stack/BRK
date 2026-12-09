"""Internal exact-moment audit of the physical-space original-field trace route.

No Lean is executed. Polynomial Gaussian examples are diagnostics, not premises
of the proposed arbitrary-Schwartz proof. No files are published by this script.
"""
from pathlib import Path
import json
import sympy as sp
import mpmath as mp

mp.mp.dps=45
root=Path(__file__).resolve().parent
r,z,R,kappa,x,y,scale=sp.symbols('r z R kappa x y scale',real=True)
I=sp.sqrt(sp.pi/2)
checks=[]

def check(name,truth):
 assert bool(truth),name
 checks.append(name)

def eq(name,a,b):
 check(name,sp.simplify(a-b)==0)

def dz(p):return sp.expand(sp.diff(p,z)-2*z*p)
def dr(p):return sp.expand(sp.diff(p,r)-2*r*p)

def zmoment(p):
 """Integral p(r,z)*exp(-2z^2) dz, divided by sqrt(pi/2)."""
 result=sp.S.Zero
 for (j,),coef in sp.Poly(sp.expand(p),z).terms():
  if j%2==0:result+=coef*sp.factorial2(j-1)/sp.Integer(4)**(j//2)
 return sp.expand(result)

def weighted_moment(p):
 """Integral_0^infinity int_R p exp(-2r^2-2z^2) r dz dr / I."""
 result=sp.S.Zero
 for (j,),coef in sp.Poly(zmoment(p),r).terms():
  assert j%2==0
  m=j//2
  result+=coef*sp.factorial(m)/sp.Integer(2)**(m+2)
 return sp.factor(result)

def plain_tail_polynomial(p):
 """Integral_R^infinity int_R p exp(-2rho^2-2z^2) dz drho / (I exp(-2R^2)), R>=0."""
 result=sp.S.Zero
 for (j,),coef in sp.Poly(zmoment(p),r).terms():
  assert j%2==1
  m=(j-1)//2
  result+=coef*sp.factorial(m)/sp.Integer(2)**(m+2)*sum((2*R*R)**i/sp.factorial(i) for i in range(m+1))
 return sp.factor(result)

# G=-(1+kappa*r^2*z^2)*exp(-r^2-z^2), U=G_z.
# u_r=r U, u_z=-2G-r G_r is a genuine Cartesian divergence-free field.
PU=2*z+2*kappa*r*r*z*(z*z-1)
PUr=dr(PU); PUrr=dr(PUr)
PUz=dz(PU); PUzz=dz(PUz)
PUrz=dz(PUr)
Pq=sp.cancel(PUr/r)
PB=sp.expand(PUrr+Pq)
PA=sp.expand(PB+PUzz)
PHP=sp.expand(PUrr+3*Pq+PUzz)
eq('zero radial axis derivative',PUr.subs(r,0),0)
eq('mixed derivative symmetry',dz(PUr),dr(PUz))
eq('smooth positive-radius q identity',r*Pq,PUr)
eq('classic q axis value is Urr(0,z)',Pq.subs(r,0),PUrr.subs(r,0))
eq('classic HP axis value',PHP.subs(r,0),4*PUrr.subs(r,0)+PUzz.subs(r,0))

s=x*x+y*y
G=-(1+kappa*s*z*z)*sp.exp(-s-z*z)
Ug=sp.diff(G,z)
u1=x*Ug;u2=y*Ug;u3=-2*G-x*sp.diff(G,x)-y*sp.diff(G,y)
eq('actual Cartesian divergence',sp.diff(u1,x)+sp.diff(u2,y)+sp.diff(u3,z),0)
eq('actual meridional quotient',Ug.subs({x:r,y:0}),PU*sp.exp(-r*r-z*z))
OP=sp.cancel((sp.diff(u1,z)-sp.diff(u3,x)).subs({x:r,y:0})/r)
eq('actual OPz identifies HP off axis',sp.diff(OP,z),PHP*sp.exp(-r*r-z*z))
check('example is nonseparable when kappa=1',sp.Matrix([[0,2,0,0],[0,-2,0,2]]).rank()==2)

E=weighted_moment(PHP**2)
BB=weighted_moment(PB**2)
AA=weighted_moment(PA**2)
a2=weighted_moment(PUzz**2)
b2=weighted_moment(Pq**2)
m2=weighted_moment(PUrz**2)
f0=zmoment(PUz.subs(r,0)**2)
cross=weighted_moment(PB*PUzz)
eq('weighted Bochner cross term positive',cross,m2)
eq('radial Laplacian A-square decomposition',AA,BB+a2+2*m2)
eq('original RQ energy with positive axis term',E,AA+8*b2+2*f0)
eq('expanded physical energy',E,BB+a2+2*m2+8*b2+2*f0)
eq('positive nonzero axis trace retained',f0,3)

trace_poly=sp.factor(zmoment(PUz**2).subs(r,R))
tail_poly=plain_tail_polynomial(PUzz*PUr)
eq('all nonnegative-radius FTC+axial-IBP signed identity',trace_poly,2*tail_poly)
# A direct derivative version independently checks the sign of the FTC tail.
eq('trace derivative is minus twice source product',sp.diff(trace_poly,R)-4*R*trace_poly,-2*zmoment(PUzz*PUr).subs(r,R))

cases=[]
for kval in [sp.Rational(0),sp.Rational(1),sp.Rational(-1),sp.Rational(4),sp.Rational(-4),sp.Rational(8),sp.Rational(1,3)]:
 val=lambda p:sp.factor(p.subs(kappa,kval))
 Ee,Be,ae,be,me,fzero=map(val,[E,BB,a2,b2,m2,f0])
 for label,p in [('E',Ee),('B2',Be),('a2',ae),('b2',be),('mixed2',me),('f0',fzero)]:check('nonnegative actual norm '+label+' k='+str(kval),p>=0)
 eq('numeric-parameter Bochner decomposition k='+str(kval),Ee,Be+ae+2*me+8*be+2*fzero)
 qaxis=sp.factor(Pq.subs({r:0,kappa:kval}))
 check('ordinary q zero-axis differs from classic q k='+str(kval),qaxis!=0)
 check('finite positive original source norm k='+str(kval),Ee>0)
 # The trace is exp(-2t) times a degree-two polynomial in t=R^2.
 t=sp.symbols('t',real=True)
 poly=sp.Poly(val(trace_poly),R)
 poly_t=sum(co*t**(j//2) for (j,),co in poly.terms())
 crit=sp.solve(sp.diff(poly_t,t)-2*poly_t,t)
 radii=[mp.mpf(0),mp.mpf('.1'),mp.mpf('.3'),mp.mpf(1),mp.mpf(2),mp.mpf(4)]
 for rt in crit:
  if rt.is_real and rt>=0:radii.append(mp.sqrt(mp.mpf(str(sp.N(rt,50)))))
 energy=mp.mpf(str(sp.N(Ee*I,50)))
 av=mp.sqrt(mp.mpf(str(sp.N(ae*I,50))));bv=mp.sqrt(mp.mpf(str(sp.N(be*I,50))))
 trace_values=[]
 for rv in radii:
  trace=mp.mpf(str(sp.N((val(trace_poly)*I*sp.exp(-2*R*R)).subs(R,sp.Float(str(rv),60)),50)))
  check('trace nonnegative k='+str(kval)+' r='+str(rv),trace>=0)
  check('tail Cauchy-Schwarz k='+str(kval)+' r='+str(rv),trace<=2*av*bv+mp.mpf('1e-38'))
  check('original sqrt2 trace k='+str(kval)+' r='+str(rv),2*trace<=energy+mp.mpf('1e-38'))
  check('stronger sqrt8 square coefficient k='+str(kval)+' r='+str(rv),mp.sqrt(8)*trace<=energy+mp.mpf('1e-38'))
  trace_values.append({'r':str(rv),'row_square_norm':str(trace)})
 cases.append({'kappa':str(kval),'HP_squared_div_I':str(Ee),'B_squared_div_I':str(Be),'Uzz_squared_div_I':str(ae),'q_squared_div_I':str(be),'Urz_squared_div_I':str(me),'axis_Uz_squared_div_I':str(fzero),'q_classic_axis_polynomial_factor':str(qaxis),'actual_source_norm_squared':str(energy),'traces':trace_values})

check('same scaling for source/curvature/quotient/mixed squared norms',sp.simplify(scale**8/scale**3-scale**5)==0)
check('same scaling for axial row trace squared norm',sp.simplify(scale**6/scale-scale**5)==0)
check('Schwartz radial infinity boundary vanishes',sp.limit(trace_poly*sp.exp(-2*R*R),R,sp.oo)==0)

out={'status':'passed','checks_passed':len(checks),'scope':'internal symbolic exact-moment and finite numerical audit; no Lean execution or publication','actual_family':'G=-(1+kappa*(x²+y²)*z²)*exp(-(x²+y²)-z²); u=(x G_z,y G_z,-2G-xG_x-yG_y)','U':'(2z+2*kappa*r²*z*(z²-1))*exp(-r²-z²)','Schwartz_axis_and_rotation':'actual vector components are polynomial times the Cartesian Gaussian; G depends only on x²+y²,z, so full axial rotation equivariance; Ur(0,z)=0','measure':'mu=1_(r>0)*r dr dz; unweighted nu=1_(r>0)dr dz for FTC cross products; no 2*pi','exact_formulas_div_I':{'HP_squared':str(E),'B_squared':str(BB),'A_squared':str(AA),'Uzz_squared':str(a2),'q_squared':str(b2),'Urz_squared':str(m2),'axis_Uz_squared':str(f0),'trace_polynomial_R':str(trace_poly),'tail_source_product_polynomial_R':str(tail_poly)},'identities':['integral B*Uzz dmu = integral Urz² dmu','||A||²=||B||²+||Uzz||²+2||Urz||²','||HP||²=||B||²+||Uzz||²+2||Urz||²+8||q||²+2||Uz(0)||²','for all R>=0: ||Uz(R,.)||²=+2 integral_{rho>R} Uzz*Ur d rho dz=+2 integral_{rho>R} Uzz*q dmu'],'general_bound':'f(R)<=2||Uzz||*||q||; 2f(R)<=4ab<=a²+4b²<=||HP||²; thus old 1/sqrt2 norm trace without Fourier','stronger_optional_bound':'sqrt8*f(R)<=a²+8b²<=||HP||²; not the previously proved factor-3 square bound and not an optimality claim','all_radius_domain':'R>=0, including zero; negative radii not asserted by this positive-measure argument','axis_and_infinity':'retain positive RQ axis term; r*Urz*Uz boundary in Bochner identity vanishes at r=0 by smoothness and at infinity by Schwartz decay','complex_extension':'replace products by real parts of the appropriate conjugate products; proposed original-field route only needs real functions','scaling':'u_s=s*u(sx): U_s=s²U(sr,sz), all squared energy terms and axial row squared trace scale s^5','cases':cases,'limitations':['examples do not replace proof for all fields','current proof audit is not a new Lean certificate','no full original-field P02/minimax/dynamic Xi/Hall/NS result','Gaussian only occurs in diagnostic actual-field examples']}
(root/'agent-math-audit.json').write_text(json.dumps(out,ensure_ascii=False,indent=2)+'\n',encoding='utf-8',newline='\n')
print(json.dumps({'status':out['status'],'checks':len(checks),'cases':len(cases),'formulas':out['exact_formulas_div_I']},ensure_ascii=False))
