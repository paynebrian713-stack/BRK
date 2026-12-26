"""Finite arithmetic checks only. No PDE, trace existence or singularity test."""
from fractions import Fraction as F
from itertools import product
from math import exp, expm1, isclose
from random import Random


def split_checks():
    count = 0
    for q, qh, low, high, cov, grad in product(range(5), range(5), range(4),
                                               (0, 1), range(5), range(7)):
        if high and low:
            continue
        lo = F(low, 3)
        d = min(lo, F(cov, 3))
        y = d * max(0, q-qh)
        parts = [(1-high-lo)*q, high*q, (lo-d)*q, d*min(q, qh)]
        a = sum(parts)
        assert min(parts) >= 0 and a + y == q
        eta = max(0, a-grad)
        assigned = [F(x, a)*eta if a else 0 for x in parts]
        assert sum(assigned) == eta
        for x, value in zip(parts, assigned):
            assert max(0, x-grad) <= value <= min(x, eta)
            # Extremizers are obtained by spending on x first or last.
            assert max(0, x-max(0, grad-(a-x))) == min(x, eta)
        count += 1
    return count


def forced_share():
    rng = Random(241226)
    passed = 0
    for _ in range(8000):
        total, y, yin, other, inside, outside, omitted, tagged, err = (0,)*9
        for _ in range(9):
            # Includes the density weight. b is the true -U contribution.
            b = rng.randrange(-3, 17)
            angle = rng.randrange(5)
            tag = b-rng.randrange(4)
            q = max(0, min(b, tag)-angle)
            yx = rng.randrange(q+1)
            grad = rng.randrange(6)
            p = b-angle-grad
            u = max(0, p-yx)
            rem = max(0, q-yx-grad)
            assert 0 <= u-rem <= b-tag
            assert u+yx <= max(b, 0)
            total += p
            y += yx
            other += u
            err += b-tag
            if rng.randrange(2):
                yin += yx
                inside += rem
            else:
                outside += max(b, 0)
                omitted += rem
            tagged += rem
        if total < 0:
            continue
        mx = max(0, total-other)
        md = max(0, total-other-(y-yin))
        assert 0 <= md <= mx <= y and md <= yin
        fixed = md+min(total-md, inside)
        adaptive = mx+min(total-mx, inside)
        assert total <= fixed+err+outside
        assert total <= adaptive+err+omitted
        assert total-min(total, tagged) >= mx
        passed += 1
    assert passed > 1000
    return passed


def exponents():
    r, h, energy = F(5, 12), F(1), F(1, 6)
    assert 3*r == h+F(1, 4) and 3*energy == F(1, 2)
    assert 3*r-h == F(1, 4)          # energy of one high-mean cell
    assert F(1, 4)+F(1, 12) < r < F(1, 2)
    assert h-2*(F(1, 4)+F(1, 12)) > 0
    # The critical angular and energy weights in (11) cancel exactly.
    for gamma, theta, c in product([F(1, 3), F(4), F(9, 5)],
                                   [F(1, 9), F(1, 2), F(1)],
                                   [F(1, 3), F(3), F(10)]):
        r6 = c**6 * gamma**4 * theta**2  # E_a = h = 1
        assert theta**2 * gamma**4 / r6 == c**(-6)
    for j in range(2, 150):
        H, R, speed = F(1, j**12), F(1, j**5), j**7
        nu = H / R**2
        assert R**12 == H**5 and speed == R/H
        assert j * speed**2 * R**3 == 1
        assert j * (nu*speed)**4 * R**3 == j**6
        assert j * speed**2 * R * H == F(1, j**2)
        assert H * (speed/R) == 1
        assert (1/R)**2 * H == nu


def window_bounds():
    # Exact step propagation for the scalar comparison with periodic forcing
    # and nonconstant positive input satisfying the same one-window bound.
    rng = Random(6153)
    cases = 0
    for n, beta, length, K in product([4, 9, 17], [.02, .06, .119],
                                      [.25, 1., 2.], [.03, .7, 2.]):
        dt = length/n
        mass = [rng.random()**5 for _ in range(n)]
        profile = [x*beta*n/sum(mass) for x in mass]
        w = 2.
        d = .125-beta
        for i in range(1, 401):
            v = profile[i % n] * rng.random()
            rate = 2*(v-.125)
            response = expm1(rate*dt)/rate if rate else dt
            w = exp(rate*dt)*w+2*K*response
            upper = exp(2*beta*length)*(2*exp(-2*d*i*dt)+K/d)
            assert w <= upper or isclose(w, upper)
            cases += 1
    return cases


if __name__ == "__main__":
    print("Four shares and single-use gradient:", split_checks())
    print("Nonnegative growth slices, tagged and physical budgets:", forced_share())
    exponents()
    print("Critical radius, trace, family and weighted powers: OK")
    print("Scalar window inequalities:", window_bounds())
