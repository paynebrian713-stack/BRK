"""Use the second-order overlap certificate to allocate the free bath quota."""

import argparse
import json
from dataclasses import dataclass
from fractions import Fraction
from functools import lru_cache
from math import ceil, floor
from pathlib import Path

from verify_u1_fine_quota_floor import (
    FREE_LEVELS, STEP, averaged_risk, dual_floor, eligible_levels, profile_from,
)
from verify_u1_recalibrated_quota_budget import (
    FIRST_DEEP, FREE_M, LIMIT, UNIT, WINDOWS, cuts_at, decimal, divide_up, group_plan,
    plan_for, scheduled_loss, short_bound, solve_row, transitions, Calendar,
)
from verify_u1_review_retiming import (
    PRICE, check_schedule, extra_credit, identical_overlap, observed, summary,
)
from verify_u1_joint_window_budget import (
    X_GAP_TWO_CORR_LOWER, Z_NEIGHBOR_LIFT_CORR_LOWER, Z_PASS_UPPER,
)
from verify_u1_sequential_write_depth import P0, QX, SUFFIX_QZ


HERE = Path(__file__).resolve().parent
NEIGHBORHOOD_ROUNDS = 2


@lru_cache(maxsize=None)
def terminal_quadratic(calendar, n):
    counts = calendar.counts(n, 0)
    kx, kz = cuts_at(n)
    x = observed(counts, n, kx, P0[0], QX)
    z = observed(counts, n, kz, P0[1], SUFFIX_QZ)
    lifted = observed(counts, n, kz, P0[1], Z_PASS_UPPER)
    xx = identical_overlap(x.ordinary, n, QX, X_GAP_TWO_CORR_LOWER)
    zz = identical_overlap(lifted.ordinary, n, Z_PASS_UPPER, Z_NEIGHBOR_LIFT_CORR_LOWER)
    return (x.ordinary.upper + z.ordinary.upper, x.ordinary.lower, lifted.ordinary.lower,
            xx + extra_credit(x, n, QX, X_GAP_TWO_CORR_LOWER),
            zz + extra_credit(lifted, n, Z_PASS_UPPER, Z_NEIGHBOR_LIFT_CORR_LOWER))


@dataclass(frozen=True)
class Candidate:
    initial: int
    calendar: Calendar
    profile: tuple

    @property
    def writes(self):
        return FIRST_DEEP * self.initial + sum(self.profile)

    @property
    def looks(self):
        return self.calendar.planned(self.initial, 0)


def tail_limit(s, conditional):
    return min(LIMIT - s, floor((1 - conditional) * (UNIT - s)))


def quota_risk(candidate):
    m, calendar, profile = candidate.initial, candidate.calendar, candidate.profile
    s = short_bound(calendar, m)
    data = {n: terminal_quadratic(calendar, n) for n in set(profile)}
    return s, scheduled_loss(profile, transitions(data))


def scan(template, initial_cap, hard_cap, conditional):
    rows, records = [], []
    calendar = Calendar(template, ())
    for initial in FREE_M:
        if initial > initial_cap:
            continue
        row = {"initial": initial}
        levels = tuple(n for n in FREE_LEVELS if n <= initial)
        data = {n: terminal_quadratic(calendar, n) for n in levels}
        s = short_bound(calendar, initial)
        budget = tail_limit(s, conditional)
        opts = averaged_risk(data, levels, 0, 0)
        bound = dual_floor(opts, budget)
        if bound is not None:
            suffix, price, _ = bound
            fixed = FIRST_DEEP * initial
            row["floor"] = fixed + STEP * ceil(suffix / STEP)
            row["multiplier"] = str(price)
            if row["floor"] <= hard_cap:
                keep = eligible_levels(opts, WINDOWS, bound, hard_cap - fixed)
                row["retained_levels"] = len(keep)
                if keep:
                    terms = transitions({n: data[n] for n in keep})
                    optimum = solve_row(keep, 0, 0, terms, budget, hard_cap - fixed)
                    if optimum is not None:
                        cost, failure, profile = optimum
                        assert failure == scheduled_loss(profile, terms)
                        candidate = Candidate(initial, calendar, profile)
                        assert row["floor"] <= candidate.writes == fixed + cost <= hard_cap
                        row["exact_row_minimum"] = candidate.writes
                        records.append(candidate)
        else:
            row["relaxation"] = "infeasible"
        rows.append(row)
    return rows, records


def quota_moves(candidate, hard_cap):
    """Move a single 500-bath unit between depths or spend/return one unit."""
    profile = candidate.profile
    lo = tuple(i for i, n in enumerate(profile)
               if n > FREE_LEVELS.start and (i == WINDOWS - 1 or n > profile[i + 1]))
    hi = tuple(i for i, n in enumerate(profile)
               if n < candidate.initial and (i == 0 or n < profile[i - 1]))
    for plus in (*hi, -1):
        for minus in (*lo, -1):
            if plus == minus:
                continue
            trial = tuple(n + STEP * ((j == plus) - (j == minus)) for j, n in enumerate(profile))
            if FIRST_DEEP * candidate.initial + sum(trial) <= hard_cap and all(
                    a >= b for a, b in zip(trial, trial[1:])):
                yield Candidate(candidate.initial, candidate.calendar, trial)


@lru_cache(maxsize=None)
def actual_check(candidate):
    p = plan_for(candidate.initial, 0, candidate.profile)
    initial, _, groups = group_plan(p)
    _, value = check_schedule(groups, initial, p, candidate.looks)
    s, h = quota_risk(candidate)
    # This equality binds the fast terminal rows to the full schedule calculation.
    assert value[2] == UNIT - s - h
    assert value[3] == UNIT - divide_up(h * UNIT, UNIT - s)
    return value


def cost(result):
    return result[0] + PRICE * result[1]


def record(candidate):
    return {"plan": plan_for(candidate.initial, 0, candidate.profile),
            "metrics": summary(candidate.looks, actual_check(candidate))}


def economical(candidates, initial_cap, hard_cap, conditional):
    tested = {}

    def assess(neighbors):
        for p in sorted(set(neighbors) - tested.keys(), key=lambda c: (c.initial, c.calendar.old, c.profile)):
            s, h = quota_risk(p)
            tested[p] = actual_check(p) if h <= tail_limit(s, conditional) else None

    def better(c):
        return (cost(tested[c]), c.writes, c.initial, c.calendar.old, c.profile)

    assess(c for c in candidates if c.initial <= initial_cap)
    for _ in range(NEIGHBORHOOD_ROUNDS):
        best = min((c for c, v in tested.items() if v is not None), key=better)
        assess(quota_moves(best, hard_cap))
        if best == min((c for c, v in tested.items() if v is not None), key=better):
            break
    answer = min((c for c, v in tested.items() if v is not None), key=better)
    return answer, len(tested), sum(v is not None for v in tested.values())


def selected(result, field):
    return tuple(result[field]["planned_reviews"][:-1])


def run(retimed, coarse):
    alternative = retimed["cap_preserving"]
    condition = Fraction(coarse["pr224_conditional_reference"])
    plan = alternative["cap_preserving_plan"]
    hard_cap, initial_cap = plan["max_total_writes"], plan["initial_baths"]
    old_looks = tuple(alternative["retimed_choice"]["planned_reviews"])
    ref = Candidate(initial_cap, Calendar(old_looks[:-1], ()), profile_from(plan))
    ref_check = actual_check(ref)
    assert decimal(cost(ref_check)) == alternative["retimed_choice"]["priced_expectation_upper"]
    templates = sorted({old_looks[:-1], selected(retimed["result"], "lowest_cost_degree_two")})
    assert len(templates) == 2
    cases, candidates = [], []
    for template in templates:
        rows, plans = scan(template, initial_cap, hard_cap, condition)
        cases.append({"interior_review_times": template, "rows": rows})
        candidates.extend(plans)
    assert candidates
    lower = min(candidates, key=lambda c: (c.writes, c.initial, cost(actual_check(c))))
    min_m = min(c.initial for c in candidates)
    lower_p, tested, feasible = economical(candidates, initial_cap - STEP, hard_cap, condition)
    return {
        "comparison_price": PRICE, "step": STEP,
        "nominal_joint_target": "0.951", "nominal_conditional_target": str(condition),
        "reference": record(ref),
        "lowest_certified_plan": record(lower),
        "minimum_preparation_within_cap": min_m,
        "minimum_row_floor": min(r["floor"] for case in cases for r in case["rows"] if "floor" in r),
        "selected_lower_preparation_plan": record(lower_p),
        "economic_candidates_tested": tested, "economic_candidates_feasible": feasible,
        "cohort_and_calendar_rows": cases,
    }


def main():
    parser = argparse.ArgumentParser()
    parser.add_argument("--retimed", type=Path, default=HERE / "u1-review-retiming-check-20261205.json")
    parser.add_argument("--coarse", type=Path, default=HERE / "u1-recalibrated-quota-budget-check-20261204.json")
    args = parser.parse_args()
    retimed = json.loads(args.retimed.read_text(encoding="utf-8"))
    coarse = next(x for x in json.loads(args.coarse.read_text(encoding="utf-8"))["scenarios"]
                  if x["minimum_far_windows"] == 0)
    result = {"source": "PR233@64e2c3d8df7f13541d9aed06727c0977d75c27e5", **run(retimed, coarse)}
    print(json.dumps(result, indent=2))


if __name__ == "__main__":
    main()
