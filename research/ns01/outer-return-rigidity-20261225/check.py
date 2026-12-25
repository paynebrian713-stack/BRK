"""Finite retrospective checks. No singular flow is simulated or certified."""

from fractions import Fraction as F
from itertools import product
from random import Random

import sympy as sp


def select_prefix():
    """Integer form of (S5), alpha = number of marks / (2 * total price)."""
    count = suffixes = 0
    for n in range(1, 7):
        for word in product(product((0, 1), (1, 3, 13)), repeat=n):
            p = sum(e for e, _ in word)
            if not p:
                continue
            b = sum(w for _, w in word)
            value = best = 0
            root = None
            for k, (e, w) in enumerate(word):
                value += 2*b*e - p*w
                if value > best:
                    best, root = value, k
            assert value == p*b and best >= value
            assert word[root][0] and 2*(root+1) >= p
            hits = cost = 0
            for k, (e, w) in enumerate(reversed(word[:root+1]), start=1):
                hits += e
                cost += w
                assert 2*b*hits >= p*cost >= p*k
                assert p*cost <= 2*b*k
                suffixes += 1
            count += 1
    return count, suffixes


def moving_centers():
    """Test counting of indices and centers, including both truncated ends."""
    rng = Random(1271)
    n, m = 23, 53
    starts = [rng.randrange(1, 20) for _ in range(n)]
    masses = [[rng.randrange(21) for _ in range(n)] for _ in range(m)]
    checks = 0
    for R, D in product((1, 2, 4), (1, 2, 5)):
        past = 3*R**2
        counts = [0]*m
        for i in range(m):
            for h in range(max(0, i-past), min(m, i+D+2)):
                counts[h] += 1
                centers = list(range(n))
                rng.shuffle(centers)
                for weight in (1, 4, 11):
                    # Integer l, m_P with w_P^2 = m_P/l. Clear the dl/l factor.
                    l = weight
                    got = sum(
                        F(starts[k], l*l) * F(l, starts[k]) *
                        sum(masses[h][(centers[k]+u) % n] for u in range(-R, R+1))
                        for k in range(n)
                    )
                    assert got == F((2*R+1)*sum(masses[h]), l)
                    checks += 1
        assert max(counts) <= past + D + 2
    # A map which sends every center to a single point breaks the identity.
    test = [1]+[0]*(n-1)
    assert sum(test[c] for c in [0]*n) != sum(test)
    return checks


def reversal():
    """Compare the actual derivative of the clipped function with (L1)."""
    c = F(1, 4)

    def y(a, d):
        cap = min(c, (a+d)/2)
        return min(a, cap) - min(d, cap)

    checks = 0
    for a, d, p in product(range(13), range(13), (1, 3, 11)):
        a, d = F(a, 16), F(d, 16)
        if a == c or d == c or a+d == 2*c:
            continue
        slope = -c - p
        ap, dp = slope*(a > 0), -slope*(d > 0)
        if min(a, d) >= c:
            lam = 0
        elif a+d < 2*c:
            lam = F(int(a > 0)+int(d > 0), 2)
        elif a < c:
            lam = int(a > 0)
        else:
            lam = int(d > 0)
        eps = F(1, 10**5)
        deriv = (y(a+eps*ap, d+eps*dp) - y(a-eps*ap, d-eps*dp))/(2*eps)
        assert deriv == lam*slope
        actual = deriv + F(1, 2)+p-y(a, d)**2/c
        for out in (F(p, 3), F(p)):
            terms = ((1-lam)*out, (1-lam)*(p-out), F(1, 2)-lam*c-y(a, d)**2/c)
            assert min(terms) >= 0 and actual == sum(terms)
            checks += 1
    return checks


def slack():
    count = 0
    for w, q, v, r, d in product(range(7), repeat=5):
        balances = (q-v, r-d)
        exact = sum(balances) - w
        upper = sum(max(b, 0) for b in balances)
        assert upper - exact == w + sum(max(-b, 0) for b in balances)
        count += 1
    return count


def kernels():
    r, t, z, m, k, W, G, U, lam = sp.symbols("r t z m k W G U lam", positive=True)
    # Exact scaling of the signed density. U is the signed radial speed ratio.
    rr = lam/(k*m)
    raw = (-m*U/rr - rr**-2)*W**2 - (m*sp.sqrt(k)*G)**2/4
    limit = sp.simplify(raw/(k*m**2))
    assert sp.simplify(limit - ((-U/lam-k/lam**2)*W**2-G**2/4)) == 0
    # A bounded-on-strips shear: without recurrent bounds the ancient
    # scalar heat solution need not be constant.
    shear = sp.exp(-t)*sp.sin(z)
    assert sp.simplify(sp.diff(shear, t)-sp.diff(shear, z, 2)) == 0
    assert shear.subs({z: sp.pi/2, t: -4}) > 1
    # Derivative estimate exponent and its borderline for a linear heat solution.
    assert -1 - F(5, 2) + F(6, 2) == F(-1, 2)
    assert -1 - F(5, 2) + F(7, 2) == 0
    # Work with the five-dimensional Newtonian kernel times |S^4|.
    phi = 1/(3*r**3)
    chi = sp.Function("chi")(r)
    assert sp.simplify(sp.diff(phi, r, 2) + 4*sp.diff(phi, r)/r) == 0
    assert sp.simplify(-sp.diff(r**4*chi*sp.diff(phi, r), r)-sp.diff(chi, r)) == 0
    # For g=2s and U=s^2, Delta U=partial_s g. At the origin,
    # the radial inner integral must be negative. Use <s^2> = r^2/5.
    for degree in range(2, 9):
        cutoff = (1-r**2)**degree
        direct = sp.integrate(-2*r*cutoff/5, (r, 0, 1))
        via_velocity = sp.integrate(sp.diff(cutoff, r)*r**2/5, (r, 0, 1))
        assert direct == via_velocity < 0
    # The meridional-minus-ball error has a geometric shell majorant.
    assert sum(F(2**(4*j), 2**(5*j)) for j in range(40)) < 2
    return 7


if __name__ == "__main__":
    print("SymPy", sp.__version__)
    print("prefix words and suffixes", select_prefix())
    print("moving-center counts", moving_centers())
    print("reverse splits", reversal())
    print("slack identities", slack())
    print("scaling, shear, heat and Hodge signs, cutoff cases", kernels())
