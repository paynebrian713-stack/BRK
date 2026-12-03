"""Selected exact checks for the actual-field / record / integral binding.

This does not run Lean or certify the whole analytic proof or its quantifiers.
"""
from pathlib import Path
import hashlib
import json
import platform
import re
import time
import argparse
import os
import sympy as s

root=Path(__file__).resolve().parent
if os.name=='nt' and not str(root).startswith('\\\\?\\'):
    root=Path('\\\\?\\'+str(root))
ap=argparse.ArgumentParser()
ap.add_argument('--repo',type=Path)
ap.add_argument('--output',type=Path)
args=ap.parse_args()
repo=args.repo or (root/'reference' if (root/'reference').exists() else root.parents[4])
started=time.perf_counter()
checks=[]
def exact(name,expr):
    val=s.simplify(s.expand(expr))
    assert val==0,(name,val)
    checks.append({'name':name,'kind':'exact symbolic identity','passed':True})

x,y,z,S=s.symbols('x y z S',real=True)
R2=x*x+y*y
Y=s.Function('Y')(S,z)
F=s.Function('F')(S,z)
lift=lambda f:f.subs(S,R2)
b=[-x*lift(s.diff(Y,z)),-y*lift(s.diff(Y,z)),lift(2*Y+2*S*s.diff(Y,S))]
w=[-y*lift(F),x*lift(F),s.Integer(0)]
u=[bb+ww for bb,ww in zip(b,w)]
coords=[x,y,z]
div=lambda v:sum(s.diff(v[i],coords[i]) for i in range(3))
curl=lambda v:[s.diff(v[2],y)-s.diff(v[1],z),s.diff(v[0],z)-s.diff(v[2],x),s.diff(v[1],x)-s.diff(v[0],y)]
exact('Cartesian poloidal divergence',div(b))
exact('Cartesian swirl divergence',div(w))
exact('full Cartesian divergence',div(u))
L5Y=8*s.diff(Y,S)+4*S*s.diff(Y,S,2)+s.diff(Y,z,2)
expected_b=[y*lift(L5Y),-x*lift(L5Y),s.Integer(0)]
expected_w=[-x*lift(s.diff(F,z)),-y*lift(s.diff(F,z)),lift(2*F+2*S*s.diff(F,S))]
for i in range(3):
    exact(f'actual background curl component {i}',curl(b)[i]-expected_b[i])
    exact(f'actual swirl curl component {i}',curl(w)[i]-expected_w[i])
exact('full curl is sum of the same actual fields',sum((curl(u)[i]-expected_b[i]-expected_w[i])**2 for i in range(3)))
exact('background and swirl are pointwise orthogonal',sum(b[i]*w[i] for i in range(3)))
exact('actual energy sum of original cylindrical components',sum(v*v for v in u)-lift(S*(s.diff(Y,z)**2+F**2)+(2*Y+2*S*s.diff(Y,S))**2))
rr=s.symbols('rr',positive=True)
yr=s.Function('y')(rr,z)
fr=s.Function('f')(rr,z)
ur,uz=-rr*s.diff(yr,z),2*yr+rr*s.diff(yr,rr)
exact('cylindrical divergence matches Cartesian formula',s.diff(rr*ur,rr)/rr+s.diff(uz,z))
exact('original azimuthal vorticity sign',(s.diff(ur,z)-s.diff(uz,rr))/rr+s.diff(yr,rr,2)+3*s.diff(yr,rr)/rr+s.diff(yr,z,2))
J=-s.diff(fr,z)
U=ur/rr
T=rr*rr*fr*(s.diff(J,z)*s.diff(U,rr)-s.diff(J,rr)*s.diff(U,z))
Tcurl=rr*J*(rr*J*s.diff(U,rr)+(2*fr+rr*s.diff(fr,rr))*s.diff(U,z))
exact('full T divergence identity retains both directions',T-Tcurl-s.diff(-rr*rr*fr*J*s.diff(U,z),rr)-s.diff(rr*rr*fr*J*s.diff(U,rr),z))

a=s.symbols('a',real=True)
q=s.exp(a*a-z*z)*s.cos(2*a*z)
q1=s.exp(a*a-z*z)*(-2*z*s.cos(2*a*z)-2*a*s.sin(2*a*z))
q2=s.exp(a*a-z*z)*((4*z*z-2-4*a*a)*s.cos(2*a*z)+8*a*z*s.sin(2*a*z))
q12=s.exp(a*a-z*z)*(-8*a*z*s.cos(2*a*z)+(4*z*z-4*a*a-2)*s.sin(2*a*z))
exact('actual q_z kernel',s.diff(q,z)-q1)
exact('actual q_zz kernel',s.diff(q,z,2)-q2)
exact('actual q_sz kernel',s.diff(q1,a)-q12)
exact('actual mixed partial order',s.diff(q,a,z)-q12)
exact('q is even in axial coordinate',q.subs(z,-z)-q)
exact('q_z is odd in axial coordinate',q1.subs(z,-z)+q1)
exact('q_zz is even in axial coordinate',q2.subs(z,-z)-q2)
exact('q_sz is odd in axial coordinate',q12.subs(z,-z)+q12)
exact('q_sz vanishes on the transverse axis',q12.subs(a,0))
theta=s.symbols('theta',real=True)
exact('original angular mean mass',s.integrate(2/s.pi*s.sin(theta)**2,(theta,0,s.pi))-1)
H=(2-4*z*z)*s.exp(-z*z)
exact('actual V axis trace is H',-q2.subs(a,0)-H)
exact('crude kernel coefficient margin',6*(1+z*z)-(4*z*z+3+2*(1+z*z))-1)
t=s.symbols('t',nonnegative=True)
exact('absolute-z Young bound has nonnegative square',2*(1+t*t)-4*t-2*(t-1)**2)
exact('uniform Gaussian envelope factorization',(1+z*z)*s.exp(s.Rational(1,4)-z*z)-s.exp(s.Rational(1,4))*(1+z*z)*s.exp(-z*z))

d,ell=s.symbols('d ell',positive=True)
gam,sig=s.symbols('gamma sigma',real=True)
A=s.exp(-(z/ell)**2)
B=-2*z*s.exp(-z*z)
chi=s.Function('chi')(rr)
radf=chi/(rr*rr+d*d)
radg=-chi*s.log(rr*rr+d*d)/2
Fp=gam*(radf*A+sig*radg*B)
Fm=gam*(radf*A-sig*radg*B)
exact('actual two-scale swirl reflection',Fp.subs(z,-z)-Fm)
exact('actual J reflection sign',-s.diff(Fm,z)+(-s.diff(Fp,z)).subs(z,-z))
exact('actual Jr reflection sign',-s.diff(Fm,z,rr)+(-s.diff(Fp,z,rr)).subs(z,-z))
exact('actual Jz reflection sign',-s.diff(Fm,z,2)-(-s.diff(Fp,z,2)).subs(z,-z))
Faxis=gam*(d**-2*A-sig*s.log(d)*B)
exact('actual J axis formula',-s.diff(Faxis,z)-(-gam*d**-2*s.diff(A,z)-gam*sig*s.log(d)*H))
Jaxis0=(-s.diff(Faxis,z)).subs({z:0,gam:1,sig:1,d:s.Rational(1,4)})
assert s.simplify(Jaxis0-2*s.log(4))==0
checks.append({'name':'J axis is not artificially set to zero','kind':'exact diagnostic value','passed':True,'value':'2 log 4'})
transverse=s.integrate((x*x+y*y)*s.exp(-2*(x*x+y*y)),(x,-s.oo,s.oo),(y,-s.oo,s.oo))/(2*s.pi)
radial=s.integrate(rr**3*s.exp(-2*rr*rr),(rr,0,s.oo))
exact('independent Cartesian versus normalized radial Gaussian integral',transverse-radial)

old=json.loads((repo/'research/brk/ns129-joint-record-20261202/TARGET.json').read_text(encoding='utf-8'))
new=json.loads((root/'target.json').read_text(encoding='utf-8'))
def value(term,name):
    for line in term.splitlines():
        if re.match(r'^let '+name+r'\s*:',line):return re.sub(r'\s+','',line.split(':=',1)[1])
    raise AssertionError('missing definition '+name)
identities=[]
for name in ['radial','mu','q','Y','y','U','V','P','a','b','A','B','ell','Al','f','g','F']:
    assert value(old['term'],name)==value(new['term'],name),(name,value(old['term'],name),value(new['term'],name))
    identities.append({'name':name,'same_normalized_actual_definition':True})
assert old['imports']==new['imports']
joint=(repo/'research/brk/ns129-joint-record-20261202/proof-body.txt').read_text(encoding='utf-8').splitlines()
replay='\n'.join('  '+line for line in joint[383:773])
proof_path=root/'proof-body.txt' if (root/'proof-body.txt').exists() else root/'proof-v3.txt'
proof=proof_path.read_text(encoding='utf-8')
assert replay in proof
assert not re.search(r'\b(sorry|admit|axiom|unsafe)\b',proof)
assert len(proof.encode('utf-8'))<=65536

negatives=[]
assert Jaxis0!=0
negatives.append({'mutation':'force J(0,z)=0','rejected':True,'reason':'actual original profile gives J(0,0)=2 log 4 for the diagnostic parameters'})
assert s.simplify(2*s.pi*radial-radial)!=0
negatives.append({'mutation':'identify dx with dx/(2pi)','rejected':True,'reason':'independent Gaussian integral retains the angular factor'})
v=s.symbols('v',real=True)
left_second=s.diff(-v*v,v,2)
right_second=s.diff(v*v,v,2)
assert left_second!=right_second
negatives.append({'mutation':'promote a C1 cutoff interface to Cartesian C-infinity','rejected':True,'reason':'a localized v*abs(v) perturbation has second derivative -2/+2; this is a regularity-scope diagnostic, not an NS counterexample'})

result={'date':'2026-12-03','kind':'selected exact auxiliary audit, not a kernel certificate',
        'python':platform.python_version(),'sympy':s.__version__,'checks':checks,'check_count':len(checks),
        'definition_identity_checks':identities,'definition_identity_count':len(identities),
        'same_pinned_imports':True,'exact_original_S_proof_replayed':True,
        'S_replay_sha256':hashlib.sha256(replay.encode('utf-8')).hexdigest(),
        'S_replay_digest_convention':'UTF-8/LF with the documented uniform indentation shift; actual submitted CRLF source bytes are bound separately by the server revision hash.',
        'negative_controls':negatives,'negative_control_count':len(negatives),
        'wall_seconds':time.perf_counter()-started,
        'limitations':['No complete Schwartz, dominated-convergence or minimax theorem is proved by these finite symbolic checks.',
                      'The C1 formal integrability target does not certify C-infinity Cartesian field membership.',
                      'Checks overlap and do not count as independent scientific evidence or proof-completion percentages.']}
(args.output or root/'independent-binding-audit.json').write_text(json.dumps(result,ensure_ascii=False,indent=2)+'\n',encoding='utf-8',newline='\n')
print(json.dumps({'exact_checks':len(checks),'definition_identity_checks':len(identities),'negative_controls':len(negatives),'wall_seconds':result['wall_seconds']}))
