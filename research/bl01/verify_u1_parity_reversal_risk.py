"""Recompute the full-box one-bit risk bounds for readout-selected directions."""

import argparse
import json
from fractions import Fraction as F
from itertools import product
from pathlib import Path


P, Q, R0 = F(-3, 50000), F(-517, 500000), F(-3, 50000)
EPS_MIN, EPS_MAX = F("0.0624"), F("0.0626")
C_ERROR = F("5.551e-5")
RAW_REFERENCE = F("0.009")
SIGNS = (-1, 1)
PAIRS = tuple(product(SIGNS, repeat=2))
TRIPLES = tuple(product(SIGNS, repeat=3))


def verify_reference(path):
    bounds = json.loads(path.read_text(encoding="utf-8"))["bounds"]
    assert F(bounds["older_newer_moment_abs_upper"]["rational"]) < RAW_REFERENCE
    for endpoint in bounds["newer_score_interval"]:
        assert abs(Q - F(endpoint["rational"])) < C_ERROR


def exp_enclosure(argument):
    term = partial = F(1)
    degree = 18
    for n in range(1, degree + 1):
        term *= argument / n
        partial += term
    ratio = abs(argument) / (degree + 2)
    assert ratio < 1
    error = abs(term * argument / (degree + 1)) / (1 - ratio)
    return partial - error, partial + error


def risk_bounds():
    a, a_low = F("0.501"), F("0.499")
    nu, nu_low = F("0.501"), F("0.499")
    frequency, frequency_low = F("1.001"), F("0.999")
    h, h_low = 1 - 2 * EPS_MIN, 1 - 2 * EPS_MAX
    zeta, zeta_low = 2 * EPS_MAX, 2 * EPS_MIN
    gamma, gamma_low = 1 - a_low**2, 1 - a**2
    x, x_low = F("0.0015629") / F("0.08999"), F("0.0015328") / F("0.09101")
    y_high, y_low = x / 4, F("0.00015439") / F("0.09101")
    assert exp_enclosure(-frequency**2)[0] > F("0.367")
    assert exp_enclosure(-frequency_low**2 / 2)[1] < F("0.608")
    assert nu**2 < 1 - F(6, 7)**2
    assert nu**2 * (1 - exp_enclosure(-2 * frequency**2)[0]) / 2 < F(1, 9)

    first, pair, lag_two_factor = F("0.0184"), F("0.0192"), F("1.06")
    past_variance = 1 - F(8, 3) * x
    assert (F(15, 16) * past_variance) * lag_two_factor**2 > 1
    assert x**2 < (F(15, 16) * past_variance) * first**2
    assert y_high**2 < (F(15, 16) * past_variance) * F("0.0046")**2
    assert first**2 + F("0.0046")**2 < pair**2 * (1 - x)
    parity_variance = 1 - F(100, 49) * y_high
    parity_correlation = F(100, 49) * x / parity_variance
    memory_norm = gamma / (3 * (1 - a))
    assert parity_variance > 0 and parity_correlation * memory_norm**2 < RAW_REFERENCE

    tau = zeta
    determinant = 1 - a - tau * (1 + 3 * a)
    assert determinant > 0
    pulse = nu**51 / (2 * (1 - nu**2)) + F("1e-12")
    old_error, new_error = (1 + 3 * tau) * pulse / determinant, (1 + tau) * pulse / determinant
    write_error = a * old_error + pulse
    raw_error = new_error + write_error
    assert old_error == new_error + tau * raw_error
    assert new_error == write_error + tau * raw_error
    tv = old_error + new_error + pulse + F("1e-11")
    moment_error = 2 * tv
    raw_any_direction = RAW_REFERENCE + a * zeta / (1 - a)
    assert raw_any_direction < 1 and tv < F(1, 2)
    assert (1 - raw_any_direction) / 2 > raw_error
    grouped_radius = F("0.250001")
    assert F(1, 4) + 4 * raw_error / (1 - raw_any_direction) < grouped_radius

    overall_radius = F("0.129")
    overall_kappa = h + zeta * overall_radius
    raw_overall = RAW_REFERENCE + a * zeta * overall_radius / (1 - a * overall_kappa)
    assert (F(1, 8) + 2 * raw_error) / (1 - raw_overall) < overall_radius

    raw_mean = gamma / (3 * (1 - a * h**2))
    odd_norm = zeta * raw_mean / (1 - a * h)
    assert a * odd_norm < (1 - h) * raw_mean
    derivative = F(7, 12) * nu**2 * frequency
    projection_intercept = a * (first * derivative * x / 3 + pair**3 / 3)
    projection_slope = a * lag_two_factor * nu * frequency * (F("0.608") + x**2 / 7)
    projection_at_min = projection_intercept + projection_slope * y_low
    projection_at_max = projection_intercept + projection_slope * y_high
    sine_lead_per_corr = gamma_low * nu_low**2 * F("0.367") * frequency_low**2
    latest_lead = zeta_low * sine_lead_per_corr * x_low
    old_projection = F(33, 32)
    old_tail = a * memory_norm * (
        old_projection * (derivative * y_high / 3 + nu * frequency * (F("0.608") + y_high**2 / 7) / 50)
        + old_projection**3 * y_high**2 / 3
    )
    old_score_slope = h_low**2 * sine_lead_per_corr - old_tail
    assert old_score_slope > 0
    recent_tail_factor = zeta * h**2 * raw_mean
    agreement_factor = zeta * h * raw_mean * lag_two_factor / 3
    assert latest_lead - projection_at_max * recent_tail_factor > agreement_factor * y_high

    coefficient = abs(P)
    assert P == R0
    eta = F("1e-10")
    generic_expense = 8 * tv + 4 * eta + eta**2
    projection_bias = (moment_error * (1 + abs(Q) + C_ERROR + moment_error)) ** 2 / (1 - moment_error**2)
    moment_expense = moment_error * (
        4 * coefficient + 2 * P * Q + 2 * C_ERROR + moment_error + 2 * coefficient * (abs(P) + abs(Q))
    ) + projection_bias
    conditional_score = first * (h * raw_mean + odd_norm) / 3 + moment_error
    table_expense = eta**2 + 2 * eta * (abs(P) + abs(Q) + abs(R0) + conditional_score)
    result = {
        "raw_pair_implementation_tv_upper": raw_error,
        "scored_triple_implementation_tv_upper": tv,
        "refined_implementation_loss_upper": moment_expense + table_expense,
        "generic_implementation_loss_upper": generic_expense,
        "odd_product_l2_upper": odd_norm,
        "older_score_slope_lower": old_score_slope,
    }
    for grouped in (False, True):
        radius = grouped_radius if grouped else overall_radius
        kappa = h + zeta * radius
        reference_product = parity_correlation * (gamma / 3) * h * raw_mean * kappa / (1 - a * kappa)
        collection_kappa = h if grouped else kappa
        even_shift = zeta * radius / (1 - a * collection_kappa)
        extra_agreement_slope = F(0) if grouped else agreement_factor * radius
        assert a * even_shift < 1
        if grouped:
            assert 2 * coefficient * projection_at_max * odd_norm + 2 * P * Q * a * even_shift < 2 * P * Q
        slope = old_score_slope - projection_slope * (
            (1 - radius) * recent_tail_factor + collection_kappa * odd_norm
        ) - extra_agreement_slope
        assert slope > (F("0.0330") if grouped else F("0.0300"))
        signal_sum = (
            old_score_slope * y_low + (1 - radius) * (latest_lead - projection_at_min * recent_tail_factor)
            - projection_at_min * collection_kappa * odd_norm - extra_agreement_slope * y_low
        )
        ideal = 2 * coefficient * signal_sum - 2 * coefficient**2 - C_ERROR**2 - 2 * P * Q * (reference_product + even_shift)
        gain = ideal - moment_expense - table_expense
        generic = ideal - generic_expense
        assert gain > (F("1.68e-9") if grouped else F("6.45e-9"))
        assert generic > (F("1.08e-9") if grouped else F("5.86e-9"))
        result["parity_groups" if grouped else "overall"] = {
            "direction_radius": radius,
            "joint_signal_envelope_slope_lower": slope,
            "ideal_gain_lower": ideal,
            "implemented_gain_lower": gain,
            "generic_report_gain_lower": generic,
        }
    return result


def direction_table(constant, older=F(0), newer=F(0), agreement=F(0)):
    return {(r, s): constant + older * r + newer * s + agreement * r * s for r, s in PAIRS}


def raw_law(state, response):
    drift, slope = F(3, 4) * response, F(2, 5) + response**2 / 4
    raw = dict.fromkeys(PAIRS, F(0))
    for (u, v), mass in state.items():
        for z in SIGNS:
            raw[v, z] += mass * (1 + z * (drift + slope * u)) / 2
    return raw


def advance(raw, rows):
    epsilon = F(1, 16)
    updated = dict.fromkeys(PAIRS, F(0))
    for (r, s), mass in raw.items():
        direction = rows[r, s]
        assert -1 <= direction <= 1
        overlap = epsilon * (1 + r * direction) / 2
        flags = (overlap, epsilon - overlap, epsilon - overlap, 1 - 2 * epsilon + overlap)
        for (h, k), chance in zip(PAIRS, flags):
            updated[h * r, k * s] += mass * chance
    assert sum(updated.values()) == 1
    return updated


def check_risk(plus, minus, mean, weight):
    law = {
        (u, v, y): (weight * plus[u, v] * (1 + y * mean)
                    + (1 - weight) * minus[u, v] * (1 - y * mean)) / 2
        for u, v, y in TRIPLES
    }
    conditional = {
        v: sum(y * law[u, v, y] for u, y in PAIRS) / sum(law[u, v, y] for u, y in PAIRS)
        for v in SIGNS
    }
    risk_gain = sum(
        mass * ((y - conditional[v])**2 - (y - P * u - Q * v - R0 * u * v)**2)
        for (u, v, y), mass in law.items()
    )
    older_mean = sum(u * mass for (u, _, _), mass in law.items())
    newer_mean = sum(v * mass for (_, v, _), mass in law.items())
    score_mean = sum(y * mass for (_, _, y), mass in law.items())
    slot_product = sum(u * v * mass for (u, v, _), mass in law.items())
    older_score = sum(u * y * mass for (u, _, y), mass in law.items())
    newer_score = sum(v * y * mass for (_, v, y), mass in law.items())
    product_score = sum(u * v * y * mass for (u, v, y), mass in law.items())
    bias = (score_mean - newer_mean * newer_score)**2 / (1 - newer_mean**2)
    assert risk_gain == (
        2 * P * older_score - 2 * P * Q * slot_product - P**2 - (newer_score - Q)**2
        + 2 * R0 * product_score - R0**2 - 2 * P * R0 * newer_mean - 2 * Q * R0 * older_mean - bias
    )


def conditional_reverse(law, rows, e):
    keys = [pair for pair in PAIRS if pair[0] * pair[1] == e]
    mass = sum(law[pair] for pair in keys)
    return sum(law[pair] * (1 - rows[pair]) / 2 for pair in keys) / mass


def finite_checks():
    responses = tuple(map(F, ("1/4", "-2/7", "-3/8", "1/5", "1/6", "2/9", "-1/4", "1/7")))
    profiles = (
        direction_table(F(3, 4), newer=F(1, 4)),
        direction_table(F(7, 8), agreement=-F(1, 8)),
        direction_table(F(7, 8), older=F(1, 8)),
        direction_table(F(7, 8), F("0.05"), F("0.025"), F("0.05")),
    )
    checks, group_checks = 0, 0
    for i, rows in enumerate(profiles):
        plus = minus = dict.fromkeys(PAIRS, F(1, 4))
        for t, response in enumerate(responses):
            if t >= 2:
                check_risk(plus, minus, response, F(1, 2))
                check_risk(plus, minus, response, F(51, 100))
                checks += 2
            raw_plus, raw_minus = raw_law(plus, response), raw_law(minus, -response)
            averaged = {pair: (raw_plus[pair] + raw_minus[pair]) / 2 for pair in PAIRS}
            intercept = sum(rows.values()) / 4
            agreement = sum(r * s * value for (r, s), value in rows.items()) / 4
            for e in SIGNS:
                reversal = conditional_reverse(averaged, rows, e)
                assert reversal == (1 - intercept - e * agreement) / 2 <= F(1, 8)
                if i == 0:
                    assert reversal == F(1, 8)
                shifted = averaged.copy()
                shifted[1, e] += F(1, 10000)
                shifted[-1, -e] -= F(1, 10000)
                assert min(shifted.values()) >= 0
                group_mass = averaged[1, e] + averaged[-1, -e]
                assert abs(conditional_reverse(shifted, rows, e) - reversal) <= F(1, 10000) / group_mass
                group_checks += 1
            plus, minus = advance(raw_plus, rows), advance(raw_minus, rows)
    assert checks == 48 and group_checks == 64
    return checks, group_checks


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
    scoring_checks, group_checks = finite_checks()
    data = {
        "evidence": "exact rational budgets and finite group/scoring identities",
        "sources": [
            "PR195@995984b290c264d4e37222a9664c8f2154cd2074",
            "PR208@a3a6670ea6817287635c3e219fb79ffa00998419",
            "PR210@300d54e3369d0e1ef6e6592912367acfe72819d5",
        ],
        "bounds": bounds,
        "scoring_risk_identity_checks": scoring_checks,
        "group_reversal_checks": group_checks,
    }
    archive = Path(__file__).with_name("u1-parity-reversal-risk-check-20261204.json")
    archive.write_text(json.dumps(encode(data), indent=2, allow_nan=False) + "\n", encoding="utf-8")
    for label in ("overall", "parity_groups"):
        item = bounds[label]
        print(f"{label}: gain > {float(item['implemented_gain_lower']):.10g}, "
              f"generic > {float(item['generic_report_gain_lower']):.10g}, "
              f"envelope slope > {float(item['joint_signal_envelope_slope_lower']):.10g}")
    print(f"Checks: {scoring_checks} scoring risks, {group_checks} group reversal comparisons")


if __name__ == "__main__":
    main()
