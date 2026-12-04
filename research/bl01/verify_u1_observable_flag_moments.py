"""Exact arithmetic and finite history checks for the two-moment flag audit."""

import argparse
import json
from fractions import Fraction as F
from itertools import product
from pathlib import Path


P, Q, R0 = F(-3, 50000), F(-517, 500000), F(-3, 50000)
EPS_LOW, EPS_HIGH = F("0.0624"), F("0.0626")
RAW_REFERENCE, C_ERROR = F("0.009"), F("0.00005551")
SIGNED_CAP, PRODUCT_CAP = F("0.07"), F("0.01")
SIGNS = (-1, 1)
PAIRS = tuple(product(SIGNS, repeat=2))
TRIPLES = tuple(product(SIGNS, repeat=3))
INITIAL = dict.fromkeys(PAIRS, F(1, 4))


def exp_enclosure(x):
    partial = term = F(1)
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
    zeta, zeta_low = 2 * EPS_HIGH, 2 * EPS_LOW
    gamma, gamma_low = 1 - a_low**2, 1 - a**2
    assert nu**2 < 1 - F(6, 7)**2
    assert nu**2 * (1 - exp_enclosure(-2 * frequency**2)[0]) / 2 < F(1, 9)
    assert exp_enclosure(-frequency**2)[0] > F("0.367")
    assert exp_enclosure(-frequency_low**2 / 2)[1] < F("0.608")
    x, x_low = F("0.0015629") / F("0.08999"), F("0.0015328") / F("0.09101")
    y, y_low = x / 4, F("0.00015439") / F("0.09101")
    assert 0 < y_low <= y

    first, block, second_factor = F("0.0184"), F("0.0192"), F("1.06")
    past_variance = 1 - F(8, 3) * x
    assert F(15, 16) * past_variance * second_factor**2 > 1
    assert x**2 < F(15, 16) * past_variance * first**2
    assert y**2 < F(15, 16) * past_variance * F("0.0046")**2
    assert first**2 + F("0.0046")**2 < block**2 * (1 - x)
    parity_variance = 1 - F(100, 49) * y
    parity_correlation = F(100, 49) * x / parity_variance
    memory_norm = gamma / (3 * (1 - a))
    assert parity_variance > 0
    assert parity_correlation * memory_norm**2 < RAW_REFERENCE

    determinant = 1 - a - zeta * (1 + 3 * a)
    assert determinant > 0
    pulse = nu**51 / (2 * (1 - nu**2)) + F("1e-12")
    old_error, new_error = (1 + 3 * zeta) * pulse / determinant, (1 + zeta) * pulse / determinant
    raw_tv = new_error + a * old_error + pulse
    assert old_error == new_error + zeta * raw_tv
    assert new_error == a * old_error + pulse + zeta * raw_tv
    score_tv = old_error + new_error + pulse + F("1e-11")
    moment_error = 2 * score_tv
    assert moment_error < 1

    radius = F("0.472")
    kappa = h + zeta * radius
    raw_product = RAW_REFERENCE + a * zeta * radius / (1 - a * kappa)
    assert raw_product < 1 and SIGNED_CAP > 2 * raw_tv
    coefficient_radius = (1 - (SIGNED_CAP - 2 * raw_tv) / zeta) / (1 - raw_product)
    assert coefficient_radius < radius
    raw_mean = gamma / (3 * (1 - a * h**2))
    odd_norm = zeta * raw_mean / (1 - a * h)
    assert a * odd_norm < (1 - h) * raw_mean

    derivative = F(7, 12) * nu**2 * frequency
    projection_intercept = a * (first * derivative * x / 3 + block**3 / 3)
    projection_slope = a * second_factor * nu * frequency * (F("0.608") + x**2 / 7)
    projection_at_min = projection_intercept + projection_slope * y_low
    projection_at_max = projection_intercept + projection_slope * y
    sine_lead_per_corr = gamma_low * nu_low**2 * F("0.367") * frequency_low**2
    latest_lead = zeta_low * sine_lead_per_corr * x_low
    old_factor = F(33, 32)
    old_tail = a * memory_norm * (
        old_factor * (derivative * y / 3 + nu * frequency * (F("0.608") + y**2 / 7) / 50)
        + old_factor**3 * y**2 / 3
    )
    old_score_slope = h_low**2 * sine_lead_per_corr - old_tail
    recent_tail_factor = zeta * h**2 * raw_mean
    agreement_slope = zeta * radius * h * raw_mean * second_factor / 3
    assert latest_lead - projection_at_max * recent_tail_factor > 0
    joint_slope = old_score_slope - projection_slope * (
        (1 - radius) * recent_tail_factor + kappa * odd_norm
    ) - agreement_slope
    assert joint_slope > F("0.0261")
    joint_signal = (
        old_score_slope * y_low + (1 - radius) * (latest_lead - projection_at_min * recent_tail_factor)
        - projection_at_min * kappa * odd_norm - agreement_slope * y_low
    )
    k = abs(P)
    assert P == R0
    ideal_gain = (
        2 * k * joint_signal - 2 * k**2 - C_ERROR**2 - 2 * P * Q * (PRODUCT_CAP + moment_error)
    )
    eta = F("1e-10")
    moment_expense = moment_error * (
        4 * k + 2 * P * Q + 2 * C_ERROR + moment_error + 2 * k * (abs(P) + abs(Q))
    ) + (moment_error * (1 + abs(Q) + C_ERROR + moment_error))**2 / (1 - moment_error**2)
    report_expense = eta**2 + 2 * eta * (
        abs(P) + abs(Q) + k + first * (h * raw_mean + odd_norm) / 3 + moment_error
    )
    actual_gain = ideal_gain - moment_expense - report_expense
    generic_gain = ideal_gain - 8 * score_tv - 4 * eta - eta**2
    assert actual_gain > F("2.78e-9")
    assert generic_gain > F("2.19e-9")

    nominal_kappa = F(29, 32)
    nominal_product = parity_correlation * (gamma / 3) * h * raw_mean * nominal_kappa / (1 - a * nominal_kappa)
    assert nominal_product + moment_error < F("0.0053")
    assert F(5, 64) > SIGNED_CAP
    return {
        "raw_pair_tv_upper": raw_tv,
        "scoring_triple_tv_upper": score_tv,
        "derived_direction_radius_upper": coefficient_radius,
        "odd_product_l2_upper": odd_norm,
        "older_score_slope_lower": old_score_slope,
        "scoring_envelope_slope_lower": joint_slope,
        "implemented_gain_lower": actual_gain,
        "generic_report_gain_lower": generic_gain,
        "passing_example_actual_product_abs_upper": nominal_product + moment_error,
    }


def mirror_loss_bound():
    nominal_h, nominal_gamma = F(7, 8), F(3, 4)
    linear_ideal_gain_upper = (
        2 * abs(P) * nominal_h**2 * nominal_gamma * F("0.00017")
        + 2 * P * Q * nominal_h**2 * nominal_gamma**2 * F("0.0017") - P**2
    )
    assert linear_ideal_gain_upper < F("8.205e-9")
    reversed_extra_loss = 2 * abs(R0) * F("0.000059430") + R0**2
    nominal_pulse = F(1, 3 * 2**50)
    risk_excess = reversed_extra_loss - linear_ideal_gain_upper - 24 * nominal_pulse
    assert risk_excess > F("2.50e-9")
    return risk_excess


def verify_references(directory, bounds):
    def read(name):
        return json.loads((directory / name).read_text(encoding="utf-8"))

    prior = read("u1-parity-reversal-risk-check-20261204.json")["bounds"]
    for here, there in (
        ("raw_pair_tv_upper", "raw_pair_implementation_tv_upper"),
        ("scoring_triple_tv_upper", "scored_triple_implementation_tv_upper"),
        ("older_score_slope_lower", "older_score_slope_lower"),
        ("odd_product_l2_upper", "odd_product_l2_upper"),
    ):
        assert bounds[here] == F(prior[there]["rational"])
    external = read("u1-exogenous-flip-check-20261203.json")["bounds"]
    assert F(external["older_newer_moment_abs_upper"]["rational"]) < RAW_REFERENCE
    assert all(abs(Q - F(endpoint["rational"])) < C_ERROR for endpoint in external["newer_score_interval"])
    direction = read("u1-product-feedback-directions-check-20261204.json")["bounds"]
    assert F(direction["majority_direction_score_margin"]["rational"]) > F("0.000059430")


def outcomes(u, v, response, direction):
    drift, slope = F(3, 4) * response, F(2, 5) + response**2 / 4
    epsilon = F(1, 16)
    for s in SIGNS:
        raw_probability = (1 + s * (drift + slope * u)) / 2
        overlap = epsilon * (1 + v * direction(v, s)) / 2
        flags = (overlap, epsilon - overlap, epsilon - overlap, 1 - 2 * epsilon + overlap)
        assert 0 <= raw_probability <= 1 and min(flags) >= 0
        for (h, k), flag_probability in zip(PAIRS, flags):
            chance = raw_probability * flag_probability
            if chance:
                yield h * v, k * s, s, h, k, chance


def advance(state, response, direction):
    updated = dict.fromkeys(PAIRS, F(0))
    mixed = product_mean = F(0)
    for (u, v), mass in state.items():
        for out_u, out_v, s, _, _, chance in outcomes(u, v, response, direction):
            weight = mass * chance
            updated[out_u, out_v] += weight
            product_mean += weight * out_u * out_v
            mixed += weight * out_u * out_v * s
    assert sum(updated.values()) == 1
    return updated, mixed, product_mean


def score_law(plus, minus, response):
    return {
        (u, v, y): (plus[u, v] * (1 + y * response) + minus[u, v] * (1 - y * response)) / 4
        for u, v, y in TRIPLES
    }


def risk(law, include_product):
    return sum(
        mass * (y - P * u - Q * v - include_product * R0 * u * v)**2
        for (u, v, y), mass in law.items()
    )


def trace_law(responses, orientation):
    states = {(u, v, ()): mass for (u, v), mass in INITIAL.items()}
    for response in responses:
        updated = {}
        for (u, v, history), mass in states.items():
            for out_u, out_v, s, h, k, chance in outcomes(u, v, response, lambda r, s: orientation):
                record = (v * s, h, k, out_u * out_v)
                key = (out_u, out_v, history + (record,))
                updated[key] = updated.get(key, F(0)) + mass * chance
        states = updated
    return states


def check_finite_laws():
    responses = tuple(map(F, ("1/4", "-2/7", "-3/8", "1/5", "1/6", "2/9", "-1/4", "1/7")))
    nominal = lambda r, s: F(5, 8) + F(r, 4)
    external = lambda r, s: F(r, 4)
    states = [INITIAL] * 4
    for response in responses:
        signed = (response, -response, response, -response)
        evaluated = [
            advance(state, b, rule)
            for state, b, rule in zip(states, signed, (nominal, nominal, external, external))
        ]
        assert (evaluated[0][1] + evaluated[1][1]) / 2 == F(5, 64)
        assert evaluated[0][2] + evaluated[1][2] == evaluated[2][2] + evaluated[3][2]
        states = [item[0] for item in evaluated]

    traces = 0
    for length in range(1, 5):
        plus = trace_law(responses[:length], 1)
        minus = trace_law(tuple(-b for b in responses[:length]), -1)
        assert plus == {(-u, -v, path): mass for (u, v, path), mass in minus.items()}
        traces += 1

    b0, b1, b2 = responses[:3]
    initial_plus = advance(INITIAL, b0, lambda r, s: 1)[0]
    initial_minus = advance(INITIAL, -b0, lambda r, s: 1)[0]
    average = lambda r, s: F(7, 8)
    feedback = lambda r, s: F(7, 8) + F(s, 8)
    prior = [advance(state, b, average) for state, b in ((initial_plus, b1), (initial_minus, -b1))]
    after = [advance(state, b, feedback) for state, b in ((initial_plus, b1), (initial_minus, -b1))]
    assert prior[0][1] + prior[1][1] == after[0][1] + after[1][1]
    before_law = score_law(prior[0][0], prior[1][0], b2)
    after_law = score_law(after[0][0], after[1][0], b2)
    assert (after[0][2] + after[1][2] - prior[0][2] - prior[1][2]) / 2 == F(1, 64)
    for product_term in (0, 1):
        assert risk(after_law, product_term) - risk(before_law, product_term) == 2 * P * Q / 64
    return len(responses), traces


def encode(value):
    if isinstance(value, F):
        return {"rational": str(value), "approx": float(value)}
    if isinstance(value, dict):
        return {key: encode(item) for key, item in value.items()}
    return value


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--references", type=Path, help="Directory with the pinned reference JSON files")
    options = parser.parse_args()
    bounds = risk_bounds()
    if options.references:
        verify_references(options.references, bounds)
    reverse_loss = mirror_loss_bound()
    passed, traces = check_finite_laws()
    result = {
        "evidence": "exact risk budgets and finite audits counted by horizon or scoring comparison",
        "sources": [
            "PR195@995984b290c264d4e37222a9664c8f2154cd2074",
            "PR209@8fec73f4f0c476f30364387826991d87bf5fab9b",
            "PR210@300d54e3369d0e1ef6e6592912367acfe72819d5",
            "PR212@20ff0d1abdab07da073c83a89d97b6593d7e5bbe",
        ],
        "bounds": bounds,
        "mirror_case_actual_risk_excess_lower": reverse_loss,
        "passing_rule_finite_moment_checks": passed,
        "even_history_horizons_checked": traces,
        "matched_mixed_moment_risk_checks": 2,
    }
    target = Path(__file__).with_name("u1-observable-flag-moments-check-20261204.json")
    target.write_text(json.dumps(encode(result), indent=2, allow_nan=False) + "\n", encoding="utf-8")
    print(f"Audited full-box gain: {float(bounds['implemented_gain_lower']):.10g}")
    print(f"Generic report gain: {float(bounds['generic_report_gain_lower']):.10g}")
    print(f"Even-trace mirror risk excess: {float(reverse_loss):.10g}")
    print(f"Checks: {passed} passing-rule moments, {traces} full-trace lengths, 2 mixed-moment risk comparisons")


if __name__ == "__main__":
    main()
