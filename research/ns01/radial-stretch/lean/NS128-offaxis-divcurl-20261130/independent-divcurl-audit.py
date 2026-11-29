"""Symbolic mathematical cross-check only. This script never invokes Lean."""
from pathlib import Path
import json
import sympy as s

r=s.symbols('r',positive=True)
z=s.symbols('z',real=True)
a,b=s.symbols('a b',real=True)
f=s.Function('f')
y=f(r,z)
ur=-r*s.diff(y,z)
uz=2*y+r*s.diff(y,r)
om=-(s.diff(y,r,2)+3*s.diff(y,r)/r+s.diff(y,z,2))
checks={}
def zero(name,expr):
    result=s.simplify(expr)
    assert result==0,(name,result)
    checks[name]=str(result)
zero('cylindrical_divergence',s.diff(ur,r)+ur/r+s.diff(uz,z))
zero('cylindrical_curl_theta_minus_r_Omega',s.diff(ur,z)-s.diff(uz,r)-r*om)
zero('normalized_U',ur/r+s.diff(y,z))
zero('normalized_U_z',s.diff(ur/r,z)+s.diff(y,z,2))

R=s.sqrt(a*a+b*b)
fy=y.subs(r,R)
B=s.diff(y,z).subs(r,R)
cart=s.Matrix([-a*B,-b*B,(2*y+r*s.diff(y,r)).subs(r,R)])
omega=om.subs(r,R)
zero('cartesian_divergence_off_axis',s.diff(cart[0],a)+s.diff(cart[1],b)+s.diff(cart[2],z))
curl=s.Matrix([s.diff(cart[2],b)-s.diff(cart[1],z),
               s.diff(cart[0],z)-s.diff(cart[2],a),
               s.diff(cart[1],a)-s.diff(cart[0],b)])
for i,expr in enumerate(curl-s.Matrix([-b*omega,a*omega,0])):
    zero('cartesian_curl_component_'+str(i+1),expr)
zero('azimuthal_projection',(-b/R)*(-b*omega)+(a/R)*(a*omega)-R*omega)
result={'kind':'independent-symbolic-cross-check-not-Lean',
        'sympy':s.__version__,'domain':'r>0; a^2+b^2>0',
        'checks':checks,'all_zero':True,
        'scope':'Generic smooth scalar calculus, independently differentiated in cylindrical and Cartesian coordinates; no original-object or axis-extension certificate is inferred from this script.'}
p=Path(__file__).resolve().parent/'independent-divcurl-audit.json'
p.write_text(json.dumps(result,ensure_ascii=False,indent=2)+'\n',encoding='utf-8')
print(json.dumps(result,ensure_ascii=False))
