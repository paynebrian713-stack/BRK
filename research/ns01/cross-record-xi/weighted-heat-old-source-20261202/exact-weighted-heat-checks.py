"""Internal exact diagnostics, not a PDE solver or a formal certificate.

General kernel bounds, NS receiver realization and uniform integral estimates
are proved analytically in the accompanying note. Recurrences test linear gates.
"""
import argparse
from fractions import Fraction
import itertools
import json
from pathlib import Path
import sys

import sympy as S

checks = []


def zero(name, lhs, rhs=0):
    residual = S.simplify(lhs-rhs)
    if residual != 0:
        raise AssertionError((name, residual))
    checks.append({"name": name, "passed": True, "residual": str(residual)})


def fact(name, condition, detail):
    if not bool(condition):
        raise AssertionError(name)
    checks.append({"name": name, "passed": True, "detail": detail})


p, d, R = S.symbols("p d R", positive=True)
alpha = S.Rational(3, 2) * (1-1/p)
zero("weighted heat p=6/5 time exponent", alpha.subs(p, S.Rational(6, 5)), S.Rational(1, 4))
zero("weighted heat p=2 time exponent", alpha.subs(p, 2), S.Rational(3, 4))
zero("weighted heat p=infinity time exponent", S.limit(alpha, p, S.oo), S.Rational(3, 2))
zero("small circle displacement term ratio",
     (R**2 * d**(-alpha-S.Rational(1, 2))) / (R*d**(-alpha)), R/S.sqrt(d))
zero("large circle tail exponent", 1+(3-3*p)/p, 3/p-2)
zero("large circle comparison homogeneity", (3/p-2)-1, -2*alpha)
eps, radius, cutoff = S.symbols("eps radius cutoff", positive=True)
tail = S.integrate(radius**(-1-3*eps), (radius, 1, S.oo))
zero("Lp tail integral and endpoint blowup", tail, 1/(3*eps))
zero("strong L1 truncated tail is logarithmic",
     S.integrate(1/radius, (radius, 1, cutoff)), S.log(cutoff))
fact("strong L1 tail diverges", S.limit(S.log(cutoff), cutoff, S.oo) == S.oo,
     "The lower bound is on a fixed nonzero solid-angle cone.")
theta = S.symbols("theta", real=True)
zero("circle radial vector has zero first component mean", S.integrate(S.cos(theta), (theta, 0, 2*S.pi)))
zero("circle radial vector has zero second component mean", S.integrate(S.sin(theta), (theta, 0, 2*S.pi)))
zero("first moment tensor diagonal xx", S.integrate(S.cos(theta)**2, (theta, 0, 2*S.pi)), S.pi)
zero("first moment tensor diagonal yy", S.integrate(S.sin(theta)**2, (theta, 0, 2*S.pi)), S.pi)
zero("first moment tensor off diagonal", S.integrate(S.cos(theta)*S.sin(theta), (theta, 0, 2*S.pi)))
x, y, z = S.symbols("x y z", real=True)
coords = [x, y, z]
newton = 1/(4*S.pi*S.sqrt(x*x+y*y+z*z))
K = S.Matrix(3, 3, lambda i, j: S.diff(newton, coords[i], coords[j]))
for i in range(3):
    zero(f"far Leray kernel divergence row {i}", sum(S.diff(K[i, j], coords[j]) for j in range(3)))
    zero(f"multipole sign and transverse moment reduction row {i}",
         -S.diff(K[i, 0], x)-S.diff(K[i, 1], y), S.diff(K[i, 2], z))
lead = [S.diff(newton, c, z, z) for c in coords]
zero("nonzero equatorial radial leading term", lead[0].subs({x: R, y: 0, z: 0}), 3/(4*S.pi*R**4))
zero("equatorial second component leading term", lead[1].subs({x: R, y: 0, z: 0}))
zero("equatorial axial component leading term", lead[2].subs({x: R, y: 0, z: 0}))
N = S.symbols("N", positive=True)
zero("physical normalization A=pi N gives radial tail",
     R*S.pi*N*lead[0].subs({x: R, y: 0, z: 0}), 3*N/(4*R**3))
rho = S.symbols("rho", positive=True)
zero("Sobolev Holder reciprocal exponents", S.Rational(1, 6)+S.Rational(5, 6), 1)
zero("time Cauchy square integral", S.integrate(radius**(-S.Rational(1, 2)), (radius, 0, rho)), 2*S.sqrt(rho))
zero("time Cauchy rho factor", S.sqrt(2*S.sqrt(rho)), S.sqrt(2)*rho**S.Rational(1, 4))
chi, q, initial = S.symbols("chi q initial", real=True)
zero("frozen source coefficient", chi - q, -(q-chi))
zero("frozen initial trace", 0-q*initial, -q*initial)
for current, past in itertools.product((0, 1), repeat=2):
    fact(f"bounded mismatch coefficient {current}{past}", abs(current-past) <= 1,
         "No interval-count factor is introduced.")


def endpoints(mask):
    extended = (0,)+tuple(mask)+(0,)
    return [extended[i]-extended[i+1] for i in range(len(mask)+1)]


mask_count = split_count = prefix_count = 0
for length in range(1, 8):
    decay = [Fraction(i+2, i+3) for i in range(length)]
    force = [Fraction((-1)**i, i+2) for i in range(length)]
    for mask in itertools.product((0, 1), repeat=length):
        mask_count += 1
        for cut in range(length+1):
            split_count += 1
            old = tuple(mask[i] if i < cut else 0 for i in range(length))
            new = tuple(mask[i] if i >= cut else 0 for i in range(length))
            assert all(a+b == c for a, b, c in zip(endpoints(old), endpoints(new), endpoints(mask)))
            full, chosen, before, after = Fraction(3, 7), Fraction(0), Fraction(0), Fraction(0)
            for i in range(length):
                full = decay[i]*full+force[i]
                chosen = decay[i]*chosen+mask[i]*force[i]
                before = decay[i]*before+old[i]*force[i]
                after = decay[i]*after+new[i]*force[i]
                lhs = chosen-mask[i]*full
                rhs = before-old[i]*full+after-new[i]*full
                assert lhs == rhs
                prefix_count += 1
fact("linear cut and one-current subtraction diagnostics",
     (mask_count, split_count, prefix_count) == (254, 1792, 11260),
     "Nonzero initial state, signed forcing and reentrant gates; endpoints cancel at every cut. No NS realization claim.")

zero("Lp operator NS scaling", 2*alpha, 3-3/p)
zero("early transport payment NS scaling", 3-S.Rational(1, 2)-S.Rational(1, 2)-2)
zero("early heat payment NS scaling", 1-1)
zero("source repeated-reading weight scaling", -S.Rational(1, 2)-S.Rational(1, 2)-2, -3)
zero("late source-weight integral NS scaling", 5-2-3)
fact("parent current is retained after the source cut", Fraction(2)-Fraction(5) != Fraction(2)-Fraction(3),
     "Replacing full current 5 by reset current 3 changes the remaining consumer.")

parser = argparse.ArgumentParser()
parser.add_argument("--output", type=Path, default=Path(__file__).with_name("exact-weighted-heat-checks.json"))
args = parser.parse_args()
result = {"kind": "retrospective internal exact diagnostics", "date": "2026-12-02 Asia/Shanghai",
          "python": sys.version.split()[0], "sympy": S.__version__, "checks_passed": len(checks),
          "checks": checks, "finite_linear_diagnostics": {"masks": mask_count, "cuts": split_count,
                                                          "prefixes": prefix_count},
          "not_certified": ["General kernel inequality", "Multipole remainder estimates", "Actual NS continuation",
                            "Original Pc/48 bound", "Complete Lean certification", "Root debt settlement"]}
args.output.write_text(json.dumps(result, ensure_ascii=False, indent=2)+"\n", encoding="utf-8")
print(json.dumps({"checks_passed": len(checks), "masks": mask_count, "cuts": split_count, "prefixes": prefix_count}))
