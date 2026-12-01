"""Separate exact symbolic audit of actual input formulae. No Lean execution."""
from pathlib import Path
import sympy as s
import json,hashlib
p=Path(__file__).resolve().parent;checks=[]
def zero(name,value):
    ok=s.simplify(s.expand(value))==0
    checks.append({'name':name,'passed':bool(ok)});assert ok,name
r,z=s.symbols('r z',real=True);d,ell=s.symbols('d ell',positive=True);gamma,sigma=s.symbols('gamma sigma',real=True)
chi=s.Function('chi')(r);f=chi/(r*r+d*d);g=-chi*s.log(r*r+d*d)/2
A=s.exp(-z*z/ell**2);B=-2*z*s.exp(-z*z)
F=gamma*(f*A+sigma*g*B);J=-s.diff(F,z);jr=s.diff(J,r);jz=s.diff(J,z)
zero('original f derivative',s.diff(f,r)-(s.diff(chi,r)/(r*r+d*d)-2*r*chi/(r*r+d*d)**2))
zero('original g derivative',s.diff(g,r)-(-s.diff(chi,r)*s.log(r*r+d*d)/2-r*f))
zero('actual J product derivative',J+gamma*(f*s.diff(A,z)+sigma*g*s.diff(B,z)))
zero('actual Jr product derivative',jr+gamma*(s.diff(f,r)*s.diff(A,z)+sigma*s.diff(g,r)*s.diff(B,z)))
zero('actual Jz product derivative',jz+gamma*(f*s.diff(A,z,2)+sigma*g*s.diff(B,z,2)))
zero('swirl weighted product split',r*F-gamma*((r*f)*A+sigma*(r*g)*B))
zero('circulation weighted product split',r*r*F-gamma*((r*r*f)*A+sigma*(r*r*g)*B))
zero('original Al first derivative',s.diff(A,z)+2*z/ell**2*A)
zero('original Al second derivative',s.diff(A,z,2)-(4*z*z/ell**4-2/ell**2)*A)
zero('original B first derivative',s.diff(B,z)+(2-4*z*z)*s.exp(-z*z))
zero('original B second derivative',s.diff(B,z,2)-(12*z-8*z**3)*s.exp(-z*z))
C0,e=s.symbols('C0 eps',positive=True)
zero('positive sigma circulation constant',s.Abs(gamma)*C0*(1+s.Abs(s.Integer(1)))-2*s.Abs(gamma)*C0)
zero('negative sigma circulation constant',s.Abs(gamma)*C0*(1+s.Abs(s.Integer(-1)))-2*s.Abs(gamma)*C0)
zero('original c0 epsilon pointwise budget',2*(e/(2*C0))*C0-e)
pp,qq=s.symbols('p q',real=True)
zero('physical measure separable square density',r*(pp*qq)**2-(r*pp**2)*qq**2)
rho=s.Function('rho')(r);Y=s.Function('Y')(r,z)
y=rho*Y
br=-r*s.diff(y,z);bz=2*y+r*s.diff(y,r)
zero('actual background br derivative',br+(r*rho)*s.diff(Y,z))
zero('actual background bz all Leibniz terms',bz-((2*rho+r*s.diff(rho,r))*Y+(r*rho)*s.diff(Y,r)))
zero('background three coefficient energy algebra',br**2+bz**2-((r*rho)**2*s.diff(Y,z)**2+((2*rho+r*s.diff(rho,r))*Y+(r*rho)*s.diff(Y,r))**2))
ss=s.symbols('s',real=True);q=s.exp(ss*ss-z*z)*s.cos(2*ss*z)
S=s.exp(ss*ss-z*z)*(2*ss*s.cos(2*ss*z)-2*z*s.sin(2*ss*z))
Z=s.exp(ss*ss-z*z)*(-2*z*s.cos(2*ss*z)-2*ss*s.sin(2*ss*z))
zero('actual q radial derivative',s.diff(q,ss)-S)
zero('actual q axial derivative',s.diff(q,z)-Z)
zero('actual q harmonic sign',s.diff(q,ss,2)+s.diff(q,z,2))
G=(1+z*z)*s.exp(4-z*z)
zero('background Gaussian square factor',G**2-s.exp(8)*(1+2*z*z+z**4)*s.exp(-2*z*z))
w,t=s.symbols('w t',nonnegative=True)
zero('strip polynomial bound positive remainder',12*(1+w*w)-4*((2-t)+w)-(12*(w-s.Rational(1,6))**2+s.Rational(11,3)+4*t))
theta=s.symbols('theta',real=True)
zero('original angular mass',s.integrate(2/s.pi*s.sin(theta)**2,(theta,0,s.pi))-1)
out={'method':'Separate exact symbolic recomputation by the same AI session; not independent peer review or a Lean receipt.',
'exact_check_count':len(checks),'checks':checks,'fixed_delta_finiteness_is_not_uniform_energy':True,
'no_finite_window_norm_inference':True,'no_added_predictor_condition':True,
'script_sha256':hashlib.sha256(Path(__file__).read_bytes()).hexdigest()}
(p/'independent-input-audit.json').write_text(json.dumps(out,ensure_ascii=False,indent=2)+'\n',encoding='utf-8',newline='\n')
print(json.dumps({'exact_checks':len(checks),'all_passed':True}))

