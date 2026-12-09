"""Exact checks for the midpoint symmetry, sign accounting, and budget powers."""

from fractions import Fraction
from itertools import product


def squared_length(vector):
    return sum(component**2 for component in vector)


def check_reflected_energy():
    count = 0
    for radial, axial, other_radial, other_axial, mean in product(range(-2, 3), repeat=5):
        difference = (radial - other_radial, axial + other_axial)
        reflected_difference = (other_radial - radial, other_axial + axial)
        centered_difference = (radial - other_radial, axial + other_axial - 2 * mean)
        energy = squared_length(difference)
        assert energy == squared_length(reflected_difference)
        assert energy <= 2 * squared_length(centered_difference) + 8 * mean**2
        count += 1
    for radius, distance, limit_squared in product(range(1, 5), repeat=3):
        assert (radius**2 + distance**2 < limit_squared) == (
            radius**2 + (-distance) ** 2 < limit_squared
        )
        count += 1
    return count


def check_no_hit_after_edge_mask():
    count = 0
    for center, half_width, start, radial_gap, threshold in product(
        range(-2, 3), range(1, 4), range(-5, 6), range(3), range(1, 6)
    ):
        left = center - half_width
        right = center + half_width
        keep_left = max(radial_gap, abs(start - left)) < threshold
        keep_right = max(radial_gap, abs(start - right)) < threshold
        if start == center:
            continue
        for low, high in ((0, 1), (2, 2), (1, 4)):
            if start < center:
                assert keep_left >= keep_right
                assert keep_left * high - keep_right * low >= 0
            else:
                assert keep_right >= keep_left
                assert keep_left * low - keep_right * high <= 0
            count += 1
    return count


def check_partition_before_edge_mask():
    count = 0
    for left, right, keep_left, keep_right in product(range(4), range(4), (0, 1), (0, 1)):
        mirror_pair = [(left, right), (right, left)]
        full = sum(a - b for a, b in mirror_pair)
        assert full == 0
        for confined, low_field, low_path, radial_cut in product((False, True), repeat=4):
            crossed_payment = 0
            older_payments = 0
            escape_payment = 0
            residual = 0
            new_cut = confined and (low_field or low_path)
            for a, b in mirror_pair:
                for term, keep in ((a, keep_left), (-b, keep_right)):
                    if new_cut:
                        crossed_payment += term
                    elif not keep or radial_cut:
                        older_payments += term
                    elif not confined:
                        escape_payment += term
                    else:
                        residual += term
            assert crossed_payment + older_payments + escape_payment + residual == full
            if confined and not new_cut and not radial_cut and (keep_left or keep_right):
                assert not low_field and not low_path
            count += 1

    # Removing the original far edge before reflection leaves an even component.
    actual = (Fraction(7, 4), Fraction(1, 4))
    reflected = actual[::-1]
    assert (actual[0] - actual[1]) + (reflected[0] - reflected[1]) == 0
    assert actual[0] + reflected[0] == 2
    return count + 1


def check_window_shares():
    count = 0
    for a, ell, rho, constant in product(range(1, 5), repeat=4):
        share = Fraction(1, 4096)
        root_q = share * ell / (constant * a)
        q = root_q**3
        assert (Fraction(rho, ell) * root_q) ** 3 == Fraction(rho, ell) ** 3 * q
        assert Fraction(rho, ell) * root_q == share * rho / (constant * a)
        count += 1

    for a, diffusion_length, birth_radius, constant in product(range(1, 5), repeat=4):
        dissipation = Fraction(diffusion_length**2, a)
        radius = constant * (birth_radius + a + diffusion_length)
        factored = a * (Fraction(1, radius) + dissipation / radius**2)
        assert factored <= Fraction(1, constant) + Fraction(1, constant**2)
        count += 1

    for critical_budget in range(20):
        old_coefficient = Fraction(1, 256) - Fraction(1, 1024)
        new_coefficient = 2 * Fraction(1, 4096)
        balance = Fraction(critical_budget, 256) + 1
        balance -= (old_coefficient + new_coefficient) * critical_budget
        assert balance == Fraction(critical_budget, 2048) + 1
        count += 1
    return count


if __name__ == "__main__":
    counts = (
        check_reflected_energy(),
        check_no_hit_after_edge_mask(),
        check_partition_before_edge_mask(),
        check_window_shares(),
    )
    print(f"{sum(counts):,} exact arithmetic checks passed: {counts}")
