"""Verify staged suffix inclusion, variance and the nominal BL-01 budgets."""

import argparse
import json
from fractions import Fraction as F
from itertools import product
from math import ceil
from pathlib import Path

from verify_u1_sequential_flag_audit import (
    ALPHA,
    ANCHOR_NULL_UPPER,
    NOMINAL,
    NULL,
    binomial_tail_bounds,
    rounded_bound,
)


OLD_BATHS = 1_240_000
NEAR_WINDOWS, FAR_WINDOWS = 32, 16
FULL_WRITES = 65
RHO_NEAR, RHO_FAR = F(45, 128), F(5, 16)
RANKS, NEAR_CUT, FAR_CUT = 4096, 1440, 1280
NOMINAL_EARLY = F(69, 128)
SHORT_POWER = F("0.960178406768")
CAP_MISS_UPPER = F("0.0001")
FAR_COUNT_MIN = 385_100
COUNT_DIFFERENCE = 45_500

# (near samples and thresholds, far samples and thresholds, PR #218 comparison).
PLANS = (
    ((1_387_000, 743_458, 687_982), (1_341_500, 719_092, 665_436),
     (982_500, 82_462_500, F("0.047036377145"))),
    ((1_617_000, 866_621, 801_945), (1_571_500, 842_257, 779_400),
     (1_212_500, 97_412_500, F("0.009623183008"))),
)


def exp_neg_upper(value):
    term = lower_exp = F(1)
    for k in range(1, 61):
        term *= value / k
        lower_exp += term
    return 1 / lower_exp


def check_labels_and_moments():
    cases = (
        ((F(1, 2), F(3, 8), F(1, 4)), (F(2, 5), F(1, 3), F(1, 8))),
        ((F(3, 4), F(3, 10), F(9, 50)), (F(2, 5), F(3, 10), F(1, 8))),
        ((F(1, 4), F(1, 4)), (F(1, 4), F(1, 4))),
        ((F(1, 2), F(1, 4)), (F(1, 4), F(1, 4))),
    )
    variance_checks = 0
    for propensities, ranks in cases:
        survival = (F(1), *propensities, F(0))
        reserved = (F(1), *ranks, F(0))
        length = len(propensities)
        observed_depth = [survival[k] - survival[k + 1] for k in range(length + 1)]
        assert sum(observed_depth) == 1 and min(observed_depth) >= 0
        retained_depth = [F(0)] * (length + 1)
        for depth, weight in enumerate(observed_depth):
            remaining = weight
            for step in range(depth, 0, -1):
                denominator = survival[step] - reserved[step + 1]
                if denominator == 0:
                    assert remaining == 0
                    continue
                chance = (reserved[step] - reserved[step + 1]) / denominator
                assert 0 <= chance <= 1
                retained_depth[step] += remaining * chance
                remaining *= 1 - chance
            retained_depth[0] += remaining
        assert retained_depth == [reserved[k] - reserved[k + 1] for k in range(length + 1)]

        for bit in (0, 1):
            h = tuple(F(k + 1, length + 2) for k in range(length)) + (F(bit),)
            score = h[0]
            scores = [score]
            for step in range(1, length + 1):
                score += (h[step] - h[step - 1]) / survival[step]
                scores.append(score)
            assert sum(w * s for w, s in zip(observed_depth, scores)) == bit
            actual = sum(w * (s - bit)**2 for w, s in zip(observed_depth, scores))
            assert actual == sum((1 / survival[k] - 1 / survival[k - 1]) * (bit - h[k - 1])**2
                                 for k in range(1, length + 1))
            assert min(scores) >= 1 - 1 / survival[length] and max(scores) <= 1 / survival[length]
            variance_checks += 1

    for early in (0, 1):
        physical_near = 0
        physical_far = 0
        for rank in range(RANKS):
            near = rank < NEAR_CUT + 1 - early
            far = near and rank < FAR_CUT
            physical_near += near
            physical_far += far
        assert physical_near == NEAR_CUT + 1 - early
        assert physical_far == FAR_CUT
    assert RHO_NEAR == F(NEAR_CUT, RANKS) and RHO_FAR == F(FAR_CUT, RANKS)
    assert RHO_NEAR * F(FAR_CUT, NEAR_CUT + 1) < RHO_FAR

    # If D=A, correcting only the last gate leaves the first gate's bias.
    marginal = F("0.53")
    bad = F(1, 2) + (marginal * F(3, 4) - (1 - marginal) * F(1, 4)) / 2
    assert bad == F("0.64") > NULL[0] > marginal
    return {
        "nested_core_label_laws_checked": len(cases),
        "fixed_full_path_variance_identities_checked": variance_checks,
        "physical_rank_cases_checked": 2 * RANKS,
        "last_gate_only_correction_counterexample": str(bad),
    }


def variance_savings():
    mean = NOMINAL_EARLY
    variance = mean * (1 - mean)
    near_max = RHO_NEAR + F(1, RANKS)
    rank_weight_range = 1 / RHO_NEAR - 1 / near_max
    far_common_weight = 1 / RHO_FAR - 1 / RHO_NEAR

    x_slope, z_slope = F("0.329"), F("-0.0324")
    x_gap, z_gap = F("0.32827"), F("-0.03193")
    x_base_gain = variance * (2 * x_slope * x_gap - x_slope**2)
    z_base_gain = variance * (2 * z_slope * z_gap - z_slope**2)
    near_gain = (1 / near_max - 1) * x_base_gain
    far_x_gain = far_common_weight * x_base_gain - rank_weight_range * (1 - mean)
    z_squared_error_change = abs(z_slope) * mean + z_slope**2 * mean**2
    far_z_gain = far_common_weight * z_base_gain - rank_weight_range * (1 - mean) * z_squared_error_change
    assert near_gain > F("0.049")
    assert far_x_gain > F("0.0086")
    assert far_z_gain > F("0.00007")
    return {
        "near_x18_per_bath_lower": rounded_bound(near_gain),
        "far_x50_per_bath_lower": rounded_bound(far_x_gain),
        "far_z49_per_bath_lower": rounded_bound(far_z_gain),
    }


def anchor_test(plan):
    n, *cuts = plan
    null = [binomial_tail_bounds(n, k, p)[1] for k, p in zip(cuts, NULL)]
    assert max(null) < ANCHOR_NULL_UPPER
    miss = sum(1 - binomial_tail_bounds(n, k, q)[0] for k, q in zip(cuts, NOMINAL))
    return miss, [rounded_bound(x, upwards=True) for x in null]


def budget_plans():
    near_mean = OLD_BATHS * RHO_NEAR
    far_mean = OLD_BATHS * RHO_FAR
    spare_mean = near_mean - far_mean
    far_shortfall = exp_neg_upper(2 * (far_mean - FAR_COUNT_MIN)**2 / OLD_BATHS)
    spare_shortfall = exp_neg_upper(2 * (spare_mean - COUNT_DIFFERENCE)**2 / OLD_BATHS)
    assert far_shortfall + spare_shortfall < CAP_MISS_UPPER
    assert COUNT_DIFFERENCE * spare_shortfall < 1
    guaranteed_old_writes = NEAR_WINDOWS * near_mean + FAR_WINDOWS * far_mean
    extra_near_writes = NEAR_WINDOWS * OLD_BATHS * (1 - NOMINAL_EARLY) / RANKS

    results = []
    for near, far, (old_fresh, old_writes, old_miss) in PLANS:
        assert near[0] - far[0] == COUNT_DIFFERENCE and far[0] > OLD_BATHS
        near_miss, near_null = anchor_test(near)
        far_miss, far_null = anchor_test(far)
        miss = NEAR_WINDOWS * near_miss + FAR_WINDOWS * far_miss
        assert miss < old_miss
        conditional = 1 - miss / SHORT_POWER - CAP_MISS_UPPER
        jointly = SHORT_POWER - miss - CAP_MISS_UPPER
        fresh = ceil(far[0] - far_mean + COUNT_DIFFERENCE * spare_shortfall)
        full = FULL_WRITES * fresh
        writes = ceil(full + guaranteed_old_writes + extra_near_writes)
        conditional_writes = ceil(full + guaranteed_old_writes + extra_near_writes / SHORT_POWER)
        assert fresh < old_fresh and writes < old_writes and conditional_writes < old_writes
        results.append({
            "near_anchor": near,
            "near_null_tail_uppers": near_null,
            "far_anchor": far,
            "far_null_tail_uppers": far_null,
            "suffix_nominal_miss_upper_without_cap": rounded_bound(miss, upwards=True),
            "conditional_certificate_probability_lower": rounded_bound(conditional),
            "joint_certificate_probability_lower": rounded_bound(jointly),
            "expected_new_bath_preparations_upper": fresh,
            "new_bath_preparation_cap": far[0] - FAR_COUNT_MIN,
            "expected_additional_writes_upper": writes,
            "conditional_expected_additional_writes_upper": conditional_writes,
            "reduction_in_new_bath_expectation_budget": old_fresh - fresh,
            "reduction_in_expected_write_budget": old_writes - writes,
        })
    return {
        "reserved_near_count_mean": str(near_mean),
        "reserved_far_count_mean": str(far_mean),
        "cap_shortfall_probability_upper": rounded_bound(far_shortfall + spare_shortfall, upwards=True),
        "expected_old_extra_near_writes": str(extra_near_writes),
        "plans": results,
    }


def check_reference(path):
    v = json.loads(path.read_text(encoding="utf-8"))
    assert F(v["x_lag_2_conditional_success_difference_interval"][0]) > F("0.32827")
    assert F(v["z_lag_1_conditional_success_difference_interval"][1]) < F("-0.03193")
    previous_plans = v["uniform_retention_plans"]
    assert len(previous_plans) == len(PLANS)
    for plan, (_, _, (fresh, writes, _)) in zip(previous_plans, PLANS):
        assert (plan["expected_new_baths_upper"], plan["total_expected_additional_writes_upper"]) == (fresh, writes)


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--reference", type=Path, help="Pinned PR #218 budget archive")
    options = parser.parse_args()
    if options.reference:
        check_reference(options.reference)
    result = {
        "source": "PR218@85ed9d9a0bd9fa0254213bcefebce1bf3d385330",
        "evidence": "exact survival-mask identities, directed binomial enclosures and resource inequalities",
        "whole_prefix_false_acceptance_limit": str(ALPHA),
        "finite_checks": check_labels_and_moments(),
        "nominal_variance_savings": variance_savings(),
        "budgets": budget_plans(),
    }
    out = Path(__file__).with_name("u1-staged-suffix-audit-check-20261204.json")
    out.write_text(json.dumps(result, indent=2) + "\n", encoding="utf-8")
    for plan in result["budgets"]["plans"]:
        print(f"far n={plan['far_anchor'][0]:,}, fresh mean <= {plan['expected_new_bath_preparations_upper']:,}, "
              f"write mean <= {plan['expected_additional_writes_upper']:,}, "
              f"conditional pass >= {plan['conditional_certificate_probability_lower']}")
    print(result["nominal_variance_savings"])
    print(result["finite_checks"])


if __name__ == "__main__":
    main()
