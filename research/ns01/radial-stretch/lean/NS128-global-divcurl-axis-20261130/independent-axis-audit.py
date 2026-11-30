"""Independent symbolic cross-check; never invokes Lean or proves the frozen target."""
from pathlib import Path
import json
import sympy as s
r=s.symbols('r',positive=True)
a,b,z=s.symbols('a b z',real=True)
rho=s.Function('rho')(r)
Y=s.Function('Y')(r,z)
L=lambda f:s.diff(f,r,2)+3*s.diff(f,r)/r+s.diff(f,z,2)
checks={}
def zero(name,expression):
 answer=s.simplify(expression)
 assert answer==0,(name,answer)
 checks[name]=str(answer)
zero('cutoff_product_before_harmonic_cancellation',L(rho*Y)-rho*L(Y)-
 (s.diff(rho,r,2)+3*s.diff(rho,r)/r)*Y-2*s.diff(rho,r)*s.diff(Y,r))
for k,y in enumerate([s.Integer(1),z,z*z-r*r/4]):
 zero('harmonic_polynomial_'+str(k),L(y))
 yp=y.subs(r*r,a*a+b*b)
 B=s.Matrix([-a*s.diff(yp,z),-b*s.diff(yp,z),2*yp+a*s.diff(yp,a)+b*s.diff(yp,b)])
 zero('global_polynomial_div_'+str(k),s.diff(B[0],a)+s.diff(B[1],b)+s.diff(B[2],z))
 curl=[s.diff(B[2],b)-s.diff(B[1],z),s.diff(B[0],z)-s.diff(B[2],a),s.diff(B[1],a)-s.diff(B[0],b)]
 for j,v in enumerate(curl):zero('global_polynomial_curl_'+str(k)+'_'+str(j),v)
A=s.exp(-z*z)
jet=A-r*r*s.diff(A,z,2)/8
raw_axis=s.simplify(-(s.diff(jet,r,2)+s.diff(jet,z,2)).subs(r,0))
zero('raw_totalized_L5_axis_value_from_second_jet',raw_axis+s.Rational(3,4)*s.diff(A,z,2))
result={'kind':'independent-symbolic-cross-check-not-Lean','sympy':s.__version__,
 'checks':checks,'all_zero':True,'raw_Omega_axis_second_jet':str(raw_axis),
 'raw_Omega_at_axis_z0_second_jet':str(raw_axis.subs(z,0)),
 'physical_Omega_axis_value':0,
 'scope':'General cutoff product calculus and finite harmonic polynomial examples, including axis. The Gaussian second-jet check illustrates why totalized 3/r at zero is not the physical extension; it does not itself prove the actual Gaussian jet, smooth extension or original frozen goal.'}
p=Path(__file__).resolve().parent
(p/'independent-axis-audit.json').write_text(json.dumps(result,ensure_ascii=False,indent=2)+'\n',encoding='utf-8')
print(json.dumps(result,ensure_ascii=False))
