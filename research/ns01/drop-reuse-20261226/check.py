"""Algebra and finite histories. No PDE or probabilistic verification."""
from collections import defaultdict
from fractions import Fraction as F
from itertools import product
from random import Random

import sympy as sp


def signs():
    # At the old threshold the exponential factor divided by exp(L/2)
    # equals (1+ell)^2. The inverse power would go the other way.
    for ell in range(1, 501):
        p = F(1 + ell)**2
        old_ratio = p
        corrected_ratio = 1/p
        assert old_ratio > 1/p
        assert corrected_ratio * p == 1
    z, a, l = sp.symbols("z a l", positive=True)
    assert sp.simplify(sp.exp(a/2 + 2*sp.log(1+l)) / sp.exp(a/2) - (1+l)**2) == 0
    assert sp.simplify(sp.exp(a/2 - 2*sp.log(1+l)) / sp.exp(a/2) - (1+l)**(-2)) == 0
    assert sp.simplify(sp.exp(a-sp.log(z))/sp.exp(a) - 1/z) == 0
    assert 100 + (-99) == 1 < 100
    print("R1 boundary powers and signed cancellation checked")


def radial():
    s, t, y = sp.symbols("s t y", positive=True)
    b, A, gamma = 1+t, 2+t, 16/t
    w = A*s-b*s**2
    def D(f):
        return 2*s*(1-s)*sp.diff(f, s)
    chi = 4*w-D(w)
    Q = D(D(w))-4*w-gamma*s**2*sp.diff(w, s)
    C = 3*(A+b)+gamma*A/4
    H = s**2*(C-4*b*s)
    d = (C-4*b)**2/12
    def zero(f):
        assert sp.cancel(f) == 0
    zero(w.subs(s,1-y)-(1+t*y-b*y**2))
    zero(chi-4*s-2*s*(1-s)*(t+2*b*s))
    zero(chi.subs(s,1-y)-(4+6*t*y-(2*t+8*b)*y**2+4*b*y**3))
    zero(Q+(12*(A+b)+gamma*A)*s**2-(8*A+40*b+2*gamma*b)*s**3+24*b*s**4)
    zero(Q+D(H)-12*s**3)
    zero(C-12*b-(1+8/t-6*t))
    zero(d-(9+2*t+8/t)**2/12)
    zero(sp.diff(s*(C-4*b*s)**2, s)-(C-4*b*s)*(C-12*b*s))
    # Pointwise loss when discarding a positive density with upper bound k Pi.
    examples = 0
    for t0 in (F(1), F(2,3), F(1,4), F(1,16), F(1,64)):
        b0 = 1+t0
        e = t0**2/(4*b0)
        for q in range(1, 21):
            p = F(1, q)
            for u in range(13):
                u0 = t0*u/(10*b0)
                v0 = t0/(3*b0)
                if u0 > 1:
                    continue
                def avg(f):
                    return p*f(u0)+(1-p)*f(v0)
                def weight(x):
                    return 1+t0*x-b0*x*x
                def drift(x):
                    return 4*weight(x)+2*(1-x)*x*(t0-2*b0*x)
                if avg(weight) < 1:
                    continue
                assert avg(weight) <= 1+e
                assert avg(lambda x: x*x) <= (t0/b0)**2
                assert all(0 <= drift(x) <= 4+5*e for x in (u0, v0))
                deficit = avg(lambda x: max(0,4-drift(x)))
                assert deficit <= (2*t0+8*b0)*(t0/b0)**2
                examples += 1
    print("Radial identities, completion of square and profiles:", examples)


def samples():
    rng = Random(50176)
    total = record_steps = zero_min = 0
    for _ in range(600):
        # Unit time segments. n is piecewise linear, all amounts in 4*N units.
        n = m = 0
        steps = []
        for _ in range(65):
            dn = rng.choice((-1, -1, 0, 1, 1, 1))
            y = rng.randrange(max(1, dn), 7) if rng.randrange(2) else 0
            other = rng.randrange(7) + max(dn-y, 0)
            cost = y + other - dn
            new_m = max(m, n+dn)
            assert cost >= 0
            steps.append((n, m, dn, y, other, cost, new_m))
            n += dn
            m = new_m
        bins = {j for j in range(-65, 66) if rng.randrange(4) == 1}
        terminal = n
        growth = minimum = maximum = 0
        for x, peak, dx, y, other, cost, new_peak in steps:
            if dx == 1 and x == peak and x < terminal:
                growth += dx
                choices = [r for r in range(dx+1) if 0 <= r <= y and 0 <= dx-r <= other]
                assert min(choices) == max(0, y-cost)
                assert max(choices) == min(y, dx)
                assert dx == min(dx,other) + max(0, y-cost)
                minimum += min(choices)
                maximum += max(choices)
                record_steps += 1
                zero_min += int(y > 0 and min(choices) == 0)
        assert growth == max(0, terminal)
        assert 0 <= minimum <= maximum <= growth
        for tau in range(5):
            off_balance = marked = 0
            for x, peak, dx, y, other, cost, new_peak in steps:
                # Exact interior membership for integer tau and unit-slope pieces.
                off = max(peak-x, new_peak-x-dx) > tau
                if off:
                    off_balance += cost-y-other
                if off or min(x,x+dx) in bins:
                    marked += dx
            assert off_balance == max(0, m-terminal-tau)
            assert marked <= len(bins)
            total += 1
    assert zero_min > 0
    print("Excursion and level tests, record rises, positive y with zero minimum:",
          total, record_steps, zero_min)


def local_residual():
    tested = 0
    for a, tag, grad in product(range(-4, 9), range(-4, 9), range(7)):
        q = max(0, min(a, tag))
        for matched in range(q+1):
            raw = a-grad
            other = max(0, raw-matched)
            debit = max(0, matched-raw)
            rest = max(0, q-matched-grad)
            assert matched+other-debit == raw
            assert 0 <= other-rest <= abs(a-tag)
            if raw >= 0:
                least = max(0, matched-debit)
                assert least == raw-min(raw, other)
                assert 0 <= raw-min(raw, rest)-least <= abs(a-tag)
            tested += 1
    print("Physical residual and tag comparisons:", tested)


def bins_and_sums():
    rng = Random(614)
    count = 0
    for _ in range(250):
        # Time window lengths are integers here. Weights include dt/R^2.
        sigma = rng.randint(30, 70)
        reads = [(rng.randrange(5), rng.randrange(20), rng.randrange(-4, 8), rng.randrange(1, 14))
                 for _ in range(90)]
        dense = set()
        sparse = defaultdict(int)
        mass = sum(x[3] for x in reads)
        for r, t, p, weight in reads:
            width = 2**r
            local = sum(w for s, u, q, w in reads
                        if s == r and abs(t-u) <= width and abs(p-q) <= 1)
            if local > sigma:
                dense.add(p)
            else:
                sparse[r, t//width, p] += weight
        assert len(dense)*sigma <= 3*mass
        assert all(u <= sigma for u in sparse.values())
        assert sum(u*u for u in sparse.values()) <= sigma*mass
        count += len(sparse)
    # In dyadic log units test the geometric sum used after (R9).
    for L, j in product(range(5, 44), range(-1, 60)):
        kmax = (4*L+j)//4
        assert sum(2**k for k in range(kmax+1))**4 <= F(16)*F(2)**(4*L+j)
    print("Grouped time-level masses and geometric sums:", count)


if __name__ == "__main__":
    signs()
    radial()
    samples()
    local_residual()
    bins_and_sums()
