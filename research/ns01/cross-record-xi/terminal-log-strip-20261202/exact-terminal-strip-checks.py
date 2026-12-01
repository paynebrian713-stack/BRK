"""Internal exact diagnostics for the terminal-log-strip proof.

Scalar recurrence checks concern contractive linear propagation only. They do not
realize Navier-Stokes dynamics or certify the general analytic inequalities.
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


def nonnegative_poly(name, polynomial, variables):
    coeffs = S.Poly(S.expand(polynomial), *variables).coeffs()
    fact(name, all(c >= 0 for c in coeffs), "All polynomial coefficients are nonnegative on the declared positive orthant.")


j = S.symbols("j", integer=True, nonnegative=True)
Lband = S.symbols("Lband", integer=True, nonnegative=True)
zero("geometric source-cube sum", S.summation(8**j, (j, 0, Lband)), (8**(Lband+1)-1)/7)
zero("geometric sum slack", S.Rational(8, 7)*8**Lband-(8**(Lband+1)-1)/7, S.Rational(1, 7))
zero("two endpoint cubic constants", 2*2**3*S.Rational(8, 7), S.Rational(128, 7))
J = S.symbols("J", integer=True, positive=True)
zero("gap width and source cubic cancellation", 2**(-3*J)*4**J, 2**(-J))
u, v, ell, w = S.symbols("u v ell w", nonnegative=True)
zero("past-buffer floor normalized slack", S.Rational(1, 2)-1/(2*(1+u)*(1+v)),
     (u+v+u*v)/(2*(1+u)*(1+v)))
q = S.symbols("q", positive=True)
p = q/(q-1)
zero("Holder conjugate exponents", 1/p+1/q, 1)
zero("p upper endpoint slack", S.Rational(3, 2)-p, (q-3)/(2*(q-1)))
zero("kernel time exponent", S.Rational(3, 2)*(1-1/p), S.Rational(3, 2)/q)
zero("energy interpolation exponent", (2/q)/2, 1/q)
B, E, d = S.symbols("B E d", positive=True)
zero("log-product interpolation identity",
     B**(1-2/q)*(2*E)**(1/q)*d**(-S.Rational(3, 2)/q),
     B*(2*E/(B**2*d**S.Rational(3, 2)))**(1/q))
zero("q optimization slack", 1-u/(3+u), 3/(3+u))
zero("optimized bound need not be monotone in B",
     S.diff(B*(1+S.log(E/B**2)), B), S.log(E/B**2)-1)
zero("explicit negative derivative on its positive-log branch",
     (S.log(E/B**2)-1).subs({E: S.exp(S.Rational(1, 2)), B: 1}), -S.Rational(1, 2))
eps, c0, M, r, Dc = S.symbols("eps c0 M r Dc", positive=True)
logfactor = S.symbols("logfactor", positive=True)
delta = eps*4**J/(M**2*(1+r)*logfactor)
gap = c0*4**J/M**2
zero("terminal layer relative to true birth gap", delta/gap, eps/(c0*(1+r)*logfactor))
nonnegative_poly("gap half-width slack under eps<=c0 and L>=2",
                 (1+u)*(1+v)*(2+ell)-2, [u, v, ell])
A0, x, width = S.symbols("A0 x width", positive=True)
primitive = x*(S.Rational(5, 2)+S.log(A0)-S.Rational(3, 2)*S.log(x))
zero("log-positive branch antiderivative", S.diff(primitive, x), 1+S.log(A0)-S.Rational(3, 2)*S.log(x))
zero("log primitive limit at zero", S.limit(primitive, x, 0, dir="+"))
threshold = A0**S.Rational(2, 3)
zero("log integral at branch threshold", primitive.subs(x, threshold), S.Rational(5, 2)*threshold)
zero("positive-log branch integral",
     primitive.subs(x, width), width*(S.Rational(5, 2)+S.log(A0*width**(-S.Rational(3, 2)))))
zero("cross-threshold log integral",
     primitive.subs(x, threshold)+width-threshold, width+S.Rational(3, 2)*threshold)
zero("cross-threshold upper slack",
     S.Rational(5, 2)*width-(width+S.Rational(3, 2)*threshold),
     S.Rational(3, 2)*(width-threshold))
zero("dimensionless log argument after strip substitution",
     (2*E/M**2)*delta**(-S.Rational(3, 2)),
     2*E*M*2**(-3*J)*((1+r)*logfactor/eps)**S.Rational(3, 2))
t = S.symbols("t", positive=True)
zero("log factor elementary tangent bound derivative",
     S.diff(t-1-S.log(t), t), (t-1)/t)
zero("log factor elementary tangent bound base", (t-1-S.log(t)).subs(t, 1))
zero("log grouping slack", S.Rational(3, 2)*(u+v)-(u+S.Rational(3, 2)*v), u/2)
L = 2+ell
final_slack = 3*L*(1+w)-(S.Rational(5, 2)+3*(L-1)+S.Rational(3, 2)*w)
zero("final logarithm budget slack", final_slack, S.Rational(1, 2)+(S.Rational(9, 2)+3*ell)*w)
nonnegative_poly("logarithm budget has positive slack", final_slack, [ell, w])
zero("receiver factor cancellation in instantaneous cost",
     2**(-3*J)*M**4*(r*Dc/M**2)*delta*logfactor,
     2**(-J)*eps*r/(1+r)*Dc)
zero("receiver fraction bound slack", 1-r/(1+r), 1/(1+r))
zero("small strip fee limit", S.limit(eps*(1-S.log(eps)), eps, 0, dir="+"))
zero("small strip fee derivative", S.diff(eps*(1-S.log(eps)), eps), -S.log(eps))
zero("original fractions retained", S.Rational(1, 48)+S.Rational(1, 96)+S.Rational(1, 96), S.Rational(1, 24))

# One contiguous interval (possibly empty) per three-cell birth band.
patterns = [a for a in itertools.product((0, 1), repeat=3) if a != (1, 0, 1)]
fact("only one-interval-per-band patterns are used", len(patterns) == 7,
     "The disconnected 101 gate is excluded; no arbitrary within-band variation claim.")
mask_count = prefix_count = 0
for bands in range(1, 5):
    birth_cells = 3*bands
    total_cells = birth_cells+3
    terminal_peak = 2**(bands+2)
    source_cap = Fraction(terminal_peak, 4)
    peaks = [2**min(k//3, bands) if k <= birth_cells else terminal_peak
             for k in range(total_cells+1)]
    actual = [Fraction((-1)**k * peaks[k]**3, 5) for k in range(total_cells+1)]
    decay = [Fraction(k+2, k+3) for k in range(total_cells)]
    force = [actual[k+1]-decay[k]*actual[k] for k in range(total_cells)]
    for blocks in itertools.product(patterns, repeat=bands):
        mask_count += 1
        mask = tuple(a for block in blocks for a in block)+(0, 0, 0)
        selected = Fraction(0)
        endpoint_sum = -mask[0]*actual[0]
        direct = selected-mask[0]*actual[0]
        assert endpoint_sum == direct
        assert abs(direct) <= Fraction(128, 7)*min(peaks[0], source_cap)**3
        prefix_count += 1
        for k in range(total_cells):
            selected = decay[k]*selected+mask[k]*force[k]
            next_gate = mask[k+1] if k+1 < total_cells else 0
            endpoint_sum = decay[k]*endpoint_sum+(mask[k]-next_gate)*actual[k+1]
            direct = selected-next_gate*actual[k+1]
            assert direct == endpoint_sum
            assert abs(direct) <= Fraction(128, 7)*min(peaks[k+1], source_cap)**3
            prefix_count += 1
fact("contractive endpoint and envelope diagnostics", (mask_count, prefix_count) == (2800, 43414),
     "Exact scalar propagators, nonzero initial state, signed forcing, common endpoints and high unselected future forcing; not NS realization.")
cycles = 64
toy_actual = [Fraction((-1)**k) for k in range(2*cycles+1)]
toy_selected = sum((toy_actual[k+1]-toy_actual[k]) for k in range(2*cycles)
                   if toy_actual[k+1] > toy_actual[k])
fact("arbitrary oscillating gates are not covered", toy_selected == 2*cycles,
     "A one-band abstract contraction with many selected positive increments accumulates 128 while full states stay bounded by 1. This is not an NS counterexample.")
zero("energy-peak logarithm is dimensionless", -1+1)
zero("effective receiver factor is dimensionless", 2+0-2)
zero("layer width scales as time", -2*1-0-0, -2)
zero("endpoint vorticity cube scaling", 3*1, 3)
zero("absolute layer cost scales like Dc", 3+1-2+0, 2)
zero("time integrated layer cost is invariant", 2-2)

parser = argparse.ArgumentParser()
parser.add_argument("--output", type=Path, default=Path(__file__).with_name("exact-terminal-strip-checks.json"))
args = parser.parse_args()
result = {"kind": "retrospective internal exact diagnostics", "date": "2026-12-02 Asia/Shanghai",
          "python": sys.version.split()[0], "sympy": S.__version__, "checks_passed": len(checks),
          "checks": checks, "finite_linear_diagnostics": {"allowed_masks": mask_count, "prefixes": prefix_count},
          "not_certified": ["Actual NS dynamics or mild regularity", "General heat inequality", "Full transport middle layer",
                            "Original Pc/48 closure", "Complete Lean proof", "Root debt settlement"]}
args.output.write_text(json.dumps(result, ensure_ascii=False, indent=2)+"\n", encoding="utf-8")
print(json.dumps({"checks_passed": len(checks), "allowed_masks": mask_count, "prefixes": prefix_count}))
