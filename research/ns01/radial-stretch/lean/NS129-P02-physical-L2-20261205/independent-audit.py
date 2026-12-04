"""Exact physical-weight and scaling diagnostics; no Lean execution or original-U claim."""
import argparse,json
from pathlib import Path
import sympy as s
r,z=s.symbols('r z',real=True)
I=s.sqrt(s.pi/2); checks=[]; rows=[]
def eq(name,a,b):
    v=s.simplify(s.expand(a-b))
    if v!=0:raise AssertionError((name,str(v)))
    checks.append(name)
def mz(n,c):
    return 0 if n%2 else s.gamma(s.Rational(n+1,2))/(2*c)**s.Rational(n+1,2)
def normsq(f,R,c,weight=1):
    poly=s.Poly(s.expand(s.simplify(f/s.exp(-c*z*z))**2),r,z)
    return s.simplify(sum(k*R**(a+weight+1)/s.Rational(a+weight+1)*mz(b,c) for (a,b),k in poly.terms()))
def trace(f,c):
    poly=s.Poly(s.expand(s.simplify(f.subs(r,0)/s.exp(-c*z*z))**2),z)
    return s.simplify(sum(k*mz(a[0],c) for a,k in poly.terms()))
def jets(U):
    p=s.diff(U,r);q=s.diff(U,z)
    return p,q,s.simplify(s.diff(p,r)+3*p/r+s.diff(q,z)),s.simplify(s.diff(p,r)+p/r+s.diff(q,z)),s.simplify(p/r)
for case,(R,m,P) in enumerate([(s.Integer(1),3,1+z),(s.Integer(2),4,1+z*z)],1):
    rho=(1-r*r/(R*R))**m;U=rho*P*s.exp(-z*z)
    p,q,L,A,C=jets(U)
    ls,aa,cc=map(lambda f:normsq(f,R,1),[L,A,C]);tr=trace(q,1)
    eq(f'physical norm energy {case}',ls,aa+8*cc+2*tr)
    eq(f'curvature weight transport {case}',normsq(C,R,1),normsq(p,R,1,weight=-1))
    assert s.simplify(ls-8*cc)>0 and tr>0
    for j,(alpha,beta) in enumerate([(s.Integer(1),s.Integer(2)),(-s.Integer(2),s.Rational(1,2)),(s.Rational(3,2),s.Integer(3))],1):
        Us=alpha*U.subs({r:beta*r,z:beta*z},simultaneous=True)
        ps,qs,Ls,As,Cs=jets(Us)
        for name,got,base in [('L',Ls,L),('A',As,A),('C',Cs,C)]:
            eq(f'actual {name} jet scaling {case}/{j}',got,alpha*beta**2*base.subs({r:beta*r,z:beta*z},simultaneous=True))
        nls,nas,ncs=[normsq(f,R/beta,beta**2) for f in [Ls,As,Cs]]
        trs=trace(qs,beta**2)
        for name,got,base in [('L',nls,ls),('A',nas,aa),('C',ncs,cc),('trace',trs,tr)]:
            eq(f'physical squared norm scaling {name} {case}/{j}',got,alpha**2*beta*base)
        eq(f'positive norm scaling {case}/{j}',s.sqrt(ncs),abs(alpha)*s.sqrt(beta)*s.sqrt(cc))
        eq(f'scaled norm energy {case}/{j}',nls,nas+8*ncs+2*trs)
    unweighted=normsq(L,R,1,weight=0)-normsq(A,R,1,weight=0)-8*normsq(C,R,1,weight=0)-2*tr
    rows.append({'case':case,'radius':str(R),'Lsq_over_I':str(s.simplify(ls/I)),
      'Asq_over_I':str(s.simplify(aa/I)),'Csq_over_I':str(s.simplify(cc/I)),
      'trace_over_I':str(s.simplify(tr/I)),'false_unweighted_energy_defect_over_I':str(s.simplify(unweighted/I))})
neg={
 'dropping radial Jacobian changes the identity':all(x['false_unweighted_energy_defect_over_I']!='0' for x in rows),
 'extra angular factor changes physical norm square':all(s.simplify((2*s.pi-1)*s.sympify(x['Csq_over_I'])*I)!=0 for x in rows),
 'non-L2 axial constant has infinite squared integral':s.integrate(1,(z,-s.oo,s.oo))==s.oo,
 'dropping the axis trace is detected':all(x['trace_over_I']!='0' for x in rows),
 'negative amplitude requires absolute value in norm scaling':all(s.sqrt(2*s.sympify(x['Csq_over_I'])*I)!=-2*s.sqrt(s.Rational(1,2))*s.sqrt(s.sympify(x['Csq_over_I'])*I) for x in rows),
}
assert all(neg.values())
out={'passed':True,'identity_count':len(checks),'identities':checks,'physical_compact_diagnostics':rows,
 'negative_controls':neg,'sympy_version':s.__version__,
 'scope':'Two compact C2 radial potentials, exact physical norms and isotropic scaling; finite checks, not universal proof or original angular Gaussian input binding.'}
ap=argparse.ArgumentParser();ap.add_argument('--output');args=ap.parse_args()
if args.output:Path(args.output).write_bytes((json.dumps(out,ensure_ascii=False,indent=2)+'\n').encode())
print(json.dumps({'passed':True,'identity_count':len(checks),'negative_controls':len(neg)}))
