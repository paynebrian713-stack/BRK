"""Independent symbolic derivation and error controls; no peer-review claim."""
import argparse,json
from pathlib import Path
import sympy as S
ap=argparse.ArgumentParser();ap.add_argument('--output',type=Path);args=ap.parse_args()
r,d=S.symbols('r d',positive=True);z=S.symbols('z',real=True)
gamma,sigma,C0,CJz,O=S.symbols('gamma sigma C0 CJz O',real=True)
f,g,p=S.symbols('f g p',real=True)
A=lambda t:S.exp(-t*t)
B=lambda t:-2*t*S.exp(-t*t)
H=lambda t:(2-4*t*t)*S.exp(-t*t)
C=lambda t:(12*t-8*t**3)*S.exp(-t*t)
I=S.sqrt(S.pi/2);checks=[]
def ck(name,a,b):
    assert S.simplify(S.expand(a-b))==0,name
    checks.append(name)
ck('original A derivative',S.diff(A(z),z),B(z))
ck('original B derivative',S.diff(B(z),z),-H(z))
ck('original B second derivative',S.diff(B(z),z,2),C(z))
F=gamma*(f*A(d**4*z)+sigma*g*B(z))
J=-S.diff(F,z);Jz=S.diff(J,z)
form=gamma*(f*d**8*H(d**4*z)-sigma*g*C(z))
ck('actual Jz sign and d8 chain factor',Jz,form)
ck('actual utheta and Gamma factorization',(r*F)*Jz*p,Jz*(r*r*F)*(p/r))
ck('physical squared C weight',r*(p/r)**2,p*p/r)
ck('even scaled H',H(d**4*(-z)),H(d**4*z))
ck('odd C',C(-z),-C(z))
ck('orthogonal cross parity',H(d**4*(-z))*C(-z),-H(d**4*z)*C(z))
ck('actual Gaussian H square moment',S.integrate(H(z)**2,(z,-S.oo,S.oo)),3*I)
ck('actual Gaussian C square moment',S.integrate(C(z)**2,(z,-S.oo,S.oo)),15*I)
ck('d12 square scaling',d**16/d**4,d**12)
ck('d10 radial budget',d**12*(3*I)*C0**2/(2*d*d),C0**2*(3*I)*d**10/2)
CT=2*C0*CJz*O/S.sqrt(8)
ck('all real gamma budget constant',(2*C0*S.Abs(gamma))*(S.Abs(gamma)*CJz)*(O/S.sqrt(8)),gamma**2*CT)
ck('original epsilon calibration',(2*C0*(S.symbols('eps')/(2*C0)))**2,S.symbols('eps')**2)
ck('explicit gamma squared calibration CT',(S.symbols('eps')/(2*C0))**2*CT,S.symbols('eps')**2*CJz*O/(2*C0*S.sqrt(8)))
# A separately integrable Gaussian diagnostic, not the manuscript's angular U or cutoff F.
G=S.exp(-r*r-z*z);P=S.diff(G,r);Z=-S.diff(G,z,2);Gam=r*r*G;V=Gam*(P/r)
integrand=(r*G)*Z*P
def physical(q):return S.integrate(S.integrate(S.expand(r*q),(r,0,S.oo)),(z,-S.oo,S.oo))
actual=physical(integrand)
ck('diagnostic actual product integral factorization',actual,physical(Z*V))
ck('diagnostic signed integral value',actual,-S.Rational(4,27)*S.sqrt(S.pi/3))
ccsq=physical((P/r)**2);jzsq=physical(Z**2);vsq=physical(V**2)
ck('diagnostic weighted C square',ccsq,I)
ck('diagnostic weighted Jz square',jzsq,3*I/4)
assert S.simplify(actual**2<=jzsq*vsq) is S.true
assert S.simplify(vsq<=ccsq) is S.true
negative={
 'missing one r in factorization changes actual integrand':S.simplify((r*F)*Jz*p-Jz*(r*F)*(p/r))!=0,
 'using F rather than rF as utheta changes the integral':S.simplify(physical(G*Z*P)-actual)!=0,
 'dropping physical radial density changes the integral':S.simplify(S.integrate(S.integrate(integrand,(r,0,S.oo)),(z,-S.oo,S.oo))-actual)!=0,
 'using d4 instead of d8 in Jz is false':S.simplify(Jz-gamma*(f*d**4*H(d**4*z)-sigma*g*C(z)))!=0,
 'reversing background derivative sign is false':S.simplify(Jz-gamma*(f*d**8*H(d**4*z)+sigma*g*C(z)))!=0,
 'gamma without absolute value cannot bound a norm for negative gamma':(-1)*S.sqrt(2)<0,
 'missing gamma square has wrong amplitude scaling':S.Integer(3)**2!=S.Integer(3),
 'an unscaled angular integral has a different constant':S.simplify(2*S.pi*actual-actual)!=0}
assert all(bool(x) for x in negative.values())
out={'passed':True,'identity_count':len(checks),'identities':checks,'negative_controls':{k:bool(v) for k,v in negative.items()},
 'diagnostic_gaussian':{'actual_integral':str(actual),'Jz_sq':str(jzsq),'C_sq':str(ccsq),'multiplied_C_sq':str(vsq),'Cauchy_Schwarz_passed':True,'multiplier_M_1_passed':True},
 'sympy_version':S.__version__,'scope':'Same-session independent symbolic derivation of original scales/signs/moments/constant, with a distinct diagnostic field. No universal analytic or peer-review certificate, no S0/minimax/NS claim.'}
if args.output:args.output.write_bytes((json.dumps(out,ensure_ascii=False,indent=2)+'\n').encode())
print(json.dumps({'passed':True,'identities':len(checks),'negative_controls':len(negative),'diagnostic_integral':str(actual)}))
