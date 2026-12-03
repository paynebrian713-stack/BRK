"""Rational risk bounds and finite channel checks for readout-dependent flip rates."""

import argparse
import json
from fractions import Fraction as F
from itertools import product
from pathlib import Path


P = F(-3, 50_000)
Q = F(-517, 500_000)
REFERENCE_GAIN = F("2.29762e-9")
REFERENCE_SLOPE = F("1.39110e-8")
REFERENCE_SCORE_ERROR = F("5.551e-5")
SIGNS = (-1, 1)
PAIRS = tuple(product(SIGNS, repeat=2))


def verify_reference(path):
    bounds = json.loads(path.read_text(encoding="utf-8"))["bounds"]
    calibrated = next(case for case in bounds["cases"] if case["case"] == "calibrated_marginals")
    assert F(calibrated["adjacent_retention_lower"]["rational"]) == F("0.7496")
    actual_gain = F(calibrated["gain_lower_bound"]["rational"])
    implementation_loss = F(bounds["implementation_risk_loss_upper"]["rational"])
    assert REFERENCE_GAIN < actual_gain + implementation_loss
    assert REFERENCE_SLOPE < F(bounds["affine_gain_slope"]["rational"])
    assert all(
        abs(Q - F(endpoint["rational"])) < REFERENCE_SCORE_ERROR
        for endpoint in bounds["newer_score_interval"]
    )


def calibrated_risk_bounds():
    retention = F("0.501")
    sign_upper = F("0.8752")
    gamma_upper = 1 - F("0.499") ** 2
    rate_contrast = F("0.0002")
    joint_contrast = 2 * rate_contrast + 2 * F("0.0015")
    past_correlation = F("0.0184")
    first_lag_upper = F("0.0015629") / F("0.08999")
    variance_lower = 1 - F(8, 3) * first_lag_upper
    assert variance_lower > 0
    assert first_lag_upper**2 < past_correlation**2 * F(15, 16) * variance_lower

    raw_l2 = gamma_upper / (3 * (1 - retention * sign_upper**2))
    older_diagonal = 1 - retention * rate_contrast
    newer_diagonal = 1 - rate_contrast
    determinant = older_diagonal * newer_diagonal - retention * sign_upper**2
    assert determinant > 0
    older_l2 = rate_contrast * raw_l2 * (newer_diagonal + sign_upper**2) / determinant
    newer_l2 = rate_contrast * raw_l2 * sign_upper * (retention + older_diagonal) / determinant
    assert older_l2 == retention * rate_contrast * older_l2 + sign_upper * newer_l2 + rate_contrast * raw_l2
    assert newer_l2 == retention * sign_upper * older_l2 + rate_contrast * (newer_l2 + sign_upper * raw_l2)

    older_score_change = past_correlation * older_l2 / 3
    newer_score_change = past_correlation * newer_l2 / 3
    product_increase = (joint_contrast + gamma_upper * newer_l2 / 3) / (1 - retention)
    score_error = REFERENCE_SCORE_ERROR + newer_score_change
    feedback_loss = (
        2 * abs(P) * older_score_change
        + 2 * P * Q * product_increase
        + (2 * REFERENCE_SCORE_ERROR + newer_score_change) * newer_score_change
    )

    flag_tv = 2 * rate_contrast + 2 * F("0.0626")
    coupling_determinant = 1 - retention - flag_tv * (1 + 3 * retention)
    assert coupling_determinant > 0
    older_error_factor = (1 + 3 * flag_tv) / coupling_determinant
    newer_error_factor = (1 + flag_tv) / coupling_determinant
    write_error_factor = 1 + retention * older_error_factor
    flag_error_factor = flag_tv * (newer_error_factor + write_error_factor)
    assert older_error_factor == newer_error_factor + flag_error_factor
    assert newer_error_factor == write_error_factor + flag_error_factor

    pulse_error = retention**51 / (2 * (1 - retention**2)) + F("1e-12")
    triple_tv = (1 + older_error_factor + newer_error_factor) * pulse_error + F("1e-11")
    moment_error = 2 * triple_tv
    assert moment_error < 1
    control_loss = (
        (2 * abs(P) + 2 * P * Q + 2 * score_error + moment_error) * moment_error
        + moment_error**2 * (1 + abs(Q) + score_error + moment_error) ** 2 / (1 - moment_error**2)
    )
    ideal_score_signal = max(
        past_correlation * (sign_upper**2 * raw_l2 + older_l2) / 3,
        abs(Q) + score_error,
    )
    report_error = F("1e-10")
    report_loss = report_error**2 + 2 * report_error * (abs(P) + abs(Q) + ideal_score_signal + moment_error)
    generic_report_loss = 4 * report_error + report_error**2
    fresh_reference = REFERENCE_GAIN + (F("0.8748") ** 2 - F("0.7496")) * REFERENCE_SLOPE
    actual_gain = fresh_reference - feedback_loss - control_loss - report_loss
    generic_gain = fresh_reference - feedback_loss - control_loss - generic_report_loss
    assert actual_gain > F("1.36e-9")
    assert generic_gain > F("9.68e-10")
    return {
        "fresh_ideal_reference_gain_lower": fresh_reference,
        "older_mean_l2_change_upper": older_l2,
        "newer_mean_l2_change_upper": newer_l2,
        "older_score_moment_change_upper": older_score_change,
        "newer_score_moment_change_upper": newer_score_change,
        "slot_product_increase_upper": product_increase,
        "feedback_risk_loss_upper": feedback_loss,
        "implemented_triple_tv_upper": triple_tv,
        "control_and_score_risk_loss_upper": control_loss,
        "slot_only_report_risk_loss_upper": report_loss,
        "generic_report_risk_loss_upper": generic_report_loss,
        "actual_gain_lower": actual_gain,
        "generic_report_gain_lower": generic_gain,
    }


def counterexample_bounds():
    # Odd/even Taylor truncations enclose exp(-1). Bound sinh by its term ratios.
    first_rho_lower = F("0.0015328") / F("0.09101")
    assert F(11, 120) * first_rho_lower > F("0.00154")
    for covariance, moment_bound in (("0.0015628", "0.0017"), ("0.00015717", "0.00017")):
        rho_upper = F(covariance) / F("0.09")
        assert F(3, 32) * rho_upper / (1 - rho_upper**2 / 6) < F(moment_bound)

    sign = F(7, 8)
    gamma = F(3, 4)
    pulse_error = F(1, 3 * 2**50)
    raw_product_abs = sign * gamma**2 * F("0.0017")
    rate_deviation = (raw_product_abs + 4 * pulse_error) / 16
    older_score_lower = gamma * F("0.00154") / 8 - sign**2 * gamma * F("0.00017")
    product_abs_upper = F(3, 4) * raw_product_abs
    actual_gain_upper = 2 * P * older_score_lower + 2 * P * Q * product_abs_upper - P**2 + 24 * pulse_error
    assert rate_deviation < F("0.000053")
    assert older_score_lower > F("0.00004675")
    assert actual_gain_upper < -F("9.13e-9")
    return {
        "actual_unconditional_flip_deviation_upper": rate_deviation,
        "ideal_older_score_moment_lower": older_score_lower,
        "ideal_slot_product_abs_upper": product_abs_upper,
        "actual_round_two_gain_upper": actual_gain_upper,
    }


def flip_law(row):
    older, newer, both = row
    probabilities = (both, older - both, newer - both, 1 - older - newer + both)
    assert min(probabilities) >= 0
    return dict(zip(PAIRS, probabilities))


def update(state, drift, slope, rows):
    result = dict.fromkeys(PAIRS, F(0))
    agree, disagree = rows
    laws = {1: flip_law(agree), -1: flip_law(disagree)}
    for (u, v), mass in state.items():
        for z in SIGNS:
            write = (1 + z * (drift + slope * u)) / 2
            assert 0 <= write <= 1
            for (h, k), chance in laws[v * z].items():
                result[h * v, k * z] += mass * write * chance
    assert sum(result.values()) == 1
    return result


def state_moments(state):
    older = sum(u * mass for (u, _), mass in state.items())
    newer = sum(v * mass for (_, v), mass in state.items())
    joint = sum(u * v * mass for (u, v), mass in state.items())
    return older, newer, joint


def check_history(rows_by_round, innovations):
    actual = reference = dict.fromkeys(PAIRS, F(1, 4))
    history = []
    for (agree, disagree), response in zip(rows_by_round, innovations):
        history.append((actual, reference))
        drift = F(1, 16) + response / 2
        slope = F(2, 5) + response**2 / 4
        mean_row = tuple((p + q) / 2 for p, q in zip(agree, disagree))
        older_rate, newer_rate, both = mean_row
        older_sign, newer_sign = 1 - 2 * older_rate, 1 - 2 * newer_rate
        older_contrast, newer_contrast = (disagree[i] - agree[i] for i in range(2))
        product_sign = 1 - 2 * (older_rate + newer_rate) + 4 * both
        product_contrast = older_contrast + newer_contrast + 2 * (agree[2] - disagree[2])
        older, newer, joint = state_moments(actual)
        ref_older, ref_newer, ref_joint = state_moments(reference)
        wrote = drift + slope * older
        actual = update(actual, drift, slope, (agree, disagree))
        reference = update(reference, drift, slope, (mean_row, mean_row))
        assert state_moments(actual) == (
            older_sign * newer + older_contrast * wrote,
            newer_sign * wrote + newer_contrast * newer,
            product_sign * (drift * newer + slope * joint) + product_contrast,
        )
        assert state_moments(reference) == (
            older_sign * ref_newer,
            newer_sign * (drift + slope * ref_older),
            product_sign * (drift * ref_newer + slope * ref_joint),
        )
    return history


def check_scoring_risk(first_state, second_state, first_mean, second_mean):
    score_law = {
        (u, v, y): (first_state[u, v] * (1 + y * first_mean)
                    + second_state[u, v] * (1 + y * second_mean)) / 4
        for u, v, y in product(SIGNS, repeat=3)
    }
    score_by_pair = {
        (u, v): sum(y * score_law[u, v, y] for y in SIGNS)
        for u, v in PAIRS
    }
    best_one_bit = {
        v: sum(score_by_pair[u, v] for u in SIGNS)
        / sum(score_law[u, v, y] for u, y in PAIRS)
        for v in SIGNS
    }
    joint = sum(u * v * mass for (u, v, _), mass in score_law.items())
    older_score = sum(u * mean for (u, _), mean in score_by_pair.items())
    newer_score = sum(v * mean for (_, v), mean in score_by_pair.items())
    newer_mean = sum(v * mass for (_, v, _), mass in score_law.items())
    score_mean = sum(score_by_pair.values())
    expected_gain = (
        2 * P * older_score - 2 * P * Q * joint - P**2 - (newer_score - Q) ** 2
        - (score_mean - newer_mean * newer_score) ** 2 / (1 - newer_mean**2)
    )
    gain = sum(
        mass * ((y - best_one_bit[v]) ** 2 - (y - P * u - Q * v) ** 2)
        for (u, v, y), mass in score_law.items()
    )
    assert gain == expected_gain

    error = F("1e-10")
    report_loss = sum(
        mass * ((y - P * u - Q * v - error * u * v) ** 2 - (y - P * u - Q * v) ** 2)
        for (u, v, y), mass in score_law.items()
    )
    assert report_loss <= error**2 + 2 * error * (
        abs(P) + abs(Q) + sum(abs(weighted_score) for weighted_score in score_by_pair.values())
    )
    return older_score, newer_score, joint


def check_finite_scoring():
    epsilon = F(1, 16)
    lower, upper = F("0.0624"), F("0.0626")
    exogenous = (epsilon, epsilon, F(0))
    positive_contrast = ((lower, lower, F("0.0015")), (upper, upper, F(0)))
    negative_contrast = ((upper, lower, F(0)), (lower, upper, lower))
    isolated = ((F(1, 8), F(0), F(0)), (F(0), F(1, 8), F(0)))
    responses = [F(7, 25) * sign for sign in (1, -1, -1, 1, -1, 1, 1, -1)]
    schedules = (
        [positive_contrast] * len(responses),
        [positive_contrast, negative_contrast] * (len(responses) // 2),
        [(exogenous, exogenous), isolated] + [(exogenous, exogenous)] * (len(responses) - 2),
    )
    checks = 0
    for schedule in schedules:
        plus = check_history(schedule, responses)
        minus = check_history(schedule, [-value for value in responses])
        for t in range(2, len(responses)):
            scores = F(1, 29) + responses[t], F(1, 29) - responses[t]
            actual = check_scoring_risk(plus[t][0], minus[t][0], *scores)
            reference = check_scoring_risk(plus[t][1], minus[t][1], *scores)
            if schedule[1] == isolated and t == 2:
                assert actual[2] == reference[2]
                assert actual[:2] != reference[:2]
            checks += 2
    assert checks == 36
    return checks


def encode(value):
    if isinstance(value, F):
        return {"rational": str(value), "approx": float(value)}
    if isinstance(value, dict):
        return {key: encode(item) for key, item in value.items()}
    return value


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--reference", type=Path, help="Pinned PR #195 JSON for checking reused endpoints")
    options = parser.parse_args()
    if options.reference:
        verify_reference(options.reference)
    positive = calibrated_risk_bounds()
    negative = counterexample_bounds()
    checks = check_finite_scoring()
    archive = Path(__file__).with_name("u1-readout-marginal-flip-check-20261203.json")
    output = {
        "evidence": "exact rational risk inequalities and finite biased slot and scoring checks",
        "sources": [
            "PR180@977937dbfe1ddd7a1f5027ba88890989172026f4",
            "PR183@53ea69e022d0590e929f1e444e99863a5f85a5a5",
            "PR184@df36c68aefff93c9ead6588e03f285e0dda58325",
            "PR195@995984b290c264d4e37222a9664c8f2154cd2074",
            "PR197@b8b49984df0be7044628dffd8d4ab7ea4a2d9f1e",
        ],
        "calibrated_bounds": positive,
        "counterexample": negative,
        "finite_scoring_checks": checks,
    }
    archive.write_text(json.dumps(encode(output), indent=2, allow_nan=False) + "\n", encoding="utf-8")
    print(f"Calibrated gain lower bound: {float(positive['actual_gain_lower']):.10g}")
    print(f"Generic-report gain lower bound: {float(positive['generic_report_gain_lower']):.10g}")
    print(f"Counterexample gain upper bound: {float(negative['actual_round_two_gain_upper']):.10g}")
    print(f"Finite scoring checks: {checks}")


if __name__ == "__main__":
    main()
