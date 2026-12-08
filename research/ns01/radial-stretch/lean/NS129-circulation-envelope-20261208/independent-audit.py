"""Retrospective symbolic/numeric cross-check; not a Lean replay or peer review.

The proof target is arbitrary actual axisymmetric Cartesian Schwartz fields.
Gaussian and sheared Gaussian fields here are checks, never proof hypotheses.
"""
import json
from pathlib import Path
import sympy as sp
import mpmath as mp

mp.mp.dps = 45
r, z, x, y, A, c, z0 = sp.symbols('r z x y A c z0', real=True)
a, b, s = sp.symbols('a b s', positive=True)
H = A*sp.exp(-a*(x*x+y*y)-b*(z-z0-c*(x*x+y*y))**2)
u1, u2 = -y*H, x*H
assert sp.simplify(sp.diff(u1,x)+sp.diff(u2,y)) == 0
curlz0 = (sp.diff(u2,x)-sp.diff(u1,y)).subs({x:0,y:0})
assert sp.simplify(curlz0/2-H.subs({x:0,y:0})) == 0
assert sp.simplify((-sp.diff(u1,y)).subs({x:r,y:0})-H.subs({x:r,y:0})) == 0
F = A*sp.exp(-a*r*r-b*(z-z0-c*r*r)**2)
J = -sp.diff(F,z)
assert sp.simplify(J-2*b*(z-z0-c*r*r)*F) == 0
assert sp.simplify(sp.diff(F**2/2,z)+F*J) == 0

# Translation of z by z0+c*r^2 leaves each row norm and supremum unchanged.
q = sp.symbols('q', real=True)
rowF2 = sp.integrate(A*A*sp.exp(-2*a*r*r-2*b*q*q),(q,-sp.oo,sp.oo))
rowJ2 = sp.integrate(4*b*b*q*q*A*A*sp.exp(-2*a*r*r-2*b*q*q),(q,-sp.oo,sp.oo))
nF2 = sp.integrate(r*rowF2,(r,0,sp.oo))
nJ2 = sp.integrate(r*rowJ2,(r,0,sp.oo))
assert sp.simplify(nF2-A*A/(4*a)*sp.sqrt(sp.pi/(2*b))) == 0
assert sp.simplify(nJ2-b*nF2) == 0
lam2 = A*A/(4*a)*sp.sqrt(sp.pi/2)
assert sp.simplify(nF2*nJ2-lam2**2) == 0

# W^2 = A^2*r^4*exp(-2*a*r^2); |A| is essential in W and M.
W2 = A*A*r**4*sp.exp(-2*a*r*r)
globalI = sp.integrate(W2/r**3,(r,0,sp.oo))
logI = sp.integrate(W2/r,(r,0,1))
assert sp.simplify(globalI-A*A/(4*a)) == 0
assert sp.simplify(logI-A*A/(8*a*a)*(1-(1+2*a)*sp.exp(-2*a))) == 0
assert sp.simplify(sp.diff(r*r*sp.exp(-a*r*r),r).subs(r,1/sp.sqrt(a))) == 0

# NS scaling u_s(x)=s*u(s*x): F_s=s^2 F(sr,sz), J_s=s^3 J(sr,sz).
# For this family: A_s=s^2*A, a_s=s^2*a, b_s=s^2*b, c_s=s*c, z0_s=z0/s.
sc = {A:s*s*A,a:s*s*a,b:s*s*b}
assert sp.simplify(nF2.subs(sc,simultaneous=True)-s*nF2) == 0
assert sp.simplify(nJ2.subs(sc,simultaneous=True)-s**3*nJ2) == 0
assert sp.simplify(lam2.subs(sc,simultaneous=True)-s*s*lam2) == 0
assert sp.simplify(globalI.subs(sc,simultaneous=True)-s*s*globalI) == 0

cases = []
for AA,aa,bb,cc,zz in [(1,1,1,0,0),(-2,0.7,3,0.4,-1),(0,2,0.3,-0.2,2)]:
 aa,bb,cc,zz = map(mp.mpf,(aa,bb,cc,zz)); AA=mp.mpf(AA)
 ff=lambda rr,tt: AA*mp.exp(-aa*rr*rr-bb*(tt-zz-cc*rr*rr)**2)
 jj=lambda rr,tt: 2*bb*(tt-zz-cc*rr*rr)*ff(rr,tt)
 for rr in (mp.mpf('0'),mp.mpf('0.5'),mp.mpf('2')):
  center=zz+cc*rr*rr
  for tt in (center-1,center,center+1):
   cuts=sorted({tt,center})+[mp.inf] if tt<center else [tt,mp.inf]
   tail=mp.quad(lambda v:ff(rr,v)*jj(rr,v),cuts)
   expected=ff(rr,tt)**2/2
   assert abs(tail-expected)<mp.mpf('1e-38')*(1+abs(expected))
 ww=lambda rr:abs(AA)*rr*rr*mp.exp(-aa*rr*rr)
 g=mp.quad(lambda rr:AA*AA*rr*mp.exp(-2*aa*rr*rr),[0,1,mp.inf])
 ell=mp.quad(lambda rr:AA*AA*rr**3*mp.exp(-2*aa*rr*rr),[0,1])
 gg=AA*AA/(4*aa)
 ee=AA*AA/(8*aa*aa)*(1-(1+2*aa)*mp.exp(-2*aa))
 assert abs(g-gg)<mp.mpf('1e-38')*(1+abs(gg))
 assert abs(ell-ee)<mp.mpf('1e-38')*(1+abs(ee))
 cases.append({'A':str(AA),'a':str(aa),'b':str(bb),'shear_c':str(cc),'z0':str(zz),'global_W_integral':str(g),'truncated_W_integral':str(ell),'M':str(abs(AA)/(aa*mp.e)),'FTC_signed_tail_checks':9})

eps=1/mp.e; K=mp.mpf(2); lam=mp.sqrt(mp.sqrt(mp.pi/2)/4)
assert 0<eps<=1 and 1<K and lam<=eps*K
low=mp.quad(lambda rr:rr**3*mp.exp(-2*rr*rr),[0,1/K])
high=mp.quad(lambda rr:rr**3*mp.exp(-2*rr*rr),[1/K,1])
assert low<=2*eps**2 and high<=eps**2*mp.log(K)
assert low+high<=eps**2*(2+mp.log(K))
out={'status':'passed','method':'retrospective SymPy exact identities and mpmath quadrature; not external independent review','physical_family':'u=(-y H,x H,0), H=A exp(-a(x^2+y^2)-b(z-z0-c(x^2+y^2))^2), a,b>0','joint_Schwartz_reason':'the Cartesian derivatives are polynomials times H; ar^2+b(z-z0-cr^2)^2 controls every polynomial along every escaping sequence','axis_and_divergence':'symbolically checked','FTC':'J=-F_z; integral_z^infinity FJ=F(r,z)^2/2, including negative A and tails crossing the axial maximum','exact_norms':{'nF_squared':str(nF2),'nJ_squared':str(nJ2),'lambda_squared':str(lam2),'global_W_integral':str(globalI),'truncated_W_integral':str(sp.simplify(logI))},'scaling':{'F':'s^2 F(sr,sz)','J':'s^3 J(sr,sz)','nF_squared':'s','nJ_squared':'s^3','lambda_squared':'s^2','M':'invariant','global_W_integral':'s^2','truncated_W_integral':'upper radius becomes s, so it is not invariant'},'cases':cases,'eps_K_example':{'epsilon':str(eps),'K':str(K),'lambda':str(lam),'low_integral':str(low),'high_integral':str(high),'claimed_log_budget':str(eps**2*(2+mp.log(K)))},'limitations':['examples do not certify arbitrary fields','pure swirl may fail unused positive-D assumptions of original X; only the new sublemma is tested','no minimax, Fourier phase, dynamic Xi, Hall or NS regularity result is inferred']}
Path(__file__).with_name('independent-audit.json').write_text(json.dumps(out,ensure_ascii=False,indent=2)+'\n',encoding='utf-8',newline='\n')
print(json.dumps({'status':out['status'],'families':len(cases),'signed_tail_checks':sum(t['FTC_signed_tail_checks'] for t in cases),'epsilon_K_example':out['eps_K_example']},ensure_ascii=False))
