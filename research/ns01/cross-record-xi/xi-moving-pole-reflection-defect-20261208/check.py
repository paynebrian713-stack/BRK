"""Exact finite checks of the reflection identity and its original accounting."""

from fractions import Fraction as Q
from itertools import product


def add(x, y):
    return tuple(a + b for a, b in zip(x, y))


def subtract(x, y):
    return tuple(a - b for a, b in zip(x, y))


def half(x):
    return tuple(a / 2 for a in x)


def dot(x, y):
    return sum(a * b for a, b in zip(x, y))


def reflect_vector(v):
    radial, axial = v
    return (radial, -axial)


def check_velocity_and_source_parity():
    count = 0
    values = (Q(-2), Q(-1, 4), Q(0), Q(1), Q(3, 2))
    for radial_p, axial_p, radial_m, axial_m, speed in product(values, repeat=5):
        b_p = (radial_p, axial_p - speed)
        b_m = (radial_m, axial_m - speed)
        even_p = half(add(b_p, reflect_vector(b_m)))
        even_m = half(add(b_m, reflect_vector(b_p)))
        odd_p, odd_m = subtract(b_p, even_p), subtract(b_m, even_m)
        assert even_p == reflect_vector(even_m)
        assert odd_p == tuple(-x for x in reflect_vector(odd_m))
        assert even_p[1] == (axial_p - axial_m) / 2
        assert odd_p[1] == (axial_p + axial_m) / 2 - speed
        assert dot(odd_p, odd_p) <= (dot(b_p, b_p) + dot(b_m, b_m)) / 2

        grad_p, grad_m = (Q(3, 2), Q(-1, 4)), (Q(3, 2), Q(1, 4))
        assert dot(even_p, grad_p) == dot(even_m, grad_m)
        assert dot(odd_p, grad_p) == -dot(odd_m, grad_m)
        signed = (radial_p, axial_m)
        even = (signed[0] + signed[1]) / 2
        odd = (signed[0] - signed[1]) / 2
        actual = signed[0] * dot(b_p, grad_p) + signed[1] * dot(b_m, grad_m)
        assert actual == 2 * even * dot(even_p, grad_p) + 2 * odd * dot(odd_p, grad_p)
        averaged_mass = (abs(signed[0]) + abs(signed[1])) / 2
        assert abs(even) <= averaged_mass and abs(odd) <= averaged_mass
        count += 1
    return count


def endpoint_measure(intervals):
    out = {}
    for left, right in intervals:
        out[left] = out.get(left, 0) - 1
        out[right] = out.get(right, 0) + 1
    return out


def check_birth_derivative_sign():
    count = 0
    layers = (((-2, 2),), ((-3, -1), (1, 3)), ((-4, -2), (1, 3)), ((0, 2),))
    for intervals, center in product(layers, (Q(-1), Q(0), Q(1, 2), Q(3))):
        shifted = [(left - center, right - center) for left, right in intervals]
        measure = endpoint_measure(shifted)
        reflected_occupation = endpoint_measure([(-right, -left) for left, right in shifted])
        for x in set(measure) | set(reflected_occupation):
            projected = Q(measure.get(x, 0) + measure.get(-x, 0), 2)
            derivative_defect = Q(measure.get(x, 0) - reflected_occupation.get(x, 0), 2)
            assert projected == derivative_defect
            count += 1
    return count


def reflect_matrix(matrix):
    return tuple(tuple(matrix[1 - i][1 - j] for j in (0, 1)) for i in (0, 1))


def average_matrix(a, b):
    return tuple(half(add(x, y)) for x, y in zip(a, b))


def row_times(row, matrix):
    return tuple(sum(row[i] * matrix[i][j] for i in (0, 1)) for j in (0, 1))


def matrix_times(matrix, column):
    return tuple(dot(row, column) for row in matrix)


def check_finite_signed_duhamel():
    count = 0
    matrices = (
        ((Q(1, 2), Q(1, 8)), (Q(1, 4), Q(1, 4))),
        ((Q(2, 3), Q(0)), (Q(1, 5), Q(1, 5))),
        ((Q(1, 4), Q(1, 4)), (Q(1, 8), Q(1, 2))),
    )
    for sequence, source in product(product(matrices, repeat=3), product(range(-2, 3), repeat=2)):
        symmetric = [average_matrix(a, reflect_matrix(a)) for a in sequence]
        terminal = (Q(2), Q(2))
        reference = [terminal] * 4
        for i in range(2, -1, -1):
            reference[i] = matrix_times(symmetric[i], reference[i + 1])
            assert reference[i][0] == reference[i][1]

        current = tuple(map(Q, source))
        source_even = half(add(current, current[::-1]))
        balance = dot(source_even, reference[0])
        for i, transition in enumerate(sequence):
            defect = tuple(subtract(x, y) for x, y in zip(transition, symmetric[i]))
            defect_read = matrix_times(defect, reference[i + 1])
            assert defect_read[0] == -defect_read[1]
            source_odd = half(subtract(current, current[::-1]))
            increment = dot(source_odd, defect_read)
            assert increment == dot(current, defect_read)
            balance += increment
            current = row_times(current, transition)
        assert dot(current, terminal) == balance
        count += 1
    return count


def check_physical_scale_and_budget():
    count = 0
    for l, d_ratio, enstrophy_ratio, chi, source, receiver in product(
        (Q(1, 64), Q(1, 2), Q(2)), (Q(1, 4), Q(1)), (Q(1, 64), Q(1), Q(9)),
        (Q(1, 10), Q(1)), (Q(1, 4), Q(5)), (Q(1, 8), Q(1), Q(4)),
    ):
        d = d_ratio * l**2
        energy = enstrophy_ratio * l
        # Cubed factor for L^(-4/3) d^(1/3) D_b^(2/3).
        assert d * energy**2 / l**4 <= enstrophy_ratio**2
        weighted_norm = receiver**2 * l
        density_bound = chi * source / l**3
        path_cost = chi * source * energy / l
        reference = chi * receiver / l
        assert weighted_norm * density_bound * path_cost / reference**2 == source**2 * energy / l
        count += 1
    for scale, costs, actions in product(
        (Q(1, 32), Q(1), Q(3)),
        (Q(0), Q(1, 4), Q(8)), (Q(0), Q(1, 9), Q(4)),
    ):
        roots = (Q(1), Q(2), Q(3))
        action_roots = (Q(1), Q(1, 3), Q(2))
        weights = (scale, costs, actions)
        joint = sum(w * x * y for w, x, y in zip(weights, roots, action_roots))
        total_s = sum(w * x**2 for w, x in zip(weights, roots))
        total_i = sum(w * y**2 for w, y in zip(weights, action_roots))
        assert joint**2 <= total_s * total_i
        count += 1
    assert Q(1, 256) + Q(1, 768) == Q(1, 192)
    return count + 1


def check_odd_mass_read_weight():
    count = 0
    for signed, padding, azimuth, move in product(
        product((Q(-1), Q(0), Q(2)), repeat=2), (Q(0), Q(1, 4)),
        product((Q(-2), Q(0), Q(3)), repeat=2), (Q(-2), Q(0), Q(1, 2)),
    ):
        occupation = tuple(abs(value) + padding for value in signed)
        mass = sum(occupation)
        if mass == 0:
            continue
        odd = abs(signed[0] - signed[1]) / 2
        fraction = 2 * odd / mass
        assert 0 <= fraction <= 1
        natural_speed = dot(occupation, azimuth) / mass
        velocity = ((Q(1), azimuth[0]), (Q(-2), azimuth[1]))
        actual_moving = tuple((r, z - natural_speed - move) for r, z in velocity)
        defect = tuple(
            half(subtract(actual_moving[i], reflect_vector(actual_moving[1 - i])))
            for i in (0, 1)
        )
        defect_cost = odd * sum(dot(a, a) for a in defect)
        moving_cost = odd * sum(dot(a, a) for a in actual_moving)
        field_cost = odd * sum(dot(a, a) for a in velocity)
        original_axial_cost = dot(occupation, tuple(z**2 for z in azimuth))
        assert defect_cost <= moving_cost
        assert moving_cost <= 2 * field_cost + 4 * fraction * original_axial_cost + 8 * odd * move**2
        count += 1

    for budget, raw, source_cap, reading_cap, epsilon in product(
        (Q(1, 16), Q(2), Q(5)), (Q(1, 32), Q(1), Q(4)),
        (Q(1, 4), Q(1), Q(8)), (Q(1), Q(4), Q(10)),
        (Q(1, 256), Q(1, 64), Q(1, 4)),
    ):
        squared_cost = source_cap * reading_cap * budget * raw
        paid = epsilon * budget + source_cap * reading_cap * raw / (4 * epsilon)
        assert squared_cost <= paid * paid
        count += 1
    return count


if __name__ == "__main__":
    checks = (
        ("velocity, terminal gradient and source parity", check_velocity_and_source_parity),
        ("mirror sign of actual birth derivative", check_birth_derivative_sign),
        ("same-terminal signed finite Duhamel", check_finite_signed_duhamel),
        ("physical scales and joint window budget", check_physical_scale_and_budget),
        ("odd mass and bounded physical reading", check_odd_mass_read_weight),
    )
    total = 0
    for label, check in checks:
        passed = check()
        total += passed
        print(f"{label}: {passed}")
    print(f"{total} exact checks passed")
