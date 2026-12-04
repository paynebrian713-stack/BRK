"""Exact risk bounds and finite-law tests for readout-selected feedback directions."""

import argparse
import json
from fractions import Fraction as F
from itertools import product
from pathlib import Path


P, Q, R0 = F(-3, 50000), F(-517, 500000), F(-3, 50000)
EPS_LOW, EPS_HIGH = F("0.0624"), F("0.0626")
REFERENCE_GAIN = F("2.29762e-9")
REFERENCE_SLOPE = F("1.39110e-8")
REFERENCE_PRODUCT_BOUND = F("0.009")
SIGNS = (-1, 1)
PAIRS = tuple(product(SIGNS, repeat=2))
TRIPLES = tuple(product(SIGNS, repeat=3))


def verify_reference(path):
    bounds = json.loads(path.read_text(encoding="utf-8"))["bounds"]
    calibrated = next(case for case in bounds["cases"] if case["case"] == "calibrated_marginals")
    implemented = F(calibrated["gain_lower_bound"]["rational"])
    expense = F(bounds["implementation_risk_loss_upper"]["rational"])
    assert implemented + expense > REFERENCE_GAIN
    assert F(bounds["affine_gain_slope"]["rational"]) > REFERENCE_SLOPE
    assert F(bounds["older_newer_moment_abs_upper"]["rational"]) < REFERENCE_PRODUCT_BOUND


def exp_enclosure(x):
    term = partial = F(1)
    degree = 18
    for n in range(1, degree + 1):
        term *= x / n
        partial += term
    ratio = abs(x) / (degree + 2)
    assert ratio < 1
    error = abs(term * x / (degree + 1)) / (1 - ratio)
    return partial - error, partial + error


def risk_bounds():
    a, a_lower = F("0.501"), F("0.499")
    nu, nu_lower = F("0.501"), F("0.499")
    freq, freq_lower = F("1.001"), F("0.999")
    h, h_lower = 1 - 2 * EPS_LOW, 1 - 2 * EPS_HIGH
    odd_upper, odd_lower = 2 * EPS_HIGH, 2 * EPS_LOW
    gamma_upper, gamma_lower = 1 - a_lower**2, 1 - a**2
    x, x_lower = F("0.0015629") / F("0.08999"), F("0.0015328") / F("0.09101")
    y = x / 4

    assert nu**2 < 1 - F(6, 7)**2
    assert nu**2 * (1 - exp_enclosure(-2 * freq**2)[0]) / 2 < F(1, 9)
    assert exp_enclosure(-freq**2)[0] > F("0.367")
    assert exp_enclosure(-freq_lower**2 / 2)[1] < F("0.608")
    parity_variance_lower = 1 - F(100, 49) * y
    assert parity_variance_lower > 0
    parity_correlation = F(100, 49) * x / parity_variance_lower
    assert parity_correlation * (gamma_upper / (3 * (1 - a)))**2 < REFERENCE_PRODUCT_BOUND

    tau = 2 * EPS_HIGH
    determinant = 1 - a - tau * (1 + 3 * a)
    assert determinant > 0
    pulse = nu**51 / (2 * (1 - nu**2)) + F("1e-12")
    older_error, newer_error = (1 + 3 * tau) * pulse / determinant, (1 + tau) * pulse / determinant
    write_error = a * older_error + pulse
    raw_error = newer_error + write_error
    assert older_error == newer_error + tau * raw_error
    assert newer_error == write_error + tau * raw_error
    triple_tv = older_error + newer_error + pulse + F("1e-11")
    moment_error = 2 * triple_tv

    radius = F("0.129")
    kappa = h + odd_upper * radius
    even_product_change = odd_upper * radius / (1 - a * kappa)
    raw_product_upper = REFERENCE_PRODUCT_BOUND + a * even_product_change
    assert raw_product_upper < F("0.024")
    assert (F(1, 8) + 2 * raw_error) / (1 - raw_product_upper) < radius

    first, second, thermal_second, pair = map(F, ("0.0184", "0.0046", "0.00186", "0.0192"))
    past_variance = 1 - F(8, 3) * x
    for rho, corr in ((x, first), (y, second), (F("0.00175"), thermal_second)):
        assert rho**2 < corr**2 * F(15, 16) * past_variance
    assert first**2 + second**2 < pair**2 * (1 - x)
    assert F("0.00015718") / F("0.08999") < F("0.00175")
    raw_mean = gamma_upper / (3 * (1 - a * h**2))
    odd_product_norm = odd_upper * raw_mean / (1 - a * kappa)
    derivative = F(7, 12) * nu**2 * freq
    leading = odd_lower * gamma_lower * nu_lower**2 * F("0.367") * freq_lower**2 * x_lower
    eta = F("1e-10")
    score_signal = first * (h * raw_mean + odd_product_norm) / 3 + moment_error
    paired_implementation = 2 * abs(R0) * (1 + abs(P) + abs(Q)) * moment_error
    paired_implementation += 2 * eta**2 + 2 * eta * (
        2 * (abs(P) + abs(Q)) + abs(R0) + 2 * score_signal
    )
    result = {
        "raw_pair_implementation_tv_upper": raw_error,
        "scoring_triple_implementation_tv_upper": triple_tv,
        "certified_direction_coefficient_radius": radius,
        "raw_pair_product_abs_upper": raw_product_upper,
        "even_product_change_upper": even_product_change,
        "paired_report_and_implementation_risk_loss_upper": paired_implementation,
    }
    for name, corr, answer in (("calibrated", second, F("4.5e-10")), ("thermal", thermal_second, F("6.90e-9"))):
        projection = a * (first * derivative * x / 3 + corr * nu * freq * (F("0.608") + x**2 / 7)
                          + pair**3 / 3)
        recent_lower = leading - projection * odd_upper * h**2 * raw_mean
        assert recent_lower > 0
        signal_lower = (
            (1 - radius) * recent_lower - projection * kappa * odd_product_norm
            - odd_upper * radius * h * raw_mean * corr / 3
        )
        ideal_gain = 2 * abs(R0) * signal_lower - R0**2
        implemented_gain = ideal_gain - paired_implementation
        assert implemented_gain > answer
        result[name] = {
            "ideal_product_score_absolute_lower": signal_lower,
            "implemented_gain_over_original_fixed_report": implemented_gain,
        }
        if name == "thermal":
            fresh_reference = REFERENCE_GAIN + (h_lower**2 - F("0.7496")) * REFERENCE_SLOPE
            one_bit_gain = (
                fresh_reference - 2 * P * Q * even_product_change + ideal_gain
                - 8 * triple_tv - 4 * eta - eta**2
            )
            assert one_bit_gain > F("5.20e-9")
            result[name]["implemented_gain_over_best_one_bit"] = one_bit_gain
    return result


def examples_bounds():
    penalty = 2 * P * Q / 64
    assert penalty == F("1.93875e-9")
    pulse = F(1, 3 * 2**50)
    nominal_second = F(11, 120) * F("0.00015439") / F("0.09101") - 4 * pulse
    nominal_first = F(11, 120) * F("0.0015328") / F("0.09101") - 4 * pulse
    assert exp_enclosure(F(-1))[0] > F(11, 30)
    assert nominal_second > F("0.000155") and nominal_first > 0
    sign_loss = 2 * abs(R0) / 64 * F(7, 8) * F(3, 4) * nominal_second
    assert sign_loss > F("1.90e-10")
    return {
        "newly_written_slot_fixed_report_risk_increase": penalty,
        "agreement_direction_product_gain_loss_lower": sign_loss,
    }


def raw_law(state, response):
    drift, slope = F(3, 4) * response, F(2, 5) + response**2 / 4
    raw = dict.fromkeys(PAIRS, F(0))
    for (u, v), mass in state.items():
        for z in SIGNS:
            probability = (1 + z * (drift + slope * u)) / 2
            assert 0 <= probability <= 1
            raw[v, z] += mass * probability
    return raw


def moments(state):
    return (
        sum(u * mass for (u, _), mass in state.items()),
        sum(v * mass for (_, v), mass in state.items()),
        sum(u * v * mass for (u, v), mass in state.items()),
    )


def direction_table(constant, older=F(0), newer=F(0), together=F(0)):
    return {(r, s): constant + older * r + newer * s + together * r * s for r, s in PAIRS}


def advance(raw, epsilon, rows):
    result = dict.fromkeys(PAIRS, F(0))
    for (r, s), mass in raw.items():
        direction = rows[r, s]
        assert -1 <= direction <= 1
        overlap = epsilon * (1 + r * direction) / 2
        law = (overlap, epsilon - overlap, epsilon - overlap, 1 - 2 * epsilon + overlap)
        for (h, k), chance in zip(PAIRS, law):
            result[h * r, k * s] += mass * chance
    assert sum(result.values()) == 1
    constant = sum(rows.values()) / 4
    older = sum(r * value for (r, _), value in rows.items()) / 4
    newer = sum(s * value for (_, s), value in rows.items()) / 4
    together = sum(r * s * value for (r, s), value in rows.items()) / 4
    older_mean, newer_mean, product_mean = moments(raw)
    h, zeta = 1 - 2 * epsilon, 2 * epsilon
    assert moments(result) == (
        h * older_mean,
        h * newer_mean,
        (h + zeta * older) * product_mean + zeta * (constant * newer_mean + newer + together * older_mean),
    )
    return result


def score_law(positive, negative, response):
    return {
        (u, v, y): (positive[u, v] * (1 + y * response)
                    + negative[u, v] * (1 - y * response)) / 4
        for u, v, y in TRIPLES
    }


def scoring_result(law):
    original, augmented = F(0), F(0)
    for (u, v, y), mass in law.items():
        remaining = y - P * u - Q * v
        original += mass * remaining**2
        augmented += mass * (remaining - R0 * u * v)**2
    assert sum(u * mass for (u, _, _), mass in law.items()) == 0
    assert sum(v * mass for (_, v, _), mass in law.items()) == 0
    product_slot = sum(u * v * mass for (u, v, _), mass in law.items())
    older_score = sum(u * y * mass for (u, _, y), mass in law.items())
    newer_score = sum(v * y * mass for (_, v, y), mass in law.items())
    product_score = sum(u * v * y * mass for (u, v, y), mass in law.items())
    assert original - augmented == 2 * R0 * product_score - R0**2
    return (original, augmented), (product_slot, older_score, newer_score, product_score)


def history_checks():
    responses = tuple(map(F, ("1/4", "-2/7", "-3/8", "1/5", "1/6", "2/9", "-1/4", "1/7")))
    state = dict.fromkeys(PAIRS, F(1, 4))
    checks = 0
    profiles = (
        direction_table(F("0.91"), F("0.02"), F("-0.02"), F("0.03")),
        direction_table(F("0.91"), F("-0.025"), F("0.025"), F("-0.03")),
        direction_table(F(7, 8), F(1, 8)),
        direction_table(F(7, 8), newer=-F(1, 8)),
    )
    for rows in profiles:
        positive = negative = state
        for j, response in enumerate(responses):
            if j >= 2:
                scoring_result(score_law(positive, negative, response))
                checks += 1
            if j + 1 == len(responses):
                continue
            rate = (EPS_LOW, EPS_HIGH)[j % 2]
            plus_raw, minus_raw = raw_law(positive, response), raw_law(negative, -response)
            expectation = sum(rows[pair] * (plus_raw[pair] + minus_raw[pair]) / 2 for pair in PAIRS)
            assert (1 - expectation) / 2 <= F(1, 16)
            _, _, plus_joint = moments(plus_raw)
            _, _, minus_joint = moments(minus_raw)
            constant = sum(rows.values()) / 4
            agreement = sum(u * v * value for (u, v), value in rows.items()) / 4
            assert expectation == constant + agreement * (plus_joint + minus_joint) / 2
            positive, negative = advance(plus_raw, rate, rows), advance(minus_raw, rate, rows)
    assert checks == 24
    return checks


def mean_row_checks():
    epsilon = F(1, 16)
    h, zeta, gamma = 1 - 2 * epsilon, 2 * epsilon, F(3, 4)
    b0, b1, b2 = F(1, 4), -F(2, 7), -F(3, 8)
    initial = dict.fromkeys(PAIRS, F(1, 4))
    first = direction_table(F(1))
    plus = raw_law(advance(raw_law(initial, b0), epsilon, first), b1)
    minus = raw_law(advance(raw_law(initial, -b0), epsilon, first), -b1)
    for name, rows in (
        ("newer", direction_table(F(7, 8), newer=F(1, 8))),
        ("agreement", direction_table(F(7, 8), together=-F(1, 8))),
    ):
        average = sum(rows[key] * (plus[key] + minus[key]) / 2 for key in PAIRS)
        assert (1 - average) / 2 <= F(1, 16)
        mean_rows = direction_table(average)
        baseline = score_law(advance(plus, epsilon, mean_rows), advance(minus, epsilon, mean_rows), b2)
        actual = score_law(advance(plus, epsilon, rows), advance(minus, epsilon, rows), b2)
        before, ref_moments = scoring_result(baseline)
        after, found_moments = scoring_result(actual)
        change = tuple(value - base for value, base in zip(found_moments, ref_moments))
        if name == "newer":
            assert average == F(7, 8)
            assert change == (F(1, 64), 0, 0, 0)
            assert tuple(v - u for u, v in zip(before, after)) == (2 * P * Q / 64,) * 2
        else:
            raw_cross = h * gamma**2 * b0 * b1
            assert average == F(7, 8) - raw_cross / 8 > F(7, 8)
            # The artificial spectrum can have different adjacent covariances.
            expected = -zeta / 8 * h * gamma * (b0 * b2 - gamma**2 * (b0 * b1) * (b1 * b2))
            assert change == (0, 0, 0, expected)
            assert expected > 0 and after[0] == before[0] and after[1] > before[1]


def encode(value):
    if isinstance(value, F):
        return {"rational": str(value), "approx": float(value)}
    if isinstance(value, dict):
        return {key: encode(item) for key, item in value.items()}
    return value


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--reference", type=Path, help="Pinned PR #195 arithmetic archive")
    options = parser.parse_args()
    if options.reference:
        verify_reference(options.reference)
    bounds = risk_bounds()
    examples = examples_bounds()
    checks = history_checks()
    mean_row_checks()
    result = {
        "evidence": "exact rational risk bounds and finite mirrored-spectrum law checks",
        "sources": [
            "PR195@995984b290c264d4e37222a9664c8f2154cd2074",
            "PR208@a3a6670ea6817287635c3e219fb79ffa00998419",
            "PR209@8fec73f4f0c476f30364387826991d87bf5fab9b",
        ],
        "bounds": bounds,
        "mean_row_examples": examples,
        "finite_scoring_comparisons": checks,
        "mean_row_examples_checked": 2,
    }
    target = Path(__file__).with_name("u1-readout-selected-directions-check-20261204.json")
    target.write_text(json.dumps(encode(result), indent=2, allow_nan=False) + "\n", encoding="utf-8")
    print(f"Uniform full-box product gain: {float(bounds['calibrated']['implemented_gain_over_original_fixed_report']):.10g}")
    print(f"Thermal product gain: {float(bounds['thermal']['implemented_gain_over_original_fixed_report']):.10g}")
    print(f"Thermal gain over best latest bit: {float(bounds['thermal']['implemented_gain_over_best_one_bit']):.10g}")
    print(f"Mean-row product gain discrepancy: {float(examples['agreement_direction_product_gain_loss_lower']):.10g}")
    print(f"Checks: {checks} finite scoring rounds, 2 mean-row examples")


if __name__ == "__main__":
    main()
