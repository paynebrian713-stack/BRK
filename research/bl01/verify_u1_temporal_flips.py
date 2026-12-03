"""Rational bounds and finite checks for the BL-01 Markov flip channel.

The analytic inputs are the frozen PR184 calibration box. The finite checks
use two artificial spectral paths to verify the history identities.
"""

import json
from fractions import Fraction as F
from itertools import product
from pathlib import Path


SIGNS = (-1, 1)
PAIR_STATES = tuple(product(SIGNS, repeat=2))
P = F(-3, 50_000)
Q = F(-517, 500_000)


def exp_bounds(x, degree=24):
    term = partial = F(1)
    for n in range(1, degree + 1):
        term *= x / n
        partial += term
    ratio = abs(x) / (degree + 2)
    assert ratio < 1
    remainder = abs(term * x / (degree + 1)) / (1 - ratio)
    # Round the exact Taylor enclosure outward to reduce the stored denominators.
    scale = 10**18
    return F((partial - remainder) * scale // 1, scale), F(
        -((-(partial + remainder) * scale) // 1), scale
    )


def sinh_bounds(x):
    exp_lower, exp_upper = exp_bounds(x)
    inverse_lower, inverse_upper = exp_bounds(-x)
    return (exp_lower - inverse_upper) / 2, (exp_upper - inverse_lower) / 2


def even_and_odd_sums(a, h, reuse):
    restart = (1 - reuse) * h
    diagonal = 1 - a * reuse
    determinant = diagonal**2 - a * restart**2
    assert determinant > 0
    even = (diagonal + a * restart * reuse * h) / determinant
    odd = (diagonal * reuse * h + restart) / determinant
    return even, odd


def certify(reuse_ceiling):
    assert 0 <= reuse_ceiling <= 1
    a = F("0.501")
    gamma_lower = 1 - a**2
    gamma_upper = 1 - F("0.499") ** 2
    epsilon_upper = F("0.0626")
    h_lower = 1 - 2 * epsilon_upper
    h_upper = 1 - 2 * F("0.0624")
    nu_lower, nu_upper = F("0.499"), F("0.501")
    ell_lower, ell_upper = F("0.999"), F("1.001")
    x_lower = F("0.0015328") / F("0.09101")
    x_upper = F("0.0015629") / F("0.08999")
    y_lower = F("0.00015439") / F("0.09101")
    y_upper = x_upper / 4

    assert nu_upper**2 < 1 - F(6, 7)**2
    assert nu_upper**2 * (1 - exp_bounds(-2 * ell_upper**2)[0]) / 2 < F(1, 9)
    parity_variance_lower = 1 - F(100, 49) * y_upper
    parity_correlation = F(100, 49) * x_upper / parity_variance_lower
    tail_factor = 1 - F(1, 50)**2
    scalar_factor = F(33, 32)
    assert 1 / (tail_factor * parity_variance_lower) < scalar_factor**2
    assert (1 + F(1, 50)**2) / (
        tail_factor * parity_variance_lower * (1 - y_upper)
    ) < scalar_factor**2
    assert (F(1, 16) + F(1, 50)**2) / (
        tail_factor * parity_variance_lower * (1 - x_upper)
    ) < F(4, 15)**2

    even_sum, odd_sum = even_and_odd_sums(a, h_upper, reuse_ceiling)
    upper_two_signs = reuse_ceiling + (1 - reuse_ceiling) * h_upper**2
    lower_two_signs = (
        (1 - reuse_ceiling) * h_lower**2 + reuse_ceiling * (1 - 4 * epsilon_upper)
    )
    assert lower_two_signs > 0
    older_tail_norm = gamma_upper / 3 * (even_sum - 1 - a * upper_two_signs) / a**2
    newer_tail_norm = gamma_upper / 3 * (odd_sum - h_upper) / a
    assert older_tail_norm > 0 and newer_tail_norm > 0
    older_newer_abs = parity_correlation * (gamma_upper / 3) ** 2 * odd_sum / (1 - a)

    cosine_derivative_upper = F(7, 12) * nu_upper**2 * ell_upper
    score_derivative_upper = nu_upper * ell_upper
    mean_cosine_upper = exp_bounds(-ell_lower**2 / 2)[1]
    older_even_derivative = score_derivative_upper * (mean_cosine_upper + y_upper**2 / 7)
    newer_even_derivative = score_derivative_upper * (mean_cosine_upper + x_upper**2 / 7)

    older_lead_per_y = (
        lower_two_signs * gamma_lower * nu_lower**2 * exp_bounds(-ell_upper**2)[0] * ell_lower**2
    )
    older_tail_per_y = a * older_tail_norm * (
        scalar_factor * (cosine_derivative_upper * y_upper / 3 + older_even_derivative / 50)
        + scalar_factor**3 * y_upper**2 / 3
    )
    assert older_lead_per_y > older_tail_per_y
    older_score_upper = -(older_lead_per_y - older_tail_per_y) * y_lower

    newer_tail = a * newer_tail_norm * (
        scalar_factor * (
            cosine_derivative_upper * x_upper * y_upper / 3 + newer_even_derivative * x_upper / 50
        )
        + (F(4, 15) * x_upper) ** 3 / 3
    )
    newer_lead_lower = (
        -h_upper * gamma_upper * nu_upper**2 * exp_bounds(-ell_lower**2)[1]
        * sinh_bounds(ell_upper**2 * x_upper)[1]
    )
    newer_lead_upper = (
        -h_lower * gamma_lower * nu_lower**2 * exp_bounds(-ell_upper**2)[0]
        * sinh_bounds(ell_lower**2 * x_lower)[0]
    )
    newer_score_lower = newer_lead_lower - newer_tail
    newer_score_upper = newer_lead_upper + newer_tail
    newer_score_error = max(abs(newer_score_lower - Q), abs(newer_score_upper - Q))

    truncation_error = nu_upper**51 / (2 * (1 - nu_upper**2))
    rotation_error, report_error, score_error = F("1e-12"), F("1e-10"), F("1e-11")
    implementation_loss = (
        24 * (truncation_error + rotation_error) / (1 - a)
        + 4 * report_error + report_error**2 + 8 * score_error
    )
    gain = (
        2 * abs(P) * (-older_score_upper - abs(Q) * older_newer_abs)
        - P**2 - newer_score_error**2 - implementation_loss
    )
    return {
        "reuse_probability_ceiling": reuse_ceiling,
        "even_sign_sum": even_sum,
        "odd_sign_sum": odd_sum,
        "older_newer_moment_abs_upper": older_newer_abs,
        "older_score_moment_upper": older_score_upper,
        "newer_score_moment_interval": [newer_score_lower, newer_score_upper],
        "newer_score_tail_abs_upper": newer_tail,
        "implementation_risk_loss_upper": implementation_loss,
        "gain_lower_bound": gain,
    }


def pair_flip_law(epsilon, overlap):
    law = {
        (-1, -1): overlap,
        (-1, 1): epsilon - overlap,
        (1, -1): epsilon - overlap,
        (1, 1): 1 - 2 * epsilon + overlap,
    }
    assert min(law.values()) >= 0 and sum(law.values()) == 1
    return law


def conditional_slot_history(responses, retentions, law, reuse):
    """Enumerate the two slots and the pending pair of flip signs."""
    state = {
        (u, v, flags): mass / 4 for u, v in PAIR_STATES for flags, mass in law.items()
    }
    history = []
    cosine = F(24, 25)
    for response, retention in zip(responses, retentions):
        history.append({
            (u, v): sum(state[u, v, flags] for flags in law) for u, v in PAIR_STATES
        })
        next_state = dict.fromkeys(state, F(0))
        for (u, v, flags), mass in state.items():
            write_mean = (1 - retention**2) * response + retention * cosine * u
            for z in SIGNS:
                write_probability = (1 + z * write_mean) / 2
                assert 0 <= write_probability <= 1
                for renewed, renewed_mass in law.items():
                    transition = reuse * (renewed == flags) + (1 - reuse) * renewed_mass
                    next_state[flags[0] * v, flags[1] * z, renewed] += (
                        mass * write_probability * transition
                    )
        assert sum(next_state.values()) == 1
        state = next_state
    return history


def markov_product(masks, law, reuse):
    """Bit 0 selects H and bit 1 selects K. A repeated sign cancels."""
    weighted = law.copy()
    for mask in masks:
        for flags in weighted:
            older, newer = flags
            if mask & 1:
                weighted[flags] *= older
            if mask & 2:
                weighted[flags] *= newer
        total = sum(weighted.values())
        weighted = {
            flags: reuse * weighted[flags] + (1 - reuse) * total * mass
            for flags, mass in law.items()
        }
    return sum(weighted.values())


def trace_terms(last_write, score_round, responses, retentions):
    for source in range(last_write, -1, -2):
        coefficient = (1 - retentions[source]**2) * responses[source]
        for carried in range(source + 2, last_write + 1, 2):
            coefficient *= retentions[carried] * F(24, 25)
        flags = (0,) * source + tuple(2 if j % 2 == 0 else 1 for j in range(score_round - source))
        yield coefficient, flags


def check_finite_histories():
    responses = [F(7, 25) * sign for sign in (1, -1, -1, 1, -1, 1, 1, -1)]
    retentions = ([F("0.501"), F("0.500"), F("0.499")] * 3)[:len(responses)]
    epsilon = F(1, 16)
    h = 1 - 2 * epsilon
    round_count = 0
    first_round_count = 0
    for overlap, reuse in product((F(0), epsilon**2, epsilon), (F(0), F(1, 2), F(9, 10), F(1))):
        law = pair_flip_law(epsilon, overlap)
        synchronous_moments = [F(1), h]
        for n in range(2, len(responses) + 1):
            synchronous_moments.append(
                (1 - reuse) * h * synchronous_moments[n - 1] + reuse * synchronous_moments[n - 2]
            )
        if overlap == epsilon:
            assert all(
                moment == markov_product([2] * length, law, reuse)
                for length, moment in enumerate(synchronous_moments)
            )
        positive_history = conditional_slot_history(responses, retentions, law, reuse)
        negative_history = conditional_slot_history([-b for b in responses], retentions, law, reuse)
        for t in range(2, len(responses)):
            older = tuple(trace_terms(t - 2, t, responses, retentions))
            newer = tuple(trace_terms(t - 1, t, responses, retentions))
            assert all(
                0 <= markov_product(flags, law, reuse) <= synchronous_moments[sum(map(bool, flags))]
                for _, flags in (*older, *newer)
            )
            older_mean = sum(c * markov_product(flags, law, reuse) for c, flags in older)
            newer_mean = sum(c * markov_product(flags, law, reuse) for c, flags in newer)
            joint = F(0)
            for c, flags in older:
                for d, other_flags in newer:
                    moment = markov_product([i ^ j for i, j in zip(flags, other_flags)], law, reuse)
                    length = abs(sum(map(bool, flags)) - sum(map(bool, other_flags)))
                    assert 0 <= moment <= synchronous_moments[length]
                    joint += c * d * moment

            score_mean = responses[t] / 2
            law_scores = {
                (u, v, y): (
                    positive_history[t][u, v] * (1 + y * score_mean)
                    + negative_history[t][u, v] * (1 - y * score_mean)
                ) / 4
                for u, v, y in product(SIGNS, repeat=3)
            }
            assert sum(law_scores.values()) == 1
            A = sum(mass * u * v for (u, v, y), mass in law_scores.items())
            B = sum(mass * u * y for (u, v, y), mass in law_scores.items())
            C = sum(mass * v * y for (u, v, y), mass in law_scores.items())
            assert (A, B, C) == (joint, older_mean * score_mean, newer_mean * score_mean)
            for v in SIGNS:
                assert sum(mass for (_, b, _), mass in law_scores.items() if b == v) == F(1, 2)
                assert sum(mass * y for (_, b, y), mass in law_scores.items() if b == v) == C * v / 2
            direct_gain = sum(
                mass * ((y - C * v) ** 2 - (y - P * u - Q * v) ** 2)
                for (u, v, y), mass in law_scores.items()
            )
            assert direct_gain == 2 * P * (B - Q * A) - P**2 - (C - Q)**2
            if t == 2:
                kappa = 1 - 4 * epsilon + 4 * overlap
                direct_term = (1 - retentions[0]**2) * responses[0] * score_mean
                assert B == ((1 - reuse) * h**2 + reuse * kappa) * direct_term
                first_round_count += 1
            round_count += 1
    return {"finite_scoring_checks": round_count, "first_round_closed_form_checks": first_round_count}


def encode(value):
    if isinstance(value, F):
        return {"rational": str(value), "approx": float(value)}
    if isinstance(value, dict):
        return {key: encode(item) for key, item in value.items()}
    if isinstance(value, list):
        return [encode(item) for item in value]
    return value


def main():
    bounds = [certify(reuse) for reuse in (F(0), F(1, 2), F(9, 10), F(1))]
    assert bounds[1]["gain_lower_bound"] > F("2.86e-9")
    assert bounds[-1]["gain_lower_bound"] > F("2.28e-9")
    cases = check_finite_histories()
    assert cases == {"finite_scoring_checks": 72, "first_round_closed_form_checks": 12}
    output = {
        "evidence": "exact rational bounds and finite conditional state checks",
        "sources": ["PR184@df36c68aefff93c9ead6588e03f285e0dda58325",
                    "PR191@b6eb863718ca6adf3000ef87e87134b7feda8979"],
        "uniform_reported_gain_lower_bound": F("2.28e-9"),
        "reported_gain_lower_bound_up_to_half_reuse": F("2.86e-9"),
        "bounds": bounds,
        "checks": cases,
    }
    path = Path(__file__).with_name("u1-temporal-flip-check-20261203.json")
    path.write_text(json.dumps(encode(output), indent=2, allow_nan=False) + "\n", encoding="utf-8")
    for result in bounds:
        print(f"reuse <= {result['reuse_probability_ceiling']}, gain bound ~ {float(result['gain_lower_bound']):.10g}")
    print(f"Finite scoring checks: {cases['finite_scoring_checks']}")


if __name__ == "__main__":
    main()
