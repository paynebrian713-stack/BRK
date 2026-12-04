"""Verify the nominal signed slot-product bound and reoptimize BL-01 budgets."""

import argparse
import hashlib
import json
from fractions import Fraction as F
from math import ceil
from pathlib import Path

import verify_u1_retention_depth_optimization as grid


H, KAPPA, A, GAMMA = F(7, 8), F(29, 32), F(1, 2), F(3, 4)
X_MAX = F("0.0015629") / F("0.08999")
K1, K2, K3, K23 = (F(s) for s in ("0.0184", "0.00186", "0.00037", "0.00192"))
W_BOUND, V_BOUND = F(32, 79), F(28, 79)
LATE_RATE = F("0.5005874")
NOMINAL = (F(69, 128), LATE_RATE)
SHORT_POWER = F("0.999999999")
SHORT_COUNTS = (664_739, 615_140)
PREVIOUS_CONDITIONAL_MISS = F("0.047020207305")
PREVIOUS_JOINT_MISS = F("0.009586857056")
COMBINED_MISS = F("0.04896")
MIN_BASE, MAX_BASE = 200_000, 600_000


def decimal_interval(low, high):
    return [grid.decimal_floor(low), grid.decimal_floor(F(ceil(high * grid.TAIL_UNIT), grid.TAIL_UNIT))]


def exp_bounds(x, terms=35):
    assert 0 < x < terms + 2
    term = total = F(1)
    for k in range(1, terms + 1):
        term *= x / k
        total += term
    return total, total + term * x / (terms + 1) / (1 - x / (terms + 2))


def signed_certificate():
    eig = 1 - F(8, 3) * X_MAX
    pair_y = F("0.00175")
    assert F("0.00015717") / F("0.09") < pair_y
    assert K1**2 * F(15, 16) * eig > X_MAX**2
    assert K2**2 * F(15, 16) * eig > pair_y**2
    assert K3**2 * F(15, 16) * eig > (X_MAX / 50)**2
    assert K23**2 * (1 - X_MAX) > K2**2 + K3**2

    e_lo, e_hi = exp_bounds(F(1))
    inv_e_lo, inv_e_hi = F("0.36787"), F("0.36789")
    assert inv_e_lo < 1 / e_hi < 1 / e_lo < inv_e_hi
    e2_lo, e2_hi = exp_bounds(F(2))
    pulse = F(2, 3 * 2**50)
    assert (1 - 1 / e2_lo) / 8 - pulse > F("0.108")
    assert (1 - 1 / e2_hi) / 8 + pulse < F("0.109") < F(1, 9)

    r1_low = F("0.00153298") / F("0.09063")
    b_lower = inv_e_lo * r1_low / 4 - pulse
    b_upper = inv_e_hi * X_MAX / (4 * (1 - X_MAX**2 / 6)) + pulse
    c_lower = 1 - F(7, 13) * F("0.109")
    c_upper = 1 - F("0.108") / 2
    c_deviation = F(1, 14)
    old_source = A * H**2 * W_BOUND * (K3 * F(1, 4) + K23 * F(3, 8) * c_deviation)
    j_norm = KAPPA * F(3, 8) * V_BOUND / (1 - KAPPA * A)
    carried_covariance = KAPPA * A * K1**2 * c_deviation * j_norm

    drift_lower = KAPPA * H * (GAMMA**2 * b_lower - old_source) - carried_covariance
    drift_upper = KAPPA * H * (GAMMA**2 * b_upper + old_source) + carried_covariance
    memory_low, memory_high = KAPPA * A * c_lower, KAPPA * A * c_upper
    assert drift_lower > 0 and 0 < memory_low <= memory_high < 1
    means = []
    for j in range(18):
        lower = drift_lower * (1 - memory_low**j) / (1 - memory_low)
        upper = drift_upper * (1 - memory_high**j) / (1 - memory_high)
        means.append({"write_index": j, "minus_product_mean": decimal_interval(lower, upper),
                      "slot_product_success_probability": decimal_interval((1 + lower) / 2, (1 + upper) / 2)})
    late_lower = drift_lower * (1 - memory_low**17) / (1 - memory_low)
    late_upper = drift_upper / (1 - memory_high)
    assert (1 + late_lower) / 2 > LATE_RATE
    assert (1 + late_upper) / 2 < F("0.5006412")
    return {
        "absolute_old_source_error_upper": decimal_interval(F(0), old_source)[1],
        "absolute_carried_covariance_error_upper": decimal_interval(F(0), carried_covariance)[1],
        "positive_signed_drift_magnitude_interval": decimal_interval(drift_lower, drift_upper),
        "mean_carry_factor_interval": decimal_interval(memory_low, memory_high),
        "writes_0_to_17": means,
        "minus_product_mean_lower_from_write_17": grid.decimal_floor(late_lower),
        "minus_product_mean_upper_from_write_17": decimal_interval(late_lower, late_upper)[1],
        "late_probability_for_budgets": str(LATE_RATE),
    }


def short_power_bound():
    misses = [grid.miss_enclosure(grid.OLD_BATHS, k, q)[1]
              for k, q in zip(SHORT_COUNTS, (NOMINAL[0], F(1, 2)))]
    failure = 17 * sum(misses)
    assert 1 - failure > SHORT_POWER
    assert 1 - COMBINED_MISS / SHORT_POWER - grid.CAP_FAILURE > F("0.950934186905544")
    assert SHORT_POWER - COMBINED_MISS - grid.CAP_FAILURE > F("0.950494053917262")
    return grid.decimal_floor(1 - failure)


def fresh_budget_model():
    rho = F(grid.FAR_RANK, grid.RANKS)
    mean = grid.FAR_OLD_MEAN
    mode, left, _, _, _, total_low, _ = grid.enclosure(grid.OLD_BATHS - 1, rho)
    assert mode == mean and left[0] == (grid.MASS_UNIT, grid.MASS_UNIT)
    # E[(mean-U)+] = mean*(1-rho)*P(Bin(M-1,rho)=mean-1).
    mean_deficit = mean * (1 - rho) * F(left[0][1], total_low)
    tail = grid.exp_neg_upper(F(2 * grid.BUFFER**2, grid.OLD_BATHS))
    assert 2 * tail < grid.CAP_FAILURE
    dkw_expected = F(grid.OLD_BATHS, 2 * grid.BUFFER) * tail
    one_sided_expected = F(grid.OLD_BATHS, 4 * grid.BUFFER) * tail
    assert dkw_expected + one_sided_expected < 1
    mean_count = ceil(mean_deficit + dkw_expected)

    def fresh(n):
        cap = max(0, n - mean + grid.BUFFER)
        if cap == 0:
            return 0, 0
        if n == mean:
            return mean_count, cap
        assert n >= mean + grid.BUFFER
        return n - mean + 1, cap

    return fresh, grid.decimal_floor(F(ceil(2 * tail * grid.TAIL_UNIT), grid.TAIL_UNIT))


def table_row(n):
    cuts = tuple(grid.certified_cut(n, p) for p in grid.P0)
    edges = [grid.miss_enclosure(n, k, q) for k, q in zip(cuts, NOMINAL)]
    low = sum(v[0] for v in edges) * grid.TAIL_UNIT
    high = sum(v[1] for v in edges) * grid.TAIL_UNIT
    return cuts, low.numerator // low.denominator, ceil(high)


def optimize(rows, w, far, fresh, max_base=MAX_BASE):
    remaining = grid.WINDOWS - far
    limit = int(w * grid.TAIL_UNIT)

    def base(n):
        return grid.WINDOWS * grid.FAR_OLD_MEAN + grid.FULL_WRITES * fresh(n)[0]

    def budget(n, profile):
        return base(n) + grid.STEP * sum(level * windows for level, windows in profile)

    contenders = []
    candidates = []
    for n in range(MIN_BASE, max_base + grid.STEP, grid.STEP):
        cells = [rows[grid.sample_count(n, level)] for level in range(grid.MAX_LEVEL + 1)]
        lo = [v[1] for v in cells]
        hi = [v[2] for v in cells]
        relaxed = grid.relaxation(lo, remaining, limit - far * lo[0])
        if relaxed is None:
            continue
        j, k, tally = relaxed
        bound = base(n) + grid.STEP * ceil(remaining * j + (k - j) * tally)
        contenders.append((bound, n, relaxed, lo, hi))
        feasible = grid.relaxation(hi, remaining, limit - far * hi[0])
        if feasible is not None:
            candidates.append((n, grid.rounded_profile(feasible, far, remaining)))
    if not candidates:
        assert not contenders
        return None

    best = min(candidates, key=lambda choice: (budget(*choice), fresh(choice[0])[0], len(choice[1])))
    unresolved = []
    dynamic_rows = 0
    for bound, n, relaxed, lo, hi in sorted(contenders, key=lambda row: row[:2]):
        if bound >= budget(*best):
            break
        dynamic_rows += 1
        max_index = (budget(*best) - 1 - base(n)) // grid.STEP
        lower_limit = limit - far * lo[0]
        allowed = grid.candidate_levels(lo, relaxed, remaining, lower_limit, max_index)
        lower_plan = grid.exact_profile(lo, allowed, remaining, lower_limit, max_index, far)
        if lower_plan is None:
            continue
        upper_plan = grid.exact_profile(hi, allowed, remaining, limit - far * hi[0], max_index, far)
        if upper_plan is not None:
            best = n, upper_plan
        unresolved.append(budget(n, lower_plan))

    n, profile = best
    lower_budget = min([budget(*best), *unresolved])
    certificates = []
    first = 17
    miss = F(0)
    for level, windows in profile:
        count = grid.sample_count(n, level)
        cuts, _, miss_upper = rows[count]
        certificates.append({"first_write": first, "last_write": first + windows - 1,
                             "old_rank_cut": grid.FAR_RANK + level, "baths_at_terminal": count,
                             "success_count_thresholds": cuts})
        miss += F(windows * miss_upper, grid.TAIL_UNIT)
        first += windows
    assert first == 65 and miss <= w
    new_mean, new_cap = fresh(n)
    return {
        "minimum_far_rate_windows": far,
        "forced_zero_new_baths": max_base == grid.FAR_OLD_MEAN - grid.BUFFER,
        "budget_lower_on_grid": lower_budget,
        "expected_writes_upper": budget(n, profile),
        "row_count_checked_with_dynamic_programming": dynamic_rows,
        "groups": certificates,
        "far_terminal_baths": n,
        "expected_new_baths_upper": new_mean,
        "new_bath_cap": new_cap,
        "nominal_suffix_failure_upper": decimal_interval(F(0), miss)[1],
        "conditional_pass_probability_lower": grid.decimal_floor(1 - miss / SHORT_POWER - grid.CAP_FAILURE),
        "joint_pass_probability_lower": grid.decimal_floor(SHORT_POWER - miss - grid.CAP_FAILURE),
    }


def verify_previous(path):
    data = json.loads(path.read_text(encoding="utf-8"))
    assert data["far_rank"] == grid.FAR_RANK and data["rank_grid_size"] == grid.RANKS
    prior = data["grid_results"]
    assert len(prior) == 2
    targets = (PREVIOUS_CONDITIONAL_MISS, PREVIOUS_JOINT_MISS)
    for row, budget in zip(prior, targets):
        assert F(row["suffix_failure_target"]) == budget
    for case in prior[0]["scenarios"]:
        rates = case["best_plan"]
        assert 1 - COMBINED_MISS / SHORT_POWER - grid.CAP_FAILURE > F(rates["nominal_conditional_power_lower"])
    for case in prior[1]["scenarios"]:
        assert SHORT_POWER - COMBINED_MISS - grid.CAP_FAILURE > F(case["best_plan"]["nominal_joint_power_lower"])


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--reference", type=Path, help="Pinned PR #220 budget archive")
    args = parser.parse_args()
    if args.reference:
        verify_previous(args.reference)
    signed = signed_certificate()
    p_short = short_power_bound()
    fresh, shortfall = fresh_budget_model()
    stop = MAX_BASE + grid.MAX_LEVEL * grid.STEP - grid.BUFFER
    rows = {n: table_row(n) for n in range(MIN_BASE, stop + grid.STEP, grid.STEP)}
    relaxed = rows[MIN_BASE][0][0] - 1
    below_min, _ = grid.miss_enclosure(MIN_BASE, relaxed, NOMINAL[0])
    assert below_min > F("0.1") > COMBINED_MISS

    results = {}
    for label, w in (("combined_previous_power_targets", COMBINED_MISS),
                     ("unchanged_previous_conditional_suffix_budget", PREVIOUS_CONDITIONAL_MISS),
                     ("unchanged_previous_joint_suffix_budget", PREVIOUS_JOINT_MISS)):
        plans = []
        for far in (16, 1):
            plan = optimize(rows, w, far, fresh)
            assert plan is not None
            assert plan["expected_writes_upper"] < grid.WINDOWS * grid.FAR_OLD_MEAN + grid.FULL_WRITES * fresh(MAX_BASE)[0]
            plans.append(plan)
            print(f"{label}, far >= {far}: "
                  f"budget {plan['budget_lower_on_grid']:,} to {plan['expected_writes_upper']:,}, "
                  f"new <= {plan['expected_new_baths_upper']:,}, cap {plan['new_bath_cap']:,}")
        results[label] = {"suffix_failure_target": str(w), "plans": plans}

    zero = optimize(rows, COMBINED_MISS, 1, fresh, max_base=grid.FAR_OLD_MEAN - grid.BUFFER)
    assert zero is not None and zero["new_bath_cap"] == 0
    assert optimize(rows, COMBINED_MISS, 16, fresh, max_base=grid.FAR_OLD_MEAN - grid.BUFFER) is None
    print(f"Zero new preparations: budget {zero['expected_writes_upper']:,}, "
          f"conditional pass >= {zero['conditional_pass_probability_lower']}")

    output = {
        "source": "PR220@afd5cd09b4cf555d036946b7c74c808ebc370beb",
        "evidence": "analytic signed recurrences, exact inequalities, directed binomial enclosures and grid search",
        "false_prefix_acceptance_limit": "0.01",
        "signed_product": signed,
        "short_certificate_probability_lower": p_short,
        "simultaneous_count_shortfall_upper": shortfall,
        "sample_grid_nodes": len(rows),
        "tail_table_sha256": hashlib.sha256(json.dumps(rows, separators=(",", ":")).encode("ascii")).hexdigest(),
        "reoptimized_budgets": results,
        "zero_new_baths_plan": zero,
    }
    path = Path(__file__).with_name("u1-signed-product-budget-check-20261204.json")
    path.write_text(json.dumps(output, indent=2) + "\n", encoding="utf-8")


if __name__ == "__main__":
    main()
