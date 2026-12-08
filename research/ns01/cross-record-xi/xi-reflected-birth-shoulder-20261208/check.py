"""Exact finite checks of the mirror comparison, level costs, and original budget."""

from fractions import Fraction as Q
from itertools import product


def positive(value):
    return max(0, value)


def check_mirror_sign():
    count = 0
    for outside, inside in product((0, 1), repeat=2):
        for derivative_out, derivative_in, x, d in product(
            (Q(-3), Q(-1, 3), Q(0), Q(1, 16), Q(1, 4), Q(3)),
            (Q(-5), Q(-1, 2), Q(0)),
            (Q(1, 32), Q(1, 4), Q(1, 2), Q(1), Q(3, 2)),
            (Q(1, 4), Q(1), Q(4)),
        ):
            if derivative_out + derivative_in > 0 or derivative_out > x / d:
                continue
            matched = min(outside, inside)
            unmatched_out = positive(outside - inside)
            unmatched_in = positive(inside - outside)
            original = outside * derivative_out + inside * derivative_in
            deficit = unmatched_out * positive(derivative_out)
            negative = (
                -matched * (derivative_out + derivative_in)
                - unmatched_in * derivative_in
                + unmatched_out * positive(-derivative_out)
            )
            assert negative >= 0 and original == deficit - negative
            assert original <= unmatched_out * x / d
            if outside <= inside:
                assert original <= 0
            if x * x <= 2 * d:
                assert 1 / x - x / (2 * d) >= 0
            count += 1
    return count


def check_mirror_geometry():
    count = 0
    for left, length, q, proportion, move in product(
        (Q(-1), Q(0), Q(1, 2)), (Q(1, 16), Q(1, 2), Q(3)),
        (Q(1), Q(2), Q(4), Q(19)),
        (Q(1, 64), Q(1, 8), Q(1, 4), Q(1, 2)),
        (Q(-2), Q(0), Q(1, 3)),
    ):
        right = left + q * length
        width = proportion * length
        assert left - move + width <= right - move - width
        assert width * width <= 2 * length * length
        for distance in (width / 3, width / 2, width):
            out_left, in_left = left - move - distance, left - move + distance
            out_right, in_right = right - move + distance, right - move - distance
            assert out_left < left - move < in_left <= in_right < right - move < out_right
            assert (out_left + in_left) / 2 == left - move
            assert (out_right + in_right) / 2 == right - move
            count += 1
    # Both exterior pieces of this interval have mirrors despite excess total span.
    left, right, width = Q(0), Q(4), Q(1, 2)
    source_left, source_right = left - width, right + width
    assert source_right - source_left > right - left
    for distance in (width / 4, width):
        assert source_left <= left + distance <= source_right
        assert source_left <= right - distance <= source_right
    return count + 1


def check_level_cake():
    count = 0
    values = [Q(i, 2) for i in range(9)]
    for outside, inside in product(values, repeat=2):
        full = positive(outside - inside)
        for bottom, top in product(values, repeat=2):
            if bottom > top:
                continue
            endpoints = sorted({Q(0), bottom, top, outside, inside})
            unrestricted = Q(0)
            chosen = Q(0)
            for left, right in zip(endpoints, endpoints[1:]):
                test_level = (left + right) / 2
                indicator_defect = positive(int(test_level < outside) - int(test_level < inside))
                unrestricted += (right - left) * indicator_defect
                if bottom <= test_level <= top:
                    chosen += (right - left) * indicator_defect
            assert unrestricted == full
            assert 0 <= chosen <= full
            count += 1
    return count


def check_weighted_variation():
    count = 0
    for width, total, left_fraction, right_fraction in product(
        (Q(1, 64), Q(1, 2), Q(3)), (Q(1), Q(4), Q(7)),
        (Q(0), Q(1, 4), Q(1, 2), Q(3, 4)),
        (Q(1, 4), Q(1, 2), Q(3, 4), Q(1)),
    ):
        left, right = width * left_fraction, width * right_fraction
        if left >= right:
            continue
        # G is constant of size total on one piece at distances in [left, right].
        first = (right**3 - left**3) / 3 - left * (right**2 - left**2) / 2
        second = (right - left) * (width**2 - right**2) / 2
        by_x = total * (first + second)
        by_y = total * (width**2 * (right - left) - (right**3 - left**3) / 3) / 2
        assert by_x == by_y
        assert by_x <= width**2 * total * (right - left) / 2
        count += 1
    for width, fraction in product((Q(1, 2), Q(1), Q(7)), (Q(1, 32), Q(1, 4), Q(1, 2))):
        transition = width * fraction
        moment = transition**2 / 3 + (width**2 - transition**2) / 2
        assert moment == width**2 / 2 - transition**2 / 6
        assert moment >= width**2 / 3
        count += 1
    return count


def check_shared_displacement():
    count = 0
    for weights, shifts in product(
        product((Q(0), Q(1, 4), Q(2)), repeat=3),
        product((Q(-3), Q(-1, 2), Q(0), Q(4)), repeat=3),
    ):
        total = sum(weights)
        if total == 0:
            continue
        mean = sum(w * s for w, s in zip(weights, shifts)) / total
        variance = sum(w * (s - mean) ** 2 for w, s in zip(weights, shifts))
        two_level = sum(
            weights[i] * weights[j] * (shifts[i] - shifts[j])**2
            for i, j in product(range(3), repeat=2)
        ) / (2 * total)
        assert variance == two_level
        for displacement in (Q(-5), Q(0), Q(2), mean):
            cost = sum(w * (displacement - s)**2 for w, s in zip(weights, shifts))
            assert cost == variance + total * (displacement - mean)**2
            assert cost >= variance
            count += 1
    return count


def paid_width(clock, target):
    width = Q(1, 2)
    while width**2 * clock > target:
        width /= 2
    return width


def check_original_gate_payment():
    count = 0
    for clocks, birth_costs, epsilon in product(
        product((Q(0), Q(1, 4), Q(2), Q(256)), repeat=3),
        ((Q(1), Q(2), Q(5)), (Q(0), Q(3), Q(1))),
        (Q(1, 64), Q(1, 256), Q(1, 4096)),
    ):
        payments = [
            paid_width(clock, epsilon)**2 * clock * cost
            for clock, cost in zip(clocks, birth_costs)
        ]
        assert sum(payments) <= epsilon * sum(birth_costs)
        count += 1
    assert Q(1, 256) + Q(1, 768) == Q(1, 192)
    return count + 1


if __name__ == "__main__":
    checks = (
        ("signed mirror balance", check_mirror_sign),
        ("receiver mirror geometry", check_mirror_geometry),
        ("source layer cake", check_level_cake),
        ("quadratic width and variation", check_weighted_variation),
        ("shared displacement variance", check_shared_displacement),
        ("original gate and one-time payment", check_original_gate_payment),
    )
    total = 0
    for label, check in checks:
        count = check()
        print(f"{label}: {count}")
        total += count
    print(f"{total} exact checks passed")
