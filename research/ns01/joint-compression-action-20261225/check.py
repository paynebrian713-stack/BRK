"""Ex post finite checks for the action estimates. No simulation of NS."""
from fractions import Fraction as F
from itertools import product
from math import log, sqrt


def check_slack_and_powers():
    # Powers of alpha and L in the two terms of (C2).
    lam = (F(3, 4), F(-3, 2))
    first = tuple(x - y/3 for x, y in zip((F(-1, 2), F(-1, 2)), lam))
    second = tuple(x + y for x, y in zip((F(-3, 2), F(3, 2)), lam))
    assert first == second == (F(-3, 4), 0)
    assert F(1, 2) + first[0]/2 == F(1, 8)
    # All endpoint singularities in w are integrable.
    for beta in (F(1, 2), F(2, 3), F(3, 4)):
        assert 1-beta > 0
    # Powers of lambda after applying Young in (26), (27), and (28).
    assert F(1, 3)*2 == F(1, 2)*F(4, 3) == 1-F(1, 3) == F(2, 3)
    assert F(2, 3)*F(3, 2) == 1
    s = F(1, 8)-F(53, 4096)-F(1, 1024)
    g = F(3, 8)-F(49, 4096)-F(1, 1024)
    assert s == F(455, 4096) > F(7, 64)
    assert g == F(1483, 4096)
    assert g-F(1, 1024) == F(1479, 4096) > F(1, 3)
    assert s-F(1, 1024) == F(451, 4096) > F(7, 64)
    assert g-F(2, 1024) == F(1475, 4096) > F(1, 3)
    # Explicitly include very large G/S.
    for k in range(-40, 41):
        ratio = F(2)**k
        assert (s-F(7, 64)+(g-F(1, 1024)-F(1, 3))*ratio)/(1+ratio) >= F(7, 4096)


def check_count():
    # log2 amplitude steps. A cheap slab must drop at least one level.
    count = 0
    for path in product((-2, -1, 0, 1), repeat=7):
        level = 3
        for jump in path:
            level += jump
            if level < 0:
                break
        else:
            cheap = sum(step < 0 for step in path)
            assert cheap <= len(path)-cheap+3
            count += 1
    return count


def check_cells():
    # Exact quadrature in one finite axial cell. The input g is piecewise
    # constant, W is piecewise affine, C0={g>0} and h=g_+ on that set.
    c = F(1, 4)
    dx = F(1, 2)
    count = misses = 0
    for slopes in product((-2, 0, 1, 3, 6), repeat=5):
        slope = [F(i, 4) for i in slopes]  # P'=g+beta
        P = [F(0)]
        for m in slope:
            P.append(P[-1]+m*dx)
        left = max(P)-P[0]
        right = P[-1]-min(P)
        # At the left endpoint y=-min(c,B/2), at the right y=min(c,A/2).
        for values in ((2, 2, 2, 2, 2, 2), (1, 3, 4, 3, 2, 1), (0, 1, 2, 2, 1, 0)):
            W = [F(k, 3) for k in values]
            boundary = min(c, right/2)*W[-1]**2+min(c, left/2)*W[0]**2
            assert 0 <= boundary <= c*(W[0]**2+W[-1]**2)
            lhs = rhs = F(0)
            for i, m in enumerate(slope):
                g = m-c
                a, b = W[i:i+2]
                lhs += g*dx*(a*a+a*b+b*b)/3-c*(b-a)**2/dx
                if g <= 0:
                    continue
                # On this increasing primitive segment K_j is a single
                # interval cut out by A>=c and B>=c.
                lo = max(F(0), (min(P[:i+1])+c-P[i])/m)
                hi = min(dx, (max(P[i+1:])-c-P[i])/m)
                if hi > lo:
                    u = a+(b-a)*lo/dx
                    v = a+(b-a)*hi/dx
                    rhs += g*(hi-lo)*(u*u+u*v+v*v)/3
            assert lhs <= rhs+boundary
            misses += lhs > rhs
            count += 1
    assert misses > 0
    return count, misses


def check_transfer():
    # Each physical time cell has length 1. A positive integer rate splits
    # it into equal action intervals of unit mass. Zero plateaus are skipped
    # in the primitive, and are forbidden inside a qualifying window.
    n = admitted = overlaps = plateaus = 0
    eta = F(1, 32)
    for rates in product((0, 32, 33), repeat=5):
        cells = [(t, F(j, rate), F(j+1, rate)) for t, rate in enumerate(rates)
                 if rate for j in range(rate)]
        weights = [F(100+((7*t+3) % 4), 104)**2 for t in range(len(rates))]
        for shift in (9, 21, 40):
            late = []
            for k in range(2*shift, len(cells)):
                begin, t = cells[k-2*shift][0], cells[k][0]
                if 0 in rates[begin:t+1]:
                    plateaus += 1
                    continue
                if (k+t) % 5 == 0:
                    continue
                late.append(k)
            if not late:
                continue
            early = [k-shift for k in late]
            assert len(early) == len(set(early))
            overlaps += bool(set(late) & set(early))

            def work(keys):
                value = F(0)
                for key in keys:
                    t, a, b = cells[key]
                    assert rates[t]*(b-a) == 1
                    value += weights[t]*rates[t]*(b-a)
                return value

            total = work(late)
            assert work(early) >= (1-eta)**2*total
            chosen = max(([k for k in late if (k//shift) % 2 == j] for j in (0, 1)), key=work)
            image = [k-shift for k in chosen]
            assert not (set(chosen) & set(image))
            assert 2*work(chosen) >= total
            assert work(image) >= (1-eta)**2*work(chosen)
            n += 1
            admitted += len(late)
    assert overlaps > 0 and plateaus > 0
    # A point-dependent action shift can fail injectivity even with q=1.
    assert 2-1 == 3-2
    return n, admitted, overlaps, plateaus

def check_tail():
    # Weak L8 example on equally weighted atoms, worst subsets are prefixes.
    for n in (1, 16, 81, 1024, 4096):
        integral = 0
        for k in range(1, n+1):
            y = (n/k)**(1/8)
            integral += y/n
            assert integral <= (8/7)*(k/n)**(7/8)+1e-12
    for k in range(300):
        x = 2.0**(-k)
        # Integral of min(1,x/w) over (0,1). The bound follows by
        # maximizing (1+s)exp(-s/3) for s>=0.
        assert x*(1-log(x)) <= 2*x**(2/3)
        # The three cost terms have size at most C*B at lambda=kappa^(3/2).
        z, b = 1.0, x
        lam = (b/(z+b))**1.5
        for frac in (0.0, 0.125, 0.5, 1.0):
            g = b*frac
            assert lam**(1/3)*sqrt(z*g) <= (1+1e-12)*b
            assert sqrt(lam)*z**0.75*g**0.25 <= (1+1e-12)*b
            assert lam**(2/3)*z <= (1+1e-12)*b


if __name__ == "__main__":
    if not __debug__:
        raise RuntimeError("Assertions must be enabled")
    check_slack_and_powers()
    print("powers and signed slack OK")
    print("valid amplitude paths:", check_count())
    print("axial cells and failures without boundary payment:", check_cells())
    print("transfer cases, intervals, overlapping cases, plateau exclusions:", check_transfer())
    check_tail()
    print("tail and threshold checks OK")
