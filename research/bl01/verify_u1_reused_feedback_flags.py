"""Exact checks for quadratic scoring risk with readout-dependent flag reuse."""

import argparse
import json
from fractions import Fraction as F
from itertools import product
from math import prod
from pathlib import Path


P, Q = F(-3, 50_000), F(-517, 500_000)
A = F("0.501")
DELTA = F("0.002")
K = F("0.0184")
REFERENCE_GAIN = F("2.29762e-9")
REFERENCE_SCORE_ERROR = F("5.551e-5")
SIGNS = (-1, 1)
PAIRS = tuple(product(SIGNS, repeat=2))
STATES = tuple(product(SIGNS, repeat=4))
TRIPLES = tuple(product(SIGNS, repeat=3))
EPSILON = F(1, 16)
RESPONSES = tuple(map(F, ("1/4", "-2/7", "3/8", "-1/5", "1/6", "2/9", "-1/4", "1/7")))
OLDER_WEIGHT = 2 / (1 - A)
NEWER_WEIGHT = (1 + A) / (1 - A)
PAIR_WEIGHT = 1 + (1 + 3 * A) / (1 - A) - (3 * A - 1)


def check_reference(path):
    bounds = json.loads(path.read_text(encoding="utf-8"))["bounds"]
    calibrated = next(case for case in bounds["cases"] if case["case"] == "calibrated_marginals")
    implemented = F(calibrated["gain_lower_bound"]["rational"])
    implementation_loss = F(bounds["implementation_risk_loss_upper"]["rational"])
    assert implemented + implementation_loss > REFERENCE_GAIN
    for endpoint in bounds["newer_score_interval"]:
        assert abs(Q - F(endpoint["rational"])) < REFERENCE_SCORE_ERROR


def risk_bounds():
    assert A > F(1, 2) and A + A**2 < 1
    older_score_change = 4 * K * DELTA**2 * PAIR_WEIGHT * OLDER_WEIGHT / 3
    newer_score_change = 4 * K * DELTA**2 * PAIR_WEIGHT * NEWER_WEIGHT / 3
    product_change = 4 * DELTA**2 * PAIR_WEIGHT**2
    newer_bias = 2 * DELTA * NEWER_WEIGHT
    score_error = REFERENCE_SCORE_ERROR + newer_score_change
    moment_loss = (2 * abs(P) * older_score_change + 2 * P * Q * product_change
                   + (REFERENCE_SCORE_ERROR + score_error) * newer_score_change)
    bias_loss = (newer_bias * (abs(Q) + score_error)) ** 2 / (1 - newer_bias**2)
    assert moment_loss + bias_loss < F("6.77e-10")

    row_tv = 2 * DELTA
    determinant = 1 - A - row_tv * (1 + 3 * A)
    assert determinant > 0
    pulse_tv = A**51 / (2 * (1 - A**2)) + F("1e-12")
    older_error = (1 + 3 * row_tv) * pulse_tv / determinant
    newer_error = (1 + row_tv) * pulse_tv / determinant
    write_error = A * older_error + pulse_tv
    flag_error = row_tv * (newer_error + write_error)
    assert older_error == newer_error + flag_error
    assert newer_error == write_error + flag_error
    triple_tv = older_error + newer_error + pulse_tv + F("1e-11")
    err = 2 * triple_tv
    assert newer_bias + err < 1
    actual_bias_loss = (
        (err + (newer_bias + err) * (abs(Q) + score_error + err)) ** 2
        / (1 - (newer_bias + err) ** 2)
    )
    control_loss = (2 * abs(P) + 2 * P * Q + 2 * score_error + err) * err
    eta = F("1e-10")
    report_loss = eta**2 + 2 * eta * (abs(P) + abs(Q) + K * (1 + 2 * DELTA * PAIR_WEIGHT) / 3 + err)
    before_report = REFERENCE_GAIN - moment_loss - actual_bias_loss - control_loss
    actual_gain = before_report - report_loss
    generic_gain = before_report - (4 * eta + eta**2)
    assert actual_gain > F("1.61e-9")
    assert generic_gain > F("1.22e-9")
    return {
        "older_slot_weight": OLDER_WEIGHT,
        "newer_slot_weight": NEWER_WEIGHT,
        "two_slot_weight": PAIR_WEIGHT,
        "ideal_quadratic_risk_coefficient": moment_loss + bias_loss,
        "actual_joint_total_variation_upper": triple_tv,
        "actual_bias_loss_upper": actual_bias_loss,
        "two_slot_report_loss_upper": report_loss,
        "actual_gain_lower": actual_gain,
        "generic_report_gain_lower": generic_gain,
    }


def counterexample_bound():
    copy = F(15, 16)
    pulse = F(1, 3 * 2**50)
    latest_bias = copy * F(3, 7) / 8
    score_abs_lower = F(7, 8) * F(3, 4) * F("0.00154") - 6 * pulse
    risk_loss = (latest_bias * score_abs_lower) ** 2 / (1 - latest_bias**2)
    assert risk_loss > F("2.58e-9")
    return {
        "copy_probability": copy,
        "newer_bias_lower": latest_bias,
        "actual_gain_loss_lower": risk_loss,
    }


def tv(left, right):
    return sum(abs(left[key] - right[key]) for key in left) / 2


def flag_law(row):
    older, newer, both = row
    probabilities = (both, older - both, newer - both, 1 - older - newer + both)
    assert min(probabilities) >= 0
    return dict(zip(PAIRS, probabilities))


def rows_at(theta, laws):
    return {
        (r, s): {flag: ((1 + theta) * laws[r, s][flag] + (1 - theta) * laws[-r, -s][flag]) / 2 for flag in PAIRS}
        for r, s in PAIRS
    }


def advance(state, redraw, laws, drift, slope):
    result = dict.fromkeys(STATES, F(0))
    for (u, v, old_h, old_k), mass in state.items():
        for z in SIGNS:
            write = (1 + z * (drift + slope * u)) / 2
            assert 0 <= write <= 1
            weight = mass * write
            result[old_h * v, old_k * z, old_h, old_k] += weight * (1 - redraw)
            for (h, k), prob in laws[v, z].items():
                result[h * v, k * z, h, k] += weight * redraw * prob
    assert sum(result.values()) == 1
    return result


def history(laws, schedule, initial, responses, theta):
    state = {(u, v, h, k): initial[h, k] / 4 for u, v, h, k in STATES}
    trajectory = [state]
    for j, response in enumerate(responses[:-1]):
        updated_rows = rows_at(theta, laws[j])
        state = advance(state, schedule[j], updated_rows, F(3, 4) * response, F(2, 5) + response**2 / 4)
        trajectory.append(state)
    return trajectory


def marginals(state):
    joint = {(u, v): sum(state[u, v, h, k] for h, k in PAIRS) for u, v in PAIRS}
    older = {u: sum(joint[u, v] for v in SIGNS) for u in SIGNS}
    newer = {v: sum(joint[u, v] for u in SIGNS) for v in SIGNS}
    return older, newer, joint


def check_projected_bounds(positive, negative, reference, theta):
    for i, weight in enumerate((OLDER_WEIGHT, NEWER_WEIGHT, PAIR_WEIGHT)):
        first = marginals(positive)[i]
        other = marginals(negative)[i]
        base = marginals(reference)[i]
        midpoint = {key: (first[key] + other[key]) / 2 for key in base}
        assert tv(first, base) <= theta * DELTA * weight
        assert tv(midpoint, base) <= 2 * (theta * DELTA) ** 2 * PAIR_WEIGHT * weight


def score_law(positive, negative, response):
    first, second = marginals(positive)[2], marginals(negative)[2]
    return {
        (u, v, y): (first[u, v] * (1 + y * response) + second[u, v] * (1 - y * response)) / 4
        for u, v, y in TRIPLES
    }


def scoring_result(law):
    optimal_newer = {
        v: sum(y * law[u, v, y] for u, y in PAIRS) / sum(law[u, v, y] for u, y in PAIRS)
        for v in SIGNS
    }
    gain = sum(
        mass * ((y - optimal_newer[v]) ** 2 - (y - P * u - Q * v) ** 2)
        for (u, v, y), mass in law.items()
    )
    slot_product = sum(u * v * mass for (u, v, _), mass in law.items())
    older_score = sum(u * y * mass for (u, _, y), mass in law.items())
    newer_score = sum(v * y * mass for (_, v, y), mass in law.items())
    newer_bias = sum(v * mass for (_, v, _), mass in law.items())
    score_bias = sum(y * mass for (_, _, y), mass in law.items())
    assert score_bias == 0
    bias_loss = (score_bias - newer_bias * newer_score) ** 2 / (1 - newer_bias**2)
    assert gain == 2 * P * older_score - 2 * P * Q * slot_product - P**2 - (newer_score - Q) ** 2 - bias_loss
    return gain, (slot_product, older_score, newer_score), newer_bias


def check_reset_weights(schedule):
    for t in range(1, len(schedule) + 1):
        weights = [F(0), F(0), F(0)]
        for j in range(t):
            no_redraw = prod(1 - schedule[k] for k in range(j + 1, t))
            for i in range(3):
                weights[i] += schedule[j] * no_redraw
            for first in range(j + 1, t):
                m = t - first
                older, newer = A ** (m // 2), A ** ((m + 1) // 2)
                event = schedule[j] * schedule[first] * prod(1 - schedule[k] for k in range(j + 1, first))
                for i, tail in enumerate((older, newer, min(1, older + newer))):
                    weights[i] += event * tail
        assert all(w <= limit for w, limit in zip(weights, (OLDER_WEIGHT, NEWER_WEIGHT, PAIR_WEIGHT)))


def check_finite_scoring():
    laws = []
    initial = flag_law((EPSILON, EPSILON, F("0.03")))
    for j in range(len(RESPONSES)):
        direction = (-1) ** j
        average_both = F("0.03") + j * F("0.001")
        rows = {
            (r, s): flag_law((EPSILON + F("0.0001") * s, EPSILON - F("0.0001") * r,
                            average_both + direction * F("0.0008") * r))
            for r, s in PAIRS
        }
        average = flag_law((EPSILON, EPSILON, average_both))
        assert all(row == average for row in rows_at(F(0), rows).values())
        assert all(tv(row, average) <= DELTA for row in rows.values())
        laws.append(rows)
    schedules = ([F(0)] * 8, [F(1)] + [F(0)] * 7, [F(1)] * 8,
                 list(map(F, ("1", "1/16", "0", "2/3", "1", "0", "1/8", "0"))))
    reflected = tuple(-value for value in RESPONSES)
    checks = 0
    for schedule in schedules:
        check_reset_weights(schedule)
        for theta in (F(1, 2), F(1)):
            positive = history(laws, schedule, initial, RESPONSES, theta)
            negative = history(laws, schedule, initial, RESPONSES, -theta)
            reference = history(laws, schedule, initial, RESPONSES, F(0))
            mirror = history(laws, schedule, initial, reflected, theta)
            for t in range(2, len(RESPONSES)):
                assert all(negative[t][u, v, h, k] == mirror[t][-u, -v, h, k] for u, v, h, k in STATES)
                check_projected_bounds(positive[t], negative[t], reference[t], theta)
                scoring_result(score_law(positive[t], mirror[t], RESPONSES[t]))
                checks += 1
    assert checks == 48
    return checks


def check_counterexample():
    average = flag_law((EPSILON, EPSILON, EPSILON / 2))
    first = {(r, s): flag_law((EPSILON, EPSILON, EPSILON if r == 1 else F(0))) for r, s in PAIRS}
    later = dict.fromkeys(PAIRS, average)
    laws = [first] + [later] * 7
    reflected = tuple(-value for value in RESPONSES)
    for copy in (F(0), F(15, 16)):
        schedule = [F(1)] + [1 - copy] * 7
        runs = []
        for theta in (F(0), F(1)):
            histories = [history(laws, schedule, average, path, theta) for path in (RESPONSES, reflected)]
            for states in histories:
                for state in states:
                    assert all(sum(state[u, v, h, k] for u, v in PAIRS) == average[h, k] for h, k in PAIRS)
            runs.append(scoring_result(score_law(histories[0][2], histories[1][2], RESPONSES[2])))
        (ref_gain, ref_moments, ref_bias), (gain, moments, bias) = runs
        expected_bias = copy * (F(2, 5) + RESPONSES[1] ** 2 / 4) / 8
        assert ref_bias == 0 and bias == expected_bias
        assert moments == ref_moments
        assert gain == ref_gain - (expected_bias * moments[2]) ** 2 / (1 - expected_bias**2)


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
        check_reference(args.reference)
    bounds = risk_bounds()
    counterexample = counterexample_bound()
    comparisons = check_finite_scoring()
    check_counterexample()
    result = {
        "evidence": "exact rational inequalities and finite extended-state scoring comparisons",
        "reference": "PR195@995984b290c264d4e37222a9664c8f2154cd2074",
        "sufficient_condition": bounds,
        "one_copy_counterexample": counterexample,
        "finite_scoring_comparisons": comparisons,
    }
    target = Path(__file__).with_name("u1-reused-feedback-flags-check-20261204.json")
    target.write_text(json.dumps(encode(result), indent=2, allow_nan=False) + "\n", encoding="utf-8")
    print(f"Uniform gain lower bound: {float(bounds['actual_gain_lower']):.10g}")
    print(f"Generic report gain lower bound: {float(bounds['generic_report_gain_lower']):.10g}")
    print(f"Ideal quadratic risk coefficient: {float(bounds['ideal_quadratic_risk_coefficient']):.10g}")
    print(f"One-copy gain loss lower bound: {float(counterexample['actual_gain_loss_lower']):.10g}")
    print(f"Finite scoring comparisons: {comparisons}")


if __name__ == "__main__":
    main()
