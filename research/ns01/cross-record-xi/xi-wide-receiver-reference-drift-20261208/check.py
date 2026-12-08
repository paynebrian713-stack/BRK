"""Finite rational diagnostics for the reflection and drift estimates."""

from fractions import Fraction as Q
from itertools import product


def terminal(z, left, right, radial_offset, aperture):
    left_distance = radial_offset**2 + (z - left)**2
    right_distance = radial_offset**2 + (z - right)**2
    if min(left_distance, right_distance) > aperture**2:
        return Q(0)
    # Positive even decreasing model kernel. Only its order enters the test.
    return 1 / (1 + left_distance) - 1 / (1 + right_distance)


def check_reflections():
    count = 0
    for left, width, offset, aperture in product(
        (Q(-3, 4), Q(0)), (Q(1, 4), Q(1), Q(2), Q(7), Q(32)),
        (Q(0), Q(1, 4), Q(1), Q(2)), (Q(1, 8), Q(1, 2), Q(1), Q(10)),
    ):
        right = left + width
        for fraction, displacement in product(
            (Q(i, 12) for i in range(13)),
            (Q(1, 64), Q(1, 8), Q(1, 2), Q(3, 2), Q(5), Q(17), Q(40)),
        ):
            center = left + width * fraction
            t_minus = terminal(center - displacement, left, right, offset, aperture)
            t_plus = terminal(center + displacement, left, right, offset, aperture)
            assert t_minus >= t_plus
            count += 1
    assert terminal(Q(-2), Q(0), Q(8), Q(0), Q(1)) < terminal(
        Q(-1), Q(0), Q(8), Q(0), Q(1)
    )
    return count + 1


def check_inner_strips():
    count = 0
    for position, displacement, radial_offset, width in product(
        (Q(i, 64) for i in range(8, 17)), (Q(i, 48) for i in range(12, 17)),
        (Q(1, 8), Q(3, 16), Q(1, 4)), (Q(2), Q(6), Q(20)),
    ):
        lower = position - displacement
        upper = position + displacement
        assert upper < width / 2
        assert max(lower**2, upper**2) + radial_offset**2 < 1
        assert upper**2 - lower**2 == 4 * position * displacement >= Q(1, 8)
        assert abs(lower - width) >= abs(upper - width)
        count += 1
    return count


def check_positive_radial_transform():
    count = 0
    for radius, degree in product((Q(1, 64), Q(1, 4), Q(1), Q(2)), range(12)):
        g_first = (degree + 2) * radius ** (degree + 1)
        g_second = (degree + 2) * (degree + 1) * radius**degree
        f_first = degree * radius ** (degree - 1)
        f_second = degree * (degree - 1) * radius ** (degree - 2)
        assert g_second - g_first / radius == radius**2 * (
            f_second + 3 * f_first / radius
        )
        count += 1
    return count


def check_weighted_energy_and_width():
    count = 0
    for weight, slope, gradient, value, length in product(
        (Q(1, 64), Q(1, 8), Q(1)), (Q(0), Q(1, 8), Q(1)),
        (Q(-4), Q(-1, 4), Q(0), Q(1, 3), Q(3)), (Q(-2), Q(1, 3), Q(5)),
        (Q(1, 32), Q(1, 2), Q(2)),
    ):
        derivative = -slope * weight / length
        assert -derivative * value * gradient <= (
            weight * gradient**2 + slope**2 * weight * value**2 / length**2
        ) / 2
        count += 1

    for lag_root, ratio, q, rho, chi, source_mass in product(
        (Q(1, 16), Q(1, 2), Q(3)), (Q(1), Q(2), Q(7)),
        (Q(1, 32), Q(1, 2), Q(1), Q(4), Q(256)), (Q(1, 8), Q(1), Q(6)),
        (Q(1, 64), Q(1)), (Q(1, 4), Q(2)),
    ):
        length = lag_root * ratio
        width = q * lag_root
        beta = min(1, q)
        receiver = rho * beta / lag_root
        gradient_budget = chi * source_mass * rho**2 * min(width, length) / length**3
        assert gradient_budget / (chi * receiver)**2 <= source_mass / (chi * beta)
        count += 1
    return count


def interval_for_coverage(center, radius, source_min, source_max):
    return center - radius - source_min, center + radius - source_max


def project(displacement, interval):
    left, right = interval
    assert left <= right
    return min(right, max(left, displacement))


def check_coverage_and_cost():
    count = 0
    for start, width, radius, displacement in product(
        (Q(i, 2) for i in range(-8, 9)), (Q(1, 4), Q(2), Q(3), Q(8), Q(20)),
        (Q(1), Q(2), Q(5), Q(12)), (Q(-8), Q(-1), Q(0), Q(3), Q(12)),
    ):
        interval = interval_for_coverage(Q(0), radius, start, start + width)
        if width > 2 * radius:
            assert interval[0] > interval[1]
            continue
        moved = project(displacement, interval)
        assert -radius <= start + moved <= start + width + moved <= radius
        original_interval = interval_for_coverage(Q(0), Q(1), start, start + width)
        if width <= 2:
            older = project(displacement, original_interval)
            assert (moved - displacement) ** 2 <= (older - displacement) ** 2
        for share in (Q(0), Q(1, 4), Q(1)):
            feasible = interval[0] + share * (interval[1] - interval[0])
            assert (moved - displacement) ** 2 <= (feasible - displacement) ** 2
        count += 1
    for weights, shift in product(
        product((Q(1, 8), Q(1, 2), Q(1)), repeat=3),
        (Q(-4), Q(-1, 2), Q(0), Q(5, 2), Q(7)),
    ):
        durations = (Q(1, 4), Q(1, 3), Q(5, 12))
        inverse_mass = sum(dt / p for dt, p in zip(durations, weights))
        changes = [shift / (inverse_mass * p) for p in weights]
        assert sum(dt * change for dt, change in zip(durations, changes)) == shift
        assert sum(dt * p * change**2 for dt, p, change in zip(
            durations, weights, changes
        )) == shift**2 / inverse_mass
        count += 1
    return count


def check_complement_once():
    count = 0
    for kept_a, far_a, kept_b, far_b, other in product(range(-2, 3), repeat=5):
        complete_a = kept_a + far_a
        if complete_a > 0:
            continue
        original = other + complete_a + kept_b + far_b
        assert original <= other + kept_b + abs(far_b)
        count += 1
    assert Q(1, 256) + Q(1, 768) == Q(1, 192)
    return count + 1


if __name__ == "__main__":
    checks = (
        ("two-endpoint reflection order", check_reflections),
        ("inner-strip geometry", check_inner_strips),
        ("radial heat transformation", check_positive_radial_transform),
        ("weighted energy and width factors", check_weighted_energy_and_width),
        ("coverage and projected drift cost", check_coverage_and_cost),
        ("one count in the original complement", check_complement_once),
    )
    total = 0
    for label, check in checks:
        passed = check()
        total += passed
        print(f"{label}: {passed}")
    print(f"{total} exact checks passed")
