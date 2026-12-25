"""Post hoc finite checks for NS-01. No PDE or realization certificate."""

from fractions import Fraction as Q
from itertools import product
from math import exp
from random import Random

import sympy as sp


def clocks():
    a = sp.symbols("a", real=True)
    for ap, rate in [(a, ((a-1)**2+1)/2), (0, 1-a)]:
        y = ap**2/4
        d = y-a+1
        assert sp.expand(y+d-rate) == 0
        assert sp.expand(y-d-a+1) == 0
    rng = Random(83257)
    sweeps = peaks = 0
    for _ in range(2000):
        path = [(rng.randrange(-48, 49)/4, rng.randrange(1, 13)/32)
                for _ in range(20)]
        for steps in (path, path[::-1]):
            # Exact per-piece upper estimate for the two integrals in R2.
            cap = rng.randrange(1, 25)/4
            y = d = clock = rapid = fast_out = 0.0
            for speed, dq in steps:
                dy = max(speed, 0)**2/4
                dd = dy-speed+1
                assert dy+dd >= 0.5 and dd >= 0
                assert abs(dy-dd) <= dy+dd
                span = min(dq, (cap-y)/dy) if dy else dq
                w = exp(y-cap-d)
                k = dy-dd
                mass = w * ((exp(k*span)-1)/k if k else span)
                clock += mass
                if abs(speed) > 4:
                    rapid += mass
                if speed > 4:
                    fast_out += mass
                y += dy*span
                d += dd*span
                if span < dq or y >= cap:
                    break
            assert clock <= 4+1e-9
            # On |speed|>4, dA/dq >= 4, on speed>4 it is >= 4 as well.
            assert fast_out <= rapid <= 0.5+1e-9
            sweeps += 1
            peaks += int(rapid > 0)
    for q, lv, width, cutoff in product(range(-15, 16), range(-7, 8),
                                         (0, 1, 5), (-4, 0, 2)):
        if abs(lv) <= width and q+lv <= cutoff:
            assert q <= cutoff+width and q+lv <= min(cutoff, q+width)
    print("Clock sweeps, including fast terminal segments", sweeps, peaks)


def signs():
    pos = lambda x: max(x, 0)
    spass = lambda a, c: pos(pos(a)-pos(c))-pos(pos(-a)-pos(-c))
    n = 0
    for p, f, x, y in product(range(6), range(6), range(-5, 6), range(-5, 6)):
        a, c = p*x, f*y
        approx = pos(p-f)*x - pos(f-p)*y
        assert a-c-approx == min(p, f)*(x-y)
        assert abs(spass(a, c)-a) <= abs(c)
        assert abs(spass(a, c)-pos(p-f)*x) <= f*abs(x-y)
        n += 1
    print("Signed endpoint comparisons", n)


def lag_identity():
    # Unit pieces. Twice the integral of the positive part of a linear ramp.
    def ramp(a, b):
        if a == b:
            return 2*max(0, a)
        return Q(max(0, b)**2-max(0, a)**2, b-a)
    total = negative = lost = 0
    for signal in product(range(-2, 3), repeat=6):
        future = [sum(signal[i:]) for i in range(len(signal)+1)] + [0]*3
        target = max(sum(signal), 0)**2
        for gap in range(4):
            k = sum(x*ramp(future[i+gap], future[i+gap+1])
                    for i, x in enumerate(signal))
            assert abs(k-target) <= 2*gap*sum(x*x for x in signal)
            negative += k < 0
            lost += k < target
            total += 1
    assert negative and lost
    print("Time integrals, negative lagged values, strict losses", total, negative, lost)


def gates():
    # Equal mass ranks, allowing ties and an arbitrary correlation between axes.
    rng = Random(59215)
    count = boundaries = 0
    size = 32
    n = 3
    def cells(i, j):
        if i >= j:
            return [], set()
        stack = [(0, size, 0)]
        inside, partial = [], set()
        while stack:
            l, r, depth = stack.pop()
            if j <= l or r <= i:
                continue
            if i <= l and r <= j:
                inside.append((l, r, depth))
            elif depth == n:
                partial.update(range(max(l, i), min(r, j)))
            else:
                m = (l+r)//2
                stack.extend([(l, m, depth+1), (m, r, depth+1)])
        assert all(sum(d == k for _, _, d in inside) <= 2 for k in range(n+1))
        assert len(partial) <= 2*size//(2**n)
        covered = set().union(*(range(l, r) for l, r, _ in inside))
        assert not covered.intersection(partial)
        assert covered.union(partial) == set(range(i, j))
        return inside, partial

    for _ in range(75):
        w = [rng.randrange(8) for _ in range(size)]
        s = [x+rng.randrange(6) for x in w]
        lval = [rng.randrange(-3, 4) for _ in range(size)]
        g = [rng.randrange(-5, 6) for _ in range(size)]
        for v in range(14):
            for coord in (w, s):
                assert all((lo <= v <= hi) == int(lo <= v)-int(hi < v)
                           for lo, hi in zip(w, s))
                # Each vertical level of the quartic gate is an interval.
                center = rng.randrange(-3, 4)
                level = rng.choice([0.1, 0.2, 0.5, 1.0])
                keep = {j for j in range(size)
                        if abs(lval[j]-center) <= 3 and
                        exp((center-lval[j]-3)/2) >= level}
                order = sorted(range(size), key=lval.__getitem__)
                ranks = [j for j in range(size) if order[j] in keep]
                if not ranks:
                    continue
                assert ranks == list(range(min(ranks), max(ranks)+1))
                ord1 = sorted(range(size), key=coord.__getitem__)
                end = sum(v >= x if coord is w else v > x for x in coord)
                vertical, _ = cells(min(ranks), max(ranks)+1)
                horiz, _ = cells(0, end)
                rect = set(ord1[:end]) & keep
                pieces = [set(ord1[l:r]) & set(order[b:e])
                          for l, r, _ in horiz for b, e, _ in vertical]
                internal = set().union(*pieces)
                assert internal <= rect
                assert sum(map(len, pieces)) == len(internal)
                assert len(rect-internal) <= 4*size//(2**n)
                bound = 2*4*(n+1)**2*sum(sum(g[i] for i in d)**2 for d in pieces)
                bound += 8*size//(2**n)*sum(x*x for x in g)
                assert sum(g[i] for i in rect)**2 <= bound
                count += 1
                boundaries += bool(rect-internal)
    print("Rectangles and nonempty boundary errors", count, boundaries)


def products():
    def act(p, x):
        return (p*x[0]+(1-p)*x[1], (1-p)*x[0]+p*x[1])
    def dot(x, y):
        return x[0]*y[0]+x[1]*y[1]
    vectors = list(product(range(-2, 3), repeat=2))
    probs = [Q(i, 4) for i in range(5)]
    n = smaller = larger = signs_differ = 0
    for x, y, p, q in product(vectors, vectors, probs, probs):
        x0, y0 = act(p, x), act(p, act(q, y))
        c1, c2 = dot(x0, y0), dot(x, act(q, y))
        c = (x0[0]+y0[0], x0[1]+y0[1])
        assert dot(c, c) == dot(x0, x0)+dot(y0, y0)+2*c1
        assert dot(c, c) <= dot(x, x)+dot(y, y)+2*c2
        n += 1
        smaller += c1 < c2
        larger += c1 > c2
        signs_differ += c1*c2 < 0
    assert smaller and larger and signs_differ
    assert dot((1, -1), (1, 1)) == 0 and dot((1, 0), (1, 1)) == 1
    print("Space products, first smaller, larger, opposite signs",
          n, smaller, larger, signs_differ)


if __name__ == "__main__":
    print("SymPy", sp.__version__)
    clocks()
    signs()
    lag_identity()
    gates()
    products()
