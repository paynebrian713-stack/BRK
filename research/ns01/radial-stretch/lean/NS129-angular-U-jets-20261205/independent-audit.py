"""Exact checks on the original Gaussian kernel and angular axis; no Lean execution."""
import argparse,itertools,json
from pathlib import Path
import sympy as s
r,z,t,v=s.symbols('r z theta v',real=True)
Q=s.exp(r*r-z*z)*s.cos(2*r*z);E=s.exp(-z*z);rho=s.Function('rho');checks=[]
def eq(name,a,b):
    d=s.simplify(s.expand(a-b))
    if d!=0:raise AssertionError((name,str(d)))
    checks.append(name)
eq('original complex Gaussian real kernel',s.re(s.exp((r+s.I*z)**2)).expand(complex=True),Q)
for a in range(4):
    for b in range(4-a):
        D=s.diff(Q,r,a,z,b)
        eq(f'kernel radial parity {a}/{b}',D.subs(r,-r),(-1)**a*D)
        eq(f'kernel axial parity {a}/{b}',D.subs(z,-z),(-1)**b*D)
        eq(f'actual angular derivative integrand {a}/{b}',
           s.diff(s.sin(t)**2*Q.subs(r,r*s.cos(t)),r,a,z,b),
           s.sin(t)**2*s.cos(t)**a*D.subs(r,r*s.cos(t)))
for word in ['rrz','rzr','zrr','rzz','zrz','zzr']:
    d=Q
    for x in word:d=s.diff(d,{'r':r,'z':z}[x])
    eq('actual third mixed derivative '+word,d,s.diff(Q,r,word.count('r'),z,word.count('z')))
mass=[]
for k,expected in [(0,s.Integer(1)),(1,s.Rational(1,4)),(2,s.Rational(1,8))]:
    got=s.integrate(s.sin(t)**2*s.cos(t)**(2*k),(t,0,s.pi))*2/s.pi
    eq('original normalized angular moment '+str(k),got,expected);mass.append(got)
Y0=E;Yrr0=mass[1]*s.diff(Q,r,2).subs(r,0)
U0=-s.diff(Y0,z);Urr0=-s.diff(Yrr0,z)
eq('actual Gaussian axis U',U0,2*z*E)
eq('classical regular axis L5 U',4*Urr0+s.diff(U0,z,2),0)
raw_axis=s.simplify(Urr0+s.diff(U0,z,2))
eq('raw division-zero axis L5 at z one',raw_axis.subs(z,1),-3/s.E)
y=rho(r)*s.sin(t)**2*Q.subs(r,r*s.cos(t));U=-s.diff(y,z)
def L5(f):return s.diff(f,r,2)+3*s.diff(f,r)/r+s.diff(f,z,2)
eq('original integrand and cutoff L5 commutator sign',L5(U),s.diff(-L5(y),z))
p=s.diff(U,r);q=s.diff(U,z)
eq('actual integrand gradient compatibility',s.diff(p,z),s.diff(q,r))
eq('actual integrand zero axis derivative for even cutoff',p.subs(r,0).subs(s.Subs(s.Derivative(rho(r),r),r,0),0),0)
wrong_sign=s.simplify((L5(U)-s.diff(L5(y),z)).subs({rho(r):r*r,s.Derivative(rho(r),r):2*r,s.Derivative(rho(r),(r,2)):2},simultaneous=True))
controls={
 'separable Gaussian loses actual radial curvature':s.simplify(Yrr0.subs(z,0))==s.Rational(1,2),
 'raw axis extension of r-positive link is false':raw_axis.subs(z,1)!=0,
 'opposite Omega sign changes the differential identity':wrong_sign!=0,
 'point value zero alone does not pay endpoint derivative':(r-2).subs(r,2)==0 and s.diff(r-2,r).subs(r,2)==1,
 'dropping cutoff radial derivatives changes p':s.simplify(p+rho(r)*s.diff(s.diff(s.sin(t)**2*Q.subs(r,r*s.cos(t)),z),r))!=0,
}
assert all(controls.values())
out={'passed':True,'identity_count':len(checks),'identities':checks,'negative_controls':controls,
 'actual_angular_axis_moments':[str(x) for x in mass],'raw_L5U_axis':str(raw_axis),'raw_L5U_at_0_1':'-3/e',
 'sympy_version':s.__version__,
 'scope':'Original complex Gaussian kernel, exact angular axis moments, mixed jets and formal cutoff product identities. Wrong-sign/cutoff controls are local algebra diagnostics, not global admissible cutoff counterexamples. No L2-envelope, C_T/S0, PDE or independent-peer-review claim.'}
ap=argparse.ArgumentParser();ap.add_argument('--output');a=ap.parse_args()
if a.output:Path(a.output).write_bytes((json.dumps(out,ensure_ascii=False,indent=2)+'\n').encode())
print(json.dumps({'passed':True,'identity_count':len(checks),'negative_controls':len(controls),'raw_L5U_axis_at_z1':out['raw_L5U_at_0_1']}))
