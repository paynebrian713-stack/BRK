"""Certify a write floor and find feasible profiles on the 500-bath grid."""

import argparse
import json
from collections import Counter
from fractions import Fraction
from itertools import combinations_with_replacement
from math import ceil, floor, isqrt
from pathlib import Path

from verify_u1_recalibrated_quota_budget import (
    FIRST_DEEP, FREE_M, LIMIT, UNIT, WINDOWS, calendar_for, decimal, divide_up,
    full_resource_check, plan_for, scheduled_loss, short_bound, solve_row,
    terminal_data, transitions,
)


HERE = Path(__file__).resolve().parent
STEP = 500
FREE_LEVELS = range(452_500, 470_001, STEP)
FIXED_LEVELS = range(462_500, 490_001, STEP)
FIXED_M_DELTAS = (-8000, 0, 8000)
FAR_LEVEL_DELTAS = (-2500, 0, 2500)


def safe_credits(row):
    _, x, z, x_self, z_self = row
    return max(x_self, divide_up(x * x, UNIT)), max(z_self, divide_up(z * z, UNIT))


def averaged_risk(data, levels, far_n, far, window_count=WINDOWS):
    credits = {n: safe_credits(v) for n, v in data.items()}
    options = []
    for j in range(window_count):
        degree_x = int(j >= 2) + int(j + 2 < window_count)
        degree_z = int(j >= 1) + int(j + 1 < window_count)
        allowed = levels if j < window_count - far else (far_n,)
        options.append(tuple((n, 2 * data[n][0] - degree_x * credits[n][0] - degree_z * credits[n][1])
                             for n in allowed))
    return tuple(options)


def support_breaks(rows):
    """Nonnegative change points of the minimum of n + penalty * risk."""
    by_risk = {}
    for n, risk in rows:
        by_risk[risk] = min(n, by_risk.get(risk, n))
    hull = []
    for risk in sorted(by_risk, reverse=True):
        n = by_risk[risk]
        while hull:
            old_price, old_n, old_risk = hull[-1]
            price = Fraction(n - old_n, old_risk - risk)
            if price > old_price:
                break
            hull.pop()
        else:
            price = Fraction(0)
        hull.append((price, n, risk))
    return {price for price, _, _ in hull}


def dual_floor(options, risk_budget):
    """Lower bound on the suffix write sum with all nonincreasing constraints relaxed."""
    multiplicities = Counter(options)
    if sum(count * min(r for _, r in choices) for choices, count in multiplicities.items()) > 2 * risk_budget:
        return None
    prices = set().union(*(support_breaks(choices) for choices in multiplicities))
    best = None
    for price in sorted(prices):
        a, b = price.numerator, price.denominator
        by_group = {choices: min(b * n + a * r for n, r in choices) for choices in multiplicities}
        value = Fraction(sum(count * by_group[choices] for choices, count in multiplicities.items())
                         - 2 * risk_budget * a, b)
        if best is None or value > best[0]:
            best = value, price, by_group
    return best


def eligible_levels(options, flexible_count, bound, quota_cap):
    lower, price, group_min = bound
    slack = (quota_cap - lower) * price.denominator
    return tuple(sorted({n for rows in options[:flexible_count] for n, risk in rows
                         if price.denominator * n + price.numerator * risk - group_min[rows] <= slack}))


def profile_from(plan):
    return tuple(g["terminal_baths"] for g in plan["groups"] for _ in range(g["first_write"], g["last_write"] + 1))


def phase_grid(far, coarse):
    if far == 0:
        return [(m, 0) for m in FREE_M]
    initial = coarse["initial_baths"]
    far_n = coarse["post_short_new_baths_cap"] + 5 * initial // 16
    return [(m, far_n + delta - 5 * m // 16) for d in FIXED_M_DELTAS
            for m in (initial + d,) for delta in FAR_LEVEL_DELTAS]


def solve_grid(old, archived, coarse, conditional=None):
    far = old["minimum_far_windows"]
    coarse_plan = (coarse.get("conditional_preserving_alternative", coarse) if conditional is not None
                   else coarse)["solution"]
    incumbent = coarse_plan["max_total_writes"]
    reference = calendar_for(old["plan"], archived)
    ci, cf, cp = coarse_plan["initial_baths"], coarse_plan["post_short_new_baths_cap"], profile_from(coarse_plan)
    best_short = short_bound(reference, ci)
    best_tail = scheduled_loss(cp, transitions(terminal_data(reference, cf, set(cp))))
    assert best_short + best_tail <= LIMIT
    if conditional is not None:
        assert best_tail <= floor((1 - conditional) * (UNIT - best_short))
    best = ci, cf, cp, best_short, best_tail
    rows = []
    for initial, added in phase_grid(far, coarse["solution"]):
        far_n = 5 * initial // 16 + added if far else 0
        levels = tuple(n for n in (FIXED_LEVELS if far else FREE_LEVELS)
                       if max(added, far_n) <= n <= initial + added)
        queue_cost = FIRST_DEEP * (initial + added)
        short = short_bound(reference, initial)
        budget = LIMIT - short
        if conditional is not None:
            budget = min(budget, floor((1 - conditional) * (UNIT - short)))
        row = {"initial_baths": initial, "new_baths": added, "flexible_levels": len(levels)}
        data = terminal_data(reference, added, set(levels) | ({far_n} if far else set()))
        options = averaged_risk(data, levels, far_n, far)
        bound = dual_floor(options, budget)
        if bound is None:
            row["relaxation"] = "infeasible"
        else:
            suffix_bound, price, _ = bound
            total_bound = queue_cost + STEP * ceil(suffix_bound / STEP)
            row.update({"write_floor": total_bound, "suffix_floor_exact": str(suffix_bound),
                        "multiplier_per_integer_failure_unit": str(price)})
            quota_cap = incumbent - queue_cost - 1
            if total_bound < incumbent:
                keep = eligible_levels(options, WINDOWS - far, bound, quota_cap)
                row["flexible_levels_after_filter"] = len(keep)
                if keep:
                    terms = transitions({n: data[n] for n in set(keep) | ({far_n} if far else set())})
                    exact = solve_row(keep, far, far_n, terms, budget, quota_cap)
                    if exact:
                        cost, tail, profile = exact
                        assert cost + queue_cost >= total_bound
                        incumbent = cost + queue_cost
                        best = initial, added, profile, short, tail
                        row["exact_feasible_writes"] = incumbent
        rows.append(row)

    m, f, profile, short, tail = best
    plan = plan_for(m, f, profile)
    assert (m, f) in phase_grid(far, coarse["solution"])
    assert sum(day["last_write"] - day["first_write"] + 1 for day in plan["groups"]) == WINDOWS
    assert all(n % STEP == 0 for n in profile)
    assert incumbent == plan["max_total_writes"]
    assert short + tail <= LIMIT
    if conditional is not None:
        assert tail <= floor((1 - conditional) * (UNIT - short))
    floor_all = min(row["write_floor"] for row in rows if "write_floor" in row)
    assert floor_all <= incumbent
    return {"minimum_far_windows": far, "coarse_writes": coarse_plan["max_total_writes"],
            "relaxed_floor": floor_all, "floor_gap": incumbent - floor_all,
            "exact_fine_minimum": incumbent,
            "nominal_joint_pass_lower": decimal(UNIT - short - tail),
            "nominal_extension_given_short_pass_lower": decimal(UNIT - divide_up(tail * UNIT, UNIT - short)),
            "plan": plan, "resource_check": full_resource_check(plan, reference), "rows": rows}


def cross_checks():
    # Taking two rounded-down squares can fail even though the exact AM–GM inequality holds.
    a = isqrt(19 * UNIT // 10)
    b = isqrt(22 * UNIT // 10)
    assert 2 * (a * b // UNIT) > a * a // UNIT + b * b // UNIT
    assert 2 * (a * b // UNIT) <= divide_up(a * a, UNIT) + divide_up(b * b, UNIT)
    examples = {1: (19, a, 0, a * a // UNIT, 0), 2: (15, b, 0, b * b // UNIT, 0),
                3: (14, a, b, 4, b * b // UNIT)}
    terms = transitions(examples)
    options = averaged_risk(examples, tuple(examples), 1, 1, window_count=4)
    cases = [tuple(reversed(p)) for p in combinations_with_replacement(examples, 4) if p[0] == 1]
    for p in cases:
        proxy = sum(dict(opts)[n] for opts, n in zip(options, p))
        assert proxy <= 2 * scheduled_loss(p, terms)
    for budget in range(45, 80):
        feasible = [p for p in cases if scheduled_loss(p, terms) <= budget]
        bound = dual_floor(options, budget)
        if feasible:
            assert bound is not None and bound[0] <= min(map(sum, feasible))
            for cap in range(4, 11):
                kept = eligible_levels(options, 3, bound, cap)
                assert all(set(p[:-1]) <= set(kept) for p in feasible if sum(p) <= cap)
    return len(cases)


def main():
    parser = argparse.ArgumentParser()
    parser.add_argument("--coarse", type=Path, default=HERE / "u1-recalibrated-quota-budget-check-20261204.json")
    parser.add_argument("--joint", type=Path, default=HERE / "u1-joint-window-budget-check-20261204.json")
    parser.add_argument("--original", type=Path, default=HERE / "u1-short-cohort-retention-budget-check-20261204.json")
    args = parser.parse_args()
    coarse = json.loads(args.coarse.read_text(encoding="utf-8"))
    joint = json.loads(args.joint.read_text(encoding="utf-8"))
    original = json.loads(args.original.read_text(encoding="utf-8"))
    by_far = lambda source: {s["minimum_far_windows"]: s for s in source["scenarios"]}
    base, history, past = map(by_far, (original, joint, coarse))
    result = {"source": "PR229@5d5fa783148536d14c4802457a65339e57d81e75",
              "suffix_step": STEP, "test_profiles": cross_checks(), "scenarios": []}
    for far in (0, 16, 1):
        case = solve_grid(base[far], history[far], past[far])
        conditional = base[far]["plan"]["nominal_extension_given_short_pass_lower"]
        case["pr224_conditional_reference"] = conditional
        if Fraction(case["nominal_extension_given_short_pass_lower"]) < Fraction(conditional):
            case["conditional_preserving"] = solve_grid(base[far], history[far], past[far], Fraction(conditional))
        result["scenarios"].append(case)
    print(json.dumps(result, indent=2))


if __name__ == "__main__":
    main()
