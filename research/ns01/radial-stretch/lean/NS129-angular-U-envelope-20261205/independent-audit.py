"""Finite independent exact identities and error controls, not a universal Lean certificate."""
import argparse,json
from pathlib import Path
import sympy as S
ap=argparse.ArgumentParser();ap.add_argument('--output',type=Path);args=ap.parse_args()
s,z,r,th=S.symbols('s z r theta',real=True);w=S.symbols('w');v=S.symbols('v',nonnegative=True);C=S.symbols('C',positive=True)
F=[S.exp(w*w),2*w*S.exp(w*w),(2+4*w*w)*S.exp(w*w),(12*w+8*w**3)*S.exp(w*w)]
identities=[]
def ck(name,a,b):
    if S.simplify(S.expand(a-b))!=0:raise AssertionError(name)
    identities.append(name)
for n in range(3):ck('complex Gaussian derivative '+str(n+1),S.diff(F[n],w),F[n+1])
Q=S.exp(s*s-z*z)*S.cos(2*s*z)
ck('original complex real trace',S.re(F[0].subs(w,s+S.I*z)).expand(complex=True),Q)
for n in range(1,4):
    for b in range(n+1):
        a=n-b;h=S.re((S.I**b*F[n]).subs(w,s+S.I*z)).expand(complex=True)
        ck('actual kernel mixed derivative '+str(a)+'/'+str(b),S.diff(Q,s,a,z,b),h)
        q=Q.subs(s,r*S.cos(th))
        ck('angular chain factors '+str(a)+'/'+str(b),S.diff(q,r,a,z,b),S.cos(th)**a*h.subs(s,r*S.cos(th)))
rho=S.Function('rho')(r);q=Q.subs(s,r*S.cos(th));u=-rho*S.diff(q,z)
A=S.diff(q,z);B=S.diff(q,r,z);CC=S.diff(q,z,2);D=S.diff(q,r,2,z);E=S.diff(q,r,z,2);FF=S.diff(q,z,3)
jets=[S.diff(u,r),S.diff(u,z),S.diff(u,r,2),S.diff(u,r,z),S.diff(u,z,r),S.diff(u,z,2)]
forms=[-(S.diff(rho,r)*A+rho*B),-rho*CC,
 -(S.diff(rho,r,2)*A+2*S.diff(rho,r)*B+rho*D),
 -(S.diff(rho,r)*CC+rho*E),-(S.diff(rho,r)*CC+rho*E),-rho*FF]
for label,a,b in zip(['p','q','pr','pz','qr','qz'],jets,forms):ck('actual cutoff jet '+label,a,b)
ck('mixed jet compatibility',jets[3],jets[4])
ck('polynomial Gaussian expansion',(1+z*z)**3,1+3*z*z+3*z**4+z**6)
ck('fourfold final envelope',4*C*(512*S.exp(4)*(1+z*z)**3*S.exp(-z*z)),2048*C*S.exp(4)*(1+z*z)**3*S.exp(-z*z))
positive={}
for label,p in [('first',256*(v+1)**3-6*(v+1)),('second',256*(v+1)**3-2-36*(v+1)**2),('third',256*(v+1)**3-36*(v+1)-216*(v+1)**3)]:
    co=S.Poly(S.expand(p),v).all_coeffs();assert all(c>=0 for c in co)
    positive[label]={'coefficients_descending':[str(c) for c in co],'passed':True}
neg={
 'separable substitution changes original radial curvature':S.simplify(S.diff(Q,s,2).subs({s:0,z:0}))!=0,
 'omitted cutoff first derivative changes p':S.simplify(jets[0]-(-rho*B))!=0,
 'omitted second copy of rho prime changes pr':S.simplify(jets[2]-(-(S.diff(rho,r,2)*A+S.diff(rho,r)*B+rho*D)))!=0,
 'old quadratic kernel budget fails for third derivative':abs(S.diff(Q,s,2,z).subs({s:0,z:10}))*S.exp(100)>32*(1+100),
 'omitted angular cosine changes derivative':S.simplify(S.diff(Q.subs(s,r*S.cos(th)),r)-S.diff(Q,s).subs(s,r*S.cos(th)))!=0,
 'dropping Gaussian decay loses L2':S.integrate(S.Integer(1),(z,-S.oo,S.oo))==S.oo}
assert all(bool(x) for x in neg.values())
out={'passed':True,'identity_count':len(identities),'identities':identities,'nonnegative_polynomial_certificates':positive,
 'negative_controls':{k:bool(v) for k,v in neg.items()},'jet_coefficient_budgets':[2,1,4,2,2,1],
 'sympy_version':S.__version__,'scope':'Original angular Gaussian kernel and its first three mixed derivatives, exact cutoff product identities, polynomial coefficient budgets and diagnostic errors. No claim to universal analytic certificate, optimal constants, full P02, Cartesian/minimax/NS, peer review or originality.'}
if args.output:args.output.write_bytes((json.dumps(out,ensure_ascii=False,indent=2)+'\n').encode())
print(json.dumps({'passed':True,'identities':len(identities),'nonnegative_polynomials':len(positive),'negative_controls':len(neg)}))
