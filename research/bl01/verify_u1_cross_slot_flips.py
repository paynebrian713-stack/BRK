"""Recompute the cross-slot flip bounds and check the moment identities exactly.

The scalar inputs are conservative bounds from PR #184. The finite state
checks use an artificial two-path spectrum and do not estimate U(1) moments.
"""

import json
from fractions import Fraction
from itertools import product
from pathlib import Path


SIGNS = (-1, 1)
SLOT_STATES = tuple(product(SIGNS, repeat=2))
OLDER_COEFFICIENT = Fraction(-3, 50_000)
NEWER_COEFFICIENT = Fraction(-517, 500_000)
GUARANTEED_GAIN = Fraction(1, 10**9)


def calibration_bounds():
    retention_min = Fraction("0.499")
    retention_max = Fraction("0.501")
    epsilon_min = Fraction("0.0624")
    epsilon_max = Fraction("0.0626")
    storage_mean_max = 1 - 2 * epsilon_min
    lag_one_max = Fraction("0.0015629") / Fraction("0.08999")
    lag_two_max = lag_one_max / 4

    row_sum_factor = Fraction(100, 49)
    variance_lower = 1 - row_sum_factor * lag_two_max
    assert variance_lower > 0
    parity_correlation_max = row_sum_factor * lag_one_max / variance_lower

    longitudinal_max = 1 - retention_min**2
    conditional_mean_norm = longitudinal_max / (
        3 * (1 - retention_max * storage_mean_max**2)
    )
    pair_moment_change_max = 4 * epsilon_max * (1 - epsilon_max)
    older_newer_shift_max = (
        pair_moment_change_max
        * parity_correlation_max
        * storage_mean_max
        * conditional_mean_norm**2
        / (1 - retention_max)
    )
    older_newer_abs_max = (
        parity_correlation_max
        * longitudinal_max
        * storage_mean_max
        * conditional_mean_norm
        / (3 * (1 - retention_max))
    )

    ideal_independent_gain_lower = Fraction("1.8538134e-9")
    older_score_upper = Fraction("-0.000072588")
    newer_score_bounds = (Fraction("-0.001083367"), Fraction("-0.000981842"))
    newer_score_error = max(abs(c - NEWER_COEFFICIENT) for c in newer_score_bounds)

    strength_max = Fraction("0.501")
    truncation_error = strength_max**51 / (2 * (1 - strength_max**2))
    rotation_error = Fraction(1, 10**12)
    report_error = Fraction(1, 10**10)
    score_trace_error = Fraction(1, 10**11)
    implementation_loss = (
        24 * (truncation_error + rotation_error) / (1 - retention_max)
        + 4 * report_error
        + report_error**2
        + 8 * score_trace_error
    )
    assert implementation_loss < Fraction("5.281120e-10")

    shift_price = 2 * OLDER_COEFFICIENT * NEWER_COEFFICIENT
    shift_budget = (
        ideal_independent_gain_lower - implementation_loss - GUARANTEED_GAIN
    ) / shift_price
    transfer_lower = (
        ideal_independent_gain_lower - shift_price * older_newer_shift_max - implementation_loss
    )
    direct_lower = (
        2 * abs(OLDER_COEFFICIENT)
        * (-older_score_upper - abs(NEWER_COEFFICIENT) * older_newer_abs_max)
        - OLDER_COEFFICIENT**2
        - newer_score_error**2
        - implementation_loss
    )
    assert older_newer_shift_max < Fraction("0.002430") < shift_budget
    assert older_newer_abs_max < Fraction("0.006379")
    assert transfer_lower > Fraction("1.024e-9")
    assert direct_lower > Fraction("1.07e-9")

    return {
        "max_pair_flip_moment_change": pair_moment_change_max,
        "parity_block_maximal_correlation_upper": parity_correlation_max,
        "conditional_memory_mean_l2_upper": conditional_mean_norm,
        "older_newer_moment_abs_change_upper": older_newer_shift_max,
        "older_newer_moment_abs_upper": older_newer_abs_max,
        "older_newer_moment_increase_budget_for_1e_9": shift_budget,
        "older_score_moment_upper_from_pr184": older_score_upper,
        "newer_score_moment_bounds_from_pr184": newer_score_bounds,
        "implementation_risk_loss_upper": implementation_loss,
        "transferred_gain_lower": transfer_lower,
        "direct_gain_lower": direct_lower,
    }


def pair_flip_law(epsilon, double_flip):
    """Signs act on the post-write older and newer roles, respectively."""
    law = {
        (-1, -1): double_flip,
        (-1, 1): epsilon - double_flip,
        (1, -1): epsilon - double_flip,
        (1, 1): 1 - 2 * epsilon + double_flip,
    }
    assert min(law.values()) >= 0 and sum(law.values()) == 1
    h = 1 - 2 * epsilon
    assert sum(mass * older for (older, _), mass in law.items()) == h
    assert sum(mass * newer for (_, newer), mass in law.items()) == h
    assert sum(mass * older * newer for (older, newer), mass in law.items()) == (
        1 - 4 * epsilon + 4 * double_flip
    )
    return law


def update_slots(state, field_response, cosine, retention, noise):
    updated = dict.fromkeys(SLOT_STATES, Fraction(0))
    for (older, newer), mass in state.items():
        write_mean = (1 - retention**2) * field_response + retention * cosine * older
        for written in SIGNS:
            write_probability = (1 + written * write_mean) / 2
            assert 0 <= write_probability <= 1
            for (older_flip, newer_flip), flip_probability in noise.items():
                updated[older_flip * newer, newer_flip * written] += (
                    mass * write_probability * flip_probability
                )
    assert sum(updated.values()) == 1
    return updated


def slot_moments(state):
    older = sum(mass * u for (u, _), mass in state.items())
    newer = sum(mass * v for (_, v), mass in state.items())
    joint = sum(mass * u * v for (u, v), mass in state.items())
    return older, newer, joint


def compare_histories(field_responses, epsilons, overlaps, retentions):
    """Check the identities against explicit conditional four-state transitions."""
    independent = dict.fromkeys(SLOT_STATES, Fraction(1, 4))
    correlated = independent.copy()
    cosine = Fraction(24, 25)
    traces = []
    for response, epsilon, overlap, retention in zip(
        field_responses, epsilons, overlaps, retentions
    ):
        m_older, m_newer, independent_joint = slot_moments(independent)
        corr_older, corr_newer, corr_joint = slot_moments(correlated)
        assert (corr_older, corr_newer) == (m_older, m_newer)
        assert independent_joint == m_older * m_newer
        traces.append((independent, correlated))

        h = 1 - 2 * epsilon
        kappa = 1 - 4 * epsilon + 4 * overlap
        carry = retention * cosine
        write_mu = (1 - retention**2) * response + carry * m_older
        independent = update_slots(
            independent, response, cosine, retention, pair_flip_law(epsilon, epsilon**2)
        )
        correlated = update_slots(
            correlated, response, cosine, retention, pair_flip_law(epsilon, overlap)
        )
        shift_next = carry * kappa * (corr_joint - independent_joint) + (
            kappa - h**2
        ) * m_newer * write_mu

        ind_next = slot_moments(independent)
        corr_next = slot_moments(correlated)
        assert ind_next[:2] == corr_next[:2] == (h * m_newer, h * write_mu)
        assert corr_next[2] == kappa * (
            (1 - retention**2) * response * m_newer + carry * corr_joint
        )
        assert corr_next[2] - ind_next[2] == shift_next
    return traces


def score_law(positive_path, negative_path, index, mean):
    positive_state = positive_path[index]
    negative_state = negative_path[index]
    return {
        (older, newer, score): (
            positive_state[older, newer] * (1 + score * mean)
            + negative_state[older, newer] * (1 - score * mean)
        ) / 4
        for older, newer, score in product(SIGNS, repeat=3)
    }


def score_moments_and_gain(law):
    assert sum(law.values()) == 1
    older_newer = sum(mass * u * v for (u, v, _), mass in law.items())
    older_score = sum(mass * u * y for (u, _, y), mass in law.items())
    newer_score = sum(mass * v * y for (_, v, y), mass in law.items())
    conditional_means = {
        v: sum(mass * y for (_, b, y), mass in law.items() if b == v)
        / sum(mass for (_, b, _), mass in law.items() if b == v)
        for v in SIGNS
    }
    gain = sum(
        mass * (
            (y - conditional_means[v]) ** 2
            - (y - OLDER_COEFFICIENT * u - NEWER_COEFFICIENT * v) ** 2
        )
        for (u, v, y), mass in law.items()
    )
    return older_newer, older_score, newer_score, gain


def check_finite_histories():
    responses = [Fraction(7, 25) * sign for sign in (1, -1, -1, 1, -1, 1, 1, -1)]
    epsilons = [Fraction(value) for value in ("0.0624", "0.0625", "0.0626")]
    epsilons = (epsilons * 3)[: len(responses)]
    retentions = [Fraction(value) for value in ("0.501", "0.500", "0.499")]
    retentions = (retentions * 3)[: len(responses)]
    flip_schedules = {
        "independent": [eps**2 for eps in epsilons],
        "synchronous": epsilons,
        "mutually_exclusive": [Fraction(0)] * len(responses),
        "alternating_endpoints": [eps if j % 2 else Fraction(0) for j, eps in enumerate(epsilons)],
    }
    case_counts = {}
    for name, overlaps in flip_schedules.items():
        plus = compare_histories(responses, epsilons, overlaps, retentions)
        minus = compare_histories([-b for b in responses], epsilons, overlaps, retentions)
        case_counts[name] = 0
        for t in range(2, len(responses)):
            ind = score_moments_and_gain(score_law(plus[t], minus[t], 0, responses[t]))
            corr = score_moments_and_gain(score_law(plus[t], minus[t], 1, responses[t]))
            assert corr[1:3] == ind[1:3]
            assert corr[3] - ind[3] == (
                -2 * OLDER_COEFFICIENT * NEWER_COEFFICIENT * (corr[0] - ind[0])
            )
            if t == 2:
                h_first = 1 - 2 * epsilons[0]
                h_second = 1 - 2 * epsilons[1]
                kappa = 1 - 4 * epsilons[1] + 4 * overlaps[1]
                assert corr[0] - ind[0] == (
                    (kappa - h_second**2)
                    * h_first
                    * (1 - retentions[0]**2)
                    * (1 - retentions[1]**2)
                    * responses[0]
                    * responses[1]
                )
            case_counts[name] += 1
    return case_counts


def encode(value):
    if isinstance(value, Fraction):
        return {"rational": str(value), "approx": float(value)}
    if isinstance(value, dict):
        return {key: encode(item) for key, item in value.items()}
    if isinstance(value, (tuple, list)):
        return [encode(item) for item in value]
    return value


def main():
    bounds = calibration_bounds()
    cases = check_finite_histories()
    output = {
        "evidence": "exact rational bound checks and finite conditional state enumeration",
        "inputs_source": "PR184@df36c68aefff93c9ead6588e03f285e0dda58325",
        "guaranteed_gain_threshold": GUARANTEED_GAIN,
        "bounds": bounds,
        "exact_finite_scoring_rounds": cases,
    }
    path = Path(__file__).with_name("u1-cross-slot-flip-check-20261203.json")
    path.write_text(json.dumps(encode(output), indent=2, allow_nan=False) + "\n", encoding="utf-8")
    print(f"Uniform |delta A| bound: {float(bounds['older_newer_moment_abs_change_upper']):.10g}")
    print(f"Transferred gain lower bound: {float(bounds['transferred_gain_lower']):.10g}")
    print(f"Direct gain lower bound: {float(bounds['direct_gain_lower']):.10g}")
    print(f"Exact finite scoring checks: {sum(cases.values())}")


if __name__ == "__main__":
    main()
