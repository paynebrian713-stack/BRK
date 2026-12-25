"""Reproducible algebra and profile checks for proof.md, no PDE solver."""

from fractions import Fraction as Q
from itertools import product
from math import exp, log, sqrt


theta, a = Q(1, 8), Q(1, 8)
lam = sqrt(float(theta / a))


def check_four_directions():
    # t_i = -lambda*y_i/theta in [0,1]. DW = lambda*v.
    # This scaling makes every test below rational since lambda^2=theta/a.
    n = 0
    traps = 0
    for actual, tag, selected in product((-3, 1, 4), (-2, 1, 3, 6), (0, 1)):
        b = min(actual, tag)
        B = max(b, 0) * selected
        h, d = max(B - 1, 0), max(1 - B, 0)
        e = actual - b + max(b, 0) * (1 - selected)
        assert actual - 1 == h - d - max(-b, 0) + e and e >= 0
        choices = (Q(1, 3), 1) if d > 0 else (0, Q(1, 3), 1)
        for t in product(choices, repeat=4):
            k = sum(x > 0 for x in t)
            dr, dz = t[0] - t[1], t[2] - t[3]
            gap = theta * (sum(t) - dr**2 - dz**2)
            assert gap >= 0
            div_y = k * h - 4 * theta * d + theta * sum(t)
            for w, vr, vz in [(1, 0, 0), (2, -3, Q(1, 3)), (Q(1, 4), 2, -1)]:
                g = theta * (vr**2 + vz**2)
                div_product = div_y * w**2 - 2 * theta * w * (dr * vr + dz * vz)
                lhs = (actual - 1) * w**2 - 6 * g - div_product
                loss = ((max(0, k - 1) * h + gap) * w**2
                        + theta * ((vr - w * dr)**2 + (vz - w * dz)**2))
                signed = int(k == 0) * h - Q(d, 2) - max(-b, 0)
                assert signed + Q(1, 4) <= b - Q(1, 4)
                rhs = (signed + e) * w**2 - 5 * g - loss
                assert lhs == rhs and loss >= 0
                if k >= 2 and h > 0:
                    assert rhs != (signed + e) * w**2 - 5*g - loss + (k - 1)*h*w**2
                    traps += 1
                n += 1
    assert traps > 0
    return n, traps


def check_line_filters():
    # Piecewise constant H, each cell length log(2)/lambda. Compare
    # lambda*y by all suffix integrals with the running-maximum update.
    # A constant -theta half-line precedes the finite cells.
    cases = contacts = interior = 0
    for cells in product((-theta, -theta/2, 0, theta, 1), repeat=5):
        yscaled = -theta
        for j, value in enumerate(cells, start=1):
            yscaled = min(0, (yscaled + value) * Q(1, 2))
            cur = best = 0
            for i, x in enumerate(reversed(cells[:j]), 1):
                cur += x * Q(1, 2**i)
                best = min(best, cur)
            best = min(best, cur - theta * Q(1, 2**j))
            assert -theta <= best == yscaled <= 0
            contacts += best == 0
            interior += best < 0
        cases += 1
    assert min(contacts, interior) > 0

    # A nearby deficit and distant peak have opposite prefix/total signs.
    def part(x, y):
        return (exp(-lam*x) - exp(-lam*y))/lam

    near = part(0, .01) - .125*part(.01, 1)
    total = near + 10*part(1, 2) - .125*part(2, float("inf"))
    assert near < -.05 and total > 1
    return cases, contacts, interior


def check_signed_intervals():
    # Exact piecewise-linear primitive P with P' = signed + 1/4.
    # For integral slopes and c=1/4 all breakpoints of A,B_1, K and y
    # are on the 1/8-grid. A and B_1 are multiples of 1/8 there.
    # A negative-slope exterior on both sides fixes the extrema.
    c = Q(1, 4)
    cases = regions = joint = slack = 0
    for slopes in product((-2, -1, 0, 1, 2), repeat=4):
        ps = [0]
        for s in slopes:
            for _ in range(8):
                ps.append(ps[-1] + s)  # P in units of 1/8
        lower, upper = [], []
        for z, back in zip(ps, reversed(ps)):
            lower.append(min(z, lower[-1]) if lower else z)
            upper.append(max(back, upper[-1]) if upper else back)
        upper.reverse()
        states = []
        for z, lo, hi in zip(ps, lower, upper):
            left, right = z-lo, hi-z
            cap = min(4, left+right)
            states.append((left, right, min(2*left, cap)-min(2*right, cap)))
        for i, ((l, r, y0), (u, v, y1)) in enumerate(zip(states, states[1:])):
            # y is stored in units of 1/16. Breakpoints in each open
            # cell are absent for these slopes and piecewise extrema.
            y = Q(y0+y1, 32)
            dy = Q(y1-y0, 2)
            active = l+u >= 4 and r+v >= 4
            s = slopes[i//8]
            assert abs(y) <= c and (not active or y == dy == 0)
            excess = dy - s * (not active)
            rem = c * (not active) - y*y/c
            assert excess >= 0 and rem >= 0
            if active:
                mid = Q(ps[i]+ps[i+1], 16)
                assert mid - Q(min(ps[:i+1]), 8) >= c
                assert Q(max(ps[i+1:]), 8) - mid >= c
                joint += 1
            slack += excess > 0
            w, dw = 2, Q(-3, 4)
            lhs = (s-c)*w*w - c*dw*dw - (dy*w*w + 2*y*w*dw)
            rhs = ((s-c)*active-excess-rem)*w*w - c*(dw+y*w/c)**2
            assert lhs == rhs
            regions += 1
        cases += 1
    assert joint and slack
    return cases, regions, joint, slack


def check_radial_slices():
    # G piecewise constant with exact integrals in dr and r dr.
    n = 0
    r = [Q(0), Q(1, 32), Q(1, 5), Q(1, 3), Q(1), Q(7, 4), Q(9)]
    for g in product((0, Q(1, 7), 1, 3), repeat=6):
        mass = sum(x * (v-u) for x, u, v in zip(g, r, r[1:]))
        first = sum(x * (v*v-u*u)/2 for x, u, v in zip(g, r, r[1:]))
        assert mass**2 <= 2 * max(g) * first
        n += 1
    return n


def check_prices():
    # log(2) < .694 via positive terms of exp, enough for every constant.
    term = partial = Q(1)
    for j in range(1, 8):
        term *= Q(694, 1000*j)
        partial += term
    assert partial > 2
    upper = Q(694, 1000)
    assert 10*upper < 7
    assert Q(2, 3) + 11*upper < 9
    assert Q(5, 3) + 11*upper < 10
    assert Q(5, 2) < 7  # slope vs log(Lambda) after log(ell)<=log(Lambda)
    assert 18 < (6-1)**2 and 9 * 7 + 1 == 8**2
    assert Q(3, 4) - a - Q(1, 4) == Q(3, 8)
    gradient_fee = Q(10, 1024) + Q(9, 4096)
    assert gradient_fee == Q(49, 4096)
    assert Q(3, 8) - gradient_fee > Q(1, 3)
    assert Q(1, 8) - gradient_fee - Q(1, 1024) > Q(7, 64)
    for i in range(1, 101):
        length = Q(i, 8)
        assert (1 + length)**2 / (16*length) >= Q(1, 4)
    assert Q(7, 64) < Q(1, 3)
    for x in (0, .001, .1, 1, 10, 100, 1000, 10000):
        ell = 1+x  # x=log Lambda, use logs to avoid overflow.
        width = log(1024) + 1.5*x + log(ell)
        assert width <= 7*ell
        assert 2/3 + log(2) + width <= 9*ell
        assert 5/3 + log(2) + width <= 10*ell
    # Rectangular spatial profiles illustrate the width test, not NS data.
    c = (1-exp(-lam))/(8*lam)
    assert 8/200 < c
    # Center of a constant B=2 region, background B=0 outside each side.
    def min_all_lengths(half_width):
        return min(0., (1 - (1+float(theta))*exp(-lam*half_width))/lam)

    assert min_all_lengths(.01) < 0 and min_all_lengths(1) == 0
    return Q(7, 64)**2/36, Q(7, 64)**2/64


if __name__ == "__main__":
    if not __debug__:
        raise RuntimeError("Run without -O to keep assertions active.")
    print("Directional balances and detected missing-overlap terms:", check_four_directions())
    print("Line profiles, contact and noncontact endpoints:", check_line_filters())
    print("Axial profiles, cells, joint cells and strict derivative bounds:", check_signed_intervals())
    print("Radial profiles:", check_radial_slices())
    print("Mass and local-speed coefficients:", *check_prices())
