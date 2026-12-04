"""Recalibrate BL-01 anchor counts and optimize a nearby quota grid."""

import argparse
import json
from dataclasses import dataclass
from fractions import Fraction
from functools import lru_cache
from itertools import combinations_with_replacement, groupby
from math import floor
from pathlib import Path

from verify_u1_joint_window_budget import (
    FIRST_DEEP, PRICE, X_GAP_TWO_CORR_LOWER, Z_NEIGHBOR_LIFT_CORR_LOWER, Z_PASS_UPPER,
    identical_overlap, make_look, review_intervals, signed_bounds, survival_series,
)
from verify_u1_retention_depth_optimization import certified_cut
from verify_u1_review_schedule_budget import activity
from verify_u1_sequential_write_depth import (
    LAST, P0, QX, SHORT, SUFFIX_QZ, UNIT, decimal, divide_up, group_plan,
)


HERE = Path(__file__).resolve().parent
STEP = 2500
FREE_M = range(460_000, 470_001, 500)
FREE_N = range(452_500, 470_001, STEP)
FIXED_M = range(472_000, 512_001, 8000)
FIXED_F_DELTA = range(-12_500, 7501, STEP)
FIXED_N = range(462_500, 490_001, STEP)
WINDOWS = LAST + 1 - FIRST_DEEP
LIMIT = 49 * UNIT // 1000
INF = 10**30


@dataclass(frozen=True)
class Calendar:
    old: tuple
    fresh: tuple

    def planned(self, initial, added):
        return tuple(sorted({0, initial, initial + added,
                             *(t for t in self.old if t < initial),
                             *(initial + t for t in self.fresh if t < added)}))

    def counts(self, old, added):
        return tuple(sorted({0, old, old + added, *(min(old, t) for t in self.old),
                             *(old + min(added, t) for t in self.fresh)}))


def calendar_for(plan, archived):
    initial = plan["initial_baths"]
    looks = archived["planned_reviews"]
    return Calendar(tuple(t for t in looks if t < initial), tuple(t - initial for t in looks if t > initial))


@lru_cache(maxsize=None)
def cuts_at(n):
    return tuple(certified_cut(n, p) for p in P0)


@lru_cache(maxsize=None)
def window_terminal(counts, qz, adverse):
    n = counts[-1]
    kx, kz = cuts_at(n)
    x = survival_series(counts, n, kx, P0[0], QX)[n]
    z = survival_series(counts, n, kz, P0[1], qz)[n]
    # An adverse marginal supplies overlap lower bounds, whereas qz supplies the failure upper.
    lifted = survival_series(counts, n, kz, P0[1], adverse)[n]
    return (x.upper + z.upper, x.lower, lifted.lower,
            identical_overlap(x, n, QX, X_GAP_TWO_CORR_LOWER),
            identical_overlap(lifted, n, adverse, Z_NEIGHBOR_LIFT_CORR_LOWER))


def short_bound(calendar, initial):
    counts = calendar.counts(initial, 0)
    return sum((last - first + 1) * window_terminal(counts, Fraction(q), Fraction(q))[0]
               for first, last, q in SHORT)


def terminal_data(calendar, added, levels):
    return {n: window_terminal(calendar.counts(n - added, added), SUFFIX_QZ, Z_PASS_UPPER) for n in levels}


def transitions(data):
    terms = {}
    for n, (upper, x, z, xx, zz) in data.items():
        x_edges = {a: xx if a == n else x * row[1] // UNIT for a, row in data.items()}
        z_edges = {b: zz if b == n else z * row[2] // UNIT for b, row in data.items()}
        x_edges[0] = z_edges[0] = 0
        terms[n] = {(a, b): upper - xa - zb
                    for a, xa in x_edges.items() for b, zb in z_edges.items()}
        assert min(terms[n].values()) >= 0
    return terms


def scheduled_loss(profile, terms):
    return sum(terms[n][a, b] for a, b, n in zip((0, 0, *profile), (0, *profile), profile))


def solve_row(levels, far, far_n, terms, risk_cap, quota_cap, window_count=WINDOWS):
    """Find the least sum of terminal quotas below a fixed forest failure bound."""
    if risk_cap < 0:
        return None
    flexible = window_count - far
    steps = [levels] * flexible + [(far_n,)] * far
    cheapest = [0] * (window_count + 1)
    for j in range(window_count - 1, -1, -1):
        cheapest[j] = cheapest[j + 1] + min(steps[j])

    @lru_cache(maxsize=None)
    def minimum_remaining(j, a, b):
        if j == window_count:
            return 0
        return min((terms[n][a, b] + minimum_remaining(j + 1, b, n)
                    for n in steps[j] if not b or n <= b), default=INF)

    if cheapest[0] > quota_cap or minimum_remaining(0, 0, 0) > risk_cap:
        return None

    states = {(0, 0, 0): (0, ())}
    for j, options in enumerate(steps):
        following = {}
        for (a, b, total), (risk, profile) in states.items():
            for n in options:
                cost = total + n
                if (b and n > b) or cost + cheapest[j + 1] > quota_cap:
                    continue
                failure = risk + terms[n][a, b]
                if failure + minimum_remaining(j + 1, b, n) > risk_cap:
                    continue
                key = (b, n, cost)
                incumbent = following.get(key)
                if incumbent is None or failure < incumbent[0]:
                    following[key] = failure, (*profile, n)
        states = following
    if not states:
        return None
    return min((cost, risk, profile) for (_, _, cost), (risk, profile) in states.items())


def plan_for(initial, added, profile):
    entries = []
    j = FIRST_DEEP
    for n, run in groupby(profile):
        count = sum(1 for _ in run)
        entries.append({"first_write": j, "last_write": j + count - 1,
                        "old_quota_per_window": n - added, "terminal_baths": n,
                        "count_thresholds": cuts_at(n)})
        j += count
    return {"initial_baths": initial, "initial_baths_used_in_short_test": initial,
            "post_short_new_baths_cap": added, "total_bath_preparation_cap": initial + added,
            "short_count_thresholds": cuts_at(initial), "groups": entries,
            "max_total_writes": FIRST_DEEP * (initial + added) + sum(profile)}


def full_resource_check(plan, calendar):
    initial, added, groups = group_plan(plan)
    looks = calendar.planned(initial, added)
    nodes = tuple(sorted(set(looks) | {g.old for g in groups}))
    masks = activity(nodes, initial, groups)
    hard = sum((u - t) * mask.bit_length() for t, u, mask in zip(nodes, nodes[1:], masks))
    assert hard == plan["max_total_writes"]
    rows = []
    for g in groups:
        counts = tuple(sorted({g.eligible_count(t, initial) for t in looks}))
        n = counts[-1]
        x = survival_series(counts, n, g.cuts[0], P0[0], QX)
        z = survival_series(counts, n, g.cuts[1], P0[1], g.qz)
        adverse = Z_PASS_UPPER if g.first >= FIRST_DEEP else g.qz
        lifted = survival_series(counts, n, g.cuts[1], P0[1], adverse)
        rows.append((x, z, lifted))
    loose = (2 * UNIT,) * (LAST + 1)
    data = {t: make_look(groups, t, initial, rows, loose) for t in looks}
    intervals = list(review_intervals(nodes, initial, masks, looks, data))
    writes = sum(w[-1] for w, _ in intervals)
    reviews = sum(r[-1] for _, r in intervals)
    return {"planned_reviews": looks[1:], "expected_writes_upper": decimal(writes),
            "expected_reviews_upper": decimal(reviews),
            "priced_expectation_upper": decimal(writes + PRICE * reviews)}


def previous_failure(plan, calendar):
    profile = tuple(g["terminal_baths"] for g in plan["groups"]
                    for _ in range(g["first_write"], g["last_write"] + 1))
    initial, added = plan["initial_baths"], plan["post_short_new_baths_cap"]
    assert cuts_at(initial) == tuple(plan["short_count_thresholds"])
    assert all(cuts_at(g["terminal_baths"]) == tuple(g["count_thresholds"]) for g in plan["groups"])
    return short_bound(calendar, initial) + scheduled_loss(
        profile, transitions(terminal_data(calendar, added, set(profile))))


def recalculate(scenario, archive, conditional_floor=None):
    old = scenario["plan"]
    far = scenario["minimum_far_windows"]
    calendar = calendar_for(old, archive)
    previous = previous_failure(old, calendar)
    assert previous <= LIMIT
    source_power = archive["refined"]["adjacent_and_gap_two_pairs"]["nominal_joint_pass_lower"]
    assert abs(Fraction(source_power) - Fraction(UNIT - previous, UNIT)) < Fraction(1, 10**9)
    upper = old["max_total_writes"]
    best = None
    examined = solved = 0
    old_added = old["post_short_new_baths_cap"]
    phases = [old_added + d for d in FIXED_F_DELTA] if far else [0]
    for initial in (FIXED_M if far else FREE_M):
        short = short_bound(calendar, initial)
        tail_budget = LIMIT - short
        if conditional_floor is not None:
            tail_budget = min(tail_budget, floor((1 - conditional_floor) * (UNIT - short)))
        for added in phases:
            examined += 1
            far_n = (5 * initial // 16 + added) if far else 0
            levels = tuple(n for n in (FIXED_N if far else FREE_N)
                           if max(far_n, added) <= n <= initial + added)
            fixed_writes = FIRST_DEEP * (initial + added)
            if not levels or tail_budget < 0:
                continue
            if fixed_writes + (WINDOWS - far) * min(levels) + far * far_n >= upper:
                continue
            data = terminal_data(calendar, added, set(levels) | ({far_n} if far else set()))
            terms = transitions(data)
            solved += 1
            row = solve_row(levels, far, far_n, terms, tail_budget, upper - fixed_writes - 1)
            if row is not None:
                tail_quota, failure, profile = row
                assert failure == scheduled_loss(profile, terms)
                upper = fixed_writes + tail_quota
                best = initial, added, profile, short, failure

    assert best is not None
    initial, added, profile, short, tail = best
    if far:
        assert all(n - added == 5 * initial // 16 for n in profile[-far:])
    solution = plan_for(initial, added, profile)
    assert upper == solution["max_total_writes"]
    resources = full_resource_check(solution, calendar)
    conditional = UNIT - divide_up(tail * UNIT, UNIT - short)
    if conditional_floor is not None:
        assert Fraction(conditional, UNIT) >= conditional_floor
    return {"minimum_far_windows": far, "rows_in_grid": examined, "rows_searched": solved,
            "previous_preparation_cap": old["total_bath_preparation_cap"],
            "previous_write_cap": old["max_total_writes"],
            "previous_power_reproduced_lower": decimal(UNIT - previous),
            "write_cap_decrease": old["max_total_writes"] - upper,
            "nominal_joint_pass_lower": decimal(UNIT - short - tail),
            "nominal_short_pass_lower": decimal(UNIT - short),
            "nominal_extension_given_short_pass_lower": decimal(conditional),
            "solution": solution, "resources": resources}


def verify_small_search():
    data = {1: (22, 3, 4, 8, 9), 2: (18, 2, 2, 5, 5), 3: (9, 1, 1, 3, 2)}
    terms = transitions(data)
    trials = 0
    profiles = [tuple(reversed(p)) for p in combinations_with_replacement(data, 4)]
    for cap in range(20, 100, 3):
        for budget in range(4, 13):
            pairs = [(sum(p), scheduled_loss(p, terms)) for p in profiles
                     if p[-1] == 1 and sum(p) <= budget and scheduled_loss(p, terms) <= cap]
            actual = solve_row(tuple(data), 1, 1, terms, cap, budget, window_count=4)
            assert (actual[:2] if actual else None) == (min(pairs) if pairs else None)
            trials += 1
    return trials


def main():
    parser = argparse.ArgumentParser()
    parser.add_argument("--plan", type=Path, default=HERE / "u1-short-cohort-retention-budget-check-20261204.json")
    parser.add_argument("--joint", type=Path, default=HERE / "u1-joint-window-budget-check-20261204.json")
    args = parser.parse_args()
    plan = json.loads(args.plan.read_text(encoding="utf-8"))
    joint = json.loads(args.joint.read_text(encoding="utf-8"))
    assert plan["joint_power_target"] == "0.951" and plan["whole_prefix_false_acceptance_limit"] == "0.01"
    rows = {s["minimum_far_windows"]: s for s in joint["scenarios"]}
    results = {"joint_source": "PR228@65f66825de8559dedb3fc4bba1abb73b061521fc",
               "quota_source": "PR224@3819ed7d13eef81b41d958d2c1d57d9a23bca345",
               "price_per_review": PRICE, "signed_covariance_checks": signed_bounds(),
               "free_initial": list(FREE_M), "free_suffix_levels": list(FREE_N),
               "fixed_initial": list(FIXED_M), "fixed_fresh_offsets": list(FIXED_F_DELTA),
               "fixed_flexible_suffix_levels": list(FIXED_N), "small_search_checks": verify_small_search(),
               "scenarios": []}
    for scenario in plan["scenarios"]:
        previous = rows[scenario["minimum_far_windows"]]
        found = recalculate(scenario, previous)
        inherited = scenario["plan"]["nominal_extension_given_short_pass_lower"]
        found["pr224_conditional_reference"] = inherited
        if Fraction(found["nominal_extension_given_short_pass_lower"]) < Fraction(inherited):
            found["conditional_preserving_alternative"] = recalculate(scenario, previous, Fraction(inherited))
        results["scenarios"].append(found)
    print(json.dumps(results, indent=2))


if __name__ == "__main__":
    main()
