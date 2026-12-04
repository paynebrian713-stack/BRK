"""Exact compact-support diagnostics; not a universal analytical proof."""
import argparse,json
from pathlib import Path
import sympy as s
r,z=s.symbols('r z',real=True)
E=s.exp(-z*z);I=s.sqrt(s.pi/2);checks=[]
def eq(n,a,b):
    v=s.simplify(s.expand(a-b))
    if v!=0:raise AssertionError((n,str(v)))
    checks.append(n)
def mz(n):return 0 if n%2 else s.gamma(s.Rational(n+1,2))/2**s.Rational(n+1,2)
def weighted(expr,R):
    poly=s.Poly(s.expand(s.simplify(expr/E)**2),r,z)
    return s.simplify(sum(c*R**(a+2)/s.Rational(a+2)*mz(b) for (a,b),c in poly.terms()))
def axis(expr):
    poly=s.Poly(s.expand(s.simplify(expr/E)**2),z)
    return s.simplify(sum(c*mz(a[0]) for a,c in poly.terms()))
rows=[]
for i,(R,m,P) in enumerate([(s.Integer(1),3,1),(s.Integer(1),4,z),(s.Integer(2),4,1+z+z*z),(s.Rational(1,2),5,1-z),(s.Integer(3),3,z*z),(s.Rational(3,2),4,2+3*z)],1):
    rho=(1-r*r/(R*R))**m
    U=rho*P*E
    p=s.diff(U,r);q=s.diff(U,z)
    pr=s.diff(p,r);pz=s.diff(p,z);qr=s.diff(q,r);qz=s.diff(q,z)
    A=s.simplify(pr+p/r+qz);L=s.simplify(pr+3*p/r+qz)
    eq('actual mixed compatibility '+str(i),pz,qr)
    eq('actual axis condition '+str(i),p.subs(r,0),0)
    for k in range(3):eq('C2 cutoff endpoint '+str(i)+'/'+str(k),s.diff(rho,r,k).subs(r,R),0)
    ln=weighted(L,R);an=weighted(A,R);cn=weighted(s.simplify(p/r),R);tr=axis(q.subs(r,0))
    eq('actual global weighted energy '+str(i),ln,an+8*cn+2*tr)
    eq('actual positive axis gap '+str(i),ln-an-8*cn,2*tr)
    assert s.simplify((ln-8*cn)/I)>=0
    pq=s.simplify(p*q)
    eq('actual axial derivative '+str(i),s.diff(pq,z),pz*q+p*qz)
    eq('actual axial flux integral zero '+str(i),s.integrate(s.expand(s.diff(pq,z)),(z,-s.oo,s.oo)),0)
    # Extend rho by zero outside [-R,R]. Its first two jets vanish at the endpoints,
    # so p/q are globally C1 and all six jets have the required compact support.
    jets=[p,q,pr,pz,qr,qz]
    polynomials=[s.Poly(s.expand(s.simplify(f/E)),r,z) for f in jets]
    C=max(sum(abs(c)*R**a for (a,b),c in pol.terms()) for pol in polynomials)
    degree=max(pol.degree(z) for pol in polynomials)
    # W=C*(1+|z|+...+|z|^degree)*exp(-z^2) is nonnegative and belongs to L2.
    rows.append({'case':i,'R':str(R),'cutoff_power':m,'P':str(P),'envelope_coefficient':str(C),'envelope_degree':int(degree),
      'Lsq_over_I':str(s.simplify(ln/I)),'Asq_over_I':str(s.simplify(an/I)),
      'Csq_over_I':str(s.simplify(cn/I)),'two_trace_over_I':str(s.simplify(2*tr/I))})
neg={
 'deleting the axis term is detected':rows[0]['two_trace_over_I']!='0',
 'replacing eight by four is detected':rows[0]['Csq_over_I']!='0',
 'nonzero axis p causes curvature divergence':s.integrate(1/r,(r,0,1))==s.oo,
 'constant axial envelope is not L2':s.integrate(s.Integer(1),(z,-s.oo,s.oo))==s.oo,
 'untruncated radial polynomial violates support':s.diff(r*r*E,r).subs(r,2)!=0,
}
assert all(neg.values())
out={'passed':True,'identity_count':len(checks),'identities':checks,'compact_C1_jet_diagnostics':rows,
     'negative_controls':neg,'sympy_version':s.__version__,
     'scope':'Explicit compact radial C2 potentials with Gaussian axial factors; finite exact checks, not a universal proof, actual original U binding, independent peer review or originality audit.'}
ap=argparse.ArgumentParser();ap.add_argument('--output');a=ap.parse_args()
if a.output:Path(a.output).write_bytes((json.dumps(out,ensure_ascii=False,indent=2)+'\n').encode())
print(json.dumps(out,ensure_ascii=False))
