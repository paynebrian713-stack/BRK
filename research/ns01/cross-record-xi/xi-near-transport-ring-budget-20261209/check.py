"""Recompute the angular scale, time envelope, and original budget arithmetic."""

from fractions import Fraction
from itertools import product
from math import asinh, cos, cosh, log, pi, sin, sinh, sqrt


def ring_kernel(radius, target, axial_distance):
    gap = sqrt((radius - target) ** 2 + axial_distance**2)
    angle_scale = gap / sqrt(radius * target)
    end = asinh(pi / angle_scale)
    steps = 512
    dv = end / steps
    integral = 0.0
    for index in range(steps + 1):
        v = index * dv
        angle = angle_scale * sinh(v)
        distance = sqrt(gap**2 + 4 * radius * target * sin(angle / 2) ** 2)
        if index in (0, steps):
            weight = 1
        else:
            weight = 4 if index % 2 else 2
        integral += weight * cos(angle) * angle_scale * cosh(v) / distance
    return radius * integral * dv / (6 * pi)


def check_ring_geometry():
    count = 0
    for radius, shift in product((0.5, 0.875, 1, 1.125, 1.5, 2, 4), (0, 2, 4, 8, 16, 28, 48)):
        target = 1
        axial_distance = 2.0**-shift
        gap = sqrt((radius - target) ** 2 + axial_distance**2)
        potential = ring_kernel(radius, target, axial_distance)
        assert 0 <= potential <= 3 * (1 + max(0, log(target / gap)))
        if radius == target and shift >= 16:
            assert potential >= log(target / gap) / (4 * pi)
        assert abs(ring_kernel(4 * radius, 4 * target, 4 * axial_distance) - potential) < 1e-11
        count += 1
    return count


def time_primitive(elapsed, radius):
    if elapsed == 0:
        return 0.0
    if elapsed >= radius**2:
        return elapsed + radius**2 / 2
    return elapsed * (1.5 + log(radius / sqrt(elapsed)))


def check_time_estimate():
    count = 0
    for radius, length, first, second in product(
        (2**-12, 2**-5, 1, 8), (2**-20, 2**-8, 0.5, 2), (0.25, 1, 32), (0, 0.5, 12)
    ):
        for offset in (0, length / 8, length, 3 * length):
            # Two disjoint receiver pulses after the birth at elapsed time zero.
            start_second = offset + 2 * length
            end_first = offset + length
            end_second = start_second + 2 * length
            observed = first * (
                time_primitive(end_first, radius) - time_primitive(offset, radius)
            ) + second * (
                time_primitive(end_second, radius) - time_primitive(start_second, radius)
            )
            mass = length * (first + 2 * second)
            l2_norm = sqrt(length * (first**2 + 2 * second**2))
            split = mass / l2_norm
            envelope = mass * (1 + max(0, log(radius / split))) + l2_norm * split / sqrt(2)
            assert observed <= envelope * (1 + 1e-11)
            count += 1
    return count


def check_original_measure_and_sign():
    count = 0
    for m, r, rho, g_i, g_j in product(range(1, 4), repeat=5):
        # Actual parent scale and radii are the squares of m, r, rho here.
        source_measure = Fraction(m * r**3, 2 * g_i)
        receiver_measure = Fraction(m * rho**3, 2 * g_j)
        paired_prefactor = Fraction(4 * g_i * g_j, m**2 * r * rho)
        assert paired_prefactor * source_measure * receiver_measure == r**2 * rho**2
        count += 1

    for raw_edges in product(range(3), repeat=4):
        for outer in (False, True):
            for path_masses in product((Fraction(0), Fraction(1, 3), Fraction(1)), repeat=4):
                edges = [sign * value for sign, value in zip((1, -1, -1, 1), raw_edges)]
                radius_payment = sum(edges) if outer else 0
                path_payment = 0 if outer else sum(v * p for v, p in zip(edges, path_masses))
                retained = 0 if outer else sum(v * (1 - p) for v, p in zip(edges, path_masses))
                assert radius_payment + path_payment + retained == sum(edges)
                count += 1
    return count


def check_spatial_and_path_budgets():
    count = 0
    for a, ell, rho, constant in product(range(1, 5), repeat=4):
        for epsilon in (Fraction(1, 1024), Fraction(1, 512), Fraction(1, 256)):
            # Using 2 in place of e gives a larger attenuation factor in (8).
            attenuation_upper = Fraction(rho, ell) / (2 + constant * a / (epsilon * ell))
            assert attenuation_upper <= epsilon * rho / (constant * a)
            count += 1

    beta = Fraction(1, 256)
    for dissipation in range(11):
        spent = (beta / 2 + 2 * beta / 8) * dissipation
        assert (beta * dissipation + 1) - spent == dissipation * beta / 4 + 1
        spent_with_reservation = 9 * beta / 18 * dissipation
        assert (beta * dissipation + 1) - spent_with_reservation == dissipation * beta / 2 + 1
        count += 1
    return count


if __name__ == "__main__":
    numeric = check_ring_geometry() + check_time_estimate()
    exact = check_original_measure_and_sign() + check_spatial_and_path_budgets()
    print(f"{numeric:,} numerical checks and {exact:,} exact arithmetic checks passed")
