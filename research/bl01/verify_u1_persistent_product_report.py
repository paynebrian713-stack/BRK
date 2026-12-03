"""Rational risk bounds and finite-law checks for the persistent U(1) product report."""

import argparse
import json
from fractions import Fraction as F
from itertools import product
from pathlib import Path


P, Q, R = F(-3, 50000), F(-517, 500000), F(-3, 50000)
EPS_LOW, EPS_HIGH = F("0.0624"), F("0.0626")
REFERENCE_IDEAL_GAIN = F("2.29762e-9")
REFERENCE_ADJACENT_SLOPE = F("1.39110e-8")
REFERENCE_SCORE_ERROR = F("5.551e-5")
PRODUCT_ABS_UPPER = F("0.009")
OLDER_SCORE_ABS_LOWER = F("0.00008")
SIGNS = (-1, 1)
PAIRS = tuple(product(SIGNS, repeat=2))
TRIPLES = tuple(product(SIGNS, repeat=3))


def original(u, v):
    return P * u + Q * v


def augmented(u, v):
    return original(u, v) + R * u * v


def verify_reference(path):
    bounds = json.loads(path.read_text(encoding="utf-8"))["bounds"]
    calibrated = next(case for case in bounds["cases"] if case["case"] == "calibrated_marginals")
    actual_gain = F(calibrated["gain_lower_bound"]["rational"])
    old_cost = F(bounds["implementation_risk_loss_upper"]["rational"])
    assert F(calibrated["adjacent_retention_lower"]["rational"]) == F("0.7496")
    assert actual_gain + old_cost > REFERENCE_IDEAL_GAIN
    assert F(bounds["affine_gain_slope"]["rational"]) > REFERENCE_ADJACENT_SLOPE
    assert F(bounds["older_newer_moment_abs_upper"]["rational"]) < PRODUCT_ABS_UPPER
    assert F(calibrated["older_score_upper"]["rational"]) < -OLDER_SCORE_ABS_LOWER
    for endpoint in bounds["newer_score_interval"]:
        assert abs(Q - F(endpoint["rational"])) < REFERENCE_SCORE_ERROR


def exp_enclosure(x):
    term = partial = F(1)
    degree = 18
    for n in range(1, degree + 1):
        term *= x / n
        partial += term
    ratio = abs(x) / (degree + 2)
    assert ratio < 1
    tail = abs(term * x / (degree + 1)) / (1 - ratio)
    return partial - tail, partial + tail


def risk_bounds():
    a, a_low = F("0.501"), F("0.499")
    nu, nu_low = F("0.501"), F("0.499")
    frequency, frequency_low = F("1.001"), F("0.999")
    h, h_low = 1 - 2 * EPS_LOW, 1 - 2 * EPS_HIGH
    odd_sign_upper, odd_sign_lower = 2 * EPS_HIGH, 2 * EPS_LOW
    gamma_upper, gamma_lower = 1 - a_low**2, 1 - a**2
    x, x_lower = F("0.0015629") / F("0.08999"), F("0.0015328") / F("0.09101")
    y, y_thermal = x / 4, F("0.00175")
    assert F("0.00015718") / F("0.08999") < y_thermal
    assert nu**2 < 1 - F(6, 7) ** 2
    assert nu**2 * (1 - exp_enclosure(-2 * frequency**2)[0]) / 2 < F(1, 9)
    assert exp_enclosure(-frequency**2)[0] > F("0.367")
    assert exp_enclosure(-frequency_low**2 / 2)[1] < F("0.608")
    assert exp_enclosure(-frequency_low**2)[1] < F("0.369")

    past_variance = 1 - F(8, 3) * x
    assert past_variance > 0
    first, second, thermal_second, block = map(F, ("0.0184", "0.0046", "0.00186", "0.0192"))
    for radius, correlation in ((x, first), (y, second), (y_thermal, thermal_second)):
        assert radius**2 < correlation**2 * F(15, 16) * past_variance
    assert first**2 + second**2 < block**2 * (1 - x)

    raw_newer = gamma_upper / (3 * (1 - a * h**2))
    odd_product = odd_sign_upper * raw_newer / (1 - h * a)
    source_norm = odd_sign_upper * h**2 * raw_newer + h * odd_product
    derivative = F(7, 12) * nu**2 * frequency
    first_projection = derivative * x / 3
    second_projection = nu * frequency * (F("0.608") + x**2 / 7)
    leading = odd_sign_lower * gamma_lower * nu_low**2 * F("0.367") * frequency_low**2 * x_lower
    common_tail = first * first_projection + block**3 / 3
    product_score_lower = leading - a * source_norm * (common_tail + second * second_projection)
    thermal_score_lower = leading - a * source_norm * (common_tail + thermal_second * second_projection)
    assert product_score_lower > F("0.0000594306")
    assert thermal_score_lower > F("0.000108919")

    pulse_tv = nu**51 / (2 * (1 - nu**2)) + F("1e-12")
    triple_tv = (1 + 2 / (1 - a)) * pulse_tv + F("1e-11")
    moment_error = 2 * triple_tv
    eta = F("1e-10")
    paired_control = 2 * abs(R) * (1 + abs(P) + abs(Q)) * moment_error
    conditional_score_upper = first * (h * raw_newer + odd_product) / 3 + moment_error
    paired_report = 2 * eta**2 + 2 * eta * (
        2 * (abs(P) + abs(Q)) + abs(R) + 2 * conditional_score_upper
    )
    paired_ideal_gain = 2 * abs(R) * product_score_lower - R**2
    paired_gain = paired_ideal_gain - paired_control - paired_report
    generic_paired_gain = paired_ideal_gain - paired_control - 8 * eta - 2 * eta**2
    assert paired_gain > F("3.52e-9")
    assert generic_paired_gain > F("2.73e-9")
    one_bit_reference = REFERENCE_IDEAL_GAIN + (h_low**2 - F("0.7496")) * REFERENCE_ADJACENT_SLOPE
    comparison_cost = 8 * triple_tv + 4 * eta + eta**2
    one_bit_gain = one_bit_reference + paired_ideal_gain - comparison_cost
    assert one_bit_gain > F("5.52e-9")

    memory_norm = gamma_upper / (3 * (1 - a))
    projection_factor = F(33, 32)
    older_even_part = nu * frequency * (F("0.608") + y**2 / 7)
    tail_per_y = a * memory_norm * (
        projection_factor * (derivative * y / 3 + older_even_part / 50)
        + projection_factor**3 * y**2 / 3
    )
    argument = frequency**2 * y_thermal
    assert argument**2 / 6 < 1
    older_score_abs_upper = (
        h**2 * gamma_upper * nu**2 * F("0.369") * argument / (1 - argument**2 / 6)
        + y_thermal * tail_per_y
    )
    assert older_score_abs_upper < F("0.00009630")
    older_residual = (
        max(abs(older_score_abs_upper - abs(P)), abs(OLDER_SCORE_ABS_LOWER - abs(P)))
        + abs(Q) * PRODUCT_ABS_UPPER
    )
    newer_residual = REFERENCE_SCORE_ERROR + abs(P) * PRODUCT_ABS_UPPER
    affine_disadvantage = (older_residual**2 + newer_residual**2) / (1 - PRODUCT_ABS_UPPER)
    affine_gain = 2 * abs(R) * thermal_score_lower - R**2 - affine_disadvantage - comparison_cost
    assert affine_gain > F("3.68e-9")
    assert PRODUCT_ABS_UPPER + 2 * moment_error < F("0.01")
    affine_rhs_norm_squared = (
        moment_error**2 + (older_score_abs_upper + moment_error)**2
        + (abs(Q) + REFERENCE_SCORE_ERROR + moment_error)**2
    )
    assert affine_rhs_norm_squared < F("0.002") ** 2
    assert 3 * F("0.002") ** 2 / F("0.99") ** 2 < F("0.006") ** 2
    return {
        "ideal_product_score_absolute_lower": product_score_lower,
        "thermal_ideal_product_score_absolute_lower": thermal_score_lower,
        "implemented_joint_tv_upper": triple_tv,
        "paired_report_risk_loss_upper": paired_report,
        "implemented_gain_over_original": paired_gain,
        "implemented_gain_over_original_generic_execution": generic_paired_gain,
        "implemented_gain_over_best_one_slot": one_bit_gain,
        "thermal_affine_disadvantage_of_original_upper": affine_disadvantage,
        "thermal_implemented_gain_over_best_affine": affine_gain,
    }


def state_moments(state):
    return (
        sum(u * mass for (u, _), mass in state.items()),
        sum(v * mass for (_, v), mass in state.items()),
        sum(u * v * mass for (u, v), mass in state.items()),
    )


def advance(state, drift, slope, epsilon, direction):
    result = dict.fromkeys(PAIRS, F(0))
    for (u, v), mass in state.items():
        overlap = epsilon * (1 + direction * v) / 2
        weights = (overlap, epsilon - overlap, epsilon - overlap, 1 - 2 * epsilon + overlap)
        for z in SIGNS:
            write = (1 + z * (drift + slope * u)) / 2
            assert 0 <= write <= 1
            for (h, k), probability in zip(PAIRS, weights):
                result[h * v, k * z] += mass * write * probability
    assert sum(result.values()) == 1
    older, newer, joint = state_moments(state)
    sign = 1 - 2 * epsilon
    wrote = drift + slope * older
    assert state_moments(result) == (
        sign * newer,
        sign * wrote,
        sign * (drift * newer + slope * joint) + direction * 2 * epsilon * wrote,
    )
    return result


def history(responses, schedule, direction):
    states = [dict.fromkeys(PAIRS, F(1, 4))]
    for response, epsilon in zip(responses[:-1], schedule):
        states.append(advance(states[-1], F(3, 4) * response, F(2, 5) + response**2 / 4, epsilon, direction))
    return states


def score_law(forward, reverse, response):
    return {
        (u, v, y): (forward[u, v] * (1 + y * response)
                    + reverse[u, v] * (1 - y * response)) / 4
        for u, v, y in TRIPLES
    }


def risk(law, table):
    return sum(mass * (y - table(u, v)) ** 2 for (u, v, y), mass in law.items())


def score_moments(law):
    assert sum(u * mass for (u, _, _), mass in law.items()) == 0
    assert sum(v * mass for (_, v, _), mass in law.items()) == 0
    assert sum(y * mass for (_, _, y), mass in law.items()) == 0
    return (
        sum(u * v * mass for (u, v, _), mass in law.items()),
        sum(u * y * mass for (u, _, y), mass in law.items()),
        sum(v * y * mass for (_, v, y), mass in law.items()),
        sum(u * v * y * mass for (u, v, y), mass in law.items()),
    )


def scoring_runs(responses, schedule):
    mirrored = tuple(-value for value in responses)
    return {
        direction: [
            score_law(forward, reverse, response)
            for forward, reverse, response in zip(
                history(responses, schedule, direction), history(mirrored, schedule, direction), responses
            )
        ]
        for direction in (-1, 0, 1)
    }


def check_finite_scoring():
    responses = tuple(map(F, ("1/4", "-2/7", "3/8", "-1/5", "1/6", "2/9", "-1/4", "1/7")))
    nominal = [F(1, 16)] * 8
    schedules = (nominal, [EPS_LOW, EPS_HIGH] * 4, [EPS_HIGH, EPS_HIGH, EPS_LOW, EPS_LOW] * 2)
    checks, nonzero_product_score = 0, 0
    for schedule in schedules:
        scores = scoring_runs(responses, schedule)
        for t in range(2, len(responses)):
            reference = scores[0][t]
            a, b, c, product_score = score_moments(reference)
            assert product_score == 0
            plus, minus = scores[1][t], scores[-1][t]
            assert all(plus[u, v, y] == minus[-u, -v, -y] for u, v, y in TRIPLES)
            assert abs(a) < 1
            for law in (plus, minus):
                new_a, new_b, new_c, signal = score_moments(law)
                assert (new_a, new_b, new_c) == (a, b, c)
                assert risk(law, original) == risk(reference, original)
                assert risk(law, original) - risk(law, augmented) == 2 * R * signal - R**2
                affine_p, affine_q = (b - a * c) / (1 - a**2), (c - a * b) / (1 - a**2)
                affine_risk = risk(law, lambda u, v: affine_p * u + affine_q * v)
                assert affine_risk == 1 - (b**2 + c**2 - 2 * a * b * c) / (1 - a**2)
                nonzero_product_score += signal != 0
                checks += 1
    assert checks == 36 and nonzero_product_score > 0

    bath_off = scoring_runs((F(0),) * 8, nominal)[1]
    for law in bath_off[2:]:
        assert score_moments(law)[1:] == (0, 0, 0)
        assert risk(law, augmented) - risk(law, original) == R**2
    return checks, len(bath_off[2:])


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
    scoring, bath_off = check_finite_scoring()
    assert [augmented(u, v) for u, v in PAIRS] == [F(k, 500000) for k in (517, -457, 517, -577)]
    report_values = {f"{u},{v}": augmented(u, v) for u, v in PAIRS}
    result = {
        "evidence": "exact rational bounds and finite mirrored-spectrum law comparisons",
        "sources": [
            "PR180@977937dbfe1ddd7a1f5027ba88890989172026f4",
            "PR184@df36c68aefff93c9ead6588e03f285e0dda58325",
            "PR195@995984b290c264d4e37222a9664c8f2154cd2074",
            "PR202@17381a23af7e0d6846ed410e722d8f5ea0cae2b4",
        ],
        "fixed_report_values": report_values,
        "bounds": bounds,
        "finite_scoring_comparisons": scoring,
        "bath_off_checks": bath_off,
    }
    archive = Path(__file__).with_name("u1-persistent-product-report-check-20261204.json")
    archive.write_text(json.dumps(encode(result), indent=2, allow_nan=False) + "\n", encoding="utf-8")
    print(f"Uniform gain over original report: {float(bounds['implemented_gain_over_original']):.10g}")
    print(f"Uniform gain over best one slot: {float(bounds['implemented_gain_over_best_one_slot']):.10g}")
    print(f"Thermal gain over best affine: {float(bounds['thermal_implemented_gain_over_best_affine']):.10g}")
    print(f"Finite scoring comparisons: {scoring}, bath-off checks: {bath_off}")


if __name__ == "__main__":
    main()
