"""Finite checks only. Run with Python 3, without -O. No NS evolution is simulated."""
from fractions import Fraction as F
from math import cos, exp, fsum, isclose, log, pi, sin, sqrt, tanh
from random import Random

if not __debug__:
    raise RuntimeError("Run without -O")

rng = Random(261226)
z = F(0)
one = F(1)


def integer(n=80):
    return rng.randrange(1, n + 1)


def close(a, b):
    return isclose(a, b, rel_tol=1e-10, abs_tol=1e-12)


def prob(n):
    w = [integer() for _ in range(n)]
    return [F(v, sum(w)) for v in w]


def quadrature(n, offsets):
    # r = rho = D = l = k = 1. Common positive constant omitted.
    radial = []
    for i in range(n):
        u = (i + 0.5) / (2*n)
        v = u*u
        angles = [(j + 0.5)*pi/n for j in range(n)]
        val = fsum(sin(a)**2 * exp(-v*(2 - 2*cos(a))) for a in angles)
        radial.append((v, u*u*val*pi/(n*n)))

    def potential(p):
        return fsum(weight*exp(-v*p*p) for v, weight in radial)

    return [potential(d+2) - 2*potential(d) + potential(d-2) for d in offsets]


def entropy_and_pairing():
    pos = neg = 0
    for _ in range(360):
        left, right = prob(7), prob(7)
        # Six hit cells, a seventh cell reserved for death or no hit.
        pre = post = good = bad = aligned = direct = z
        for a, b in list(zip(left, right))[:-1]:
            x = (a-b)/(a+b)
            pre += x*x*(a+b)
            assert (a-b)*log(a/b) + 1e-14 >= 2*(a-b)**2/(a+b)
            kernel = prob(9)
            # Four folded cells with two sides each. Last atom is death.
            for p, q in zip(kernel[:4], kernel[4:8]):
                y = (p-q)/(p+q)
                om = (p+q)*(a+b)
                h = F(integer(), 10)
                post += om*y*y
                direct += h*(a-b)*(p-q)
                good += h*om*max(z, x*y)
                bad += h*om*max(z, -x*y)
                aligned += om*max(z, x*y)
                both = (p-q)*log(p/q) + (q-p)*log(q/p)
                assert both + 1e-14 >= 4*y*y*(p+q)
        loss = F(integer(), 500)
        assert direct-loss == good-bad-loss
        assert aligned**2 <= pre*post and max(pre, post) <= 2
        assert 2*aligned <= pre+post
        pos += direct > loss
        neg += direct < loss
    assert pos and neg
    # First imbalance in one cell, terminal imbalance in another.
    x, y = [F(1, 2), z], [z, F(-1, 3)]
    assert sum(v*v for v in x)*sum(v*v for v in y) > 0
    assert sum(a*b for a, b in zip(x, y)) == 0
    print("360 signed first-hit laws, both-side entropy, disjoint support.", pos, neg)


def split_and_cost():
    for _ in range(720):
        field = F(integer(), integer())
        level = F(integer(), integer())
        gate = rng.randrange(2)
        high = gate*max(z, field-level)
        low = field-high
        assert low == (min(field, level) if gate else field)
        assert not gate or low*low <= level*field
        # Variable affine stretch. Exact weighted minimum for endpoint shift.
        lengths = prob(6)
        a = [F(integer(10), integer(10)) for _ in lengths]
        Q = sum(dt*r**4 for dt, r in zip(lengths, a))
        dz = F(integer(), integer())
        phi = [a[-1]**2*dz*r*r/Q for r in a]
        assert sum(dt*r*r*p for dt, r, p in zip(lengths, a, phi)) == a[-1]**2*dz
        cost = sum(dt*p*p for dt, p in zip(lengths, phi))
        assert cost == dz**2*a[-1]**4/Q
        pert = [F(integer(), integer()) for _ in lengths]
        pert[-1] -= (sum(dt*r*r*p for dt, r, p in zip(lengths, a, pert))
                     / (lengths[-1]*a[-1]**2))
        assert sum(dt*(p+q)**2 for dt, p, q in zip(lengths, phi, pert)) >= cost
    print("720 high/low splits and weighted midpoint minimizers.")


def shared():
    signs = [0, 0, 0]
    for _ in range(600):
        # Four unhit cells per side, four hit cells and one failure.
        L, R = prob(9), prob(9)
        c = [min(a, b) for a, b in zip(L[:4], R[:4])]
        a = sum(abs(p-q) for p, q in zip(L[:8], R[:8]))
        A = sum((p-q)**2/(p+q) for p, q in zip(L[:8], R[:8]))
        assert a*a <= 2*A and a <= 2
        common = c+[-w for w in c]
        total = L[:4]+[-w for w in R[:4]]
        for x, y in zip(L[4:8], R[4:8]):
            kernel = prob(9)
            for i, p in enumerate(kernel[:8]):
                total[i] += (x-y)*p
        assert sum(abs(v-w) for v, w in zip(total, common)) <= a

        # Any even decreasing potential obeys (19).
        def H(w):
            return one/(1+w*w)

        k = F(integer(12), 3)
        d = F(integer(48)-24, 3)
        u = F(integer(16), 4)

        def indicator_read(w):
            return H(w-d-k)-H(w-d+k)

        def kap(h):
            return H(u-h)-H(u+h)

        p = indicator_read(-u) - indicator_read(u)
        assert p == -kap(k+d)-kap(k-d)
        if abs(d) <= k:
            assert p <= 0
            signs[0] += 1
        else:
            assert p <= kap(abs(d)-k)
            signs[1 + int(p > 0)] += 1
        # Coarea layers on 16 cells. Center is strictly inside cell m.
        row = [integer(8) for _ in range(16)]
        m = integer(16)-1
        outside = 0
        for h in range(1, 9):
            for i, val in enumerate(row):
                if val < h:
                    continue
                j = i
                while j != m and row[j] >= h:
                    j += 1 if j < m else -1
                outside += row[j] < h
        assert outside == sum(val-min(row[min(m, i):max(m, i)+1])
                              for i, val in enumerate(row))
    assert all(signs)
    print("600 shared distributions, gap signs and layer checks.", signs)

def budgets():
    C2 = 1/(2-sqrt(2))
    for n in range(2, 105):
        weights = [2**((j-n)/2) for j in range(n-1)]
        assert sum(weights) <= C2+1e-14
        assert sum(weights)/(8*C2) <= 1/8+1e-14
        B = [rng.random() for _ in weights]
        assert (sum(b*w for b, w in zip(B, weights))**2 <=
                C2*sum(w*b*b for w, b in zip(weights, B)) + 1e-14)
        hj = F(1, 2**n)
        assert 4*(hj/4)/hj == 1 and close(2*sqrt((hj/4)/hj), 1)
        # (18) on a 32-step uniform grid. First old observation after step 24.
        stop, T = integer(32), 24+integer(8)
        fees = [integer() if i < stop else 0 for i in range(32)]
        lhs = sum(sum(fees[:t+1]) for t in range(24, T))
        rhs = sum(fee*max(0, T-max(24, i)) for i, fee in enumerate(fees))
        assert lhs == rhs <= 8*sum(fees)
    assert F(3, 32)-F(1, 64) == F(5, 64)
    assert F(63, 64)-F(1, 16) == F(59, 64)
    assert F(9, 16)-F(1, 16) == F(1, 2)
    print("103 prefix weights, single-read time factors, coefficients.")


def offsets():
    for i in range(-12, 13):
        mu = i/4
        l, xi = 0.8, 1.2
        for v in (0.05, 0.25, 0.9):
            def heat(p):
                return exp(-p*p/(4*v))

            p, q = heat(-l+mu*v), heat(l+mu*v)
            a, b = heat(xi-mu*v), heat(-xi-mu*v)
            x, y = (p-q)/(p+q), (a-b)/(a+b)
            assert close(x, tanh(mu*l/2)) and close(y, tanh(mu*xi/2))
            assert x*y >= 0
    ds = [0, 0.25, 1, 4, 6]
    coarse, fine = (quadrature(n, ds) for n in (64, 128))
    for d, p, q in zip(ds, coarse, fine):
        assert (p < 0 and q < 0) if d <= 1 else (p > 0 and q > 0)
        assert abs(p-q) < 0.001*abs(q)
        print("offset", d, "scaled signed work, 64/128 grids", round(p, 8), round(q, 8))


if __name__ == "__main__":
    entropy_and_pairing()
    split_and_cost()
    shared()
    budgets()
    offsets()
