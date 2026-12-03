"""Verify risk budgets and exact marginal/history identities for varying feedback direction."""

import argparse
import json
from fractions import Fraction as F
from itertools import product
from pathlib import Path


P, Q, R = F(-3, 50000), F(-517, 500000), F(-3, 50000)
EPS_LOW, EPS_HIGH = F("0.0624"), F("0.0626")
SIGNS = (-1, 1)
PAIRS = tuple(product(SIGNS, repeat=2))
TRIPLES = tuple(product(SIGNS, repeat=3))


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


def compute_bounds():
    a, a_low = F("0.501"), F("0.499")
    nu, nu_low = F("0.501"), F("0.499")
    freq, freq_low = F("1.001"), F("0.999")
    h = 1 - 2 * EPS_LOW
    odd_lower, odd_upper = 2 * EPS_LOW, 2 * EPS_HIGH
    gamma_lower, gamma_upper = 1 - a**2, 1 - a_low**2
    x_lower, x = F("0.0015328") / F("0.09101"), F("0.0015629") / F("0.08999")
    assert exp_enclosure(-freq**2)[0] > F("0.367")
    assert exp_enclosure(-freq_low**2)[1] < F("0.369")
    assert exp_enclosure(-freq_low**2 / 2)[1] < F("0.608")
    assert nu**2 < 1 - F(6, 7)**2
    assert nu**2 * (1 - exp_enclosure(-2 * freq**2)[0]) / 2 < F(1, 9)
    first, second, pair = map(F, ("0.0184", "0.0046", "0.0192"))
    past_variance = 1 - F(8, 3) * x
    assert first**2 * F(15, 16) * past_variance > x**2
    assert second**2 * F(15, 16) * past_variance > (x / 4)**2
    assert first**2 + second**2 < pair**2 * (1 - x)
    derivative = F(7, 12) * nu**2 * freq
    projection = a * (first * derivative * x / 3 + second * nu * freq * (F("0.608") + x**2 / 7)
                      + pair**3 / 3)
    raw_mean = gamma_upper / (3 * (1 - a * h**2))
    decay = a * h
    odd_norm = odd_upper * raw_mean / (1 - decay)
    recent_tail = projection * odd_upper * h**2 * raw_mean
    old_weight = projection * h * odd_upper * raw_mean
    old_tail = old_weight / (1 - decay)
    recent_lower = odd_lower * gamma_lower * nu_low**2 * F("0.367") * freq_low**2 * x_lower
    argument = freq**2 * x
    assert 0 < argument**2 / 6 < 1
    recent_upper = odd_upper * gamma_upper * nu**2 * F("0.369") * argument / (1 - argument**2 / 6)
    sign_margin = recent_lower - recent_tail - old_tail
    signal_upper = recent_upper + recent_tail + old_tail

    delta = nu**51 / (2 * (1 - nu**2)) + F("1e-12")
    triple_tv = (1 + 2 / (1 - a)) * delta + F("1e-11")
    moment_error = 2 * triple_tv
    eta = F("1e-10")
    score_signal = first * (h * raw_mean + odd_norm) / 3 + moment_error
    report_cost = 2 * eta**2 + 2 * eta * (2 * (abs(P) + abs(Q)) + abs(R) + 2 * score_signal)
    implementation_cost = 2 * abs(R) * (1 + abs(P) + abs(Q)) * moment_error + report_cost
    good_gain = 2 * abs(R) * sign_margin - R**2 - implementation_cost
    reverse_loss_lower = 2 * abs(R) * sign_margin + R**2 - implementation_cost
    reverse_loss_upper = 2 * abs(R) * signal_upper + R**2 + implementation_cost
    assert good_gain > F("3.52e-9")
    assert reverse_loss_lower > F("1.07e-8")
    assert reverse_loss_upper < F("3.20e-8")
    archived_fraction_gain = (F("3.52e-9") * 15 - F("3.20e-8")) / 16
    assert archived_fraction_gain == F("1.30e-9")
    gain_at_one_sixteenth, gain_at_one_eighth = (
        2 * abs(R) * ((1 - 2 * probability) * (recent_lower - recent_tail) - old_tail)
        - R**2 - implementation_cost
        for probability in (F(1, 16), F(1, 8))
    )
    assert gain_at_one_sixteenth > F("1.79e-9")
    assert gain_at_one_eighth > F("5.45e-11")

    nominal_pulse = F(1, 3 * 2**50)
    two_window_loss = F(1, 8)**2 * F(7, 16) * (F(3, 4)**2 * F("0.00154") - 4 * nominal_pulse)
    assert two_window_loss > F("5.92e-6")
    return {
        "history_weight_decay": decay,
        "majority_direction_score_margin": sign_margin,
        "absolute_product_score_upper": signal_upper,
        "older_source_weight": old_weight,
        "actual_triple_tv_upper": triple_tv,
        "paired_execution_cost_upper": report_cost,
        "positive_direction_gain_lower": good_gain,
        "reverse_direction_loss_lower": reverse_loss_lower,
        "reverse_direction_loss_upper": reverse_loss_upper,
        "aggregate_gain_per_round_when_one_in_sixteen_reverse": archived_fraction_gain,
        "expected_gain_with_reverse_probability_one_sixteenth": gain_at_one_sixteenth,
        "expected_gain_with_reverse_probability_one_eighth": gain_at_one_eighth,
        "shared_direction_history_product_loss_lower": two_window_loss,
    }


def verify_reference(path, bounds):
    source = json.loads(path.read_text(encoding="utf-8"))["bounds"]
    pairs = (
        ("majority_direction_score_margin", "ideal_product_score_absolute_lower"),
        ("actual_triple_tv_upper", "implemented_joint_tv_upper"),
        ("paired_execution_cost_upper", "paired_report_risk_loss_upper"),
        ("positive_direction_gain_lower", "implemented_gain_over_original"),
    )
    assert all(bounds[local] == F(source[prior]["rational"]) for local, prior in pairs)


def transition(u, v, response, epsilon, direction):
    drift, slope = F(3, 4) * response, F(2, 5) + response**2 / 4
    both = epsilon * (1 + direction * v) / 2
    flag_weights = (both, epsilon - both, epsilon - both, 1 - 2 * epsilon + both)
    result = dict.fromkeys(PAIRS, F(0))
    assert min(flag_weights) >= 0
    for z in SIGNS:
        write = (1 + z * (drift + slope * u)) / 2
        assert 0 <= write <= 1
        for (h, k), flag in zip(PAIRS, flag_weights):
            result[h * v, k * z] += write * flag
    assert sum(result.values()) == 1
    return result


def advance(state, response, epsilon, direction):
    updated = dict.fromkeys(PAIRS, F(0))
    for (u, v), mass in state.items():
        for pair, probability in transition(u, v, response, epsilon, direction).items():
            updated[pair] += mass * probability
    return updated


def history(responses, epsilon, directions):
    states = [dict.fromkeys(PAIRS, F(1, 4))]
    for b, rate, direction in zip(responses[:-1], epsilon, directions):
        states.append(advance(states[-1], b, rate, direction))
    return states


def scored_law(positive, negative, score):
    return {
        (u, v, y): (positive[u, v] * (1 + y * score)
                    + negative[u, v] * (1 - y * score)) / 4
        for u, v, y in TRIPLES
    }


def check_risk_identity(law):
    signal = sum(u * v * y * mass for (u, v, y), mass in law.items())
    assert sum(u * mass for (u, _, _), mass in law.items()) == 0
    assert sum(v * mass for (_, v, _), mass in law.items()) == 0
    risk_difference = sum(
        mass * ((y - P * u - Q * v)**2 - (y - P * u - Q * v - R * u * v)**2)
        for (u, v, y), mass in law.items()
    )
    assert risk_difference == 2 * R * signal - R**2


def two_window_product(state_at_one, second_response, rate, direction):
    result = F(0)
    for (u, v), mass in state_at_one.items():
        for (next_u, next_v), weight in transition(u, v, second_response, rate, direction).items():
            result += mass * weight * u * v * next_u * next_v
    return result


def check_mixtures():
    responses = tuple(map(F, ("1/4", "-2/7", "3/8", "-1/5", "1/6", "2/9", "-1/4", "1/7")))
    mirror = tuple(-x for x in responses)
    epsilon = [EPS_LOW, EPS_HIGH] * 4
    mixtures = (
        ((F(7, 8), [1] * 8), (F(1, 8), [-1] * 8)),
        ((F(1, 2), [1, -1] * 4), (F(1, 3), [-1, 1] * 4), (F(1, 6), [1] * 8)),
        ((F(1, 4), [0, F(1, 2), -1, 1] * 2), (F(3, 4), [1, -1, 1, 0] * 2)),
    )
    conditional_checks, scoring_checks, history_checks = 0, 0, 0
    for mixture in mixtures:
        means = [sum(weight * path[j] for weight, path in mixture) for j in range(8)]
        runs = [[history(spectrum, epsilon, path) for _, path in mixture] for spectrum in (responses, mirror)]
        mean_runs = [history(spectrum, epsilon, means) for spectrum in (responses, mirror)]
        for t in range(2, len(responses)):
            mixed = [
                {pair: sum(weight * run[t][pair] for (weight, _), run in zip(mixture, runs_for_spectrum))
                 for pair in PAIRS}
                for runs_for_spectrum in runs
            ]
            assert mixed == [states[t] for states in mean_runs]
            conditional_checks += 2
            mixed_law = {event: F(0) for event in TRIPLES}
            for i, (weight, _) in enumerate(mixture):
                law = scored_law(runs[0][i][t], runs[1][i][t], responses[t])
                for event, probability in law.items():
                    mixed_law[event] += weight * probability
            assert mixed_law == scored_law(mixed[0], mixed[1], responses[t])
            check_risk_identity(mixed_law)
            scoring_checks += 1

        mixed_product = sum(
            weight * two_window_product(runs[k][i][1], spectrum[1], epsilon[1], path[1]) / 2
            for k, spectrum in enumerate((responses, mirror))
            for i, (weight, path) in enumerate(mixture)
        )
        mean_product = sum(
            two_window_product(mean_runs[k][1], spectrum[1], epsilon[1], means[1]) / 2
            for k, spectrum in enumerate((responses, mirror))
        )
        direction_covariance = sum(weight * path[0] * path[1] for weight, path in mixture) - means[0] * means[1]
        expected_difference = 4 * epsilon[0] * epsilon[1] * direction_covariance * F(3, 4)**2 * responses[0] * responses[1]
        assert mixed_product - mean_product == expected_difference != 0
        history_checks += 1
    return conditional_checks, scoring_checks, history_checks


def encode(value):
    if isinstance(value, F):
        return {"rational": str(value), "approx": float(value)}
    if isinstance(value, dict):
        return {key: encode(item) for key, item in value.items()}
    return value


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--reference", type=Path, help="Pinned PR #208 arithmetic archive")
    options = parser.parse_args()
    bounds = compute_bounds()
    if options.reference:
        verify_reference(options.reference, bounds)
    conditional, scoring, history_checks = check_mixtures()
    assert (conditional, scoring, history_checks) == (36, 18, 3)
    result = {
        "evidence": "exact rational risk bounds, independently enumerated finite laws and history moments",
        "source": "PR208@a3a6670ea6817287635c3e219fb79ffa00998419",
        "bounds": bounds,
        "conditional_projections_checked": conditional,
        "scoring_laws_checked": scoring,
        "history_moments_checked": history_checks,
    }
    archive = Path(__file__).with_name("u1-product-feedback-directions-check-20261204.json")
    archive.write_text(json.dumps(encode(result), indent=2, allow_nan=False) + "\n", encoding="utf-8")
    print(f"Positive-direction gain: {float(bounds['positive_direction_gain_lower']):.10g}")
    print(f"Reverse-direction loss lower bound: {float(bounds['reverse_direction_loss_lower']):.10g}")
    print(f"Gain for reverse probability 1/16: {float(bounds['expected_gain_with_reverse_probability_one_sixteenth']):.10g}")
    print(f"Gain for reverse probability 1/8: {float(bounds['expected_gain_with_reverse_probability_one_eighth']):.10g}")
    print(f"Shared-direction history loss: {float(bounds['shared_direction_history_product_loss_lower']):.10g}")
    print(f"Checks: {conditional} conditional projections, {scoring} scoring laws, {history_checks} history moments")


if __name__ == "__main__":
    main()
