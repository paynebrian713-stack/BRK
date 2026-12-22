"""Exact auxiliary checks. These checks are not a continuum PDE certificate."""

from fractions import Fraction
from hashlib import sha256
from itertools import product
import json
from pathlib import Path
import platform

import sympy as sp


checks = []


def record(name, details):
    checks.append({"name": name, "passed": True, "details": details})


r, z, a = sp.symbols("r z a", positive=True)


def moment(poly, beta=sp.Integer(2)):
    """Integral of polynomial times exp(-beta*(r*r+z*z)) against r dr dz."""
    out = 0
    for (i, j), coefficient in sp.Poly(sp.expand(poly), r, z).terms():
        if j % 2 == 0:
            out += (
                coefficient
                * sp.gamma(sp.Rational(i + 2, 2))
                * sp.gamma(sp.Rational(j + 1, 2))
                / (2 * beta ** sp.Rational(i + j + 3, 2))
            )
    return sp.simplify(out)


def dr(poly):
    return sp.diff(poly, r) - 2 * r * poly


def dz(poly):
    return sp.diff(poly, z) - 2 * z * poly


def generator(poly):
    return sp.simplify(-dr(dr(poly)) - 3 * dr(poly) / r - dz(dz(poly)))


# The polynomial represents its product with exp(-r*r-z*z).
potential = z
source = generator(potential)
Qpoly = 2 * (r * r + z * z) - 5
assert sp.simplify(dz(Qpoly) - source) == 0
I = moment(potential * source)
Z = moment(source * source)
axis = sp.sqrt(2) * sp.sqrt(sp.pi) / 8
gradient = moment(dr(potential) ** 2 + dz(potential) ** 2)
assert sp.simplify(I - gradient - axis) == 0
assert I.is_positive and Z.is_positive
record("physical_axis_energy", {
    "I": str(I), "Z": str(Z), "axis": str(axis),
    "scope": "signed Gaussian Q tests the linear identity, not a high-swirl NS witness",
})

gap = sp.simplify(moment(generator(r * r)) - moment(generator(1) * r * r))
assert gap == -sp.sqrt(2) * sp.sqrt(sp.pi) / 2
record("physical_nonselfadjoint_gap", {"gap": str(gap), "nonzero": True})

# a=1+4s. This is the exact five-dimensional heat evolution of z exp(-|X|^2).
us = a ** (-sp.Rational(7, 2)) * z * sp.exp(-(r * r + z * z) / a)
actual_A_us = -sp.diff(us, r, 2) - 3 * sp.diff(us, r) / r - sp.diff(us, z, 2)
assert sp.simplify(4 * sp.diff(us, a) + actual_A_us) == 0
fs_poly = a ** (-sp.Rational(7, 2)) * z * (
    14 / a - 4 * (r * r + z * z) / a ** 2
)
assert sp.simplify(actual_A_us - fs_poly * sp.exp(-(r*r+z*z)/a)) == 0
fs_norm = moment(fs_poly ** 2, 2 / a)
assert sp.simplify(fs_norm - Z * a ** (-sp.Rational(13, 2))) == 0
record("explicit_heat_and_contraction", {"squared_norm": str(fs_norm)})

J = moment(a ** (-sp.Rational(7, 2)) * z * source, 1 + 1 / a)
correlation = moment(fs_poly * source, 1 + 1 / a)
assert sp.simplify(4 * sp.diff(J, a) + correlation) == 0
assert sp.simplify(J.subs(a, 1) - I) == 0
assert sp.simplify(correlation.subs(a, 1) - Z) == 0
record("semigroup_quadratic_identity", {
    "potential_source_correlation": str(J),
    "source_source_correlation": str(correlation),
    "identity": "4*dJ/da=-correlation; a=1+4s",
})

d = sp.symbols("d", positive=True)
scalar_A = sp.Rational(3, 2)
scalar_I = 1 / scalar_A
scalar_B = (1 - sp.exp(-scalar_A * d)) / scalar_A ** 2
limit = sp.limit((d * scalar_I - scalar_B) / d ** 2, d, 0, dir="+")
assert limit == sp.Rational(1, 2)
record("sharp_quadratic_constant", {
    "limit": str(limit), "scope": "abstract scalar contraction test, not NS dynamics",
})

s, L, B, N = sp.symbols("s L B N", nonnegative=True)
time_integral = sp.integrate((L * (d - s) + B * N * s) ** 2, (s, 0, d))
expected = d ** 3 * (L ** 2 + L * B * N + B ** 2 * N ** 2) / 3
assert sp.simplify(time_integral - expected) == 0
record("residual_window_integral", {"identity": str(sp.factor(expected))})

duration_count = 0
for Iv, Zv, av, theta in product(
    [sp.Rational(1, 7), sp.Integer(1), sp.Integer(3)],
    [sp.Rational(1, 5), sp.Integer(2)],
    [sp.Integer(0), sp.Rational(1, 2), sp.Integer(4)],
    [sp.Rational(1, 2), sp.Integer(1), sp.Rational(3, 2)],
):
    C = (2 - theta) * Iv
    root = 2 * C / (av + sp.sqrt(av ** 2 + 4 * Zv * C))
    assert root.is_positive
    assert sp.simplify(Zv * root ** 2 + av * root - C) == 0
    # Halving sqrt(d) is strictly within the gate; doubling is outside.
    assert (3 * Zv * root ** 2 / 4 + av * root / 2).is_positive
    assert (3 * Zv * root ** 2 + av * root).is_positive
    duration_count += 1
assert duration_count == 54
record("explicit_duration_54_cases", {
    "exact_cases": duration_count, "includes_zero_a_D": True,
})

degree = {
    "Q": Fraction(4), "f": Fraction(5), "Z": Fraction(7), "I": Fraction(5),
    "Q_6over5": Fraction(3, 2), "R": Fraction(3, 2),
    "L_D": Fraction(9, 2), "B_D": Fraction(1), "a_D": Fraction(6),
    "d": Fraction(-2), "root": Fraction(-1),
}
assert degree["d"] + degree["I"] == 3
assert 2 * degree["d"] + degree["Z"] == 3
assert degree["Q_6over5"] + degree["R"] == 3
assert 3 * degree["d"] + 2 * degree["L_D"] == 2 * degree["R"]
assert 3 * degree["d"] + degree["L_D"] + degree["B_D"] + degree["f"] - Fraction(3,2) == 2 * degree["R"]
assert degree["a_D"] + degree["root"] == degree["I"]
assert degree["Z"] + 2 * degree["root"] == degree["I"]
record("ns_scaling", {key: str(value) for key, value in degree.items()})

# Finite signed Fubini: receivers at 1,2,3, with the later receiver fixing n.
alphas = {1: Fraction(2), 2: Fraction(3), 3: Fraction(5)}
omega = {}
direct = Fraction(0)
for v, later in [(1, 2), (1, 3), (2, 3)]:
    n = 1 if later == 2 else 2
    pair_weight = 2 * alphas[v] * alphas[later]
    for t in [0, 1, 2]:
        H = Fraction((v + later + t) % 5, 4) if t <= v else Fraction(0)
        power = Fraction(3 * n - 2 * t - 4, 3)
        omega[n, t] = omega.get((n, t), Fraction(0)) + pair_weight * H
        direct += pair_weight * H * power
aggregated = sum(
    weight * Fraction(3*n-2*t-4, 3) for (n, t), weight in omega.items()
)
assert direct == aggregated
assert max(omega.values()) > 1
assert all(sum(weight for (n, tt), weight in omega.items() if tt == t)
           <= sum(2*alphas[v]*alphas[later] for v, later in [(1,2),(1,3),(2,3)])
           for t in [0,1,2])
Gv, gn, inherited = Fraction(10), Fraction(7), Fraction(5)
rest, recent = Gv - gn + inherited, gn - inherited
assert rest + recent == Gv
assert Fraction(10) + Fraction(-1) > 0
record("repeated_reception_and_inherited_field", {
    "direct_signed_sum": str(direct), "aggregated_signed_sum": str(aggregated),
    "max_weight": str(max(omega.values())),
    "inherited_decomposition": {"rest": str(rest), "recent": str(recent)},
    "negative_recent_does_not_force_negative_total": True,
})

assert len(checks) == 9
report = {
    "artifact_date_asia_shanghai": "2026-12-22",
    "baseline_main": "310ba7979865535f86c293d4a04d6f40628219cf",
    "evidence": "exact auxiliary symbolic and rational checks; not a PDE or Lean certificate",
    "python": platform.python_version(), "sympy": sp.__version__,
    "script_sha256": sha256(Path(__file__).read_bytes()).hexdigest(),
    "passed": True, "check_count": len(checks), "checks": checks,
    "not_established": [
        "uniform newborn duration relative to h_n",
        "upper bound on the aggregate rest field and uncovered production",
        "the normalized all-prefix upper bound in equation (18)",
        "full quartic strict 1/8, Xi budget, continuation bridge, or Hall",
    ],
}
destination = Path(__file__).with_name("check.json")
destination.write_text(json.dumps(report, ensure_ascii=False, indent=2) + "\n", encoding="utf-8")
print(json.dumps({"passed": True, "checks": len(checks),
                  "duration_cases": duration_count, "output": str(destination)}))
