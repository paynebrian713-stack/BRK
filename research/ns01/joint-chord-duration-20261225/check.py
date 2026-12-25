"""Finite checks for the duration note. Python 3 standard library, no PDE solver."""

from fractions import Fraction as Q
from itertools import product


def check_exponents():
    # Exponents of Lambda, neglecting powers of log(e Lambda).
    kappa = -Q(3, 4)
    assert (kappa / 2, Q(1, 3) + Q(2, 3) * kappa, kappa) == (
        -Q(3, 8), -Q(1, 6), -Q(3, 4))
    assert 1 - kappa - 2 == -Q(1, 4)
    # Scale change for (V4), written as (N exponent, Lambda exponent).
    def add(x, y):
        return tuple(i + j for i, j in zip(x, y))

    def mul(factor, pair):
        return tuple(factor * s for s in pair)

    radial = (1, Q(1, 2))  # rho / sqrt(h_n)
    delta = add((1, -2), mul(3, radial))  # tau / h_n^(3/2)
    low = mul(Q(1, 2), delta)
    adv = add(low, (-3, 0))
    second = mul(Q(3, 2), radial)
    eps = (-2, -Q(3, 4))
    assert low == (2, -Q(1, 4)) and adv == (-1, -Q(1, 4))
    assert add(second, eps) == (-Q(1, 2), 0)
    assert add(adv, mul(-Q(1, 3), eps)) == (-Q(1, 3), 0)
    assert add(low, mul(-Q(1, 3), eps)) == (Q(8, 3), 0)
    # Off-diagonal annular norm bounds in (V5).
    for p in (Q(3, 2), Q(2)):
        assert min(2/p, 3-2/p) > 0
    assert Q(3, 8) - Q(49, 4096) > Q(1, 3)
    assert Q(1, 8) - Q(53, 4096) > Q(7, 64)
    return low, adv


def check_shells():
    # For a single rearrangement layer, compare the two sides of the
    # geometric summation used in (V1) with a uniform closed form.
    # rho=2^(4k), b=2^(12l), making the sample a rational subsum.
    total = 0
    for ell in range(-7, 8):
        c = Q(2)**(8*ell)
        terms = [min(Q(2)**(2*k+6*ell), Q(2)**(-k+9*ell))
                 for k in range(-80, 81)]
        assert c <= sum(terms) <= (Q(4, 3) + 1)*c
        total += len(terms)
    # Each (j,n) uses its own lookback but the sum at a fixed j uses
    # only the maximum duration, including windows crossing a block edge.
    pairs = 0
    for lengths in product((1, 2, 3, 5), repeat=4):
        price = [Q((5*i*i+3*i+2) % 13, 7) for i in range(64)]
        multiplicity = [0]*len(price)
        cost = Q(0)
        for n, length in enumerate(lengths):
            for t in range(10+11*n, 21+11*n):
                for s in range(t-2*length, t):
                    cost += price[s]
                    multiplicity[s] += 1
        assert max(multiplicity) <= 2*max(lengths)
        assert cost == sum(p*w for p, w in zip(price, multiplicity))
        assert cost <= 2*max(lengths)*sum(price)
        pairs += 1
    return total, pairs


def check_temporal_transfer():
    eta = Q(1, 32)
    cases = 0
    # Exact discrete analogue of (17). Each half-open backward interval
    # is in the same block. Masks vary by late receiver, not by early time.
    for lengths in product((4, 6, 8, 10), repeat=3):
        weight = [Q(0)]*150
        rhs = [Q(0)]*150
        late = Q(0)
        for n, half in enumerate(lengths):
            for t in range(50*n+2*half, 50*(n+1)):
                if (t*t + 2*n) % 7 == 0:
                    continue
                density = Q((11*t + 13*n) % 17 + 1, 19)
                late += density
                for s in range(t-2*half, t-half):
                    assert s//50 == n and s+half <= t
                    weight[s] += Q(1, half)
                    rhs[s] = max(rhs[s], (1-eta)**3*density)
        assert max(weight) <= 1
        assert (1-2*eta)*(1-eta)**3*late <= sum(rhs)
        cases += 1
    # A different length for each receiver can invalidate the column cap.
    # t=2,4,8 with half lengths 1,2,4 all read the first cell.
    assert sum(Q(1, k) for k in (1, 2, 4)) == Q(7, 4)
    # Check the loss for discrete bad-time fractions up to eta.
    for half in (16, 32, 48, 64):
        for bad in range(int(2*half*eta)+1):
            assert Q(half-bad, half) >= 1-2*eta
    return cases


def check_receiver():
    # Jensen/triangle step for a heat average. Compare without floating roots.
    n = 0
    for states in product(range(5), repeat=4):
        q = [Q(1, 8), Q(1, 4), Q(1, 2), Q(1, 8)]
        a = sum(w*x for w, x in zip(q, states))
        b = sum(w*x*x for w, x in zip(q, states))
        for base in range(4):
            cost = sum(w*(x-base)**2 for w, x in zip(q, states))
            # (sqrt(b)-base)^2 <= cost iff b+base^2-cost <= 2*base*sqrt(b)
            lhs = b+base**2-cost
            assert lhs == 2*base*a and lhs**2 <= 4*base**2*b
            n += 1
    return n


def scaling_model():
    # Dimensional comparison only. No claim of any NS history.
    # At each radius, length r^2, width r, rate r^-2, velocity r^-1.
    price = work = Q(0)
    for k in range(1, 81):
        r = Q(1, 2**k)
        price += r*r*r/(r*r)
        work += r*r/(r*r)
        if k > 1:
            assert (k+1)*r < 1
    assert price == 1-Q(1, 2**80) and work == 80
    return work


if __name__ == "__main__":
    if not __debug__:
        raise RuntimeError("Keep assertions active")
    print("Low-cap time exponents:", check_exponents())
    print("Layer terms and variable-window tests:", check_shells())
    print("Fixed-block transfer tests:", check_temporal_transfer())
    print("Density square-root tests:", check_receiver())
    print("Scalar levels with summed price < 1:", scaling_model())
