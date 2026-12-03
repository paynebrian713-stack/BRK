"""Check the BL-01 readout-feedback bounds with exact rational arithmetic."""

import json
from fractions import Fraction as F
from itertools import product
from pathlib import Path


SIGNS = (-1, 1)
STATES = tuple(product(SIGNS, repeat=2))
P = F(-3, 50_000)
Q = F(-517, 500_000)


def flip_law(epsilon, double_flip):
    law = {
        (-1, -1): double_flip,
        (-1, 1): epsilon - double_flip,
        (1, -1): epsilon - double_flip,
        (1, 1): 1 - 2 * epsilon + double_flip,
    }
    assert min(law.values()) >= 0 and sum(law.values()) == 1
    assert sum(prob for (older, _), prob in law.items() if older == -1) == epsilon
    assert sum(prob for (_, newer), prob in law.items() if newer == -1) == epsilon
    return law


def joint_flip_coefficients(epsilon, agree, disagree):
    return 1 - 4 * epsilon + 2 * (agree + disagree), 2 * (agree - disagree)


def counterexample_bound():
    # Outward nominal scalar bounds from the PR180 and PR183 archives.
    variance_lower = F("0.09")
    lag_one_covariance_upper = F("0.0015628")
    lag_two_covariance_upper = F("0.00015717")

    def sine_moment_abs_upper(covariance_upper):
        normalized = covariance_upper / variance_lower
        # e > 8/3. Successive positive sinh terms after the first have ratio <= x^2/6.
        assert 0 < normalized < F(1, 50)
        return F(3, 32) * normalized / (1 - normalized**2 / 6)

    lag_one = sine_moment_abs_upper(lag_one_covariance_upper)
    lag_two = sine_moment_abs_upper(lag_two_covariance_upper)
    assert lag_one < F("0.0017") and lag_two < F("0.00017")
    epsilon, retention = F(1, 16), F(1, 2)
    h = 1 - 2 * epsilon
    gamma = 1 - retention**2
    joint_mean, feedback = joint_flip_coefficients(epsilon, epsilon, F(0))
    assert joint_mean == h and feedback == F(1, 8)

    # Round 2 consists of the exogenous contribution and two feedback increments.
    older_newer_lower = (
        -joint_mean * h * gamma**2 * F("0.0017")
        + feedback * (1 + joint_mean * retention * F(6, 7))
    )
    older_score_abs_upper = h**2 * gamma * F("0.00017")
    ideal_gain_upper = 2 * abs(P) * older_score_abs_upper - 2 * P * Q * older_newer_lower - P**2
    truncation_error = F(1, 3 * 2**50)
    actual_gain_upper = ideal_gain_upper + 24 * truncation_error
    assert actual_gain_upper < F("-1.31e-8")
    return {
        "each_conditional_flip_rate": epsilon,
        "agreement_double_flip_probability": epsilon,
        "disagreement_double_flip_probability": F(0),
        "older_newer_moment_lower_at_round_two": older_newer_lower,
        "older_score_moment_abs_upper_at_round_two": older_score_abs_upper,
        "ideal_gain_upper_at_round_two": ideal_gain_upper,
        "finite_control_gain_upper_at_round_two": actual_gain_upper,
    }


def sufficient_bound():
    # Rounded down from the exact lower bound in the PR195 archive.
    reference_floor = F("1.7695e-9")
    retention_upper = F("0.501")
    retention_lower = F("0.499")
    truncation = retention_upper**51 / (2 * (1 - retention_upper**2))
    rotation_error = F("1e-12")
    write_slope_lower = retention_lower * F(6, 7) - 2 * (truncation + rotation_error)
    assert write_slope_lower > 0
    contrast_upper = F("0.0015")  # one-sided bound on P(-- | agree) - P(-- | disagree)
    feedback_upper = 2 * contrast_upper
    moment_increase_upper = feedback_upper / (1 - retention_upper)
    gain_cost = 2 * P * Q * moment_increase_upper
    gain_lower = reference_floor - gain_cost
    assert gain_lower > F("1.02e-9")
    return {
        "external_reference_gain_floor": reference_floor,
        "minimum_implemented_write_slope": write_slope_lower,
        "one_sided_double_flip_contrast_ceiling": contrast_upper,
        "one_sided_feedback_coefficient_ceiling": feedback_upper,
        "older_newer_moment_increase_ceiling": moment_increase_upper,
        "additional_risk_cost_ceiling": gain_cost,
        "guaranteed_gain_lower_bound": gain_lower,
    }


def step(state, intercept, write_slope, epsilon, agree, disagree):
    laws = {1: flip_law(epsilon, agree), -1: flip_law(epsilon, disagree)}
    updated = dict.fromkeys(STATES, F(0))
    for (u, v), probability in state.items():
        for z in SIGNS:
            written = (1 + z * (intercept + write_slope * u)) / 2
            assert 0 <= written <= 1
            for (old_flip, new_flip), noise in laws[v * z].items():
                updated[old_flip * v, new_flip * z] += probability * written * noise
    assert sum(updated.values()) == 1
    return updated


def moments(state):
    return (
        sum(u * mass for (u, _), mass in state.items()),
        sum(v * mass for (_, v), mass in state.items()),
        sum(u * v * mass for (u, v), mass in state.items()),
    )


def conditional_checks(noise, responses):
    feedback = independent = dict.fromkeys(STATES, F(1, 4))
    history = []
    for j, (epsilon, agree, disagree) in enumerate(noise):
        history.append((feedback, independent))
        old_mean, new_mean, old_joint = moments(feedback)
        ref_old_mean, ref_new_mean, ref_joint = moments(independent)
        assert (old_mean, new_mean) == (ref_old_mean, ref_new_mean)

        # Artificial spectrum with a small bias to check the nonsymmetric risk identity.
        intercept = F(1, 16) + responses[j] / 2
        write_slope = F(2, 5) + responses[j] ** 2 / 4
        h = 1 - 2 * epsilon
        pair_mean, contrast = joint_flip_coefficients(epsilon, agree, disagree)
        feedback = step(feedback, intercept, write_slope, epsilon, agree, disagree)
        reference_overlap = (agree + disagree) / 2
        independent = step(independent, intercept, write_slope, epsilon, reference_overlap, reference_overlap)
        new_pair = moments(feedback)
        ref_pair = moments(independent)
        assert new_pair[:2] == ref_pair[:2] == (h * new_mean, h * (intercept + write_slope * old_mean))
        assert new_pair[2] == pair_mean * (intercept * new_mean + write_slope * old_joint) + contrast
        assert new_pair[2] - ref_pair[2] == pair_mean * write_slope * (old_joint - ref_joint) + contrast
    return history


def score_law(positive, negative, score_means):
    return {
        (u, v, y): (
            positive[u, v] * (1 + y * score_means[0])
            + negative[u, v] * (1 + y * score_means[1])
        ) / 4
        for u, v, y in product(SIGNS, repeat=3)
    }


def gain(law):
    latest_means = {
        v: sum(mass * y for (_, bit, y), mass in law.items() if bit == v)
        / sum(mass for (_, bit, _), mass in law.items() if bit == v)
        for v in SIGNS
    }
    return sum(
        mass * ((y - latest_means[v]) ** 2 - (y - P * u - Q * v) ** 2)
        for (u, v, y), mass in law.items()
    )


def check_finite_histories():
    responses = [F(7, 25) * sign for sign in (1, -1, -1, 1, -1, 1, 1, -1)]
    epsilon = F(1, 16)
    schedules = {
        "agreement_feedback": [(epsilon, epsilon, F(0))] * len(responses),
        "small_positive_feedback": [(
            epsilon, epsilon / 2 + F("0.00075"), epsilon / 2 - F("0.00075")
        )] * len(responses),
        "alternating_feedback": [
            (epsilon, F(0), epsilon) if j % 2 else (epsilon, epsilon / 3, epsilon / 4)
            for j in range(len(responses))
        ],
    }
    checks = 0
    for schedule in schedules.values():
        plus = conditional_checks(schedule, responses)
        minus = conditional_checks(schedule, [-b for b in responses])
        for t in range(2, len(responses)):
            score_means = (F(1, 29) + responses[t], F(1, 29) - responses[t])
            feedback = score_law(plus[t][0], minus[t][0], score_means)
            reference = score_law(plus[t][1], minus[t][1], score_means)
            for bit, score in STATES:
                assert sum(feedback[u, bit, score] for u in SIGNS) == (
                    sum(reference[u, bit, score] for u in SIGNS)
                )
                assert sum(feedback[bit, v, score] for v in SIGNS) == (
                    sum(reference[bit, v, score] for v in SIGNS)
                )
            cross_moment_change = sum(u * v * (feedback[u, v, y] - reference[u, v, y])
                                      for u, v, y in product(SIGNS, repeat=3))
            assert gain(feedback) - gain(reference) == -2 * P * Q * cross_moment_change
            checks += 1
    return checks


def encode(value):
    if isinstance(value, F):
        return {"rational": str(value), "approx": float(value)}
    if isinstance(value, dict):
        return {key: encode(item) for key, item in value.items()}
    return value


def main():
    negative = counterexample_bound()
    positive = sufficient_bound()
    checks = check_finite_histories()
    assert checks == 18
    output = {
        "evidence": "exact rational risk bounds and finite biased conditional slot checks",
        "sources": ["PR180@977937dbfe1ddd7a1f5027ba88890989172026f4",
                    "PR183@53ea69e022d0590e929f1e444e99863a5f85a5a5",
                    "PR184@df36c68aefff93c9ead6588e03f285e0dda58325",
                    "PR195@995984b290c264d4e37222a9664c8f2154cd2074"],
        "counterexample": negative,
        "sufficient_condition": positive,
        "finite_scoring_checks": checks,
    }
    archive = Path(__file__).with_name("u1-readout-feedback-flip-check-20261203.json")
    archive.write_text(json.dumps(encode(output), indent=2, allow_nan=False) + "\n", encoding="utf-8")
    print(f"Counterexample gain upper bound ~ {float(negative['finite_control_gain_upper_at_round_two']):.10g}")
    print(f"Small positive feedback gain lower bound ~ {float(positive['guaranteed_gain_lower_bound']):.10g}")
    print(f"Finite scoring checks: {checks}")


if __name__ == "__main__":
    main()
