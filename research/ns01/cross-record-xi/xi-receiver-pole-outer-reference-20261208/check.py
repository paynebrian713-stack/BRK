"""Exact finite checks for the two receiver endpoints and the original budget."""

from fractions import Fraction as Q
from itertools import product


def check_arrival_union():
    count = 0
    positions = (Q(i, 8) for i in range(-24, 129))
    for left, width, aperture, radial_offset, z in product(
        (Q(-1), Q(0)), (Q(1), Q(2), Q(7)), (Q(1, 4), Q(1), Q(5), Q(20)),
        (Q(0), Q(1, 4), Q(2)), positions,
    ):
        right = left + width
        dl = radial_offset**2 + (z - left)**2
        dr = radial_offset**2 + (z - right)**2
        in_left = dl <= aperture**2
        in_right = dr <= aperture**2
        cross_left = in_right and not in_left
        cross_right = in_left and not in_right
        # The exact partition applies to either real kernel and to signed readings.
        left_kernel, right_kernel = 1 / (1 + dl), 1 / (1 + dr)
        whole = (left_kernel - right_kernel) * (in_left or in_right)
        own = left_kernel * in_left - right_kernel * in_right
        cross = left_kernel * cross_left - right_kernel * cross_right
        assert whole == own + cross
        if cross_left:
            assert z >= (left + right) / 2 and abs(z - left) >= width / 2
        if cross_right:
            assert z <= (left + right) / 2 and abs(z - right) >= width / 2
        count += 1
    return count


def check_angular_and_scale_factors():
    count = 0
    for radius, receiver, axial, cosine in product(
        (Q(1, 8), Q(1), Q(5)), (Q(1, 64), Q(1, 2), Q(2), Q(14)),
        (Q(1, 4), Q(3), Q(20)), (Q(0), Q(1, 4), Q(3, 4), Q(1)),
    ):
        base = radius * radius + receiver * receiver + axial * axial
        chord = 2 * radius * receiver * cosine
        assert base - chord >= axial * axial
        assert base + chord >= axial * axial
        assert radius * cosine * chord / axial**3 <= 2 * radius**2 * receiver / axial**3
        count += 1
    for l, q, chi, source, receiver in product(
        (Q(1, 32), Q(1), Q(4)), (Q(1), Q(3), Q(8), Q(128)),
        (Q(1, 64), Q(1)), (Q(1, 5), Q(4)), (Q(1, 8), Q(1), Q(21)),
    ):
        width = q * l
        radial_moment = chi * source * l**2
        kernel_gain = receiver * radial_moment / width**3
        assert kernel_gain / (chi * receiver / l) == source / q**3
        count += 1
    return count


def model_derivative(offset):
    return -2 * offset / (1 + offset**2) ** 2


def check_exact_mirror_identity():
    count = 0
    sources = (
        ((Q(-10), Q(10)),),
        ((Q(-5), Q(-1, 3)),),
        ((Q(-7, 2), Q(-1)), (Q(1, 2), Q(5))),
        ((Q(-1), Q(1)), (Q(2), Q(8)), (Q(9), Q(15))),
    )
    for intervals, left, width, displacement, x in product(
        sources, (Q(-1), Q(0), Q(5, 4)), (Q(1), Q(4), Q(9)),
        (Q(-3), Q(0), Q(1, 2)), (Q(i, 4) for i in range(1, 65)),
    ):
        for pole, orientation in ((left, -1), (left + width, 1)):
            out_offset, in_offset = orientation * x, -orientation * x
            outside = pole - displacement + out_offset
            inside = pole - displacement + in_offset
            a_out = int(any(a < outside < b for a, b in intervals))
            a_in = int(any(a < inside < b for a, b in intervals))
            sign = -orientation
            original = sign * (a_out * model_derivative(out_offset) + a_in * model_derivative(in_offset))
            weight = 2 * x / (1 + x * x) ** 2
            assert original == weight * (a_out - a_in)
            if a_out <= a_in:
                assert original <= 0
            count += 1
    return count


def check_tail_and_near_weights():
    count = 0
    for a, b, near in product(
        (Q(1), Q(2), Q(11), Q(128)),
        (Q(2), Q(4), Q(64), Q(511)),
        (Q(1, 128), Q(1, 8), Q(1, 2), Q(1)),
    ):
        if b <= a:
            continue
        tail_bound = 1 / (2 * (1 + a)**2)
        finite_tail = tail_bound - 1 / (2 * (1 + b)**2)
        assert 0 < finite_tail <= tail_bound
        assert near**2 / 2 <= Q(1, 2)
        count += 1
    return count


def dyadic_threshold(clock, epsilon, exponent):
    level = Q(1)
    while clock > epsilon * level**exponent:
        level *= 2
    return level


def narrow_threshold(clock, epsilon):
    level = Q(1, 2)
    while clock * level**2 > epsilon:
        level /= 2
    return level


def check_window_budget():
    count = 0
    for clocks, sources, epsilon in product(
        product((Q(0), Q(1, 16), Q(1), Q(128)), repeat=3),
        ((Q(1), Q(2), Q(4)), (Q(0), Q(1, 2), Q(7))),
        (Q(1, 128), Q(1, 256), Q(1, 4096)),
    ):
        normalizer = epsilon * sum(sources)
        cross = sum(s * c / dyadic_threshold(c, epsilon, 3)**3 for s, c in zip(sources, clocks))
        far = sum(s * c / dyadic_threshold(c, epsilon, 2)**2 for s, c in zip(sources, clocks))
        end = sum(s * c * narrow_threshold(c, epsilon)**2 for s, c in zip(sources, clocks))
        assert cross <= normalizer and far <= normalizer and end <= normalizer
        count += 1
    for tail, length, epsilon in product(
        (Q(1, 2**n) for n in range(1, 17)),
        (Q(1, 2**n) for n in range(1, 17)),
        (Q(1, 64), Q(1, 256)),
    ):
        if length > tail:
            continue
        clock = tail / length
        far = dyadic_threshold(clock, epsilon, 2)
        cross = dyadic_threshold(clock, epsilon, 3)
        assert (far * length)**2 <= 4 * max(length**2, tail * length / epsilon)
        assert (cross * length)**3 <= 8 * max(length**3, tail * length**2 / epsilon)
        count += 1
    assert Q(1, 256) + Q(1, 768) == Q(1, 192)
    return count + 1


if __name__ == "__main__":
    checks = (
        ("original arrival union", check_arrival_union),
        ("angular cancellation and width", check_angular_and_scale_factors),
        ("signed full-distance mirror identity", check_exact_mirror_identity),
        ("outer and inner weight integrals", check_tail_and_near_weights),
        ("physical localization and fixed budget", check_window_budget),
    )
    total = 0
    for label, check in checks:
        passed = check()
        total += passed
        print(f"{label}: {passed}")
    print(f"{total} exact checks passed")
