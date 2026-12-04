"""Reproduce the adaptive-prefix audit budgets and selective-follow-up example."""

import json
from fractions import Fraction
from pathlib import Path

from verify_u1_sequential_flag_audit import (
    ALPHA,
    ANCHOR_NULL_UPPER,
    ANCHORS,
    NOMINAL,
    NULL,
    binomial_tail_bounds,
    exact_small_tail,
    rounded_bound,
)


SHORT_ROUNDS, SHORT_CAP, SHORT_X, SHORT_Z = ANCHORS[1]
LONG_ROUNDS = 64
NEW_WRITES = LONG_ROUNDS - SHORT_ROUNDS

# Samples and thresholds for the added windows only.
EXTENSIONS = (
    (1_370_000, 734_355, 679_558),
    (1_600_000, 857_518, 793_522),
)


def check_anchor(write_windows, baths, counts):
    null_upper = [binomial_tail_bounds(baths, k, p)[1] for k, p in zip(counts, NULL)]
    assert max(null_upper) < ANCHOR_NULL_UPPER
    misses = [1 - binomial_tail_bounds(baths, k, q)[0] for k, q in zip(counts, NOMINAL)]
    return write_windows * sum(misses), null_upper


def expansion_resources(added_samples, continued_baths):
    fresh = added_samples - continued_baths
    old_writes = continued_baths * NEW_WRITES
    new_writes = fresh * (LONG_ROUNDS + 1)
    return {
        "usable_old_baths": continued_baths,
        "additional_bath_preparations": fresh,
        "additional_write_couplings_if_old_suffixes_unmeasured": old_writes + new_writes,
        "additional_write_couplings_if_old_suffixes_already_measured": new_writes,
        "writes_in_old_suffixes": old_writes,
    }


def verify_extension_plans():
    short_miss, _ = check_anchor(SHORT_ROUNDS + 1, SHORT_CAP, (SHORT_X, SHORT_Z))
    short_power = 1 - short_miss
    assert short_power > Fraction("0.96017")

    plans = []
    for n, mixed, slot in EXTENSIONS:
        counts = (mixed, slot)
        suffix_miss, null_upper = check_anchor(NEW_WRITES, n, counts)
        conditional_power = 1 - suffix_miss / short_power
        joint_power = short_power - suffix_miss
        assert conditional_power > Fraction("0.9510")
        if n == EXTENSIONS[-1][0]:
            assert joint_power > Fraction("0.95")
        plans.append({
            "samples_per_added_window": n,
            "counts": counts,
            "null_tail_uppers": [rounded_bound(p, upwards=True) for p in null_upper],
            "suffix_miss_upper": rounded_bound(suffix_miss, upwards=True),
            "conditional_power_if_all_fresh_lower": rounded_bound(1 - suffix_miss),
            "conditional_power_under_reuse_lower": rounded_bound(conditional_power),
            "joint_power_under_arbitrary_dependence_lower": rounded_bound(joint_power),
            "discarded_tails": expansion_resources(n, 0),
            "usable_unchanged_old_trajectories": expansion_resources(n, SHORT_CAP),
        })
    return {
        "short_scoring_rounds": SHORT_ROUNDS,
        "long_scoring_rounds": LONG_ROUNDS,
        "added_write_windows": NEW_WRITES,
        "short_bath_preparations": SHORT_CAP,
        "short_counts": (SHORT_X, SHORT_Z),
        "short_pass_probability_lower": rounded_bound(short_power),
        "plans": plans,
    }


def verify_selective_followup():
    # (P[A=1,B=1], P[A=1,B=0], P[A=0,B=0]) = (.53,.01,.46).
    earlier, later = Fraction("0.54"), Fraction("0.53")
    target = NULL[0]
    needed = 8
    assert later < target < earlier and target**needed < ALPHA
    when_retained = (later / earlier)**needed
    can_select = exact_small_tail(16, needed, earlier)
    gapped_error = can_select * when_retained
    first_eight_error = later**needed
    assert gapped_error > Fraction("0.6175")
    assert when_retained > Fraction("0.86") and first_eight_error < ALPHA
    return {
        "later_mark_true_success_probability": str(later),
        "later_mark_success_probability_after_same_bath_selection": str(later / earlier),
        "null_tail_of_the_fixed_eight_successes_rule_upper": rounded_bound(target**needed, upwards=True),
        "gapped_rule_false_acceptance_lower": rounded_bound(gapped_error),
        "first_eight_rule_false_acceptance_upper": rounded_bound(first_eight_error, upwards=True),
    }


def log_lower(value, terms=20):
    """Rational lower enclosure of log(value) for positive value."""
    x = (value - 1) / (value + 1)
    approximation = 2 * sum(x**(2 * k + 1) / (2 * k + 1) for k in range(terms))
    error = 2 * abs(x)**(2 * terms + 1) / ((2 * terms + 1) * (1 - x*x))
    return approximation - error


def verify_observation_lower_bound():
    p0, q = NULL[1], NOMINAL[1]
    assert p0 < q < Fraction(1, 2)
    # The KL Hessian decreases on [p0,q].
    information_per_observation_upper = (q - p0)**2 / (2 * p0 * (1 - p0))
    # d(.95 || .01) = .95 log(95/64) + .05 log(80/99) + 5.5 log(2).
    event_information_lower = (
        Fraction(19, 20) * log_lower(Fraction(95, 64))
        + Fraction(1, 20) * log_lower(Fraction(80, 99))
        + Fraction(11, 2) * log_lower(Fraction(2))
    )
    sample_lower = 378_000
    assert sample_lower * information_per_observation_upper < event_information_lower
    return {
        "observation_law": "synthetic class with arbitrary dependence allowed within a bath",
        "nominal_certification_probability": "0.95",
        "false_certification_limit": "0.01",
        "necessary_expected_observations_lower": sample_lower,
        "individual_observation_information_upper": rounded_bound(information_per_observation_upper, upwards=True),
        "certificate_event_information_lower": rounded_bound(event_information_lower),
    }


def main():
    assert (SHORT_ROUNDS, SHORT_CAP, SHORT_X, SHORT_Z) == (16, 1_240_000, 664_739, 615_140)
    plans = verify_extension_plans()
    data = {
        "evidence": "binomial tail enclosures, exact rational selection example and KL bounds",
        "source": "PR215@26f9d2e97774019a68c958a946f03d9f0935e323",
        "whole_prefix_false_acceptance_limit": str(ALPHA),
        "extension_plans": plans,
        "selective_followup_example": verify_selective_followup(),
        "information_budget": verify_observation_lower_bound(),
    }
    out = Path(__file__).with_name("u1-adaptive-prefix-audit-check-20261204.json")
    out.write_text(json.dumps(data, indent=2) + "\n", encoding="utf-8")
    for plan in plans["plans"]:
        print(f"{plan['samples_per_added_window']:,}: conditional power >= "
              f"{plan['conditional_power_under_reuse_lower']}, joint power >= "
              f"{plan['joint_power_under_arbitrary_dependence_lower']}")
    print(data["selective_followup_example"])
    print(data["information_budget"])


if __name__ == "__main__":
    main()
