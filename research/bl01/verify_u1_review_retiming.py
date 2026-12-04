"""Compare review schedules at the frozen free-retention write cap."""

import argparse
import hashlib
import json
from dataclasses import dataclass
from fractions import Fraction
from functools import lru_cache
from itertools import product
from math import ceil, comb, floor
from pathlib import Path

from verify_u1_joint_window_budget import (
    FIRST_DEEP, PRICE, X_GAP_TWO_CORR_LOWER, Z_NEIGHBOR_LIFT_CORR_LOWER, Z_PASS_UPPER,
    Look, Marginal, Surviving, advance, identical_overlap, make_look, marginal, review_intervals,
)
from verify_u1_review_schedule_budget import activity
from verify_u1_recalibrated_quota_budget import plan_for
from verify_u1_sequential_write_depth import (
    LAST, P0, QX, UNIT, decimal, divide_up, group_plan, sufficient_count,
)


HERE = Path(__file__).resolve().parent
SHIFTS = (-5000, -2500, -1000, -500, 500, 1000, 2500, 5000)
REFINEMENTS = 2
LOOSE = (2 * UNIT,) * (LAST + 1)


@dataclass(frozen=True)
class Evidence:
    ordinary: Marginal
    degree_two_lower: Fraction


def second_moment(state, n, p):
    """Lower bound on the unnormalized degree-two moment times UNIT."""
    a, b = p.numerator, p.denominator
    variance_term = n * a * (b - a)
    linear = b - 2 * a
    weighted = 0
    for k, mass in enumerate(state.mass, state.first):
        centered = k * b - n * a
        weighted += mass * (centered**2 - linear * centered - variance_term)
    # The numerator has global minimum -variance_term - linear**2/4.
    weighted -= state.lost * (variance_term + divide_up(linear**2, 4))
    return Fraction(max(0, weighted), 2 * b * b)


@lru_cache(maxsize=640)
def prefix_state(counts, cap, end_cut, p0, p):
    if len(counts) == 1:
        return Surviving(0, (UNIT,), 0)
    m, n = counts[-2:]
    old = prefix_state(counts[:-1], cap, end_cut, p0, p)
    return advance(old, n - m, n, p, sufficient_count(n, cap, end_cut, p0))


@lru_cache(maxsize=None)
def observed(counts, cap, end_cut, p0, p):
    n = counts[-1]
    if n == 0:
        return Evidence(Marginal(UNIT, UNIT, Fraction(0)), Fraction(0))
    cut = sufficient_count(n, cap, end_cut, p0)
    state = prefix_state(counts, cap, end_cut, p0, p)
    return Evidence(marginal(state, n, p, cut), second_moment(state, n, p))


def extra_credit(state, n, p, rho):
    if n < 2:
        return 0
    term = rho**2 * state.degree_two_lower**2 / (comb(n, 2) * (p * (1 - p))**2)
    return floor(term / UNIT)


def strengthen(look, groups, t, initial, proofs):
    a, z = list(look.x_two), list(look.z_one)
    for g, (xs, _, zs) in zip(groups, proofs):
        if g.first < FIRST_DEEP:
            continue
        n = g.eligible_count(t, initial)
        extra_x = extra_credit(xs[n], n, QX, X_GAP_TWO_CORR_LOWER)
        extra_z = extra_credit(zs[n], n, Z_PASS_UPPER, Z_NEIGHBOR_LIFT_CORR_LOWER)
        # Only pairs within a group use the same path rule and the same set of baths.
        for j in range(g.first, g.last):
            z[j] += extra_z
        for j in range(g.first, g.last - 1):
            a[j] += extra_x
    return Look(look.weights, look.x_one, tuple(a), tuple(z))


def performance(look):
    short = sum(look.weights[:FIRST_DEEP])
    tail = sum(look.weights[FIRST_DEEP:]) - sum(look.x_two[FIRST_DEEP:]) - sum(look.z_one[FIRST_DEEP:])
    assert 0 <= tail <= UNIT - short
    return UNIT - short - tail, UNIT - divide_up(tail * UNIT, UNIT - short)


def check_schedule(groups, initial, plan, looks):
    assert looks[0] == 0 and looks[-1] == initial and all(a < b for a, b in zip(looks, looks[1:]))
    nodes = tuple(sorted(set(looks) | {g.old for g in groups}))
    masks = activity(nodes, initial, groups)
    hard = sum((u - t) * mask.bit_length() for t, u, mask in zip(nodes, nodes[1:], masks))
    assert hard == plan["max_total_writes"]
    details, margins = [], []
    for g in groups:
        counts = tuple(sorted({g.eligible_count(t, initial) for t in looks}))
        cap = counts[-1]
        qs = (QX, g.qz, Z_PASS_UPPER if g.first >= FIRST_DEEP else g.qz)
        outcomes = []
        for j, q in enumerate(qs):
            a = min(j, 1)
            outcomes.append({n: observed(counts[:i + 1], cap, g.cuts[a], P0[a], q)
                             for i, n in enumerate(counts)})
        details.append(outcomes)
        margins.append(tuple({n: e.ordinary for n, e in outcome.items()} for outcome in outcomes))
    one = {t: make_look(groups, t, initial, margins, LOOSE) for t in looks}
    two = {t: strengthen(one[t], groups, t, initial, details) for t in looks}
    return measure(nodes, initial, masks, looks, one), measure(nodes, initial, masks, looks, two)


def measure(nodes, initial, masks, looks, table):
    intervals = list(review_intervals(nodes, initial, masks, looks, table))
    writes = sum(w[-1] for w, _ in intervals)
    reviews = sum(r[-1] for _, r in intervals)
    joint, conditional = performance(table[looks[-1]])
    return writes, reviews, joint, conditional


def neighbors(looks, extended):
    seen = set()
    for i in range(1, len(looks) - 1):
        for d in SHIFTS:
            t = looks[i] + d
            if looks[i - 1] < t < looks[i + 1]:
                seen.add((*looks[:i], t, *looks[i + 1:]))
        if extended:
            seen.add(looks[:i] + looks[i + 1:])
    if extended:
        for i in range(1, len(looks) - 1):
            t = ((looks[i] + looks[i + 1]) // 1000) * 500
            if looks[i] < t < looks[i + 1]:
                seen.add((*looks[:i + 1], t, *looks[i + 1:]))
    return seen


def summary(looks, result, price=PRICE):
    w, r, j, c = result
    return {"planned_reviews": looks[1:], "planned_review_cap": len(looks) - 1,
            "expected_writes_upper": decimal(w), "expected_reviews_upper": decimal(r),
            "priced_expectation_upper": decimal(w + price * r),
            "nominal_joint_pass_lower": decimal(j), "nominal_extension_given_short_pass_lower": decimal(c)}


def new_schedule(fine, coarse):
    plan = fine["plan"]
    initial, fresh, groups = group_plan(plan)
    assert fresh == 0
    assert initial == 467_000 and plan["max_total_writes"] == 30_288_000
    baseline = (0, *fine["resource_check"]["planned_reviews"])
    conditional_floor = ceil(Fraction(coarse["pr224_conditional_reference"]) * UNIT)
    joint_floor = 951 * UNIT // 1000
    evaluated = {}

    def examine(candidates):
        for looks in sorted(candidates - evaluated.keys()):
            evaluated[looks] = check_schedule(groups, initial, plan, looks)

    def eligible(ix):
        for schedule, result in evaluated.items():
            if result[ix][2] >= joint_floor and result[ix][3] >= conditional_floor:
                yield schedule

    def order(schedule, ix):
        w, r, j, c = evaluated[schedule][ix]
        return w + PRICE * r, len(schedule), -j, -c, schedule

    examine({baseline} | neighbors(baseline, extended=True))
    first_candidates = len(evaluated)
    for _ in range(REFINEMENTS):
        best = min(eligible(1), key=lambda s: order(s, 1))
        examine(neighbors(best, extended=False))
        if min(eligible(1), key=lambda s: order(s, 1)) == best:
            break
    one = min(eligible(0), key=lambda s: order(s, 0))
    two = min(eligible(1), key=lambda s: order(s, 1))
    base_first, base_second = evaluated[baseline]
    assert summary(baseline, base_first)["priced_expectation_upper"] == fine["resource_check"]["priced_expectation_upper"]
    assert decimal(base_first[2]) == fine["nominal_joint_pass_lower"]
    assert all((b[0] <= a[0] and b[1] <= a[1] and b[2] >= a[2] and b[3] >= a[3])
               for a, b in evaluated.values())
    prices = {}
    for price in (50_000, PRICE, 250_000):
        schedule = min(eligible(1), key=lambda s: (evaluated[s][1][0] + price * evaluated[s][1][1], s))
        prices[str(price)] = summary(schedule, evaluated[schedule][1], price)
    return {
        "write_cap": plan["max_total_writes"], "preparation_cap": initial,
        "look_states_checked": len(evaluated), "first_neighborhood_size": first_candidates,
        "feasible_degree_one_count": sum(1 for _ in eligible(0)),
        "feasible_degree_two_count": sum(1 for _ in eligible(1)),
        "coarse_reference_priced_upper": coarse["resources"]["priced_expectation_upper"],
        "original_review_times_degree_one": summary(baseline, base_first),
        "original_review_times_degree_two": summary(baseline, base_second),
        "lowest_cost_degree_one": summary(one, evaluated[one][0]),
        "lowest_cost_degree_two": summary(two, evaluated[two][1]),
        "degree_two_at_comparison_prices": prices,
        "tested_schedules": [{"reviews": looks[1:], "priced_upper_degree_one": decimal(a[0] + PRICE * a[1]),
                              "priced_upper_degree_two": decimal(b[0] + PRICE * b[1]),
                              "joint_lower_degree_one": decimal(a[2]), "joint_lower_degree_two": decimal(b[2]),
                              "conditional_lower_degree_one": decimal(a[3]), "conditional_lower_degree_two": decimal(b[3])}
                             for looks, (a, b) in sorted(evaluated.items())],
    }


def nearby_profiles(coarse, cap):
    groups = coarse["groups"]
    levels = tuple(g["terminal_baths"] for g in groups)
    lengths = tuple(g["last_write"] - g["first_write"] + 1 for g in groups)
    original = tuple(n for n, length in zip(levels, lengths) for _ in range(length))
    units, remainder = divmod(coarse["max_total_writes"] - cap, 500)
    assert remainder == 0 and len(groups) == 3 and units == 9
    profiles = set()
    for k in range(min(units, lengths[0]) + 1):
        for j in range(min(units - k, lengths[1]) + 1):
            last = units - k - j
            if 0 <= last <= lengths[2]:
                profiles.add(tuple(x for n, length, trimmed in zip(levels, lengths, (k, j, last))
                                   for x in (n,) * (length - trimmed) + (n - 500,) * trimmed))
    for start, length in zip((0, lengths[0], sum(lengths[:2])), lengths):
        for depth_count in (1, 3, 9):
            if depth_count <= length:
                j = start + length
                candidate = (*original[:j-depth_count],
                             *((original[j-1] - 500 * units // depth_count,) * depth_count), *original[j:])
                if all(a >= b for a, b in zip(candidate, candidate[1:])):
                    profiles.add(candidate)
    return sorted(profiles)


def preserve_cap(fine, coarse):
    cap = fine["plan"]["max_total_writes"]
    old = coarse["solution"]
    initial, fresh, groups = group_plan(old)
    assert fresh == 0
    baseline = (0, *coarse["resources"]["planned_reviews"])
    old_first, old_second = check_schedule(groups, initial, old, baseline)
    assert summary(baseline, old_first)["priced_expectation_upper"] == coarse["resources"]["priced_expectation_upper"]
    conditional_floor = ceil(Fraction(coarse["pr224_conditional_reference"]) * UNIT)
    joint_floor = 951 * UNIT // 1000

    def feasible(result):
        return result[2] >= joint_floor and result[3] >= conditional_floor

    def price(result):
        return result[0] + PRICE * result[1]

    alternatives = []
    for p in nearby_profiles(old, cap):
        plan = plan_for(initial, 0, p)
        assert plan["max_total_writes"] == cap
        m, _, window_groups = group_plan(plan)
        _, enhanced = check_schedule(window_groups, m, plan, baseline)
        alternatives.append((p, enhanced))
    choices = [(price(v), p, v) for p, v in alternatives if feasible(v)]
    assert choices
    _, profile, before = min(choices)
    chosen_plan = plan_for(initial, 0, profile)
    m, _, updated_groups = group_plan(chosen_plan)
    looked = {baseline: before}
    for _ in range(REFINEMENTS):
        best = min((s for s in looked if feasible(looked[s])), key=lambda s: (price(looked[s]), s))
        for looks in sorted(neighbors(best, extended=False) - looked.keys()):
            _, looked[looks] = check_schedule(updated_groups, m, chosen_plan, looks)
        improved = min((s for s in looked if feasible(looked[s])), key=lambda s: (price(looked[s]), s))
        if best == improved:
            break
    return {
        "coarse": summary(baseline, old_second),
        "coarse_repriced_write_cap": old["max_total_writes"],
        "cap_preserving_plan": chosen_plan,
        "allocation_profiles_tested": len(alternatives),
        "allocation_profiles_feasible": len(choices),
        "fixed_schedule_choice": summary(baseline, before),
        "retimed_choice": summary(improved, looked[improved]),
        "retiming_schedules_tested": len(looked),
    }


def verify_degree_two():
    p, rho = Fraction(3, 7), Fraction(1, 3)
    n = 4
    cov = rho * p * (1 - p)
    law = {(0, 0): (1 - p)**2 + cov, (0, 1): p * (1 - p) - cov,
           (1, 0): p * (1 - p) - cov, (1, 1): p**2 + cov}
    exact_joint = exact_marginal = Fraction(0)
    survivors = [0] * (n + 1)
    state = Surviving(0, (UNIT,), 0)
    state = advance(state, 2, 2, p, 1)
    state = advance(state, 2, n, p, 2)
    for path in product(law, repeat=n):
        left, right = zip(*path)
        weight = law[path[0]] * law[path[1]] * law[path[2]] * law[path[3]]
        if sum(left[:2]) < 1 and sum(left) < 2:
            exact_marginal += weight
            if sum(right[:2]) < 1 and sum(right) < 2:
                exact_joint += weight
    for path in product((0, 1), repeat=n):
        if sum(path[:2]) < 1 and sum(path) < 2:
            survivors[sum(path)] += 1
    exact_moment = sum(count * p**k * (1 - p)**(n - k) *
                       ((k - n*p)**2 - (1 - 2*p)*(k - n*p) - n*p*(1 - p)) / 2
                       for k, count in enumerate(survivors))
    assert 0 < second_moment(state, n, p) <= exact_moment * UNIT
    e = Evidence(marginal(state, n, p, 2), second_moment(state, n, p))
    assert e.ordinary.lower <= exact_marginal * UNIT <= e.ordinary.upper
    bound = identical_overlap(e.ordinary, n, p, rho) + extra_credit(e, n, p, rho)
    assert Fraction(bound, UNIT) <= exact_joint
    return 4**n


def compact_result(result):
    schedules = result["result"].pop("tested_schedules")
    data = json.dumps(schedules, separators=(",", ":")).encode("utf-8")
    result["result"]["tested_schedules_sha256"] = hashlib.sha256(data).hexdigest()


def main():
    parser = argparse.ArgumentParser()
    parser.add_argument("--fine", type=Path, default=HERE / "u1-fine-quota-floor-check-20261205.json")
    parser.add_argument("--coarse", type=Path, default=HERE / "u1-recalibrated-quota-budget-check-20261204.json")
    parser.add_argument("--details", action="store_true", help="emit every evaluated fixed-quota schedule")
    args = parser.parse_args()
    select_free = lambda path: next(s for s in json.loads(path.read_text(encoding="utf-8"))["scenarios"]
                                    if s["minimum_far_windows"] == 0)
    fine, coarse = select_free(args.fine), select_free(args.coarse)
    result = {"fine_source": "PR232@3d3682668a835315f15314c2c9d95d3651669f81",
              "comparison_price": PRICE, "tested_path_pairs": verify_degree_two(),
              "allowed_single_moves": SHIFTS, "refinements": REFINEMENTS,
              "result": new_schedule(fine, coarse), "cap_preserving": preserve_cap(fine, coarse)}
    if not args.details:
        compact_result(result)
    print(json.dumps(result, indent=2))


if __name__ == "__main__":
    main()
