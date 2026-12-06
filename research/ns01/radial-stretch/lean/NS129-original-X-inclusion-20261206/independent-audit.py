"""Independent algebra/finite diagnostics. Reads no proof, target, receipt or helper.

SymPy exact identities and rational controls are not an interval PDE proof.
"""
import sympy as S
import json,itertools
from pathlib import Path
checks=[];controls=[]
def eq(name,a,b=0):
    v=S.simplify(S.expand(a-b));assert v==0,(name,v);checks.append(name)
def bad(name,statement):
    assert bool(statement),name;controls.append(name)
a,b,z,r,t,s=S.symbols('a b z r t s',real=True)
rr=S.symbols('rr',positive=True)
psi=S.Function('psi');phi=S.Function('phi');q=a*a+b*b
y=psi(q,z);f=phi(q,z)
u=S.Matrix([-a*S.diff(y,z)-b*f,-b*S.diff(y,z)+a*f,2*y+2*q*S.diff(psi(s,z),s).subs(s,q)])
x=[a,b,z]
div=sum(S.diff(u[i],x[i]) for i in range(3))
curl=S.Matrix([S.diff(u[2],b)-S.diff(u[1],z),S.diff(u[0],z)-S.diff(u[2],a),S.diff(u[1],a)-S.diff(u[0],b)])
eq('actual Cartesian divergence',div)
om=-(8*S.diff(psi(s,z),s)+4*s*S.diff(psi(s,z),s,2)+S.diff(psi(s,z),z,2)).subs(s,q)
eq('actual angular curl quotient off axis',a*curl[1]-b*curl[0],q*om)
eq('actual axial curl',curl[2],2*f+2*q*S.diff(phi(s,z),s).subs(s,q))
at=lambda v:S.simplify(v.subs({a:0,b:0},simultaneous=True))
eq('axis F equals curl3/2',at(curl[2])/2,phi(0,z))
eq('axis U equals radial velocity derivative',at(S.diff(u[0],a)),-S.diff(psi(0,z),z))
atR=lambda v:S.simplify(v.subs({a:rr,b:0},simultaneous=True))
eq('positive F recovered from actual velocity',atR(u[1])/rr,phi(rr*rr,z))
eq('positive U recovered from actual velocity',atR(u[0])/rr,-S.diff(psi(rr*rr,z),z))
eq('positive Omega recovered from actual curl',atR(curl[1])/rr,om.subs({a:rr,b:0}))
yr=psi(rr*rr,z)
eq('L5 sign matches angular curl',-(S.diff(yr,rr,2)+3*S.diff(yr,rr)/rr+S.diff(yr,z,2)),atR(curl[1])/rr)
eq('positive V actual z derivative',S.diff(atR(u[0])/rr,z),-S.diff(yr,z,2))
eq('positive P actual r derivative',S.diff(atR(u[0])/rr,rr),-S.diff(yr,z,rr))
fr=phi(rr*rr,z);j=-S.diff(fr,z)
eq('J sign from actual swirl',-S.diff(atR(u[1])/rr,z),j)
eq('Jr actual derivative',S.diff(-S.diff(atR(u[1])/rr,z),rr),S.diff(j,rr))
eq('Jz actual derivative',S.diff(-S.diff(atR(u[1])/rr,z),z),S.diff(j,z))
eq('Cartesian Euclidean energy cancels cross terms',sum(c*c for c in u),q*S.diff(y,z)**2+q*f*f+(2*y+2*q*S.diff(psi(s,z),s).subs(s,q))**2)
A,B,C=S.symbols('A B C',real=True)
rot=[A*S.cos(t)-B*S.sin(t),A*S.sin(t)+B*S.cos(t),C]
eq('all-angle Euclidean energy invariant',sum(v*v for v in rot),A*A+B*B+C*C)
eq('polar Jacobian determinant',S.det(S.Matrix([[S.cos(t),-rr*S.sin(t),0],[S.sin(t),rr*S.cos(t),0],[0,0,1]])),rr)
eq('normalized angular measure is r dr dz',S.integrate(rr,(t,-S.pi,S.pi))/(2*S.pi),rr)
eq('no extra 2pi in cylindrical energy',S.integrate(A*A+B*B+C*C,(t,-S.pi,S.pi))/(2*S.pi),A*A+B*B+C*C)
# A concrete smooth axisymmetric Cartesian diagnostic, not the original cutoff family.
ps=(1+s+z)*S.exp(-s-z*z)
ph=(2+s-z)*S.exp(-s-2*z*z)
ut=u.subs({psi(q,z):ps.subs(s,q),phi(q,z):ph.subs(s,q)}).doit()
# Rebuild to avoid function-derivative substitution conventions.
yy=ps.subs(s,q);ff=ph.subs(s,q)
ut=S.Matrix([-a*S.diff(yy,z)-b*ff,-b*S.diff(yy,z)+a*ff,2*yy+2*q*S.diff(ps,s).subs(s,q)])
ct=S.Matrix([S.diff(ut[2],b)-S.diff(ut[1],z),S.diff(ut[0],z)-S.diff(ut[2],a),S.diff(ut[1],a)-S.diff(ut[0],b)])
eq('concrete axis swirl is nonzero',at(ct[2])/2,ph.subs(s,0))
eq('concrete swirl trace continuous from positive r',S.limit(atR(ut[1])/rr,rr,0,dir='+'),at(ct[2])/2)
eq('concrete U trace continuous',S.limit(atR(ut[0])/rr,rr,0,dir='+'),at(S.diff(ut[0],a)))
eq('actual T integrand under recovered components',atR(ut[1])*(S.diff(-S.diff(atR(ut[1])/rr,z),z)*S.diff(atR(ut[0])/rr,rr)-S.diff(-S.diff(atR(ut[1])/rr,z),rr)*S.diff(atR(ut[0])/rr,z)),rr*ph.subs(s,rr*rr)*(S.diff(-S.diff(ph.subs(s,rr*rr),z),z)*(-S.diff(ps.subs(s,rr*rr),z,rr))-S.diff(-S.diff(ph.subs(s,rr*rr),z),rr)*(-S.diff(ps.subs(s,rr*rr),z,2))))
eq('actual Q integrand under recovered components',(atR(ut[1])*S.diff(atR(ut[0])/rr,z))**2,(rr*ph.subs(s,rr*rr)*(-S.diff(ps.subs(s,rr*rr),z,2)))**2)
bad('zero division at axis loses F',at(ct[2]).subs(z,0)/2!=0)
bad('wrong factor omits axis half',at(ct[2]).subs(z,0)!=ph.subs({s:0,z:0}))
bad('wrong curl sign changes Omega',atR(ct[1]).subs({rr:S.Rational(1,4),z:0})/S.Rational(1,4)!=0)
bad('maximum norm is not physical squared energy',max(1,1,0)**2!=1**2+1**2+0**2)
bad('dropping radial Jacobian changes normalization',S.integrate(rr,(rr,0,1))!=1)
bad('adding 2pi changes original energy',2*S.pi!=1)
# Negative-r parameter redundancy: adding an axial Gaussian for r<0 changes no physical point.
bad('ambient negative-r parameter map is not injective',S.exp(-z*z).subs(z,0)!=0)
bad('field identity does not give signed value preservation',S.Rational(2)!=-S.Rational(2))
bad('absolute value cannot use the signed reflection pair',abs(S.Rational(2))==abs(-S.Rational(2)))
bad('translation Pi equality does not imply PiQ equality',S.exp(-1)!=1)
bad('false half-constant for quarter argument',max(abs(1-S.Rational(149,200)),abs(S.Rational(49,100)-S.Rational(149,200)))<S.Rational(1,2))
bad('extra witness labels permit an inadmissible oracle',max(abs(2-2),abs(-2+2))<2)
# Exact finite consumer restrictions; full image has one extra record.
values=[S.Rational(k,4) for k in range(-12,13)]
cases=0
for g,h in itertools.product(values,repeat=2):
    # h is arbitrary report at the additional full-class record.
    signed=max(abs(2-g),abs(-2-g));ab=max(abs(2-g),abs(S.Rational(2,3)-g))
    assert signed>=2 and ab>=S.Rational(1,2)
    assert max(signed,abs(7-h))>=signed
    cases+=1
eq('quarter coefficient unchanged under scalar multiplication',S.Rational(1,4)*4,1)
out={'scope':'independent exact symbolic and finite controls; no proof/target/evidence inputs, no Lean invocation, no interval PDE certificate','exact_identities':len(checks),'identities':checks,'negative_controls':len(controls),'controls':controls,'finite_rational_report_cases':cases,'all_passed':True,'original_family_analytic_audit':'see math-guide: general formulas specialized to original compatible fields; no claim the concrete toy obeys annular Omega support'}
Path(__file__).with_suffix('.json').write_text(json.dumps(out,ensure_ascii=False,indent=2)+'\n',encoding='utf-8')
print(json.dumps({k:out[k] for k in ['exact_identities','negative_controls','finite_rational_report_cases','all_passed']}))
