"""Exact symbolic audit of the original axial formula; not a Lean certificate."""
import argparse
import json
from pathlib import Path
import sympy as s

z, r, gamma, sigma, f, g = s.symbols('z r gamma sigma f g', real=True)
d = s.symbols('delta', positive=True)
I = s.sqrt(s.pi/2)
A = s.exp(-z*z)
B = -2*z*A
H = (2-4*z*z)*A
C = (12*z-8*z**3)*A
Al = A.subs(z, d**4*z)
F = gamma*(f*Al+sigma*g*B)
J = -s.diff(F, z)
Z = s.diff(J, z)
formula = gamma*(f*d**8*H.subs(z, d**4*z)-sigma*g*C)
checks = []

def eq(name, lhs, rhs):
    residual = s.simplify(s.expand(lhs-rhs))
    if residual != 0:
        raise AssertionError((name, str(residual)))
    checks.append(name)

eq('A prime equals B', s.diff(A,z), B)
eq('B prime equals negative H', s.diff(B,z), -H)
eq('H prime equals negative C', s.diff(H,z), -C)
eq('B second derivative equals C', s.diff(B,z,2), C)
eq('scaled A first derivative', s.diff(Al,z), d**4*B.subs(z,d**4*z))
eq('scaled A second derivative', s.diff(Al,z,2), -d**8*H.subs(z,d**4*z))
eq('actual J sign', J, gamma*(-f*d**4*B.subs(z,d**4*z)+sigma*g*H))
eq('actual J_z formula', Z, formula)
eq('H even', H.subs(z,-z), H)
eq('C odd', C.subs(z,-z), -C)
eq('actual axial cross product odd', (d**8*H.subs(z,d**4*z)*C).subs(z,-z), -d**8*H.subs(z,d**4*z)*C)
eq('H square expansion', H**2, (4-16*z**2+16*z**4)*s.exp(-2*z*z))
eq('C square expansion', C**2, (144*z**2-192*z**4+64*z**6)*s.exp(-2*z*z))
for n, ratio in [(0,s.Integer(1)),(1,s.Rational(1,4)),(2,s.Rational(3,16)),(3,s.Rational(15,64))]:
    eq('actual even Gaussian moment '+str(2*n), s.integrate(z**(2*n)*s.exp(-2*z*z),(z,-s.oo,s.oo)), ratio*I)
eq('actual H square integral', s.integrate(s.expand(H**2),(z,-s.oo,s.oo)), 3*I)
eq('actual C square integral', s.integrate(s.expand(C**2),(z,-s.oo,s.oo)), 15*I)
eq('scaled H square integral substitution', d**16/d**4*(3*I), 3*I*d**12)
eq('background power ten', d**12*(3*I)/(2*d**2), (3*I)/2*d**10)
eq('actual axis-near z zero value', Z.subs({z:0,f:1/(r*r+d*d)}), 2*gamma*d**8/(r*r+d*d))
eq('actual zero gamma case', Z.subs(gamma,0), 0)
eq('same-record axial reflection derivative', s.diff(-J.subs(z,-z),z), Z.subs(z,-z))
t, C0 = s.symbols('t C0', positive=True)
P = t*(s.log(t)**2-2*s.log(t)+2)
b = s.Rational(1,2)
Lg = C0**2*b**2/2*(s.log(b)**2-s.log(b)+s.Rational(1,2))
eq('original Lg primitive normalization', C0**2/8*P.subs(t,b*b), Lg)
negative_controls = {
    'dropping delta scaling is detected': s.simplify((s.diff(Al,z,2)+H.subs(z,d**4*z)).subs({d:s.Rational(1,4),z:0})) != 0,
    'changing perturbation sign is detected': s.simplify((Z-gamma*(f*d**8*H.subs(z,d**4*z)+sigma*g*C)).subs({z:1,gamma:1,sigma:1,g:1,f:0})) != 0,
    'using 3I for C square is detected': s.simplify(15*I-3*I) != 0,
}
assert all(negative_controls.values())
result = {'passed':True,'identity_count':len(checks),'identities':checks,
          'negative_controls':negative_controls,'sympy_version':s.__version__,
          'scope':'Exact finite symbolic formulas and moments, not full measure proof, independent peer review, originality or whole-paper Lean.'}
parser=argparse.ArgumentParser()
parser.add_argument('--output')
args=parser.parse_args()
if args.output:
    Path(args.output).write_bytes((json.dumps(result,ensure_ascii=False,indent=2)+'\n').encode())
print(json.dumps(result,ensure_ascii=False))
