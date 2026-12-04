"""Exact bounds for a fixed-horizon audit of two Bernoulli readout moments."""

import argparse
import json
from fractions import Fraction as F
from math import comb, isqrt
from pathlib import Path


ALPHA, BETA = F(1, 100), F(1, 20)
P0 = (F("0.535"), F("0.495"))
NOMINAL_MIXED = F(5, 64)
NOMINAL_PRODUCT_UPPER = F("0.0053")
P1 = ((1 + NOMINAL_MIXED) / 2, (1 - NOMINAL_PRODUCT_UPPER) / 2)

# (scoring windows, independent baths, mixed-mark count, product count)
PLANS = (
    (2, 970_000, 520_135, 481_336),
    (16, 1_240_000, 664_739, 615_140),
    (64, 1_430_000, 766_488, 709_289),
    (256, 1_630_000, 873_585, 808_387),
)


def exp_neg_upper(argument):
    """Bound exp(-argument) by the reciprocal of a positive Taylor sum."""
    assert argument >= 0
    term = lower_exp = F(1)
    for degree in range(1, 81):
        term *= argument / degree
        lower_exp += term
    return 1 / lower_exp


def tilted_point_upper(n, count):
    """Fourier bound at the mean of Bin(n,count/n)."""
    x = F(count, n)
    assert F("0.49") <= x <= F("0.55")
    variance_factor = x * (1 - x)
    assert variance_factor >= F(99, 400)
    assert F(24, 23)**2 < F("0.86")**2 * 6 * F(99, 400)
    z = 2 * n * variance_factor * F(23, 48)**2
    return F("0.86") / isqrt(n) + 2 / z**2


def tail_upper(n, count, probability, upward):
    """Upper bound a tail that includes count as its nearest endpoint."""
    x = F(count, n)
    if upward:
        assert x > probability
        ratio = F(n - count, count + 1) * probability / (1 - probability)
    else:
        assert x < probability
        ratio = F(count, n - count + 1) * (1 - probability) / probability
    assert 0 <= ratio < 1
    deviation = 2 * n * (x - probability)**2
    return tilted_point_upper(n, count) * exp_neg_upper(deviation) / (1 - ratio)


def check_preparation_plans():
    plans = []
    for rounds, n, mixed, slot in PLANS:
        counts = (mixed, slot)
        upper_errors = [tail_upper(n, k, p, True) for k, p in zip(counts, P0)]
        missed = [tail_upper(n, k - 1, p, False) for k, p in zip(counts, P1)]
        assert max(upper_errors) < ALPHA
        failure = (rounds + 1) * sum(missed)
        assert failure < BETA
        plans.append({
            "scoring_rounds": rounds,
            "write_windows_per_bath": rounds + 1,
            "independent_baths": n,
            "mixed_mark_successes": mixed,
            "slot_product_successes": slot,
            "false_whole_horizon_acceptance_upper": max(upper_errors),
            "nominal_whole_horizon_rejection_upper": failure,
            "write_couplings_without_probes": (rounds + 1) * n,
        })
    # General Hoeffding plan, with an explicit rational cut for the example.
    n, rounds, cut = 2_220_000, 64, F("0.001019")
    gap = min(p1 - p0 for p0, p1 in zip(P0, P1))
    assert gap == F("0.00235") > cut
    assert exp_neg_upper(2 * n * cut**2) < ALPHA
    assert 2 * (rounds + 1) * exp_neg_upper(2 * n * (gap - cut)**2) < BETA
    return plans


def verify_nominal_source(path):
    reference = json.loads(path.read_text(encoding="utf-8"))["bounds"]
    assert F(reference["passing_example_actual_product_abs_upper"]["rational"]) < NOMINAL_PRODUCT_UPPER


def binomial_upper_exact(n, k, p):
    return sum(F(comb(n, i)) * p**i * (1 - p)**(n - i) for i in range(k, n + 1))


def joint_count_law(n, bath_law):
    """Enumerate independent baths with arbitrary dependence within a bath."""
    initial = (0,) * len(next(iter(bath_law)))
    counts = {initial: F(1)}
    for _ in range(n):
        updated = {}
        for past, mass in counts.items():
            for observed, weight in bath_law.items():
                key = tuple(a + b for a, b in zip(past, observed))
                updated[key] = updated.get(key, F(0)) + mass * weight
        counts = updated
    assert sum(counts.values()) == 1
    return counts


def check_exact_finite_laws():
    n, level = 8, F(1, 10)
    thresholds = P0 * 2
    critical = tuple(
        next(k for k in range(n + 2) if binomial_upper_exact(n, k, p) <= level)
        for p in thresholds
    )
    laws = (
        {(1, 1, 1, 1): P0[0], (0, 1, 0, 1): 1 - P0[0]},
        {
            (0, 0, 1, 1): F(1, 4),
            (0, 1, 1, 0): F(1, 4),
            (1, 1, 1, 1): F(7, 20),
            (1, 0, 0, 1): F(3, 20),
        },
        {(0, 0, 0, 0): F("0.51"), (1, 1, 1, 1): F("0.49")},
    )
    for i, law in enumerate(laws):
        means = tuple(sum(mass * vector[j] for vector, mass in law.items()) for j in range(4))
        minimum = min(range(4), key=lambda j: means[j] - thresholds[j])
        assert means[minimum] <= thresholds[minimum]
        counts = joint_count_law(n, law)
        accepted = sum(
            mass for row, mass in counts.items() if all(k >= cut for k, cut in zip(row, critical))
        )
        weakest_tail = binomial_upper_exact(n, critical[minimum], means[minimum])
        assert accepted <= weakest_tail <= level
        if i == 0:
            assert weakest_tail == accepted > 0
        gap = means[minimum] - thresholds[minimum]
        slack = F(1, 4)
        overestimate = sum(
            mass for row, mass in counts.items()
            if min(F(k, n) - threshold for k, threshold in zip(row, thresholds)) >= gap + slack
        )
        assert overestimate <= exp_neg_upper(2 * n * slack**2)

    # One bad Bernoulli is repeated within a bath. Ten successes are one event.
    assert P0[0]**10 < ALPHA and P0[1]**10 < ALPHA
    assert ALPHA < F("0.53") < P0[0]
    return len(laws)


def upper_decimal(value, places=12):
    """Round an exported probability upper bound away from zero."""
    scale = 10**places
    numerator = -(-value.numerator * scale // value.denominator)
    return f"{numerator // scale}.{numerator % scale:0{places}d}"


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--reference", type=Path, help="Pinned PR #213 arithmetic archive")
    options = parser.parse_args()
    if options.reference:
        verify_nominal_source(options.reference)
    plans = check_preparation_plans()
    finite = check_exact_finite_laws()
    exported = [
        {key: upper_decimal(value) if isinstance(value, F) else value for key, value in item.items()}
        for item in plans
    ]
    result = {
        "evidence": "proved rational binomial tail bounds and finite dependent-window examples",
        "source": "PR213@448256b288ea7e0d1b19b3d462015b8a00bdb5dc",
        "bad_probability_thresholds": [str(x) for x in P0],
        "nominal_success_probability_lower_bounds": [str(x) for x in P1],
        "whole_horizon_false_acceptance_limit": str(ALPHA),
        "nominal_whole_horizon_rejection_limit": str(BETA),
        "probability_export": "rational tail bounds rounded upward to 12 decimal places",
        "plans": exported,
        "hoeffding_demonstration_L64_baths": 2_220_000,
        "finite_dependent_window_laws_checked": finite,
    }
    output = Path(__file__).with_name("u1-finite-sample-flag-audit-check-20261204.json")
    output.write_text(json.dumps(result, indent=2, allow_nan=False) + "\n", encoding="utf-8")
    for item in exported:
        print(f"L={item['scoring_rounds']}: {item['independent_baths']} baths, "
              f"false acceptance <= {item['false_whole_horizon_acceptance_upper']}, "
              f"nominal rejection <= {item['nominal_whole_horizon_rejection_upper']}")
    print(f"Exactly checked {finite} finite dependent-window laws")


if __name__ == "__main__":
    main()
