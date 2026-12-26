"""Post hoc identities and finite analogues. These tests do not solve the PDE."""

from fractions import Fraction as F
from itertools import product
from math import sqrt
from random import Random

import sympy as sy


def symbolic():
    r, eps = sy.symbols("r eps", positive=True)
    x, dx, dz = sy.symbols("x dx dz", real=True)
    chi = sy.Function("chi")(r)
    phi_prime = chi * r**-5
    assert sy.simplify(sy.diff(phi_prime, r)+3*phi_prime/r -
                       (sy.diff(chi, r)*r**-5-2*chi*r**-6)) == 0
    # Radial adjoint in the physical measure.
    p, a, b = [sy.Function(k)(r) for k in ("p", "a", "b")]
    flux = r*(p*a.diff(r)-a*p.diff(r))+2*p*a
    assert sy.simplify(r*p*(a.diff(r, 2)+3*a.diff(r)/r) -
                       r*a*(p.diff(r, 2)-p.diff(r)/r)-flux.diff(r)) == 0
    assert sy.simplify(r*(r*b)**4*phi_prime-chi*b**4) == 0
    # Chain rule and regularized nonnegative sink for Gamma^4.
    grad = dx**2 + dz**2
    defect = sy.diff(x**4, x, 2)*grad
    assert sy.simplify(defect-12*grad*(x**4+eps*x**2)/(x**2+eps)) == 0
    assert sy.simplify((r*x)**4/r**4-x**4) == 0
    print("Radial adjoint, flux, fourth power and absorption", sy.__version__)


def outward():
    count = repeat = splits = 0
    # A discrete radial test with discrete hops.
    # x is in units R. A unit inward hop is one reading.
    for steps in product((-1, 0, 1), repeat=7):
        path = [0]
        for step in steps:
            path.append(path[-1]+step)
        lo = min(path)
        path = [x-lo+1 for x in path]
        phi = lambda r: min(1, max(0, r-1))
        rho = path[0]
        for q in (1, 16, 32, 80, 256):
            fuel = F(q, rho**4)
            used = hits = 0
            for start, end in zip(path, path[1:]):
                delta = phi(end)-phi(start)
                used += max(0, delta)
                if delta < 0 and 1+used <= fuel:
                    hits += 1
            assert rho**4*hits <= q
            repeat += hits >= 2
            splits += 0 < hits < sum(phi(j) < phi(i)
                                      for i, j in zip(path, path[1:]))
            count += 1
    assert repeat and splits
    print("Outward tests, repeated eligible, partly screened", count, repeat, splits)


def amplitudes():
    count = smaller = larger = 0
    # Three incoming paths of mass 1/4, one missing path.
    for g in product(range(-2, 3), repeat=3):
        for cut in product((0, 1), repeat=3):
            x = F(sum(g), 4)
            c = F(sum(a*b for a, b in zip(g, cut)), 4)
            assert c**4 <= F(sum(a**4*b for a, b in zip(g, cut)), 4)
            err = x**4-(x-c)**4
            assert err == 4*x**3*c - 6*x*x*c*c + 4*x*c**3 - c**4
            assert err**2 <= 64*2**4*(x*x*c*c+c**4)
            smaller += err < 0
            larger += err > c**4
            count += 1
    assert smaller and larger
    print("Mixtures, increased readings on removal, errors above c^4",
          count, smaller, larger)


def matrix_kernel():
    rng = Random(26)
    count = 0
    for _ in range(150):
        m = [rng.randrange(8) for _ in range(9)]
        # A finite signed kernel with restricted inputs and outputs.
        k = [[rng.randrange(-7, 8) if rng.random() < 0.4 else 0
              for _ in m] for _ in range(7)]
        row = max(sum(map(abs, r)) for r in k)
        col = max(sum(map(abs, c)) for c in zip(*k))
        assert sum(sum(a*b for a, b in zip(r, m))**2 for r in k) <= (
            row*col*sum(x*x for x in m))
        count += 1
    print("Restricted Schur tests", count)

def density_flux():
    rng = Random(246)
    radii = (1, 2, 3, 4)
    phi = [(1-F(1, r**4))/4 for r in radii]
    quartic = lambda p: sum(v*F(1, r**4) for v, r in zip(p, radii))
    failures = 0
    for _ in range(320):
        p = [F(rng.randrange(1, 7)) for _ in radii]
        inner = [x if i < 2 else F(0) for i, x in enumerate(p)]
        top = quartic(p)
        reserve = sum(w*x for w, x in zip(phi, inner))/top
        pos = neg = naive = F(0)
        for _ in range(9):
            perm = rng.sample(range(4), 4)
            factors = [F(rng.randrange(1, 5), 4) for _ in radii]
            # Conservative permutation followed by destination absorption.
            actual = quartic(p)
            top = max(actual, top)
            pn, inn = [F(0)]*4, [F(0)]*4
            for i, j in enumerate(perm):
                delta = phi[j]-phi[i]
                neg += max(-delta, 0)*inner[i]/top
                pos += max(delta, 0)*p[i]/actual
                naive -= delta*inner[i]/actual
                pn[j] = factors[j]*p[i]
                inn[j] = factors[j]*inner[i]
            p, inner = pn, inn
            assert all(0 <= a <= b for a, b in zip(inner, p))
            assert neg <= reserve+pos
        failures += naive > reserve
    # Counting with instantaneous V instead of its maximum can overcharge.
    assert failures > 0
    print("Absorbing histories and failures of naive telescoping", 320, failures)


def signed_future():
    rng = Random(713)
    def k(x, y):
        return 2*sum(x[i]*max(0, sum(y[i][i+2:])) for i in range(len(x)))
    changed = 0
    for _ in range(3000):
        x = [rng.randint(-6, 6) for _ in range(8)]
        xs = [a if rng.random() < .8 else 0 for a in x]
        orig = [list(x) for _ in x]
        other = [[a+rng.randint(-3, 3) for a in x] for _ in x]
        error = abs(k(x, orig)-k(xs, other))
        pairs = [(i, j) for i in range(len(x)) for j in range(i+2, len(x))]
        norm2 = lambda f: sum(f(i, j)**2 for i, j in pairs)
        b1 = norm2(lambda i, j: x[i]-xs[i])*norm2(lambda i, j: x[j])
        b2 = norm2(lambda i, j: xs[i])*norm2(lambda i, j: orig[i][j]-other[i][j])
        assert error <= 2*(sqrt(b1)+sqrt(b2))+1e-8
        changed += error > 0
    print("Signed two-time replacements, changed values", 3000, changed)


def allocation():
    count = unusable = 0
    for rev, lam, cost, gain in product(range(7), [F(0), F(1, 2), F(1)],
                                        range(6), range(6)):
        retained = (1-lam)*rev
        slack = cost+retained
        balance = gain-slack
        free = min(retained, max(0, -balance))
        assert 0 <= free <= rev
        assert balance+free <= max(0, balance)
        if balance >= 0 or lam == 1:
            assert free == 0
        unusable += rev > 0 and free == 0
        count += 1
    print("Budget cases and positive reverse terms not credited", count, unusable)
    # Exponents in units of H0, using epsilon L, Lambda, log(mathcal L) <= H0.
    theta1, theta2, h, tau = -127, -126, -32, -48
    assert (theta1+h)/2-tau <= -31
    assert (theta2-h)/2 <= -47
    assert 2 + 4 - 16 < 0
    assert -128-tau+8+2 < 0
    assert 2+4+tau-h < 0
    assert 450*64 > 7*4096 and 1474*3 > 4096
    print("Exponent margins and old ledger coefficients OK")


def inward():
    # In units of the receiver radius. Threshold event from returns (J6).
    tested = retained = low_motion = far = 0
    for n in (12, 16, 24, 48):
        for a, o, i, end in product(range(1, 101), range(0, 91, 3),
                                    range(0, 18, 2), (1, 2)):
            tested += 1
            if a**4*(1+o) <= n**5:
                continue
            retained += 1
            assert a+1+o > n
            if 4*i <= n:
                low_motion += 1
                # Z >= a+O-I-end by the reverse radial equation.
                assert 2*(a+o-i-end) >= n
                if a >= 2*n:
                    far += 1
                    assert 2*(a+o-i-end) >= a
    assert low_motion > 0 and far > 0
    print("Radial comparisons, retained, low motion, distant",
          tested, retained, low_motion, far)


if __name__ == "__main__":
    symbolic()
    outward()
    inward()
    amplitudes()
    matrix_kernel()
    density_flux()
    signed_future()
    allocation()
