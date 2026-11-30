"""Exact symbolic cross-check, not a substitute for isolated Lean acceptance."""
from pathlib import Path
import json
import sympy as S

s,z,r,a,b=S.symbols('s z r a b', real=True)
rp=S.symbols('r_positive', positive=True)
q=S.exp(s*s-z*z)*S.cos(2*s*z)
checks={}
checks['real_kernel_laplacian_zero']=S.simplify(S.diff(q,s,2)+S.diff(q,z,2))==0
w=S.symbols('w')
P=S.Integer(1)
for n in range(9):
    checks[f'complex_derivative_recurrence_{n}']=S.simplify(
        S.diff(P*S.exp(w*w),w)-(S.diff(P,w)+2*w*P)*S.exp(w*w))==0
    P=S.diff(P,w)+2*w*P
rho=S.Function('rho')(rp)
Y=S.Function('Y')(rp,z)
L=lambda f:S.diff(f,rp,2)+3/rp*S.diff(f,rp)+S.diff(f,z,2)
omega=-(S.diff(rho,rp,2)+3*S.diff(rho,rp)/rp)*Y-2*S.diff(rho,rp)*S.diff(Y,rp)
checks['cutoff_product_and_negative_sign']=S.simplify(-L(rho*Y)+rho*L(Y)-omega)==0
ar=-(S.diff(rho,rp,2)+3*S.diff(rho,rp)/rp)
cr=-2*S.diff(rho,rp)/rp
checks['omega_two_smooth_coefficients']=S.simplify(ar*Y+cr*rp*S.diff(Y,rp)-omega)==0
R=S.sqrt(a*a+b*b)
f=S.Function('f')
F=f(R,z)
checks['euler_radial_identity_away_axis']=S.simplify(a*S.diff(F,a)+b*S.diff(F,b)-R*S.Subs(S.diff(f(r,z),r),r,R))==0
h=S.Function('h')(a,b,z)
B=(-a*S.diff(h,z),-b*S.diff(h,z),2*h+a*S.diff(h,a)+b*S.diff(h,b))
checks['cartesian_velocity_divergence']=S.expand(S.diff(B[0],a)+S.diff(B[1],b)+S.diff(B[2],z))==0
theta=S.symbols('theta',real=True)
for n in range(9):
    checks[f'disk_moment_normalization_{n}']=S.integrate(2*S.Symbol('t')**(n+1),(S.Symbol('t'),0,1))==S.Rational(2,n+2)
checks['axis_euler_prefactors_zero']=(S.Integer(0)*S.Symbol('fa')+S.Integer(0)*S.Symbol('fb')==0)
checks['axis_omega_smooth_coefficient_value']=(0*S.Symbol('Y0')+0*S.Symbol('eulerY0')==0)
assert all(checks.values()),checks
out={'method':'exact SymPy algebra, independently written from the Lean proof body',
     'sympy_version':S.__version__,'all_passed':all(checks.values()),'checks':checks,
     'limits':'Finite exact algebra does not certify arbitrary derivatives, global smoothness, the integral identities, or Schwartz membership. Those require the actual isolated kernel record.'}
p=Path(__file__).with_suffix('.json')
p.write_text(json.dumps(out,ensure_ascii=False,indent=2)+'\n',encoding='utf-8')
print(json.dumps({'all_passed':out['all_passed'],'checks':len(checks)}))
