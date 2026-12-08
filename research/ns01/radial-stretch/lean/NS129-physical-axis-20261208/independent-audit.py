"""Independent symbolic checks of actual Cartesian fields; not Lean or full-class proof."""
import json
from pathlib import Path
import sympy as s

x,y,r,z,eta=s.symbols('x y r z eta',real=True)
q=s.symbols('q',real=True)
A=s.Function('A')
B=s.Function('B')
C=s.Function('C')
checks=[]
def check(name,expr):
    value=s.simplify(expr)
    assert value==0,(name,value)
    checks.append(name)

u1=x*A(x*x+y*y,z)-y*B(x*x+y*y,z)
u2=y*A(x*x+y*y,z)+x*B(x*x+y*y,z)
check('transverse_derivative_with_arbitrary_swirl',s.diff(u2,y).subs({x:r,y:0})-A(r*r,z))
check('radial_meridian_odd',u1.subs({x:-r,y:0})+u1.subs({x:r,y:0}))
check('axis_extension_derivative',s.diff(u1,x).subs({x:0,y:0})-A(0,z))
check('axis_radial_derivative_zero',s.diff(A(r*r,z),r).subs(r,0))

# A genuine smooth, rapidly decreasing, divergence-free Cartesian field.
phi=s.exp(-q-z*z)*(1+eta*q*z)
aa=-s.diff(phi,z)
cc=2*phi+2*q*s.diff(phi,q)
bb=s.exp(-2*q-3*z*z)*(1+q*z)
actual=[x*aa.subs(q,x*x+y*y)-y*bb.subs(q,x*x+y*y),
        y*aa.subs(q,x*x+y*y)+x*bb.subs(q,x*x+y*y),
        cc.subs(q,x*x+y*y)]
check('actual_divergence_zero',s.diff(actual[0],x)+s.diff(actual[1],y)+s.diff(actual[2],z))
U=aa.subs(q,r*r)
check('actual_transverse_readout',s.diff(actual[1],y).subs({x:r,y:0})-U)
check('actual_radial_even',U.subs(r,-r)-U)
check('actual_zero_axis_derivative',s.diff(U,r).subs(r,0))
omega=aa.diff(z)-2*cc.diff(q)
hp=(s.diff(U,r,2)+3*s.cancel(s.diff(U,r)/r)+s.diff(U,z,2))
check('actual_H_equals_Omega_z_positive_radius',hp-s.diff(omega,z).subs(q,r*r))
axis_hp=s.simplify(hp.subs(r,0))
assert s.simplify(axis_hp.subs({eta:0,z:1}))!=0

result={'kind':'symbolic analytic diagnostics; not full-class proof',
        'exact_identities':checks,
        'count':len(checks),
        'nonseparable_profile_parameter':'eta',
        'axis_HP_can_be_nonzero_without_annular_Omega_support':str(axis_hp),
        'future_boundary':'Original OP assigns zero on axis. For general Phys only identify off-axis/a.e.; all-axis OPz equality additionally needs the original annular support or a classical extension.',
        'reads_candidate_or_receipt':False,'lean_acceptance':False,'NS_history_or_counterexample':False}
path=Path(__file__).with_name('independent-audit.json')
path.write_text(json.dumps(result,ensure_ascii=False,indent=2)+'\n',encoding='utf-8',newline='\n')
print(json.dumps(result,ensure_ascii=False))
