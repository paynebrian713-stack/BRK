"""Exact algebra checks for the early-buffer reflection calculation.

Finite transitions check which signed measure enters each term. The scalar
checks exercise normalization and thresholds used in the continuous proof.
"""

from fractions import Fraction as F
from itertools import product


REFLECTION = (3, 2, 1, 0)


def pair(row, column):
    return sum(x * y for x, y in zip(row, column))


def backward(matrix, values):
    return tuple(pair(row, values) for row in matrix)


def forward(masses, matrix):
    return tuple(pair(masses, col) for col in zip(*matrix))


def transition(seed):
    rows = []
    for i in range(4):
        weights = tuple(1 + ((3 * i + 2) * j + seed * (i + j * j + 1)) % 7
                        for j in range(4))
        rows.append(tuple(F(weight, sum(weights)) for weight in weights))
    return tuple(rows)


def reflect_average(matrix):
    return tuple(tuple((matrix[i][j] + matrix[REFLECTION[i]][REFLECTION[j]]) / 2
                       for j in range(4)) for i in range(4))


def check_three_terms():
    checked = 0
    changed_by_early_drift = 0
    changed_by_using_comparison_mass = 0
    for seed, birth, terminal, cut in product(
        range(1, 8),
        [(1, -1, 0, 0), (1, 0, 0, -1), (0, -1, 0, 1), (1, -2, 1, 0)],
        [(1, 2, 2, 1), (5, 0, 0, 5), (1, 1, 1, 1)],
        (1, 2),
    ):
        actual = [transition(seed + i) for i in range(3)]
        comparison = [reflect_average(matrix) for matrix in actual]
        tests = [None, None, None, terminal]
        for i in reversed(range(3)):
            tests[i] = backward(comparison[i], tests[i + 1])
        birth_even = tuple(F(birth[i] + birth[REFLECTION[i]], 2) for i in range(4))
        inherited = pair(birth_even, tests[0])
        masses, reference_masses = birth, birth
        defects = []
        for i in range(3):
            real_test = backward(actual[i], tests[i + 1])
            defect = tuple(real_test[j] - tests[i][j] for j in range(4))
            assert all(defect[j] == -defect[REFLECTION[j]] for j in range(4))
            odd = tuple((masses[j] - masses[REFLECTION[j]]) * F(1, 2)
                        for j in range(4))
            contribution = pair(odd, defect)
            assert contribution == pair(masses, defect)
            defects.append(contribution)
            if i >= cut and pair(reference_masses, defect) != contribution:
                changed_by_using_comparison_mass += 1
            masses = forward(masses, actual[i])
            reference_masses = forward(reference_masses, comparison[i])
            if i + 1 == cut:
                assert pair(masses, tests[cut]) == inherited + sum(defects)
                changed_by_early_drift += bool(sum(defects))
        assert pair(masses, terminal) == inherited + sum(defects[:cut]) + sum(defects[cut:])
        checked += 1
    assert changed_by_early_drift and changed_by_using_comparison_mass
    return checked


def check_birth_mirror_sign():
    checked = 0
    for coverage, values, sign in product(
        product((0, 1), repeat=6), [(0, 1, 4, 7), (9, 7, 1, 3), (2, 2, 2, 2)], (1, -1)
    ):
        read = sign * sum(coverage[k + 3] * (values[abs(k + 1)] - values[abs(k)])
                          for k in range(-3, 3))
        mirror = 0
        for k in range(3):
            below, above = coverage[2 - k], coverage[3 + k]
            outer, inner = (below, above) if sign == 1 else (above, below)
            mirror -= (values[k + 1] - values[k]) * (outer - inner)
        assert read == mirror
        checked += 1
    return checked


def check_short_time_width():
    checked = 0
    for peak, root_gamma, interval in product(
        (F(1), F(3, 2), F(4), F(8)),
        (F(1, 2), F(1, 7), F(1, 20), F(1, 80)),
        (F(0), F(1, 10000), F(1, 100), F(1, 10), F(1, 2), F(2), F(11)),
    ):
        root_delta = root_gamma / peak
        delta = root_delta ** 2
        integral = delta if interval >= root_delta else 2 * interval * root_delta - interval ** 2
        short_width = min(1, interval / root_delta)
        clock_width = min(1, peak * interval)
        assert 0 <= integral <= 2 * delta * short_width
        assert peak ** 2 * integral <= 2 * root_gamma * clock_width
        checked += 1
    return checked


def check_conjugations():
    checked = 0
    for r, y, ell, peak in product(
        (F(1, 31), F(1, 5), F(1), F(9, 2)),
        (F(-3), F(-1, 9), F(0), F(1, 2), F(9)),
        (F(1, 4), F(1), F(3, 2)),
        (F(1), F(4), F(8)),
    ):
        # Conjugation by zeta_M before the unweighted five-dimensional heat estimate.
        denom = 1 + peak ** 2 * r ** 2
        zeta = peak ** 2 * r ** 2 / denom
        zeta_r = 2 * peak ** 2 * r / denom ** 2
        zeta_rr = 2 * peak ** 2 / denom ** 2 - 8 * peak ** 4 * r ** 2 / denom ** 3
        assert 2 * zeta_r / zeta - 4 / r == -4 * peak ** 2 * r / denom
        assert (zeta_rr - zeta_r / r) / zeta == -8 * peak ** 2 / denom ** 2
        # Gauge q = r^2 / p_z for the weighted far derivative.
        q_y_over_q = -3 * y / (ell ** 2 + y ** 2)
        q_yy_over_q = (12 * y ** 2 - 3 * ell ** 2) / (ell ** 2 + y ** 2) ** 2
        assert abs(q_y_over_q) <= 3 / ell
        assert abs(q_yy_over_q) <= 12 / ell ** 2
        f, f_r, f_rr, f_y, f_yy = y ** 2 + r ** 3, 3 * r ** 2, 6 * r, 2 * y, F(2)
        radial = (2 * f + 4 * r * f_r + r ** 2 * f_rr - (2 * r * f + r ** 2 * f_r) / r) / r ** 2
        drift_r, drift_y = r / (1 + r ** 2), y / (1 + y ** 2)
        before_conjugating = (
            radial + f_yy + 2 * q_y_over_q * f_y + q_yy_over_q * f
            + drift_r * (f_r + 2 * f / r) + drift_y * (f_y + q_y_over_q * f)
        )
        after_conjugating = (
            f_rr + 3 * f_r / r + f_yy + drift_r * f_r + (drift_y + 2 * q_y_over_q) * f_y
            + (2 * drift_r / r + q_yy_over_q + drift_y * q_y_over_q) * f
        )
        assert before_conjugating == after_conjugating
        checked += 1
    return checked


def check_window_payment():
    checked = 0
    for clock, root_near, far, birth_cost, root_gamma in product(
        (F(1, 5), F(1), F(9)), (F(1, 2), F(1, 8), F(1, 20)),
        (F(1), F(2), F(13)), (F(1, 10), F(3), F(7, 4)), (F(1, 5), F(1, 12))
    ):
        near_threshold = root_near ** 2
        near_cost = F(2, 3) * root_near ** 3
        far_cost = F(1, 2) / (1 + far) ** 2
        allowed_near = clock * root_near ** 3
        allowed_far = clock / far ** 2
        assert 0 < near_threshold <= F(1, 2)
        assert (near_cost + far_cost) * birth_cost * clock <= (allowed_near + allowed_far) * birth_cost
        width_sum = birth_cost * clock
        assert root_gamma * width_sum == root_gamma * clock * birth_cost
        # Saturating late Cauchy--Schwarz with a finite width bound.
        required_power = birth_cost / 8
        low_weight_use = required_power ** 2 / (width_sum * 3)
        high_weight_use = low_weight_use * F(3, 2)
        shift_use = low_weight_use * F(1, 2)
        assert required_power ** 2 == width_sum * (low_weight_use + high_weight_use + shift_use)
        assert high_weight_use + shift_use == required_power ** 2 / width_sum - low_weight_use
        checked += 1
    return checked


def main():
    checks = (
        ("three-term identity and actual buffered mass", check_three_terms),
        ("signed birth mirror identity", check_birth_mirror_sign),
        ("short-time integral preserves interval width", check_short_time_width),
        ("radial and axial conjugations", check_conjugations),
        ("near, far, early and late window payments", check_window_payment),
    )
    total = 0
    for label, run in checks:
        count = run()
        print(f"{label}: {count}")
        total += count
    print(f"{total} exact checks passed")


if __name__ == "__main__":
    main()
