"""Finite retrospective checks only. This is not a simulation of an NS solution."""
from collections import defaultdict
from fractions import Fraction as F
from itertools import product
from math import floor, log, sqrt
from random import Random


def signed_split():
    count = 0
    for kp in [2, 3]:
        for eps in [0, 1]:
            rows = defaultdict(int)
            cap_sum, all_sum = 0, 0
            for delta, a, b, x, y, hx, hy in product(
                    range(-2, 3), range(5), range(5), range(-2, 3),
                    range(-2, 3), range(2), range(2)):
                def index(e):
                    return 0 if e <= 2 else (1 if e <= kp else 2)
                vi = -1 if delta < -eps else (1 if delta > eps else 0)
                m, n = sorted([index(a), index(b)])
                tx, ty = x * hx, y * hy
                val = tx - ty
                end_cap = (tx * (a <= kp) - ty * (b <= kp)) * (abs(delta) <= eps)
                part = val if n <= 1 else (0 if m == 2 else (tx if a <= kp else -ty))
                assert end_cap == part * (vi == 0)
                assert abs(val - (x-y)) <= abs(x)*(1-hx) + abs(y)*(1-hy)
                assert kp > 2 or 1 not in (m, n)
                # Non-symmetric positive weight to avoid trivial cancellations in totals.
                wt = (a+1)*(b+2)*(hx+2)*(x+3)*(delta+3)
                all_sum += wt * val
                cap_sum += wt * end_cap
                rows[(vi, m, n)] += wt * val
                count += 1
            assert sum(rows.values()) == all_sum and cap_sum != 0
            if kp == 3:
                assert len(rows) == 18
    print("Signed endpoint allocations:", count)


def radial_balance():
    for s in [F(j, 1024) for j in range(1025)]:
        w = 4*s-3*s*s
        chi = 4*w-2*s*(1-s)*(4-6*s)
        assert 0 <= w <= F(4, 3) and 0 <= chi <= F(17, 3)
        assert s < F(1, 2) or chi >= 4
    n = 0
    for i, o, b, l in product(range(8), range(8), range(8), range(-10, 9)):
        if l > min(i-o, b):
            continue
        sigma = min(o, b-l)
        a = min(i, b)
        assert a <= i-o+sigma
        for chi in [F(4), F(17, 3)]:
            assert chi*(i-o) >= 4*a - F(17, 3)*sigma
        n += 1
    print("Same-radius budgets:", n)


def backwards_clock():
    # Finite analogue of (9) with a fair binary tree, bounded positive
    # martingale and a predictable nondecreasing clock.
    states = [(F(1), F(0), F(0))]
    for depth in range(10):
        new = []
        for i, (m, q, used) in enumerate(states):
            q1 = q + F((i + 2*depth) % 5, 3)
            cost = m * (1/(1+q) - 1/(1+q1))
            for mult in [F(1, 2), F(3, 2)]:
                new.append((m*mult, q1, used + cost))
        states = new
        assert sum(m/(1+q)+used for m, q, used in states) == len(states)
        assert sum(used for _, _, used in states) <= len(states)
    print("Finite inverse-clock histories:", len(states))


def weighted_windows(rng):
    for trial in range(250):
        # Time measured in units of the radius squared for each fixed band.
        # A single birth can only read one lag interval per band.
        rows = []
        for j in range(4):
            for _ in range(12):
                time = rng.randrange(36)
                level = F(rng.randrange(-30, 28), 6)
                mass = F(rng.randrange(8), 10)
                rows.append((j, time, level, mass))
        def local(j, t, x):
            return sum(w for k, u, y, w in rows
                       if j == k and abs(t-u) <= 8 and abs(x-y) <= 1)
        total = sum(w for *_, w in rows)
        assert total > 0
        costs = defaultdict(F)
        triples = set()
        sigma = F(3, 2)
        exposure = F(0)
        moment = F(0)
        v = rng.randrange(25)
        x0 = F(rng.randrange(-10, 10), 5)
        for j, t, x, mass in rows:
            mr = local(j, t, x)
            if mr > sigma:
                triples.add((j, t//8, floor(x)))
            moment += mass*mr
            if mass and v <= t <= v+8:
                dv = x0-x
                costs[(j, floor(dv))] += mass/mr
                # Positive equally spaced k; here the synthetic step is 1.
                m = min(total, (1+j)**2*(1+abs(dv))**2*mr)
                exposure += mass/m
        assert all(c <= 1 for c in costs.values())
        assert exposure <= 1+sum(F(4, (1+j)**2*(1+abs(n))**2)
                                 for j, n in costs)
        assert sigma*len(triples) <= 9*total
        assert moment == sum(w*d for j,t,x,w in rows for k,u,y,d in rows
                             if j == k and abs(t-u) <= 8 and abs(x-y) <= 1)
    print("Local weights, repeated reads and covering:", trial+1)


def returns(rng):
    # Piecewise linear h with downward resets. Integrate only when above
    # the future minimum or in selected value bins while in contact.
    for trial in range(400):
        br = log(4/3)
        x = 0.
        pieces = []
        for _ in range(20):
            y = x + rng.uniform(-3, 4)
            pieces.append((x, y))
            x = y - rng.random()*br
        future = pieces[-1][1]
        excursions = active = 0.
        levels = set(rng.sample(range(-5, 24), 7))
        for x, y in reversed(pieces):
            before = min(x, y, future)
            after = min(y, future)
            excursions += y-x - (after-before)
            # Intersection with union of enlarged bins, integrated once.
            for p in range(-6, 26):
                high = 1 if p in levels else (br if p-1 in levels else 0)
                active += max(0, min(p+high, after)-max(p, before))
            future = before
        assert excursions <= (len(pieces)-1)*br + 1e-9
        assert active <= (1+br)*len(levels) + 1e-9
    print("Future-minimum budget histories:", trial+1)


def exponents(rng):
    for n in range(10000):
        q = 10**rng.uniform(-3, 4)
        e = 10**rng.uniform(-3, 5)
        i = rng.uniform(-1, 1)*sqrt(e*q)
        ell = 10**rng.uniform(0, 5)
        k = ell + rng.uniform(-log(3), log(2))
        d, h = e/4-i+q, (i-ell)**2/(4*(1+q))
        assert d >= -1e-9 and q <= e/2+2*d+1e-8
        assert k <= i+1+q+h+log(2)+1e-8
        loss = 3*log(1+q) + 2*log(1+k)
        assert loss <= 5*log(2+e)+d+h+20
        delta = rng.uniform(-5e4, 5e4)
        eff = e/2 + max(0, delta)
        assert (e/2 + delta + 5*log(2+e) + 2*log(1+abs(delta))
                <= eff + 7*log(2+eff)+5)
    # Test the cutoff algebra with sample exponents, no NS realization.
    for L in (1000, 5000, 20000):
        threshold = 2*L - 14*log(1+L)
        assert threshold > 1.5*L
        assert threshold + 7*log(2+2*L) < 2*L-6*log(1+L)
    print("Path defects and logarithmic losses:", n+1)


if __name__ == "__main__":
    random = Random(20261226)
    signed_split()
    radial_balance()
    backwards_clock()
    weighted_windows(random)
    returns(random)
    exponents(random)
