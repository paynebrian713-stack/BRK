"""Post-derivation checks. Exact piecewise-polynomial algebra, no PDE simulation."""
from fractions import Fraction as Q
from itertools import product
from math import exp

c = Q(1, 4)


def initial_cells(slopes, step):
    # r=1. Piecewise linear P, with g=P'-1/4.
    ends = [Q(0)]
    for s in slopes:
        ends.append(ends[-1]+step*s)
    cells = []
    for i, s in enumerate(slopes):
        p, u, v = ends[i], min(ends[:i+1]), max(ends[i+1:])
        cuts = {Q(0), step}
        if s:
            for target in [u, u+c, u+2*c, v, v-c, v-2*c, (u+v)/2]:
                d = (target-p)/s
                if 0 < d < step:
                    cuts.add(d)

        def data(x):
            a, b = max(0, p+s*x-u), max(0, v-p-s*x)
            cap = min(c, (a+b)/2)
            return min(a, cap)-min(b, cap), min(a, b) >= c

        cuts = sorted(cuts)
        for a, b in zip(cuts, cuts[1:]):
            ya, yb = data(a)[0], data(b)[0]
            ym, k = data((a+b)/2)
            assert (ya+yb)/2 == ym
            assert not k or ya == yb == 0
            cells.append((i, a, b, ya, yb, s-c, k))
    return cells


def contributions(cells, weights, step):
    parts = []
    for i, a, b, ya, yb, g, k in cells:
        dy = (yb-ya)/(b-a)
        dw = (weights[i+1]-weights[i])/step
        h, n = max(g, 0), max(-g, 0)
        if k:
            assert dy == 0
        else:
            assert dy >= g+c
        low = k and 0 < h <= Q(3, 4)
        high = k and h > Q(3, 4)
        # Boole quadrature is exact through degree 5.
        raw = positive = loss = spare = unweighted = counted_twice = Q(0)
        for j, coef in enumerate((7, 32, 12, 32, 7)):
            x = a+(b-a)*j/4
            W = weights[i]+x*dw
            y = ya+(x-a)*dy
            weight = coef*(b-a)/90
            nstar = dy-g+k*h-y*y/c
            assert nstar >= 0 and (not k or nstar == n)
            raw += weight*((g-high*h)*W**2-c*dw**2)
            positive += weight*low*h*W**2
            loss += weight*(nstar*W**2+c*(dw+y*W/c)**2)
            spare += weight*nstar
            unweighted += weight*low*h
            counted_twice += weight*((low*h-n)*W**2-c*dw**2)
        wa, wb = weights[i]+a*dw, weights[i]+b*dw
        bd = yb*wb**2-ya*wa**2
        assert raw == positive-loss+bd
        parts.append((low, raw, positive, loss, spare, unweighted,
                      max(wa, wb)**2, counted_twice, b-a, ya, yb))
    return parts


def interval_profiles():
    for m in product((-4, -1, 2, 3, 6), repeat=4):
        yield Q(1, 2), [Q(i, 4) for i in (3, *m, 3)]
    # Explicit short cells. The first family had no case in which the
    # sufficient exclusion bound was nonpositive. High flanks keep K
    # active through the central segments. All flank work is removed.
    for denom, a, b in product((32, 64), (-4, 1, 2, 3), (-4, 1, 2, 3)):
        yield Q(1, denom), [Q(i, 4) for i in (512, 3, a, b, 3, 512)]


def check_intervals():
    count = segments = hulls = surviving = wrong = threshold = 0
    for step, slopes in interval_profiles():
        cells = initial_cells(slopes, step)
        for W in ((2, 2, 2, 2, 2, 2, 2), (1, 2, 1, 3, 2, 3, 1)):
            parts = contributions(cells, list(map(Q, W)), step)
            count += 1
            segments += len(parts)
            idx = [i for i, row in enumerate(parts) if row[0]]
            if not idx:
                continue
            pieces = parts[idx[0]:idx[-1]+1]
            assert pieces[0][-2] == 0 and pieces[-1][-1] == 0
            hulls += 1
            delta, pos, loss, N, P = [sum(z[j] for z in pieces) for j in range(1, 6)]
            mx = max(z[6] for z in pieces)
            naive = sum(z[7] for z in pieces)
            length = sum(z[8] for z in pieces)
            assert delta == pos-loss and delta <= pos
            bound = float(P) - exp(-2*float(length))*float(N/(1+4*length*N))
            assert float(delta) <= bound*float(mx)+1e-10
            threshold += bound <= 0
            surviving += delta > 0
            wrong += naive <= 0 < delta
    assert threshold and surviving and wrong
    return count, segments, hulls, surviving, threshold, wrong

def check_parameters():
    assert Q(451, 4096)-5*Q(1, 65536) >= Q(450, 4096) > Q(7, 64)
    assert Q(1475, 4096)-5*Q(1, 65536) >= Q(1474, 4096) > Q(1, 3)
    total = 0
    for K, b, sigma in product((1, 2, 8, 64), (Q(1, 8), Q(1, 128)), (Q(1, 4), Q(1, 32))):
        rho = sigma*b/(16*K*K)
        lower_d = 1-2*rho*K/b-4*K*rho**2
        assert lower_d >= 1-sigma/(2*K) > 0
        for j in range(101):
            # Normalize by ell/R^2. Use exp(-x)>=1-x.
            p = sigma+(K-sigma)*j/100
            assert (p-sigma)/lower_d <= p-sigma/2
            total += 1
    return total


def check_time():
    total = 0
    for lengths in product((2, 4, 6, 10), repeat=3):
        for phase in range(3):
            early, late = {}, set()
            for segment, n in enumerate(lengths):
                shift = 6*segment
                for r in range(1, 5):
                    half = n*r//2
                    for t in range(2*half, 5*half+13):
                        if t//half % 3 != phase:
                            continue
                        # Disjoint axial intervals at fixed t and r.
                        for z in (shift+t % 3, shift+4):
                            late.add((segment, r, t, z))
                            for s in range(t-2*half, t-half):
                                key = segment, r, s, z
                                early[key] = early.get(key, 0)+Q(1, half)
            assert max(early.values()) <= 1 and not late.intersection(early)
            total += 1
    # Choosing window length independently at each terminal need not work.
    assert sum(Q(1, k) for k in (1, 2, 4)) == Q(7, 4)
    return total


def check_scaling():
    # epsilon exponents in the full-field classical-data example.
    r, m, R, f = 2, -4, 3, -2
    vol = r+2*R
    assert 2*m+vol == 4*f+vol == r+f == 0
    rate = m-r
    assert rate == -2*R and rate-2*m == 2 and r-R == -1
    assert m-R-4*(m+R)-rate == 3
    for t in range(1, 25):
        eps = Q(1, 2**t)
        kappa, M = eps**2, eps**m
        r0, length = eps**r, eps**R
        e = r0/(M*length**2)
        assert e == 1
        assert kappa**3*(r0/length)**2 == kappa**2


if __name__ == "__main__":
    if not __debug__:
        raise RuntimeError("Assertions must be enabled")
    print("coefficients and threshold cases:", check_parameters())
    print("parent profiles, pieces, hulls, positive, excluded, wrong sign using all reverse:",
          check_intervals())
    print("time-transfer cases:", check_time())
    check_scaling()
    print("scaling checks OK")
