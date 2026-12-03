"""Exact arithmetic for the BL-01 short-moment bounds and phase example."""

import json
from fractions import Fraction as F
from pathlib import Path


P = F(-3, 50_000)
Q = F(-517, 500_000)


def exp_bounds(x):
    """Taylor enclosure on the calibrated arguments, rounded outward."""
    term = partial = F(1)
    degree = 24
    for n in range(1, degree + 1):
        term *= x / n
        partial += term
    ratio = abs(x) / (degree + 2)
    assert ratio < 1
    tail = abs(term * x / (degree + 1)) / (1 - ratio)
    scale = 10**18
    low = (partial - tail) * scale
    high = (partial + tail) * scale
    return F(low // 1, scale), F(-((-high) // 1), scale)


def sinh_bounds(x):
    low, high = exp_bounds(x)
    opposite_low, opposite_high = exp_bounds(-x)
    return (low - opposite_high) / 2, (high - opposite_low) / 2


def calibrated_constants():
    retention = F("0.501")
    gamma_lower = 1 - retention**2
    gamma_upper = 1 - F("0.499") ** 2
    strength_lower, strength_upper = F("0.499"), F("0.501")
    frequency_lower, frequency_upper = F("0.999"), F("1.001")
    latest_sign_lower, latest_sign_upper = F("0.8748"), F("0.8752")
    x_lower = F("0.0015328") / F("0.09101")
    x_upper = F("0.0015629") / F("0.08999")
    y_lower = F("0.00015439") / F("0.09101")
    y_upper = x_upper / 4

    assert strength_upper**2 < 1 - F(6, 7)**2
    assert strength_upper**2 * (1 - exp_bounds(-2 * frequency_upper**2)[0]) / 2 < F(1, 9)
    block_variance_lower = 1 - F(100, 49) * y_upper
    cross_parity_correlation = F(100, 49) * x_upper / block_variance_lower
    scalar_factor = F(33, 32)
    vector_norm_factor = 1 - F(1, 50)**2
    assert 1 / (vector_norm_factor * block_variance_lower) < scalar_factor**2
    assert (1 + F(1, 50)**2) / (
        vector_norm_factor * block_variance_lower * (1 - y_upper)
    ) < scalar_factor**2
    assert (F(1, 16) + F(1, 50)**2) / (
        vector_norm_factor * block_variance_lower * (1 - x_upper)
    ) < F(4, 15)**2

    memory_norm = gamma_upper / (3 * (1 - retention))
    older_newer_abs = cross_parity_correlation * memory_norm**2
    memory_derivative = F(7, 12) * strength_upper**2 * frequency_upper
    score_derivative = strength_upper * frequency_upper
    mean_cosine = exp_bounds(-frequency_lower**2 / 2)[1]
    older_even_part = score_derivative * (mean_cosine + y_upper**2 / 7)
    newer_even_part = score_derivative * (mean_cosine + x_upper**2 / 7)

    older_lead_per_y = (
        gamma_lower * strength_lower**2 * exp_bounds(-frequency_upper**2)[0] * frequency_lower**2
    )
    older_tail_per_y = retention * memory_norm * (
        scalar_factor * (memory_derivative * y_upper / 3 + older_even_part / 50)
        + scalar_factor**3 * y_upper**2 / 3
    )
    newer_tail = retention * memory_norm * (
        scalar_factor * (
            memory_derivative * x_upper * y_upper / 3 + newer_even_part * x_upper / 50
        )
        + (F(4, 15) * x_upper) ** 3 / 3
    )
    newer_lead_lower = (
        -latest_sign_upper * gamma_upper * strength_upper**2 * exp_bounds(-frequency_lower**2)[1]
        * sinh_bounds(frequency_upper**2 * x_upper)[1]
    )
    newer_lead_upper = (
        -latest_sign_lower * gamma_lower * strength_lower**2 * exp_bounds(-frequency_upper**2)[0]
        * sinh_bounds(frequency_lower**2 * x_lower)[0]
    )
    newer_score = (newer_lead_lower - newer_tail, newer_lead_upper + newer_tail)
    newer_score_error = max(abs(endpoint - Q) for endpoint in newer_score)

    truncation_error = strength_upper**51 / (2 * (1 - strength_upper**2))
    rotation_error, report_error, score_error = F("1e-12"), F("1e-10"), F("1e-11")
    implementation_loss = (
        24 * (truncation_error + rotation_error) / (1 - retention)
        + 4 * report_error + report_error**2 + 8 * score_error
    )

    slope = 2 * abs(P) * y_lower * older_lead_per_y
    cost = (
        2 * abs(P) * (y_lower * older_tail_per_y + abs(Q) * older_newer_abs)
        + P**2 + newer_score_error**2 + implementation_loss
    )
    assert slope > 0 and implementation_loss < F("5.281120e-10")
    cases = []
    for name, adjacent_lower, claimed_gain in (
        ("calibrated_marginals", 1 - 4 * F("0.0626"), F("1.76e-9")),
        ("direct_moment_condition", F("0.70"), F("1.07e-9")),
    ):
        assert adjacent_lower * older_lead_per_y > older_tail_per_y
        gain = slope * adjacent_lower - cost
        assert gain > claimed_gain
        cases.append({
            "case": name,
            "adjacent_retention_lower": adjacent_lower,
            "older_score_upper": -y_lower * (adjacent_lower * older_lead_per_y - older_tail_per_y),
            "gain_lower_bound": gain,
            "reported_gain_floor": claimed_gain,
        })
    threshold = (cost + F("1e-9")) / slope
    assert F("0.6942") < threshold < F("0.6943")
    return {
        "latest_retention_range": [latest_sign_lower, latest_sign_upper],
        "memory_conditional_mean_l2_upper": memory_norm,
        "older_newer_moment_abs_upper": older_newer_abs,
        "newer_score_tail_abs_upper": newer_tail,
        "newer_score_interval": list(newer_score),
        "implementation_risk_loss_upper": implementation_loss,
        "affine_gain_slope": slope,
        "affine_gain_cost": cost,
        "adjacent_retention_threshold_for_1e_9": threshold,
        "cases": cases,
    }


def phase_sign_product(length, reset, period=16):
    """A stationary hidden phase advances by one or resets to a uniform phase."""
    weights = [F(1, period)] * period
    for _ in range(length):
        weights[0] = -weights[0]
        uniform_part = reset * sum(weights) / period
        weights = [(1 - reset) * weights[(i - 1) % period] + uniform_part for i in range(period)]
    return sum(weights)


def check_phase_examples():
    examples = []
    for reset in (F(0), F(1, 32)):
        mean = phase_sign_product(1, reset)
        adjacent = phase_sign_product(2, reset)
        product_16 = phase_sign_product(16, reset)
        upper = 1 - 2 * (1 - reset) ** 15
        assert mean == F(7, 8)
        assert adjacent == (1 - reset) * F(3, 4) + reset * mean**2
        assert product_16 <= upper < 0
        if reset == 0:
            assert product_16 == -1
        examples.append({
            "phase_reset_probability": reset,
            "one_interval_sign_mean": mean,
            "adjacent_sign_product": adjacent,
            "sixteen_interval_sign_product": product_16,
            "sixteen_interval_upper_from_no_reset": upper,
        })
    return examples


def encode(value):
    if isinstance(value, F):
        return {"rational": str(value), "approx": float(value)}
    if isinstance(value, dict):
        return {key: encode(item) for key, item in value.items()}
    if isinstance(value, list):
        return [encode(item) for item in value]
    return value


def main():
    bounds = calibrated_constants()
    examples = check_phase_examples()
    output = {
        "evidence": "exact rational bounds and exact finite hidden-phase products",
        "sources": ["PR184@df36c68aefff93c9ead6588e03f285e0dda58325",
                    "PR193@23683073b364459d3dd779f96aa89f5741f192a7"],
        "bounds": bounds,
        "examples": examples,
    }
    archive = Path(__file__).with_name("u1-exogenous-flip-check-20261203.json")
    archive.write_text(json.dumps(encode(output), indent=2, allow_nan=False) + "\n", encoding="utf-8")
    for result in bounds["cases"]:
        print(f"{result['case']}: lower bound ~ {float(result['gain_lower_bound']):.10g}")
    for result in examples:
        print(f"phase reset {result['phase_reset_probability']}: 16-sign product ~ "
              f"{float(result['sixteen_interval_sign_product']):.10g}")


if __name__ == "__main__":
    main()
