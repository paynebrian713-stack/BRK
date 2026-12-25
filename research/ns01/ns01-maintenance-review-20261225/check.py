"""Finite checks for the time inequalities in proof.md (Python 3, SymPy)."""

from itertools import product

import sympy as sp


def check_convexity():
    x = sp.Symbol("x", nonnegative=True)
    g = sp.sqrt(1 + x / 2) * sp.exp(-x)
    quotient = 1 - 1 / (x + 2) - 1 / (4 * (x + 2) ** 2)
    assert sp.simplify(g.diff(x, 2) / g - quotient) == 0
    assert quotient.subs(x, 0) == sp.Rational(7, 16)
    assert sp.simplify((1 + 2 * sp.sqrt(x)) ** 2 - (1 + x / 2)) == (
        4 * sp.sqrt(x) + 7 * x / 2
    )


def check_windows():
    # g is constant on successive dyadic annuli and the final core.
    # On each annulus [lo, hi], its primitive is D(h) = c*h + b.
    edges = [sp.Rational(1, 2**k) for k in range(5)]
    cases = 0
    for levels in product([0, 1, 5], repeat=len(edges)):
        integral = levels[-1] * edges[-1]
        energy = levels[-1] ** 2 * edges[-1]
        price = levels[-1] * sp.sqrt(edges[-1])
        first = second = sp.S.Zero
        for j in reversed(range(len(edges) - 1)):
            hi, lo = edges[j], edges[j + 1]
            c = levels[j]
            b = integral - c * lo
            first += 2 * c * (sp.sqrt(hi) - sp.sqrt(lo))
            first += 2 * b * (1 / sp.sqrt(lo) - 1 / sp.sqrt(hi))
            second += c**2 * (hi - lo) + 2 * c * b * sp.log(hi / lo)
            second += b**2 * (1 / lo - 1 / hi)
            energy += c**2 * (hi - lo)
            integral += c * (hi - lo)
            price += c * sp.sqrt(hi - lo)
        # Analytic integration on each bin, followed by 40-digit comparisons.
        assert (2 * price - first).evalf(40) >= 0
        assert (4 * energy - second).evalf(40) >= 0
        if levels[:-1] == (0, 0, 0, 0):
            # A single pulse contributes to every larger, nested window.
            assert sp.simplify(second - energy * (1 - edges[-1])) == 0
        cases += 1
    return cases


def check_truncation():
    L, d, s = sp.symbols("L d s", positive=True)
    bound = sp.integrate(sp.exp(s - L), (s, 0, L - d))
    assert sp.simplify(bound - sp.exp(-d) + sp.exp(-L)) == 0
    assert sp.simplify(sp.exp(-d).subs(d, 4 * sp.log(L)) - L**-4) == 0
    assert 2 * sp.Rational(3, 2) / 4 == sp.Rational(3, 4)


def check_joint_drift():
    radius, scale = sp.symbols("r scale", positive=True)
    a, m, ur, qy, qyy = sp.symbols("a m ur qy qyy", real=True)
    qt = qyy + m * qy / scale
    physical = scale**2 * qt + scale * a * radius * qy
    physical += (ur + 1 / radius) * scale * qy - scale**2 * qyy
    assert sp.simplify(physical - scale * qy * (m + a * radius + ur + 1 / radius)) == 0
    assert sp.simplify((m / scale)**2 * scale**2 - m**2) == 0
    assert sp.Rational(1, 2) / sp.Rational(3, 4)**3 < 2
    cases = 0
    for r, true, new in product([sp.Rational(1, 2), 1, 2], range(-8, 5), range(-8, 5)):
        debit = sp.Rational(1, r**2)
        joint = r * min(max(-true - debit, 0), max(-new - debit, 0))
        assert r * (-true - debit) <= joint + r * abs(true - new)
        cases += 1
    return cases


if __name__ == "__main__":
    check_convexity()
    total = check_windows()
    check_truncation()
    pairs = check_joint_drift()
    print(f"Convex minorant, {total} dyadic profiles and terminal truncation passed.")
    print(f"Clock transformation and {pairs} joint velocity pairs passed.")
