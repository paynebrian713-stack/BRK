"""Check the BL-01 four-row feedback bounds and exact finite scoring laws."""

import argparse
import json
from fractions import Fraction as F
from itertools import product
from pathlib import Path


P, Q = F(-3, 50_000), F(-517, 500_000)
FLIP_LOW, FLIP_HIGH = F("0.0624"), F("0.0626")
REFERENCE_GAIN = F("1.36892e-9")
REFERENCE_SCORE_ERROR = F("5.658e-5")
EXAMPLE_CONTRAST = F(13, 65536)
SIGNS = (-1, 1)
PAIRS = tuple(product(SIGNS, repeat=2))
TRIPLES = tuple(product(SIGNS, repeat=3))


def verify_reference(path):
    bounds = json.loads(path.read_text(encoding="utf-8"))["calibrated_bounds"]
    source_gain = F(bounds["fresh_ideal_reference_gain_lower"]["rational"])
    source_loss = F(bounds["feedback_risk_loss_upper"]["rational"])
    score_change = F(bounds["newer_score_moment_change_upper"]["rational"])
    assert source_gain - source_loss > REFERENCE_GAIN
    assert F("5.551e-5") + score_change < REFERENCE_SCORE_ERROR


def uniform_bounds():
    retention = F("0.501")
    sign = 1 - 2 * FLIP_LOW
    marginal_contrast = FLIP_HIGH - FLIP_LOW
    product_contrast = 2 * FLIP_HIGH
    drift = (1 - F("0.499") ** 2) / 3
    correlation = F("0.0184")

    older_diagonal = 1 - retention * marginal_contrast
    newer_diagonal = 1 - marginal_contrast
    determinant = older_diagonal * newer_diagonal - retention * sign**2
    assert determinant > 0
    older_even = marginal_contrast * (newer_diagonal + sign) / determinant
    newer_even = marginal_contrast * (older_diagonal + retention * sign) / determinant
    assert older_diagonal * older_even - sign * newer_even == marginal_contrast
    assert newer_diagonal * newer_even - retention * sign * older_even == marginal_contrast

    older_norm, newer_norm = F("0.32"), F("0.36")
    raw_newer_odd = drift + retention * older_norm
    assert sign * newer_norm + marginal_contrast * (raw_newer_odd + 1) < older_norm
    assert sign * raw_newer_odd + marginal_contrast * (newer_norm + 1) < newer_norm
    product_odd = (drift * newer_even + product_contrast * max(raw_newer_odd, newer_norm)) / (1 - retention)
    raw_product_odd = drift * newer_even + retention * product_odd

    older_score_change = correlation * raw_product_odd * older_even / 3
    newer_score_change = correlation * raw_product_odd * newer_even / 3
    product_change = (
        drift * raw_product_odd * newer_even
        + product_contrast * max(retention * older_even, newer_even)
    ) / (1 - retention)
    moment_loss = (
        2 * abs(P) * older_score_change
        + 2 * P * Q * product_change
        + (2 * REFERENCE_SCORE_ERROR + newer_score_change) * newer_score_change
    )
    score_error = REFERENCE_SCORE_ERROR + newer_score_change
    bias_loss = (newer_even * (abs(Q) + score_error)) ** 2 / (1 - newer_even**2)
    assert moment_loss + bias_loss < F("5.64e-11")

    row_tv = 2 * marginal_contrast + 2 * FLIP_HIGH
    coupling_determinant = 1 - retention - row_tv * (1 + 3 * retention)
    assert coupling_determinant > 0
    pulse_tv = retention**51 / (2 * (1 - retention**2)) + F("1e-12")
    triple_tv = (1 + (2 + 4 * row_tv) / coupling_determinant) * pulse_tv + F("1e-11")
    assert triple_tv < F("2.456e-11")
    moment_error = 2 * triple_tv
    assert newer_even + moment_error < 1
    control_loss = (2 * abs(P) + 2 * P * Q + 2 * score_error + moment_error) * moment_error
    actual_bias_loss = (
        (moment_error + (newer_even + moment_error) * (abs(Q) + score_error + moment_error)) ** 2
        / (1 - (newer_even + moment_error) ** 2)
    )
    score_signal = correlation * (newer_norm + product_odd) / 3
    eta = F("1e-10")
    report_loss = eta**2 + 2 * eta * (abs(P) + abs(Q) + score_signal + moment_error)
    generic_report_loss = 4 * eta + eta**2
    exact_report_gain = REFERENCE_GAIN - moment_loss - control_loss - actual_bias_loss
    actual_gain = exact_report_gain - report_loss
    generic_gain = exact_report_gain - generic_report_loss
    assert actual_gain > F("1.31e-9")
    assert generic_gain > F("9.12e-10")
    return {
        "older_even_mean_per_unit_asymmetry": older_even,
        "newer_even_mean_per_unit_asymmetry": newer_even,
        "odd_product_l2_per_unit_asymmetry": product_odd,
        "older_score_change_quadratic_coefficient": older_score_change,
        "newer_score_change_quadratic_coefficient": newer_score_change,
        "slot_product_change_quadratic_coefficient": product_change,
        "ideal_bias_loss_quadratic_coefficient": bias_loss,
        "ideal_risk_change_quadratic_coefficient": moment_loss + bias_loss,
        "actual_triple_total_variation_upper": triple_tv,
        "control_moment_risk_loss_upper": control_loss,
        "implemented_bias_risk_loss_upper": actual_bias_loss,
        "two_slot_report_risk_loss_upper": report_loss,
        "actual_gain_lower": actual_gain,
        "generic_report_gain_lower": generic_gain,
    }


def single_interval_bounds():
    assert all(FLIP_LOW <= F(1, 16) + s * EXAMPLE_CONTRAST / 2 <= FLIP_HIGH for s in SIGNS)
    nominal_pulse_tv = F(1, 3 * 2**50)
    score_abs_lower = F(7, 8) * F(3, 4) * F("0.00154") - 6 * nominal_pulse_tv
    bias_loss = (EXAMPLE_CONTRAST * score_abs_lower) ** 2 / (1 - EXAMPLE_CONTRAST**2)
    joint_only_gain = (score_abs_lower / 7) ** 2
    assert bias_loss > F("4.01e-14")
    assert joint_only_gain > F("2.08e-8")
    return {
        "newer_slot_bias": EXAMPLE_CONTRAST,
        "actual_gain_loss_lower": bias_loss,
        "joint_only_reoptimized_two_slot_gain_lower": joint_only_gain,
    }


def interpolate(rows, theta):
    return {
        (r, s): tuple(((1 + theta) * x + (1 - theta) * y) / 2
                      for x, y in zip(rows[r, s], rows[-r, -s]))
        for r, s in PAIRS
    }


def flip_law(row):
    older, newer, both = row
    probabilities = (both, older - both, newer - both, 1 - older - newer + both)
    assert min(probabilities) >= 0
    return dict(zip(PAIRS, probabilities))


def slot_moments(state):
    return (
        sum(u * mass for (u, _), mass in state.items()),
        sum(v * mass for (_, v), mass in state.items()),
        sum(u * v * mass for (u, v), mass in state.items()),
    )


def next_state(state, rows, drift, slope):
    laws = {raw: flip_law(row) for raw, row in rows.items()}
    updated = dict.fromkeys(PAIRS, F(0))
    for (u, v), mass in state.items():
        for z in SIGNS:
            write = (1 + z * (drift + slope * u)) / 2
            assert 0 <= write <= 1
            for (h, k), probability in laws[v, z].items():
                updated[h * v, k * z] += mass * write * probability
    assert sum(updated.values()) == 1

    flag_means = {raw: slot_moments(law) for raw, law in laws.items()}
    coefficients = []
    for i in range(3):
        means = {raw: moments[i] for raw, moments in flag_means.items()}
        coefficients.append((
            sum(means.values()) / 4,
            sum(r * s * value for (r, s), value in means.items()) / 4,
            sum(r * value for (r, _), value in means.items()) / 4,
            sum(s * value for (_, s), value in means.items()) / 4,
        ))
    (h0, hx, hr, hs), (k0, kx, kr, ks), (c0, cx, cr, cs) = coefficients
    older, newer, joint = slot_moments(state)
    write_mean = drift + slope * older
    raw_product = drift * newer + slope * joint
    assert slot_moments(updated) == (
        h0 * newer + hx * write_mean + hr + hs * raw_product,
        k0 * write_mean + kx * newer + ks + kr * raw_product,
        c0 * raw_product + cx + cr * write_mean + cs * newer,
    )
    return updated


def histories(schedule, responses, theta):
    forward = reverse = dict.fromkeys(PAIRS, F(1, 4))
    scores = []
    for rows, response in zip(schedule, responses):
        scores.append({
            (u, v, y): (forward[u, v] * (1 + y * response)
                        + reverse[u, v] * (1 - y * response)) / 4
            for u, v, y in TRIPLES
        })
        slope = F(2, 5) + response**2 / 4
        actual_rows = interpolate(rows, theta)
        forward = next_state(forward, actual_rows, F(3, 4) * response, slope)
        reverse = next_state(reverse, actual_rows, -F(3, 4) * response, slope)
    return scores


def scoring_result(law):
    conditional_score = {
        v: sum(y * law[u, v, y] for u, y in PAIRS) / sum(law[u, v, y] for u, y in PAIRS)
        for v in SIGNS
    }
    gain = sum(
        mass * ((y - conditional_score[v]) ** 2 - (y - P * u - Q * v) ** 2)
        for (u, v, y), mass in law.items()
    )
    a = sum(u * v * mass for (u, v, _), mass in law.items())
    b = sum(u * y * mass for (u, _, y), mass in law.items())
    c = sum(v * y * mass for (_, v, y), mass in law.items())
    newer_bias = sum(v * mass for (_, v, _), mass in law.items())
    score_bias = sum(y * mass for (_, _, y), mass in law.items())
    joint_score = sum(u * v * y * mass for (u, v, y), mass in law.items())
    assert score_bias == 0
    bias_loss = (score_bias - newer_bias * c) ** 2 / (1 - newer_bias**2)
    assert gain == 2 * P * b - 2 * P * Q * a - P**2 - (c - Q) ** 2 - bias_loss
    return gain, (a, b, c), newer_bias, joint_score


def optimal_two_slot_risk(law):
    risk = F(1)
    for u, v in PAIRS:
        mass = sum(law[u, v, y] for y in SIGNS)
        score = sum(y * law[u, v, y] for y in SIGNS)
        risk -= score**2 / mass
    return risk


def check_scoring_histories():
    epsilon = F(1, 16)
    baseline = dict.fromkeys(PAIRS, (epsilon, epsilon, F(0)))
    biased = {(r, s): (epsilon, epsilon - EXAMPLE_CONTRAST * s / 2, F(0)) for r, s in PAIRS}
    joint_only = {(r, s): (epsilon, epsilon, epsilon if r == 1 else F(0)) for r, s in PAIRS}
    boundary = {(-1, -1): (FLIP_LOW, FLIP_LOW, F(0)), (-1, 1): (FLIP_LOW, FLIP_HIGH, F(0)),
                (1, -1): (FLIP_HIGH, FLIP_LOW, FLIP_LOW), (1, 1): (FLIP_HIGH, FLIP_HIGH, FLIP_HIGH)}
    swapped = {(r, s): boundary[-s, r] for r, s in PAIRS}
    responses = [F(x) for x in ("2/7", "-3/8", "1/4", "-1/5", "2/7", "1/6", "-1/7", "2/9")]
    schedules = {
        "four_distinct_rows": [boundary, swapped] * 4,
        "joint_only": [joint_only] * 8,
        "isolated": [baseline, biased] + [baseline] * 6,
    }
    checked = 0
    joint_law_changed = False
    for name, schedule in schedules.items():
        reference = histories(schedule, responses, F(0))
        for theta in (F(1, 2), F(1)):
            forward = histories(schedule, responses, theta)
            backward = histories(schedule, responses, -theta)
            for t in range(2, len(responses)):
                assert all(forward[t][u, v, y] == backward[t][-u, -v, -y] for u, v, y in TRIPLES)
                gain, moments, bias, joint_score = scoring_result(forward[t])
                ref_gain, ref_moments, ref_bias, ref_joint = scoring_result(reference[t])
                assert ref_bias == ref_joint == 0
                if name == "joint_only":
                    assert (gain, moments, bias) == (ref_gain, ref_moments, ref_bias)
                    extra_gain = optimal_two_slot_risk(reference[t]) - optimal_two_slot_risk(forward[t])
                    assert extra_gain == joint_score**2 / (1 - moments[0] ** 2)
                    joint_law_changed |= joint_score != ref_joint
                if name == "isolated" and t == 2:
                    assert moments == ref_moments
                    assert bias == theta * EXAMPLE_CONTRAST
                    assert gain == ref_gain - (bias * moments[2]) ** 2 / (1 - bias**2) < ref_gain
                checked += 1
    assert checked == 36 and joint_law_changed
    return checked


def encode(value):
    if isinstance(value, F):
        return {"rational": str(value), "approx": float(value)}
    if isinstance(value, dict):
        return {key: encode(item) for key, item in value.items()}
    return value


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--reference", type=Path, help="Pinned PR #200 JSON for verifying the reused endpoints")
    args = parser.parse_args()
    if args.reference:
        verify_reference(args.reference)
    bounds = uniform_bounds()
    example = single_interval_bounds()
    checks = check_scoring_histories()
    result = {
        "evidence": "exact rational risk bounds and finite mirrored scoring laws",
        "reference": "PR200@c1207e3611e931e3bab4b3a7f60053fff6b4f14f",
        "uniform_bounds": bounds,
        "isolated_updates": example,
        "finite_scoring_comparisons": checks,
    }
    archive = Path(__file__).with_name("u1-four-readout-feedback-check-20261204.json")
    archive.write_text(json.dumps(encode(result), indent=2, allow_nan=False) + "\n", encoding="utf-8")
    print(f"Uniform gain lower bound: {float(bounds['actual_gain_lower']):.10g}")
    print(f"Generic report gain lower bound: {float(bounds['generic_report_gain_lower']):.10g}")
    print(f"Ideal quadratic loss coefficient: {float(bounds['ideal_risk_change_quadratic_coefficient']):.10g}")
    print(f"Isolated update gain loss lower bound: {float(example['actual_gain_loss_lower']):.10g}")
    print(f"Reoptimized gain lower bound: {float(example['joint_only_reoptimized_two_slot_gain_lower']):.10g}")
    print(f"Finite scoring comparisons: {checks}")


if __name__ == "__main__":
    main()
