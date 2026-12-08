"""Exact finite checks of the endpoint decomposition and proposed payments."""

from fractions import Fraction as Q
from itertools import product


def endpoint_parts(width, left_sign):
    left = (0, left_sign)
    right = (1, -left_sign)
    if width <= 1:
        return ((left, right),)
    return ((left,), (right,))


def check_original_four_terms():
    count = 0
    widths = (Q(1, 8), Q(1, 2), Q(1), Q(3), Q(13))
    for source_width, receiver_width, phase, mask in product(
        widths, widths, range(6), product((0, 1), repeat=3)
    ):
        transition = (
            (Q(1 + phase, 12), Q(1, 12), Q(2, 12)),
            (Q(2, 12), Q(6 - phase, 12), Q(1, 12)),
        )
        kernel = ((Q(4), Q(2), Q(3)), (Q(1), Q(5), Q(2)))

        def pair(i, j):
            return sum(transition[i][x] * kernel[j][x] * mask[x] for x in range(3))

        original = pair(1, 0) - pair(1, 1) - pair(0, 0) + pair(0, 1)
        pieces = []
        for source, receiver in product(
            endpoint_parts(source_width, -1), endpoint_parts(receiver_width, 1)
        ):
            pieces.append(sum(a * b * pair(i, j) for (i, a), (j, b) in product(source, receiver)))
        assert sum(pieces) == original
        for cutoff in range(len(pieces) + 1):
            assert sum(pieces[:cutoff]) + sum(pieces[cutoff:]) == original
        count += 1
    return count


def weight(radius, z):
    return (1 + radius + abs(z)) ** -3


def weight_integral(radius, start, end):
    a = 1 + radius
    if start < 0 < end:
        return weight_integral(radius, start, Q(0)) + weight_integral(radius, Q(0), end)
    if end <= 0:
        return ((a - end) ** -2 - (a - start) ** -2) / 2
    return ((a + start) ** -2 - (a + end) ** -2) / 2


def check_weighted_receiving_costs():
    count = 0
    radii = (Q(0), Q(1, 10), Q(1), Q(6), Q(20))
    widths = (Q(1, 16), Q(1, 4), Q(1), Q(2), Q(8), Q(28))
    for radius, left, width in product(radii, (Q(i, 4) for i in range(-40, 41)), widths):
        right = left + width
        endpoints = weight(radius, left) + weight(radius, right)
        if width <= 1:
            charge = width * weight(radius, (left + right) / 2)
        else:
            charge = endpoints
            assert left + Q(1, 4) < right - Q(1, 4)
        assert charge <= 4 * endpoints
        assert charge <= 8 * weight_integral(radius, left, right)
        count += 1
    for radius, z in product(radii, (Q(i, 8) for i in range(-20, 21))):
        packing = sum(weight(radius, z - i - Q(1, 2)) for i in range(-50, 51))
        assert packing <= 3 / (1 + radius) ** 2
        count += 1
    return count


def check_local_birth_charges():
    count = 0
    for length, peak_scale, width, left in product(
        (Q(1, 32), Q(1, 2), Q(2)), (Q(1, 2), Q(1), Q(4)),
        (Q(1, 16), Q(1, 2), Q(1), Q(2), Q(8)), (Q(i, 3) for i in range(-12, 13))
    ):
        interval_width = width * length
        right = left + interval_width
        peak = peak_scale / length
        if width <= 1:
            midpoint = (left + right) / 2
            local_parts = ((left, right, midpoint, min(1, peak * interval_width)),)
        else:
            cap = length / 4
            local_parts = ((left, left + cap, left, 1), (right - cap, right, right, 1))
            assert local_parts[0][1] < local_parts[1][0]
        for start, end, anchor, charge in local_parts:
            center = (anchor // length + Q(1, 2)) * length
            assert max(abs(start - center), abs(end - center)) <= length
            assert charge <= 8 * peak * (end - start)
            count += 1
    return count


def check_angle_pair_and_scale():
    count = 0
    for a, b in product((Q(i, 8) for i in range(1, 33)), repeat=2):
        if a > b:
            continue
        gap = b**2 - a**2
        assert 0 <= 1 / a - 1 / b <= gap / (2 * a**3)
        assert 0 <= a**-3 - b**-3 <= 3 * gap / (2 * a**5)
        count += 1
    for length, ratio, rho, width in product(
        (Q(1, 8), Q(1, 2), Q(3)), (Q(2), Q(4), Q(16)), (Q(1, 5), Q(1), Q(5)),
        (Q(1, 16), Q(1, 4), Q(1)),
    ):
        distance = length * ratio
        j = width * length
        assert rho * length**2 / distance**3 == (rho / length) / ratio**3
        assert rho * j * length**2 / distance**4 == (rho / length) * width / ratio**4
        count += 1
    return count


def check_early_buffer():
    count = 0
    for root_gamma, peak, scaled_lag, scaled_width in product(
        (Q(1, 32), Q(1, 8), Q(1, 4), Q(1, 2)), (Q(1, 2), Q(1), Q(4)),
        (Q(1), Q(2), Q(6)), (Q(1, 512), Q(1, 16), Q(1, 2), Q(1), Q(3)),
    ):
        duration = (root_gamma / peak) ** 2
        root_duration = root_gamma / peak
        root_lag = scaled_lag / peak
        width = scaled_width / peak
        early = peak / root_lag * min(duration, root_duration * width)
        assert early <= root_gamma * min(1, scaled_width)
        count += 1
    return count


def check_far_payment():
    count = 0
    for length, raw_tail, epsilon in product(
        (Q(1, 2**i) for i in range(1, 17)),
        (Q(1, 2**i) for i in range(1, 17)),
        (Q(1, 16), Q(1, 64), Q(1, 256)),
    ):
        clock = raw_tail / length
        radius_multiplier = 1
        while radius_multiplier**3 < clock / epsilon:
            radius_multiplier *= 2
        assert clock / (1 + radius_multiplier)**3 <= epsilon
        assert (radius_multiplier * length) ** 3 <= 8 * max(
            length**3, raw_tail * length**2 / epsilon
        )
        if length <= raw_tail:
            assert (radius_multiplier * length) ** 3 <= 8 * raw_tail**3 / epsilon
        count += 1
    assert Q(1, 768) + Q(1, 256) == Q(1, 192)
    return count + 1


if __name__ == "__main__":
    checks = (
        ("exact signed endpoint reconstruction", check_original_four_terms),
        ("receiver variation and mass", check_weighted_receiving_costs),
        ("local birth charges", check_local_birth_charges),
        ("angle-pair powers", check_angle_pair_and_scale),
        ("early buffer dependence", check_early_buffer),
        ("far payment and budget", check_far_payment),
    )
    total = 0
    for label, check in checks:
        passed = check()
        total += passed
        print(f"{label}: {passed}")
    print(f"{total} exact checks passed")
