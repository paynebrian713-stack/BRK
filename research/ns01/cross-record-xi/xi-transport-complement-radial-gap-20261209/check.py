"""Exact algebra and stopping geometry checks for the accompanying proof."""

from fractions import Fraction
from itertools import product


def check_edge_accounting():
    count = 0
    signs = (1, -1, -1, 1)
    for raw_terms in product(range(3), repeat=4):
        terms = [value * sign for value, sign in zip(raw_terms, signs)]
        for discarded in product((False, True), repeat=4):
            removed = sum(value for value, mask in zip(terms, discarded) if mask)
            kept = sum(value for value, mask in zip(terms, discarded) if not mask)
            assert sum(terms) == removed + kept
            count += 1
    for sqrt_m, sqrt_r, sqrt_rho, g_i, g_j in product(range(1, 4), repeat=5):
        r = sqrt_r**2
        rho = sqrt_rho**2
        source_measure = Fraction(sqrt_m * sqrt_r * r, 2 * g_i)
        target_measure = Fraction(sqrt_m * sqrt_rho * rho, 2 * g_j)
        prefactor = Fraction(4 * g_i * g_j, sqrt_m**2 * sqrt_r * sqrt_rho)
        assert prefactor * source_measure * target_measure == r * rho
        count += 1
    return count


def check_distance_payment():
    count = 0
    for radius, target in product(range(1, 9), repeat=2):
        gap = abs(radius - target)
        if gap == 0:
            continue
        midpoint = Fraction(radius + target, 2)
        if target < radius:
            assert midpoint >= Fraction(radius, 2)
            d = Fraction(gap**2, 16)
            assert 2 * d / radius <= Fraction(gap, 8)
        for terminal in map(Fraction, range(1, 12)):
            if abs(terminal - target) < Fraction(gap, 2):
                assert abs(terminal - radius) > Fraction(gap, 2)
                assert (terminal - radius) * (target - radius) > 0
            count += 1
    for a, dissipation, h, gap in product(range(1, 6), repeat=4):
        if gap >= h * a and gap**2 >= h**2 * a * dissipation:
            bound = a * (Fraction(1, gap) + Fraction(dissipation, gap**2))
            assert bound <= Fraction(1, h) + Fraction(1, h**2)
            count += 1
    return count


def check_gate_aperture():
    count = 0
    for numerator in range(1, 37):
        aperture_scale = Fraction(numerator, 6)
        threshold = aperture_scale**-2
        for right in range(25):
            x_plus = Fraction(right, 24)
            p_squared = aperture_scale**2 * x_plus
            for left in range(right + 1):
                x_minus = Fraction(left, 24)
                mass_increment = max(0, x_plus - max(x_minus, threshold))
                normalized_cost = aperture_scale * mass_increment
                assert 0 <= mass_increment <= x_plus - x_minus
                if p_squared <= 1:
                    assert normalized_cost == 0
                for zeta in (Fraction(1, 16), Fraction(1, 8), Fraction(1, 4)):
                    if 1 < p_squared <= (1 + zeta)**2:
                        assert normalized_cost <= 2 * zeta
                count += 1
    return count


def check_budget():
    beta = Fraction(1, 256)
    share = beta / 14
    count = 0
    for dissipation, remaining in product(range(12), repeat=2):
        paid = 7 * share * dissipation
        balance = (beta * dissipation + 1 + remaining) - paid
        assert balance == beta / 2 * dissipation + 1 + remaining
        count += 1
    return count


if __name__ == "__main__":
    counts = (
        check_edge_accounting(),
        check_distance_payment(),
        check_gate_aperture(),
        check_budget(),
    )
    print(f"{sum(counts):,} exact cases passed: {counts}")
