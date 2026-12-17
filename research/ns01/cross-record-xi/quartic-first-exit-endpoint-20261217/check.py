"""Check the dyadic cost and two-leg comparison used in the NS-01 endpoint estimate."""

from fractions import Fraction
from itertools import product
from math import log, log1p


def dyadic_cost_checks():
    count = 0
    for power in range(25):
        for numerator in range(8, 16):
            radius_ratio = Fraction(2**power * numerator, 8)
            split = power if numerator == 8 else power + 1
            cutoff = split + 12
            partial = sum((1 + j) * min(1, radius_ratio / 2**j) for j in range(cutoff + 1))
            tail = radius_ratio * (cutoff + 3) / 2**cutoff
            # For M = 2^split the infinite sum has this exact value.
            rounded_cost = Fraction(split * split + 5 * split + 8, 2)
            assert partial + tail <= rounded_cost <= 4 * (1 + split) ** 2
            if numerator == 8:
                assert partial + tail == rounded_cost
            count += 1
    return count


def two_leg_checks():
    values = [Fraction(j, 2) for j in range(-4, 5)]
    pairs = list(product((-1, 1), repeat=2))
    count = 0
    for ell1, ell2, strain1, strain2 in product(values, repeat=4):
        excess = max(ell1 - strain1, 0) + max(ell2 - strain2, 0)
        best = min(
            (1 - q1) * strain1 + q1 * ell1 + (1 - q2) * strain2 + q2 * ell2
            for q1, q2 in pairs
        )
        assert best == ell1 + ell2 - 2 * excess
        assert excess >= max(0, ell1 + ell2 - strain1 - strain2)
        count += 1
    return count


def timing_example():
    ell = clock = 64
    strain, kappa = 2 * ell, 8
    previous_h0 = strain - clock + log1p(clock)
    previous_h1 = ell + 1.5 * log1p(clock) - (strain - ell - 2 * clock) ** 2 / (4 * (1 + clock))
    assert min(previous_h0, previous_h1) > kappa
    assert ell > max(1, kappa - log1p(kappa))
    late_strain_excess, early_strain_excess = ell, 0
    for excess, paid in [(late_strain_excess, True), (early_strain_excess, False)]:
        assert (ell - 2 * excess + 2 * log(2 + ell) <= kappa) == paid


if __name__ == "__main__":
    print(f"dyadic sums (exact): {dyadic_cost_checks()}")
    print(f"two-leg comparisons (exact): {two_leg_checks()}")
    timing_example()
    print("timing example with identical whole-interval data: passed")
