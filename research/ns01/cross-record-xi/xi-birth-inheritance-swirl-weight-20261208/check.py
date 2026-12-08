"""Finite algebra and indexing checks for the inherited swirl estimates.

The analytic estimates and their scope are in README.md.
"""

from fractions import Fraction as F
from itertools import product


def check_preceding_time_weights():
    checked = 0
    for length, rate, powers in product(
        (F(1, 8), F(1), F(3, 2)),
        (F(0), F(1, 7), F(1, 2), F(1)),
        product((F(0), F(1), F(3)), repeat=3),
    ):
        # Piecewise constant generator on thirds of the predecessor.
        h = length / 3
        by_trace = F(0)
        suffix = F(0)
        for value in reversed(powers):
            by_trace += h * suffix + value * h ** 2 / 2
            suffix += value * h
        by_generation = sum(value * h ** 2 * (F(start) + F(1, 2))
                            for start, value in enumerate(powers))
        assert rate * by_trace / length == rate * by_generation / length
        assert by_generation <= length * suffix
        checked += 1
    return checked


def check_archives():
    checked = 0
    gap = F(1, 4)
    delta = F(1, 8)
    for durations, first, boundary in product(
        product((F(1, 4), F(3, 2), F(5, 2)), repeat=4),
        (0, 1, 2), (F(0), F(1, 2), F(31, 32)),
    ):
        squared = [F(1, 4 ** j) for j in range(len(durations))]
        edges = [F(0)]
        for duration, r2 in zip(durations, squared):
            assert duration >= gap
            edges.append(edges[-1] + duration * r2)
        start = edges[first] + boundary * (edges[first + 1] - edges[first])
        predecessors = []
        for j in range(first, len(durations)):
            left = max(start, edges[j])
            birth, p = left, 0
            while birth < edges[j + 1]:
                anchor = left + max(0, p - 1) * squared[j]
                pred = anchor - delta * squared[j]
                if pred < start:
                    assert j <= first + 1 and p <= 1
                else:
                    if j > 0:
                        assert pred >= edges[j - 1]
                    predecessors.append((j, pred, anchor))
                birth += squared[j]
                p += 1
        cuts = sorted({z for _, a, b in predecessors for z in (a, b)})
        for lo, hi in zip(cuts, cuts[1:]):
            time = (lo + hi) / 2
            labels = [j for j, a, b in predecessors if a < time < b]
            assert len(labels) <= 4
            assert len(set(labels)) <= 2
            if labels:
                assert max(labels) - min(labels) <= 1
                assert all(labels.count(j) <= 2 for j in set(labels))
        checked += 1
    return checked


def check_fixed_old_payment():
    checked = 0
    for p, old_bound, old_sign, extra in product(
        (F(0), F(1), F(250)), (F(1, 4), F(1), F(100)),
        (F(-1), F(0), F(1)), (F(0), F(1, 2), F(7)),
    ):
        beta = F(1, 256)
        full = beta * p + 1 + old_bound + extra
        removed = old_sign * old_bound
        kept = full - removed
        assert kept >= beta * p + 1
        checked += 1
    return checked


def check_axial_and_angular_pairing():
    checked = 0
    for slopes, theta_scale, r in product(
        product((-2, 0, 3), repeat=4), (F(1, 2), F(1), F(3)), (F(1, 5), F(1), F(5)),
    ):
        # Exact interval integration for a piecewise constant axial gradient.
        dx = theta_scale / len(slopes)
        odd_value = sum(slopes) * dx / 2
        assert odd_value ** 2 <= theta_scale * sum(a ** 2 * dx for a in slopes) / 4
        angular = sum((F(a) + 1) ** 2 for a in slopes) * r
        axial = sum(a ** 2 for a in slopes) * r ** 3
        critical_product = sum(abs((a + 1) * a) for a in slopes) * r ** 2
        assert critical_product ** 2 <= angular * axial
        checked += 1
    return checked


def push(matrix, field):
    return tuple(sum(a * b for a, b in zip(row, field)) for row in matrix)


def check_killed_inheritance():
    checked = 0
    for upper, radial, n, initial in product(
        (F(1, 3), F(3, 4), F(8, 9)), (F(1, 40), F(1, 4), F(1)),
        range(1, 10), ((F(1), F(-1)), (F(1, 5), F(3, 2))),
    ):
        short = ((upper / 4, upper * F(3, 4)), (upper / 3, upper / 6))
        end = ((radial / 4, radial * F(3, 4)), (F(0), F(1)))
        state = initial
        for _ in range(n - 1):
            state = push(short, state)
        bound = max(map(abs, initial)) * upper ** (n - 1)
        assert max(map(abs, state)) <= bound
        assert abs(push(end, state)[0]) <= radial * bound
        checked += 1
    return checked


def check_swirl_read_limits():
    checked = 0
    for alphas, raw, peak, cut in product(
        product((F(0), F(1, 3), F(1), F(4, 3)), repeat=2),
        ((F(2), F(8)), (F(0), F(31)), (F(1, 2), F(1, 7))),
        (F(1), F(8), F(64)), (F(1, 3), F(2), F(20)),
    ):
        # alpha is the cube root of a/M, so psi is its square capped at one.
        ang = tuple(peak * a ** 3 for a in alphas)
        refined = tuple(b * min(1, a ** 2) for b, a in zip(raw, alphas))
        assert sum(refined) <= sum(raw)
        for amplitude, a in zip(ang, alphas):
            if amplitude ** 2 * peak <= cut ** 3:
                assert peak * min(1, a ** 2) <= cut
        if sum(raw) <= cut:
            assert sum(refined) <= cut
        checked += 1
    return checked


def check_time_interpolation():
    checked = 0
    for angular, meridional, time in product(
        product((F(0), F(1, 4), F(1), F(3)), repeat=2),
        product((F(0), F(1, 2), F(1)), repeat=2),
        ((F(1, 4), F(1, 2)), (F(1), F(1, 8))),
    ):
        # Cubed amplitude parameters keep every part of Holder rational.
        gen = sum(w * a ** 2 * b ** 3 for w, a, b in zip(time, angular, meridional))
        angle_integral = sum(w * a ** 3 for w, a in zip(time, angular))
        meridional_integral = sum(w * b ** 3 for w, b in zip(time, meridional))
        assert gen ** 3 <= angle_integral ** 2 * meridional_integral
        checked += 1
    return checked


def main():
    checks = (
        ("exact predecessor time weights", check_preceding_time_weights),
        ("predecessor overlap across actual peak bands", check_archives),
        ("fixed old contribution paid before choosing the right endpoint", check_fixed_old_payment),
        ("axial and angular reflection pairing", check_axial_and_angular_pairing),
        ("homogeneous killed inheritance and final axis factor", check_killed_inheritance),
        ("swirl-dependent read weights and caps", check_swirl_read_limits),
        ("time-integrated generation interpolation", check_time_interpolation),
    )
    total = 0
    for label, check in checks:
        n = check()
        print(f"{label}: {n}")
        total += n
    print(f"{total} exact checks passed")


if __name__ == "__main__":
    main()
