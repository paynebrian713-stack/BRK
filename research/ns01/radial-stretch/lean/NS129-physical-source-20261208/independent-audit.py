"""Exact Cartesian identities and radial Gaussian moments; not full-class or Lean proof."""
import json
from pathlib import Path
import sympy as s

r,z,q,eta,scale,amp=s.symbols('r z q eta scale amp',real=True)
x,y=s.symbols('x y',real=True)
checks=[]
def check(name,expr):
    value=s.simplify(expr)
    assert value==0,(name,value)
    checks.append(name)

phi=s.exp(-q-z*z)*(1+eta*q*z)
A=-s.diff(phi,z)
C=2*phi+2*q*s.diff(phi,q)
B=s.exp(-2*q-3*z*z)*(1+q*z)
u1=x*A.subs(q,x*x+y*y)-y*B.subs(q,x*x+y*y)
u2=y*A.subs(q,x*x+y*y)+x*B.subs(q,x*x+y*y)
u3=C.subs(q,x*x+y*y)
U=A.subs(q,r*r)
bz=C.subs(q,r*r)
omega=s.simplify((s.diff(u1,z)-s.diff(u3,x)).subs({x:r,y:0})/r)
hp=s.simplify(s.diff(U,r,2)+3*s.cancel(s.diff(U,r)/r)+s.diff(U,z,2))
oz=s.diff(omega,z)
check('actual_cartesian_divergence',s.diff(u1,x)+s.diff(u2,y)+s.diff(u3,z))
check('same_U_transverse_readout',s.diff(u2,y).subs({x:r,y:0})-U)
check('actual_cylindrical_divergence',s.diff(bz,z)+2*U+r*s.diff(U,r))
check('mixed_derivatives',s.diff(bz,r,z)-s.diff(bz,z,r))
check('actual_curl_source',omega-s.diff(U,z)+s.diff(bz,r)/r)
check('actual_HP_equals_OPz_off_axis',hp-oz)
check('classic_axis_value',hp.subs(r,0)-4*s.diff(U,r,2).subs(r,0)-s.diff(U,z,2).subs(r,0))
axis_gap=s.simplify(hp.subs({r:0,z:1,eta:0}))
assert axis_gap!=0

def exact_norm_sq(expr):
    poly=s.Poly(s.expand(s.simplify(expr*s.exp(r*r+z*z))**2),r,z)
    value=0
    for (a,b),coef in poly.terms():
        assert a%2==0
        if b%2:continue
        m,n=a//2,b//2
        radial=s.factorial(m)/s.Integer(2)**(m+2)
        axial=s.sqrt(s.pi/2)*s.factorial2(2*n-1)/s.Integer(4)**n
        value+=coef*radial*axial
    return s.simplify(value)

nHP=exact_norm_sq(hp)
nOz=exact_norm_sq(oz)
check('exact_radial_norm_transport',nHP-nOz)
assert s.Poly(s.simplify(nHP/s.sqrt(s.pi/2)),eta).degree()==2
assert s.simplify(nHP.subs(eta,0))>0
L=s.symbols('L',positive=True)
Ud=amp*U.subs({r:r/L,z:z/L},simultaneous=True)
hd=s.diff(Ud,r,2)+3*s.cancel(s.diff(Ud,r)/r)+s.diff(Ud,z,2)
check('same_source_dilation',hd-amp/L**2*hp.subs({r:r/L,z:z/L},simultaneous=True))
result={'kind':'independent exact analytic diagnostics; not full-class proof',
        'identities':checks,'count':len(checks),
        'squared_norm_HP_under_r_dr_dz':str(nHP),
        'squared_norm_OPz_under_r_dr_dz':str(nOz),
        'axis_gap_at_eta0_z1':str(axis_gap),
        'axis_point_has_zero_measure':'restrict to r>0 then density r; no axis atom',
        'dilation_squared_norm_factor':'amp^2/L for scalar U(r/L,z/L)',
        'reads_candidate_or_receipt':False,'lean_acceptance':False,
        'scope':'actual divergence-free Schwartz Cartesian family with arbitrary eta; no annular vorticity support, NS parent history or budget claim'}
Path(__file__).with_name('independent-audit.json').write_text(json.dumps(result,ensure_ascii=False,indent=2)+'\n',encoding='utf-8',newline='\n')
print(json.dumps(result,ensure_ascii=False))
