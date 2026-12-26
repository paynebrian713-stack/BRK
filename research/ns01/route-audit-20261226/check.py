"""Finite arithmetic checks. No PDE, compactness or continuation proof."""
from fractions import Fraction as F
from itertools import product
from math import log


def pos(x):
    return max(0, x)


def coverage():
    n = 0
    for a, b, bh, rho0, chi in product(
            range(-1, 6), range(-1, 6), range(-1, 6),
            [0, F(1, 8), F(2, 3), 1], [0, F(1, 4), 1, F(5, 2)]):
        q, qh = (pos(min(a, x) - 1) for x in (b, bh))
        l, lh = (pos(a - x) for x in (b, bh))
        rho = rho0 if q > 0 else 0
        d = min(rho, chi)
        y = d * pos(q - qh)
        rx = (rho - d) * q + d * min(q, qh)
        el = (chi - d) * lh + d * min(lh, l) + d * pos(lh - l - q)
        assert y + rx == rho * q and y + el == chi * lh
        assert 0 <= y <= min(chi * lh, rho * q)
        assert d * d <= rho * chi <= max(1, chi) * d
        if q:
            assert pos(q - qh) == min(q, pos(lh - l))
        n += 1
    print('Coverage splits:', n)


def visits():
    # Four sites, overlapping pairs, nonconstant reads and weights.
    mass = [F(2), F(1), F(3), F(4)]
    rho = [F(1, 2), F(1), F(0), F(1, 4)]
    pairs = [([0, 1], F(1, 2)), ([0, 1, 2], F(2)), ([1, 2, 3], F(1, 3))]
    chi = [sum(w for sites, w in pairs if i in sites) for i in range(4)]
    d = [min(a, b) for a, b in zip(rho, chi)]
    for reads in product([F(0), F(1, 4), F(3)], repeat=4):
        total = matched = 0
        for sites, weight in pairs:
            h = sum(mass[i] for i in sites)
            hr = sum(mass[i] * rho[i] for i in sites)
            raw = sum(mass[i] * reads[i] for i in sites)
            selected = sum(mass[i] * rho[i] * reads[i] for i in sites)
            osc = max(reads[i] for i in sites) - min(reads[i] for i in sites)
            assert selected >= hr / h * (raw - h * osc)
            # q=1 and l=0. A single constant is used on each entire pair.
            numer = sum(mass[i] * d[i] * min(1, reads[i]) / chi[i] for i in sites)
            omega = numer / raw if raw else 0
            assert 0 <= omega <= 1
            total += weight * omega * raw
            matched += weight * selected
        assert total == sum(m * p * min(1, x) for m, p, x in zip(mass, d, reads))
        assert matched == sum(a*b*c*x for a,b,c,x in zip(mass, rho, chi, reads))
        assert matched / (3 * max(chi)) <= total
        assert total**2 <= matched * sum(m*x for m,x in zip(mass, reads))
    print('Pair averaging and oscillation: 81')


def budgets():
    assert F(17, 3) <= 36 and max(27, 4) == 36 * F(3, 4)
    assert (4 - F(1, 3)) / 36 > F(1, 10) > F(1, 18)
    # log(1+x) <= x, x=1/3.
    theta, b = F(3, 16), F(1, 864)
    assert 4 * b * 9 / theta == F(2, 9)
    assert theta + 4 * b * F(4, 3) / theta < F(2, 9)
    assert 1 - 4 * b * F(17, 9) / theta == F(695, 729)
    assert F(7, 64) - 4 / theta / 200 == F(13, 4800)
    assert F(1, 3) - F(2, 9) - 4 / theta / 200 == F(1, 225)
    # Scalar depth examples on log scale. No synthetic NS solution.
    for L in [2000, 4000, 8000, 16000]:
        h0, lam = 1 + log(1+L), 0
        log_B = L - 2*lam
        log_n_before_floor = L - 128*h0
        assert log_n_before_floor > 0
        assert log_n_before_floor - log_B < -900
    print('Costs, response coefficients, depth examples: passed')


if __name__ == '__main__':
    coverage()
    visits()
    budgets()
