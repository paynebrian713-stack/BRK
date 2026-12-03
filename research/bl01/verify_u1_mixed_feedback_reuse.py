"""Exact risk budgets and finite checks for mixed readout feedback with flag reuse."""

import argparse
import json
from fractions import Fraction as F
from itertools import product
from pathlib import Path


P, Q = F(-3, 50_000), F(-517, 500_000)
A, K = F("0.501"), F("0.0184")
EVEN_RADIUS, ODD_RADIUS = F("0.00005"), F("0.002")
OLDER = 2 / (1 - A)
NEWER = (1 + A) / (1 - A)
PAIR = 1 + (1 + 3 * A) / (1 - A) - (3 * A - 1)
STABILITY = 1 - 2 * EVEN_RADIUS * PAIR
REFERENCE_GAIN = F("2.29762e-9")
REFERENCE_SCORE_ERROR = F("5.551e-5")
SIGNS = (-1, 1)
PAIRS = tuple(product(SIGNS, repeat=2))
TRIPLES = tuple(product(SIGNS, repeat=3))
STATES = tuple(product(SIGNS, repeat=4))
EPSILON = F(1, 16)
RESPONSES = tuple(map(F, ("1/4", "-2/7", "-3/8", "-1/5", "1/6", "2/9", "-1/4", "1/7")))


def verify_reference(path):
    bounds = json.loads(path.read_text(encoding="utf-8"))["bounds"]
    calibrated = next(case for case in bounds["cases"] if case["case"] == "calibrated_marginals")
    nominal = F(calibrated["gain_lower_bound"]["rational"])
    implementation = F(bounds["implementation_risk_loss_upper"]["rational"])
    assert nominal + implementation > REFERENCE_GAIN
    for endpoint in bounds["newer_score_interval"]:
        assert abs(Q - F(endpoint["rational"])) < REFERENCE_SCORE_ERROR


def moment_changes(radius):
    return 2 * radius * PAIR, 2 * radius * K * OLDER / 3, 2 * radius * K * NEWER / 3


def moment_risk_loss(changes, score_error):
    slot_product, older_score, newer_score = changes
    return 2 * P * Q * slot_product + 2 * abs(P) * older_score + (2 * score_error + newer_score) * newer_score


def risk_bounds():
    assert STABILITY > 0
    absolute_radius = EVEN_RADIUS + 2 * ODD_RADIUS**2 * PAIR / STABILITY
    relative_odd_radius = 2 * ODD_RADIUS**2 * PAIR / STABILITY**2
    mean_bias = 2 * ODD_RADIUS * NEWER / STABILITY
    moment_change = moment_changes(absolute_radius)
    odd_change = moment_changes(relative_odd_radius)
    even_score_error = REFERENCE_SCORE_ERROR + moment_changes(EVEN_RADIUS)[2]
    coefficient = moment_risk_loss(odd_change, even_score_error)
    coefficient += (mean_bias * (abs(Q) + even_score_error + odd_change[2])) ** 2 / (1 - mean_bias**2)
    assert coefficient < F("6.84e-10")

    row_tv = 2 * (EVEN_RADIUS + ODD_RADIUS)
    determinant = 1 - A - row_tv * (1 + 3 * A)
    assert determinant > 0
    pulse_tv = A**51 / (2 * (1 - A**2)) + F("1e-12")
    triple_tv = (1 + (2 + 4 * row_tv) / determinant) * pulse_tv + F("1e-11")
    error = 2 * triple_tv
    assert mean_bias + error < 1
    score_error = REFERENCE_SCORE_ERROR + moment_change[2]
    actual_bias = (
        (error + (mean_bias + error) * (abs(Q) + score_error + error)) ** 2
        / (1 - (mean_bias + error) ** 2)
    )
    control_loss = (2 * abs(P) + 2 * P * Q + 2 * score_error + error) * error
    eta = F("1e-10")
    report_loss = eta**2 + 2 * eta * (
        abs(P) + abs(Q) + K * (1 + 2 * ODD_RADIUS * PAIR / STABILITY) / 3 + error
    )
    before_report = REFERENCE_GAIN - moment_risk_loss(moment_change, REFERENCE_SCORE_ERROR) - actual_bias - control_loss
    actual_gain = before_report - report_loss
    generic_gain = before_report - 4 * eta - eta**2
    assert actual_gain > F("1.04e-9")
    assert generic_gain > F("6.42e-10")
    return {
        "row_average_radius": EVEN_RADIUS,
        "row_antipodal_radius": ODD_RADIUS,
        "stability_denominator": STABILITY,
        "ideal_odd_risk_coefficient": coefficient,
        "implemented_joint_tv_upper": triple_tv,
        "implemented_bias_loss_upper": actual_bias,
        "two_slot_report_loss_upper": report_loss,
        "actual_gain_lower": actual_gain,
        "generic_report_gain_lower": generic_gain,
    }


def reversal_bound():
    # The first five Taylor terms and a geometric tail give 8/3 < exp(1) < 11/4.
    assert F(65, 24) > F(8, 3) and F(65, 24) + F(1, 120) / (1 - F(1, 6)) < F(11, 4)
    assert F(11, 4) ** 2 < 8 and F(8, 3) ** 3 > 16
    assert F(1, 8) * F(15, 16) ** 2 > F(1, 10)
    second_lag_lower = F("0.00015439") / F("0.09101")
    assert second_lag_lower > F("0.0016")
    first_lag_upper = F(1, 50)
    assert first_lag_upper**2 < second_lag_lower / 4
    assert first_lag_upper < F(1, 10) / 4
    conditional_abs_covariance = F(1, 100)
    assert F(5, 4) * F(1, 200) < conditional_abs_covariance
    cosh_upper = F(101, 100)
    assert 1 / (1 - conditional_abs_covariance**2 / 2) < cosh_upper
    phase_error = 2 * first_lag_upper**2 / 4
    weighted_sine_factor = (F(3, 7) - phase_error - cosh_upper / 8) / 3
    assert weighted_sine_factor > F(1, 10)

    third_lag_lower = second_lag_lower / 10
    ideal_loss = 2 * abs(P) * F(7, 8) * F(1, 8) * F(3, 4) * F(1, 4) * third_lag_lower / 10
    finite_loss = ideal_loss - 64 * F(1, 3 * 2**50)
    assert finite_loss > F("4.1e-11")
    return {
        "third_lag_abs_lower": third_lag_lower,
        "opposite_risk_direction_actual_loss_lower": finite_loss,
    }


def flag_law(older, newer, both):
    probabilities = (both, older - both, newer - both, 1 - older - newer + both)
    assert min(probabilities) >= 0
    return dict(zip(PAIRS, probabilities))


def reflected_rows(rows, theta):
    return {
        (r, s): {f: ((1 + theta) * rows[r, s][f] + (1 - theta) * rows[-r, -s][f]) / 2 for f in PAIRS}
        for r, s in PAIRS
    }


def tv(left, right):
    return sum(abs(left[key] - right[key]) for key in left) / 2


def history(laws, schedule, initial, responses, theta):
    state = {(u, v, h, k): initial[h, k] / 4 for u, v, h, k in STATES}
    states = [state]
    for j, response in enumerate(responses[:-1]):
        rows = reflected_rows(laws[j], theta)
        redraw = schedule[j]
        drift, slope = F(3, 4) * response, F(2, 5) + response**2 / 4
        updated = dict.fromkeys(STATES, F(0))
        for (u, v, old_h, old_k), mass in state.items():
            for z in SIGNS:
                write = (1 + z * (drift + slope * u)) / 2
                assert 0 <= write <= 1
                weight = mass * write
                updated[old_h * v, old_k * z, old_h, old_k] += weight * (1 - redraw)
                for (h, k), prob in rows[v, z].items():
                    updated[h * v, k * z, h, k] += weight * redraw * prob
        assert sum(updated.values()) == 1
        state = updated
        states.append(state)
    return states


def projections(state):
    pair = {(u, v): sum(state[u, v, h, k] for h, k in PAIRS) for u, v in PAIRS}
    older = {u: sum(pair[u, v] for v in SIGNS) for u in SIGNS}
    newer = {v: sum(pair[u, v] for u in SIGNS) for v in SIGNS}
    return older, newer, pair


def check_projections(positive, negative, external, even, theta):
    projected = map(projections, (positive, negative, external, even))
    for weight, (first, second, base, even_base) in zip((OLDER, NEWER, PAIR), zip(*projected)):
        midpoint = {key: (first[key] + second[key]) / 2 for key in first}
        assert tv(first, second) / 2 <= theta * ODD_RADIUS * weight / STABILITY
        assert tv(midpoint, base) <= weight * (EVEN_RADIUS + 2 * (theta * ODD_RADIUS) ** 2 * PAIR / STABILITY)
        assert tv(midpoint, even_base) <= 2 * (theta * ODD_RADIUS) ** 2 * weight * PAIR / STABILITY**2


def score_law(positive, negative, response):
    first, second = projections(positive)[2], projections(negative)[2]
    return {
        (u, v, y): (first[u, v] * (1 + y * response) + second[u, v] * (1 - y * response)) / 4
        for u, v, y in TRIPLES
    }


def risk_and_moments(law):
    optimal_newer = {
        v: sum(y * law[u, v, y] for u, y in PAIRS) / sum(law[u, v, y] for u, y in PAIRS)
        for v in SIGNS
    }
    gain = sum(
        mass * ((y - optimal_newer[v]) ** 2 - (y - P * u - Q * v) ** 2)
        for (u, v, y), mass in law.items()
    )
    joint = sum(u * v * mass for (u, v, _), mass in law.items())
    older_score = sum(u * y * mass for (u, _, y), mass in law.items())
    newer_score = sum(v * y * mass for (_, v, y), mass in law.items())
    newer_bias = sum(v * mass for (_, v, _), mass in law.items())
    assert sum(y * mass for (_, _, y), mass in law.items()) == 0
    bias_loss = (newer_bias * newer_score) ** 2 / (1 - newer_bias**2)
    assert gain == 2 * P * older_score - 2 * P * Q * joint - P**2 - (newer_score - Q) ** 2 - bias_loss
    return gain, (joint, older_score, newer_score), newer_bias


def check_finite_comparisons():
    laws, external = [], []
    initial = flag_law(EPSILON, EPSILON, F("0.03"))
    for j in range(len(RESPONSES)):
        joint = F("0.03") + j * F("0.001")
        average = flag_law(EPSILON, EPSILON, joint)
        rows = {
            (r, s): flag_law(
                EPSILON + F("0.00002") * r * s + F("0.0001") * s,
                EPSILON - F("0.0001") * r,
                joint + F("0.00001") * r * s + (-1) ** j * F("0.0008") * r,
            )
            for r, s in PAIRS
        }
        for key, even_row in reflected_rows(rows, F(0)).items():
            assert 0 < tv(even_row, average) <= EVEN_RADIUS
            assert tv(rows[key], even_row) <= ODD_RADIUS
        laws.append(rows)
        external.append(dict.fromkeys(PAIRS, average))
    schedules = ([F(0)] * 8, [F(1)] + [F(0)] * 7, [F(1)] * 8,
                 tuple(map(F, ("1", "1/16", "0", "2/3", "1", "0", "1/8", "0"))))
    reflected = tuple(-x for x in RESPONSES)
    comparisons = 0
    for schedule in schedules:
        base = history(external, schedule, initial, RESPONSES, F(0))
        even = history(laws, schedule, initial, RESPONSES, F(0))
        for theta in (F(1, 2), F(1)):
            positive = history(laws, schedule, initial, RESPONSES, theta)
            negative = history(laws, schedule, initial, RESPONSES, -theta)
            mirror = history(laws, schedule, initial, reflected, theta)
            for t in range(2, len(RESPONSES)):
                assert all(negative[t][u, v, h, k] == mirror[t][-u, -v, h, k] for u, v, h, k in STATES)
                check_projections(positive[t], negative[t], base[t], even[t], theta)
                risk_and_moments(score_law(positive[t], mirror[t], RESPONSES[t]))
                comparisons += 1
    assert comparisons == 48
    return comparisons


def check_direction_reversal():
    average = flag_law(EPSILON, EPSILON, EPSILON / 2)
    average_rows = dict.fromkeys(PAIRS, average)
    reference = [average_rows] * 3
    responses = RESPONSES[:4]
    reflected = tuple(-x for x in responses)
    d1, d2 = (F(2, 5) + response**2 / 4 for response in responses[1:3])
    m0, m2 = F(3, 4) * responses[0], F(3, 4) * responses[2]
    for width in (F(1, 16), EVEN_RADIUS):
        contrast = -2 * width
        first = {(r, s): flag_law(EPSILON, EPSILON, EPSILON / 2 - width * r * s / 2) for r, s in PAIRS}
        experiment = [first, average_rows, average_rows]
        for copy in (True, False):
            schedule = (F(1), F(not copy), F(1))
            observations = []
            for rows in (reference, experiment):
                forward, mirror = (history(rows, schedule, average, path, F(1)) for path in (responses, reflected))
                observations.append(risk_and_moments(score_law(forward[3], mirror[3], responses[3])))
            (base_gain, base_moments, base_bias), (gain, moments, bias) = observations
            actual_change = tuple(value - base for value, base in zip(moments, base_moments))
            assert base_bias == bias == 0
            if copy:
                assert actual_change == (F(7, 8) * contrast * m2 * d1 * m0,
                                         F(7, 8) * contrast * d1 * m0 * responses[3], F(0))
                assert gain < base_gain
            else:
                assert actual_change == (F(7, 8) ** 2 * d1 * d2 * contrast, F(0), F(0))
                assert gain > base_gain


def encode(value):
    if isinstance(value, F):
        return {"rational": str(value), "approx": float(value)}
    if isinstance(value, dict):
        return {key: encode(item) for key, item in value.items()}
    return value


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--reference", type=Path, help="Pinned PR #195 arithmetic archive")
    args = parser.parse_args()
    if args.reference:
        verify_reference(args.reference)
    bounds = risk_bounds()
    reversal = reversal_bound()
    comparisons = check_finite_comparisons()
    check_direction_reversal()
    result = {
        "evidence": "exact rational risk bounds and finite sign-paired scoring comparisons",
        "sources": [
            "PR195@995984b290c264d4e37222a9664c8f2154cd2074",
            "PR203@a8fcb64bc903f7b24a4d976153298133429e232c",
        ],
        "mixed_feedback": bounds,
        "one_copy_reversal": reversal,
        "finite_scoring_comparisons": comparisons,
    }
    target = Path(__file__).with_name("u1-mixed-feedback-reuse-check-20261204.json")
    target.write_text(json.dumps(encode(result), indent=2, allow_nan=False) + "\n", encoding="utf-8")
    print(f"Uniform gain lower bound: {float(bounds['actual_gain_lower']):.10g}")
    print(f"Generic report gain lower bound: {float(bounds['generic_report_gain_lower']):.10g}")
    print(f"Odd quadratic risk coefficient: {float(bounds['ideal_odd_risk_coefficient']):.10g}")
    print(f"One-copy direction-reversal loss lower bound: {float(reversal['opposite_risk_direction_actual_loss_lower']):.10g}")
    print(f"Finite scoring comparisons: {comparisons}")


if __name__ == "__main__":
    main()
