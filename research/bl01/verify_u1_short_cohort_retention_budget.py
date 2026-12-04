"""Joint short-cohort and preassigned suffix-quota search for BL-01."""

import argparse
import hashlib
import json
from dataclasses import dataclass
from fractions import Fraction as F
from math import ceil
from pathlib import Path

import verify_u1_retention_depth_optimization as grid


MINIMUM = 200_000
COHORT_STEP = 8_000  # gives an exact 2,500-bath step at far rate 5/16
TOTAL_STEP = 500
SHORT_WRITES = 17
TAIL_WRITES = 48
LONG_WRITES = SHORT_WRITES + TAIL_WRITES
TARGET_FAILURE = F(49, 1000)
P_X, P_Z = F(69, 128), F("0.5005874")
SHORT_Z_GROUPS = ((1, F("0.5")), (1, F("0.5003368")), (1, F("0.5004805")),
                  (3, F("0.5005418")), (11, F("0.5005839")))
PREVIOUS_SHORT_BATHS = 1_240_000
PREVIOUS_SIGNED_WRITES = (22_792_565, 22_003_390, 22_115_000)


@dataclass(frozen=True)
class Cohort:
    old: int
    fresh: int
    least_tail: int
    mandatory_far: int

    @property
    def total(self):
        return self.old + self.fresh

    def base_budget(self):
        return SHORT_WRITES * self.total + TAIL_WRITES * self.least_tail


def anchor(n, short):
    cut_x, cut_z = (grid.certified_cut(n, p) for p in grid.P0)
    x_low, x_high = grid.miss_enclosure(n, cut_x, P_X)
    if short:
        low, high = SHORT_WRITES * x_low, SHORT_WRITES * x_high
        for windows, q in SHORT_Z_GROUPS:
            z_low, z_high = grid.miss_enclosure(n, cut_z, q)
            low += windows * z_low
            high += windows * z_high
    else:
        z_low, z_high = grid.miss_enclosure(n, cut_z, P_Z)
        low, high = x_low + z_low, x_high + z_high
    low *= grid.TAIL_UNIT
    high *= grid.TAIL_UNIT
    return (cut_x, cut_z), low.numerator // low.denominator, ceil(high)


def short_envelopes(rows, maximum):
    by_size = {}
    best_lower = best_upper = None
    for n, (_, lower, upper) in rows.items():
        if best_lower is None or lower < best_lower:
            best_lower = lower
        if best_upper is None or upper < best_upper[0]:
            best_upper = upper, n
        by_size[n] = best_lower, best_upper
    # Both admissible short-anchor grids have sizes divisible by 500.
    result = {}
    last = None
    for n in range(MINIMUM, maximum + 1, TOTAL_STEP):
        last = by_size.get(n, last)
        result[n] = last
    return result


def plan_budget(cohort, profile):
    return cohort.base_budget() + grid.STEP * sum(offset * count for offset, count in profile)


def chosen(rows):
    return min(rows, key=lambda item: (plan_budget(*item), item[0].total, len(item[1])))


def candidates(maximum, cap, far):
    if far == 0:
        # Free far quota. All preparations can be placed in the initial cohort.
        for old in range(MINIMUM, maximum + 1, TOTAL_STEP):
            if SHORT_WRITES * old + TAIL_WRITES * MINIMUM > cap:
                break
            yield Cohort(old, 0, MINIMUM, 0)
    else:
        for old in range(MINIMUM, maximum + 1, COHORT_STEP):
            old_far = 5 * old // 16
            assert old_far % grid.STEP == 0
            start = max(0, MINIMUM - old_far)
            for fresh in range(start, maximum - old + 1, grid.STEP):
                row = Cohort(old, fresh, old_far + fresh, far)
                if row.base_budget() > cap:
                    break
                yield row


def rate_limits(tail_rows, maximum):
    best = {}
    running = grid.TAIL_UNIT
    for n in range(MINIMUM, maximum + 1, TOTAL_STEP):
        if n in tail_rows:
            running = min(running, tail_rows[n][1])
        best[n] = running
    return best


def search(short_rows, tail_rows, short, maximum, seed, far):
    threshold = int(TARGET_FAILURE * grid.TAIL_UNIT)
    budget_cap = plan_budget(*seed)
    remaining = TAIL_WRITES - far
    ceiling = rate_limits(tail_rows, maximum)
    possible = []
    feasible = [seed]
    for cohort in candidates(maximum, budget_cap, far):
        short_lo, (short_hi, _) = short[cohort.old]
        far_lo = tail_rows[cohort.least_tail][1]
        lower_limit = threshold - short_lo - far * far_lo
        if remaining * ceiling[cohort.total] > lower_limit:
            continue
        nodes = [tail_rows[n] for n in range(cohort.least_tail, cohort.total + 1, grid.STEP)]
        below = [cell[1] for cell in nodes]
        lower_relaxation = grid.relaxation(below, remaining, lower_limit)
        if lower_relaxation is None:
            continue
        a, b, move = lower_relaxation
        lower_budget = cohort.base_budget() + grid.STEP * ceil(remaining * a + (b - a) * move)
        if lower_budget > budget_cap:
            continue
        above = [cell[2] for cell in nodes]
        upper_limit = threshold - short_hi - far * above[0]
        possible.append((lower_budget, cohort, below, above, lower_relaxation, lower_limit, upper_limit))
        higher = grid.relaxation(above, remaining, upper_limit)
        if higher is not None:
            profile = grid.rounded_profile(higher, far, remaining)
            feasible.append((cohort, profile))
            budget_cap = min(budget_cap, plan_budget(cohort, profile))

    best = chosen(feasible)
    unresolved = []
    exact_rows = 0
    for bound, cohort, low, high, relaxed, limit_low, limit_high in sorted(possible, key=lambda row: row[0]):
        if bound >= plan_budget(*best):
            break
        exact_rows += 1
        cap_index = (plan_budget(*best) - 1 - cohort.base_budget()) // grid.STEP
        options = grid.candidate_levels(low, relaxed, remaining, limit_low, cap_index)
        cheaper = grid.exact_profile(low, options, remaining, limit_low, cap_index, far)
        if cheaper is None:
            continue
        candidate = grid.exact_profile(high, options, remaining, limit_high, cap_index, far)
        if candidate is not None:
            best = cohort, candidate
        unresolved.append(plan_budget(cohort, cheaper))

    lower = min([plan_budget(*best), *unresolved])
    result = describe(short_rows, tail_rows, short, *best)
    return {"minimum_far_windows": far,
            "grid_write_budget_lower": lower,
            "dynamic_programming_rows": exact_rows,
            "plan": result}


def describe(short_rows, rows, short, cohort, profile):
    short_fail, short_anchor = short[cohort.old][1]
    groups = []
    start = 17
    suffix = 0
    for delta, windows in profile:
        if not windows:
            continue
        n = cohort.least_tail + delta * grid.STEP
        cuts, _, miss = rows[n]
        retained = n - cohort.fresh
        assert 0 <= retained <= cohort.old
        groups.append({"first_write": start, "last_write": start + windows - 1,
                       "old_quota_per_window": retained, "terminal_baths": n,
                       "count_thresholds": cuts, "old_retention_fraction": str(F(retained, cohort.old))})
        suffix += windows * miss
        start += windows
    assert start == LONG_WRITES and short_fail + suffix <= int(TARGET_FAILURE * grid.TAIL_UNIT)
    joint = 1 - F(short_fail + suffix, grid.TAIL_UNIT)
    conditional = 1 - F(suffix, grid.TAIL_UNIT - short_fail)
    return {
        "initial_baths": cohort.old,
        "initial_baths_used_in_short_test": short_anchor,
        "short_count_thresholds": short_rows[short_anchor][0],
        "post_short_new_baths_cap": cohort.fresh,
        "total_bath_preparation_cap": cohort.total,
        "max_total_writes": plan_budget(cohort, profile),
        "nominal_both_pass_probability_lower": grid.decimal_floor(joint),
        "nominal_extension_given_short_pass_lower": grid.decimal_floor(conditional),
        "groups": groups,
    }


def verify_previous(path):
    doc = json.loads(path.read_text(encoding="utf-8"))
    assert F(doc["signed_product"]["late_probability_for_budgets"]) == P_Z
    for row in SHORT_Z_GROUPS:
        assert 0 < row[0] <= SHORT_WRITES
    start = 0
    certificate = doc["signed_product"]["writes_0_to_17"]
    for count, q in SHORT_Z_GROUPS:
        for j in range(start, start + count):
            assert F(certificate[j]["slot_product_success_probability"][0]) >= q
        start += count
    assert start == SHORT_WRITES
    older = doc["reoptimized_budgets"]["combined_previous_power_targets"]["plans"]
    assert tuple(row["expected_writes_upper"] for row in older) + (doc["zero_new_baths_plan"]["expected_writes_upper"],) == PREVIOUS_SIGNED_WRITES


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--reference", type=Path, help="Pinned PR #222 budget archive")
    args = parser.parse_args()
    if args.reference:
        verify_previous(args.reference)

    fixed_seed = (Cohort(480_000, 340_000, 490_000, 16), ((0, TAIL_WRITES),))
    one_seed = (Cohort(480_000, 340_000, 490_000, 1), ((0, TAIL_WRITES),))
    free_seed = (Cohort(500_000, 0, MINIMUM, 0), (((500_000 - MINIMUM) // grid.STEP, TAIL_WRITES),))
    upper_seed_budget = plan_budget(*fixed_seed)
    cheap_bound = (upper_seed_budget - TAIL_WRITES * MINIMUM) // SHORT_WRITES
    tail = {n: anchor(n, short=False) for n in range(MINIMUM, cheap_bound + 1, grid.STEP)}
    low_cut = tail[MINIMUM][0][0] - 1
    low_n_miss, _ = grid.miss_enclosure(MINIMUM, low_cut, P_X)
    assert low_n_miss > F("0.1") > TARGET_FAILURE
    relaxed = grid.relaxation([cell[1] for cell in tail.values()], TAIL_WRITES,
                              int(TARGET_FAILURE * grid.TAIL_UNIT))
    assert relaxed is not None
    a, b, number = relaxed
    minimum_tail_writes = TAIL_WRITES * MINIMUM + grid.STEP * ceil(TAIL_WRITES * a + (b - a) * number)
    maximum = (upper_seed_budget - minimum_tail_writes) // SHORT_WRITES
    possible_short = sorted(set(range(MINIMUM, maximum + 1, grid.STEP)) |
                            set(range(MINIMUM, maximum + 1, COHORT_STEP)))
    short_rows = {n: anchor(n, short=True) for n in possible_short}
    short = short_envelopes(short_rows, maximum)

    results = []
    for far, seed in ((16, fixed_seed), (1, one_seed), (0, free_seed)):
        describe(short_rows, tail, short, *seed)
        result = search(short_rows, tail, short, maximum, seed, far)
        results.append(result)
        plan = result["plan"]
        print(f"minimum fixed-rate far windows {far}: total preparations {plan['total_bath_preparation_cap']:,}, "
              f"grid writes {result['grid_write_budget_lower']:,} to {plan['max_total_writes']:,}, "
              f"joint power >= {plan['nominal_both_pass_probability_lower']}")

    output = {
        "source": "PR222@24bea7056e6d071cd2afe024e542da7befa98ffe",
        "evidence": "preassigned prefix quotas, directed binomial tail enclosures and exact grid search",
        "whole_prefix_false_acceptance_limit": "0.01",
        "joint_power_target": "0.951",
        "upper_cohort_search_bound": maximum,
        "minimum_tail_writes_from_convex_bound": minimum_tail_writes,
        "relaxed_200000_mixed_failure_lower": grid.decimal_floor(low_n_miss),
        "tail_anchor_rows": len(tail),
        "short_anchor_rows": len(short_rows),
        "tail_table_sha256": hashlib.sha256(json.dumps(tail, separators=(",", ":")).encode("ascii")).hexdigest(),
        "short_table_sha256": hashlib.sha256(json.dumps(short_rows, separators=(",", ":")).encode("ascii")).hexdigest(),
        "previous_total_expected_write_budgets": {
            "fixed_16_far": 17 * PREVIOUS_SHORT_BATHS + PREVIOUS_SIGNED_WRITES[0],
            "fixed_one_far": 17 * PREVIOUS_SHORT_BATHS + PREVIOUS_SIGNED_WRITES[1],
            "zero_post_short_baths": 17 * PREVIOUS_SHORT_BATHS + PREVIOUS_SIGNED_WRITES[2],
        },
        "scenarios": results,
    }
    path = Path(__file__).with_name("u1-short-cohort-retention-budget-check-20261204.json")
    path.write_text(json.dumps(output, indent=2) + "\n", encoding="utf-8")


if __name__ == "__main__":
    main()
