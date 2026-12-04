"""Check randomized continuation arithmetic for the BL-01 two-moment audit."""

import argparse
import json
from fractions import Fraction
from math import ceil, comb
from pathlib import Path


ALPHA = Fraction(1, 100)
RESERVE = Fraction(1, 10_000)
TAIL_SCALE = Fraction(11, 9)
TAIL_CEILING = Fraction(81, 10_000)
FLOOR = Fraction(1, 4)
BOOST = Fraction(1, 8)
CENTER = Fraction(1, 2)
P0 = (Fraction("0.535"), Fraction("0.495"))
P1 = (Fraction(69, 128), Fraction(9947, 20_000))

OLD_BATHS = 1_240_000
SHORT_WRITES, LONG_WRITES = 17, 65
SHORT_POWER = Fraction("0.960178406768")
REQUIRED_OLD_CORE = 307_600
CAP_SHORTFALL = Fraction(1, 10_000)

# (accepted samples, count for X, count for Z, suffix miss upper) from PR #216.
PLANS = (
    (1_370_000, 734_355, 679_558, Fraction("0.047036377145")),
    (1_600_000, 857_518, 793_522, Fraction("0.009623183008")),
)


def ratio_bound(value, precision=12, *, upwards=False):
    factor = 10**precision
    whole, remainder = divmod(factor * value.numerator, value.denominator)
    if upwards and remainder:
        whole += 1
    return f"{whole // factor}.{whole % factor:0{precision}d}"


def propensity(early):
    return FLOOR + BOOST * early


def correction(retained, bit, chance):
    return CENTER + retained * (bit - CENTER) / chance


def profile(p):
    # Early A has rate .54 and late D=1 implies A=1 in the toy profile.
    early_p = Fraction("0.54")
    for early, bit, mass in ((1, 1, p), (1, 0, early_p - p), (0, 0, 1 - early_p)):
        for draw in range(8):
            core = int(draw < 2)
            retained = int(Fraction(draw, 8) < propensity(early))
            yield early, bit, core, retained, mass / 8


def small_tail(trials, threshold, p):
    return sum(comb(trials, k) * p**k * (1 - p)**(trials - k)
               for k in range(max(0, threshold), trials + 1))


def check_toy_laws(precision_weight):
    p0, q = P0[0], P1[0]
    gain = precision_weight * (q - p0) / (p0 * (1 - p0))
    cap, cutoff = 13, 12
    assert small_tail(cap, cutoff, p0) <= TAIL_CEILING
    tested_states = 0
    for p in (Fraction("0.53"), p0):
        cells = tuple(profile(p))
        assert sum(cell[-1] for cell in cells) == 1
        mean = sum(correction(i, d, propensity(a)) * mass for a, d, _, i, mass in cells)
        core_success = sum(mass * j * d for _, d, j, _, mass in cells)
        core_probability = sum(mass * j for _, _, j, _, mass in cells)
        assert core_probability == FLOOR and core_success == p * FLOOR
        assert mean == p
        retained_naive = (
            sum(mass * i * d for _, d, _, i, mass in cells)
            / sum(mass * i for _, _, _, i, mass in cells)
        )
        assert retained_naive > p0
        variance = sum((correction(i, d, propensity(a)) - mean)**2 * mass
                       for a, d, _, i, mass in cells)
        expected_inverse = sum(mass / propensity(a) for a, _, _, _, mass in cells)
        assert variance == p * (1 - p) + (expected_inverse - 1) / 4
        factors = [1 + gain * (correction(i, d, propensity(a)) - p0) for a, d, _, i, _ in cells]
        assert min(factors) > 0
        assert sum(factor * cell[-1] for factor, cell in zip(factors, cells)) == 1 + gain * (p - p0)

        for m in range(cap):
            for k in range(m + 1):
                current = small_tail(cap - m, cutoff - k, p0)
                future = sum(mass * small_tail(cap - m - core, cutoff - k - core * d, p0)
                             for _, d, core, _, mass in cells)
                assert future == current if p == p0 else future <= current
                tested_states += 1

    toy = tuple(profile(Fraction("0.53")))
    naive = (sum(mass * i * d for _, d, _, i, mass in toy)
             / sum(mass * i for _, _, _, i, mass in toy))
    assert naive == Fraction(159, 254)
    # With zero retention when A=1, both laws have the same observed tail data.
    observed_rate = Fraction("0.53")
    assert (observed_rate + Fraction("0.49")) / 2 < p0 < (observed_rate + Fraction("0.55")) / 2
    return {
        "true_late_probability": "0.53",
        "naive_retained_success_probability": str(naive),
        "corrected_late_mean": "0.53",
        "conditional_tail_states_exactly_checked": tested_states,
    }


def exp_neg_bound(value):
    lower_exp = term = Fraction(1)
    for n in range(1, 61):
        term *= value / n
        lower_exp += term
    return 1 / lower_exp


def check_plan_budgets():
    assert TAIL_SCALE * TAIL_CEILING + RESERVE == ALPHA
    nominal_early = P1[0]
    retention_rate = (1 - nominal_early) * propensity(0) + nominal_early * propensity(1)
    inverse = (1 - nominal_early) / propensity(0) + nominal_early / propensity(1)
    precision_weight = 1 / inverse
    assert retention_rate == Fraction(325, 1024)
    assert precision_weight == Fraction(32, 105) < retention_rate

    expected_core = OLD_BATHS * FLOOR
    exponent = 2 * (expected_core - REQUIRED_OLD_CORE)**2 / OLD_BATHS
    cap_bound = exp_neg_bound(exponent)
    assert exponent == Fraction(288, 31) and cap_bound < CAP_SHORTFALL
    old_suffix_cost = (LONG_WRITES - SHORT_WRITES) * OLD_BATHS * retention_rate

    plans = []
    for required, mixed, slot, suffix_miss in PLANS:
        fresh = required - expected_core
        conditional = 1 - suffix_miss / SHORT_POWER - CAP_SHORTFALL
        joint = SHORT_POWER - suffix_miss - CAP_SHORTFALL
        expected_writes = old_suffix_cost + fresh * LONG_WRITES
        conditional_writes = ceil(old_suffix_cost / SHORT_POWER + fresh * LONG_WRITES)
        assert fresh.denominator == expected_writes.denominator == 1
        assert conditional > Fraction("0.9509")
        assert conditional_writes < required * LONG_WRITES
        if required == PLANS[-1][0]:
            assert joint > Fraction("0.9504")
        plans.append({
            "required_core_samples": required,
            "counts": (mixed, slot),
            "fresh_bath_hard_cap": required - REQUIRED_OLD_CORE,
            "conditional_expected_fresh_preparations_upper": int(fresh),
            "conditional_pass_probability_lower": ratio_bound(conditional),
            "both_stages_pass_probability_lower": ratio_bound(joint),
            "nominal_expected_additional_writes_upper": int(expected_writes),
            "nominal_conditional_expected_additional_writes_upper": conditional_writes,
            "all_fresh_additional_writes": required * LONG_WRITES,
            "uniform_quarter_expected_additional_writes_upper": int(
                (LONG_WRITES - SHORT_WRITES) * expected_core + fresh * LONG_WRITES),
        })

    max_shortfall = max(p0 - CENTER + 1 / (2 * FLOOR) for p0 in P0)
    max_fresh_gain = max((q - p0) / (p0 * (1 - p0)) for p0, q in zip(P0, P1))
    assert max_fresh_gain * max_shortfall < 1
    return {
        "nominal_retention_fraction": str(retention_rate),
        "expected_old_continuations": ratio_bound(OLD_BATHS * retention_rate),
        "expected_old_core_samples": int(expected_core),
        "old_variance_weight_per_bath": str(precision_weight),
        "old_variance_equivalent_samples_lower_floor": int(OLD_BATHS * precision_weight),
        "old_core_shortfall_probability_upper": ratio_bound(cap_bound, upwards=True),
        "plans": plans,
    }, precision_weight


def check_source_file(path):
    document = json.loads(path.read_text(encoding="utf-8"))
    assert Fraction(document["whole_prefix_false_acceptance_limit"]) == ALPHA
    source = document["extension_plans"]
    assert source["short_bath_preparations"] == OLD_BATHS
    assert source["added_write_windows"] == LONG_WRITES - SHORT_WRITES
    assert source["short_pass_probability_lower"] == ratio_bound(SHORT_POWER)
    actual = tuple((row["samples_per_added_window"], *row["counts"], Fraction(row["suffix_miss_upper"]))
                   for row in source["plans"])
    assert actual == PLANS
    assert all(Fraction(tail) <= TAIL_CEILING for row in source["plans"] for tail in row["null_tail_uppers"])


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--reference", type=Path, help="Pinned PR #216 budget archive")
    options = parser.parse_args()
    if options.reference:
        check_source_file(options.reference)
    budgets, weight = check_plan_budgets()
    output = {
        "evidence": "exact continuation, resource and probability arithmetic using pinned binomial bounds",
        "source": "PR216@1a9f714cb651550ba0ef39aa959021db274bdbdd",
        "whole_prefix_false_acceptance_limit": str(ALPHA),
        "nominal_budgets": budgets,
        "toy_checks": check_toy_laws(weight),
    }
    out = Path(__file__).with_name("u1-random-retention-audit-check-20261204.json")
    out.write_text(json.dumps(output, indent=2) + "\n", encoding="utf-8")
    for plan in budgets["plans"]:
        print(f"{plan['required_core_samples']:,}: conditional pass >= {plan['conditional_pass_probability_lower']}, "
              f"joint pass >= {plan['both_stages_pass_probability_lower']}, "
              f"expected new baths <= {plan['conditional_expected_fresh_preparations_upper']:,}")
    print(output["toy_checks"])


if __name__ == "__main__":
    main()
