"""Exact finite algebra and integral diagnostics, not a full PDE certificate."""
import argparse
import json
from pathlib import Path
import sympy as s

r,z=s.symbols('r z',real=True)
rr=s.symbols('rr',positive=True)
p,q,pr,pz,qr,qz=s.symbols('p q pr pz qr qz',real=True)
I=s.sqrt(s.pi/2)
checks=[]
def eq(n,lhs,rhs):
    v=s.simplify(s.expand(lhs-rhs))
    if v!=0:raise AssertionError((n,str(v)))
    checks.append(n)

AA=pr+p/rr+qz;LL=pr+3*p/rr+qz
eq('local identity including curl defect',rr*LL**2-rr*AA**2-8*p**2/rr-2*(2*p*pr-2*q*qr)-4*(pz*q+p*qz),4*q*(qr-pz))
eq('local identity for compatible jets',(rr*LL**2-rr*AA**2-8*p**2/rr).subs(pz,qr),(2*(2*p*pr-2*q*qr)+4*(pz*q+p*qz)).subs(pz,qr))

finite=[]
for i,U in enumerate([r**2*z+z**3,r**4*z**2+r**2*z**3,z+r**2*z**2+z**4,r**2+z**2],1):
    P=s.diff(U,r);Q=s.diff(U,z)
    A=s.diff(P,r)+P/r+s.diff(Q,z);L=s.diff(P,r)+3*P/r+s.diff(Q,z)
    E=s.expand(r*L**2-r*A**2-8*P**2/r)
    ar=s.Rational(1,4);R=s.Rational(3,2);ell=s.Rational(2,3)
    lhs=s.integrate(E,(r,ar,R),(z,-ell,ell))
    RF=P**2-Q**2;ZF=P*Q
    radial=2*s.integrate(RF.subs(r,R)-RF.subs(r,ar),(z,-ell,ell))
    axial=4*s.integrate(ZF.subs(z,ell)-ZF.subs(z,-ell),(r,ar,R))
    eq('actual finite rectangle '+str(i),lhs,radial+axial)
    finite.append({'case':i,'lhs':str(lhs),'radial_flux':str(radial),'axial_flux':str(axial)})

e=s.exp(-r**2-z**2)
def moment_r(n):return s.gamma(s.Rational(n+1,2))/(2*2**s.Rational(n+1,2))
def moment_z(n):
    return 0 if n%2 else s.gamma(s.Rational(n+1,2))/2**s.Rational(n+1,2)
def norm2(expr):
    poly=s.Poly(s.expand(s.simplify(expr/e)**2),r,z)
    return s.simplify(sum(c*moment_r(a+1)*moment_z(b) for (a,b),c in poly.terms()))

whole=[]
for i,pol in enumerate([s.Integer(1),z,1+r**2+z,2-r**2+3*z],1):
    U=pol*e;P=s.diff(U,r);Q=s.diff(U,z)
    A=s.diff(P,r)+P/r+s.diff(Q,z);L=s.diff(P,r)+3*P/r+s.diff(Q,z)
    ln=norm2(L);an=norm2(A);bn=norm2(P/r)
    trace=s.integrate(s.expand(Q.subs(r,0)**2),(z,-s.oo,s.oo))
    eq('actual Schwartz Gaussian energy '+str(i),ln,an+8*bn+2*trace)
    eq('actual Gaussian axis gap '+str(i),ln-an-8*bn,2*trace)
    assert s.simplify((ln-8*bn)/I)>=0
    whole.append({'case':i,'L_squared_over_I':str(s.simplify(ln/I)),
                  'A_squared_over_I':str(s.simplify(an/I)),
                  'Ur_over_r_squared_over_I':str(s.simplify(bn/I)),
                  'axis_contribution_over_I':str(s.simplify(2*trace/I))})
H=(2-4*z*z)*s.exp(-z*z)
eq('original witness axis contribution',2*s.integrate(s.expand(H**2),(z,-s.oo,s.oo)),6*I)
C0,CZ,O,gamma=s.symbols('C0 CZ O gamma',positive=True)
eq('original C_T scalar coefficient',(2*C0*gamma)*(gamma*CZ)*(O/s.sqrt(8)),gamma**2*(2*C0*CZ*O/s.sqrt(8)))
G,JZ,UR,F=s.symbols('G JZ UR F',real=True)
eq('actual physical integrand factorization',(r*F)*JZ*UR,(r**2*F)*JZ*(UR/r))
negative={
 'dropping axis term breaks Schwartz identity':whole[0]['axis_contribution_over_I']!='0',
 'dropping axial edges breaks finite rectangle':finite[0]['axial_flux']!='0',
 'dropping radial edges breaks finite rectangle':finite[0]['radial_flux']!='0',
 'omitting mixed derivative compatibility is detected':s.simplify((4*q*(qr-pz)).subs({q:1,qr:0,pz:1}))!=0,
 'replacing eight by four fails':s.simplify((norm2(s.diff(e,r)/r))*4)!=0,
}
assert all(negative.values())
out={'passed':True,'identity_count':len(checks),'identities':checks,'finite_rectangles':finite,
     'schwartz_gaussian_diagnostics':whole,'negative_controls':negative,'sympy_version':s.__version__,
     'scope':'Finite algebra/integral and explicit Gaussian diagnostics only; no universal Schwartz limit, independent peer review, originality or full-paper certification.'}
ap=argparse.ArgumentParser();ap.add_argument('--output');args=ap.parse_args()
if args.output:Path(args.output).write_bytes((json.dumps(out,ensure_ascii=False,indent=2)+'\n').encode())
print(json.dumps(out,ensure_ascii=False))
