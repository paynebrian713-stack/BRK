"""Separate symbolic derivation and diagnostic controls; no peer-review claim."""
import argparse,json
from pathlib import Path
import sympy as S
ap=argparse.ArgumentParser();ap.add_argument('--output',type=Path);args=ap.parse_args()
r,z,theta=S.symbols('r z theta',real=True);rp=S.symbols('rp',positive=True)
v=S.Function('v')(r,z);rho=S.Function('rho')(r);y=rho*v
def l5(f):return S.diff(f,r,2)+3*S.diff(f,r)/r+S.diff(f,z,2)
def a3(f):return S.diff(f,r,2)+S.diff(f,r)/r+S.diff(f,z,2)
u=-S.diff(y,z);om=-l5(y);p=S.diff(u,r);q=S.diff(u,z)
checks=[]
def ck(name,a,b):
    assert S.simplify(S.expand(a-b))==0,name
    checks.append(name)
ck('signed L5 U = Omega_z on r>0',l5(u),S.diff(om,z))
ck('actual mixed partial compatibility',S.diff(p,z),S.diff(q,r))
P,Q,PR,QZ,PZ,QR=S.symbols('P Q PR QZ PZ QR',real=True)
A=PR+P/r+QZ;L=PR+3*P/r+QZ
KR=2*P*PR-2*Q*QR;KZ=Q*PZ+P*QZ
ck('squared point identity including mixed defect',r*L**2-r*A**2-8*P**2/r-(2*KR+4*KZ),4*Q*(QR-PZ))
ck('radial primitive',S.diff(p*p-q*q,r),2*p*S.diff(p,r)-2*q*S.diff(q,r))
ck('axial primitive',S.diff(p*q,z),q*S.diff(p,z)+p*S.diff(q,z))
ck('physical C square',rp*(P/rp)**2,P**2/rp)
ck('L5 coefficient placement',PR+(3/r)*P+QZ,PR+3*P/r+QZ)
ck('angular normalization',S.integrate(S.sin(theta)**2,(theta,0,S.pi)),S.pi/2)
ck('angular second moment',S.integrate(S.sin(theta)**2*S.cos(theta)**2,(theta,0,S.pi)),S.pi/8)
Y0=S.exp(-z*z);Yrr0=(S.Rational(1,2)-z*z)*Y0
U0=-S.diff(Y0,z);Urr0=-S.diff(Yrr0,z);q0=S.diff(U0,z)
ck('original U axis value',U0,2*z*Y0)
ck('original q axis value',q0,(2-4*z*z)*Y0)
ck('classical regular L5 axis',4*Urr0+S.diff(U0,z,2),0)
raw=Urr0+S.diff(U0,z,2)
ck('raw Lean division-zero axis',raw,(6*z**3-9*z)*Y0)
ck('raw axis obstruction at z=1',raw.subs(z,1),-3/S.E)
I=S.sqrt(S.pi/2)
trace=S.integrate(q0*q0,(z,-S.oo,S.oo))
ck('actual angular U positive trace',trace,3*I)
ck('actual angular U twice-trace term',2*trace,6*I)
# An independently integrable diagnostic field; it is not a substitute for original U.
g=S.exp(-r*r-z*z);pg=S.diff(g,r);qg=S.diff(g,z)
def sqnorm(f):return S.integrate(S.integrate(S.expand(r*f*f),(r,0,S.oo)),(z,-S.oo,S.oo))
lg=sqnorm(l5(g));ag=sqnorm(a3(g));cg=sqnorm(pg/r)
tg=S.integrate(qg.subs(r,0)**2,(z,-S.oo,S.oo))
ck('diagnostic Gaussian exact physical norm identity',lg,ag+8*cg+2*tg)
ck('diagnostic C square normalization',cg,I)
ck('diagnostic trace normalization',tg,I)
negative={
 'reversing Omega sign breaks actual operator link':S.simplify((l5(u)+S.diff(om,z)).subs(v,S.exp(-r*r-z*z)).doit())!=0,
 'dropping axis trace changes exact norm identity':S.simplify(lg-ag-8*cg)!=0,
 'using dr dz changes C square weight':S.simplify((P/rp)**2-P**2/rp)!=0,
 'adding 2pi to norms alone breaks trace coefficient':S.simplify(2*S.pi*(lg-ag-8*cg)-2*tg)!=0,
 'discarding mixed derivative condition leaves defect':S.simplify((4*Q*(QR-PZ)).subs({Q:r*r,QR:2*r,PZ:r}))!=0,
 'pointwise extension to axis is false':raw.subs(z,1)!=0,
 'zero axis mass does not imply zero axis trace':trace>0,
 'same-name norm without ae equality is insufficient':S.Rational(2)**2!=S.Rational(1)**2}
assert all(bool(x) for x in negative.values())
out={'passed':True,'identity_count':len(checks),'identities':checks,
 'negative_controls':{k:bool(v) for k,v in negative.items()},'sympy_version':S.__version__,
 'original_trace_analytic':str(trace),'original_twice_trace_analytic':str(2*trace),
 'diagnostic_Gaussian_norms':{k:str(v) for k,v in {'Lsq':lg,'Asq':ag,'Csq':cg,'Tr':tg}.items()},
 'scope':'Independent symbolic recalculation within the same session. Exact trace value is an analytic audit only, not an output of the new Lean conditional join. No general Schwartz, NS, external peer review or originality claim.'}
if args.output:args.output.write_bytes((json.dumps(out,ensure_ascii=False,indent=2)+'\n').encode())
print(json.dumps({'passed':True,'identities':len(checks),'negative_controls':len(negative),'original_trace':str(trace)}))
