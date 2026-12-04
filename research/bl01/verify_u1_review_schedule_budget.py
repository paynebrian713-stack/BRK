"""Optimize certified write and performed-review bounds on the PR #225 grid."""

import argparse
import json
from dataclasses import dataclass
from fractions import Fraction
from functools import lru_cache
from itertools import combinations
from pathlib import Path

from verify_u1_sequential_write_depth import (
    ANCHOR_ALPHA, EARLIER_LOOKS, FIRST_OLD_LOOK, LAST, P0, QX, UNIT,
    binomial, decimal, divide_up, group_plan, sufficient_count, two_look_upper,
)


PR225 = "PR225@12d5580e73d3e90436c8fea873e62c9532ecdc6a"
PR224 = "PR224@3819ed7d13eef81b41d958d2c1d57d9a23bca345"
REGULAR_GAPS = (10_000, 20_000, 40_000, 80_000)
PRICE_EXAMPLES = (0, 10_000, 50_000, 100_000, 250_000, 1_000_000)
HERE = Path(__file__).resolve().parent


@dataclass(frozen=True)
class Budget:
    writes: int
    reviews: int
    schedule: tuple

    def append(self, end, writes, reviews):
        return Budget(self.writes + writes, self.reviews + reviews, (*self.schedule, end))


def lower_envelope(candidates):
    """Return the supported bounds and the exact prices where they take over."""
    by_slope = {}
    for line in candidates:
        old = by_slope.get(line.reviews)
        if old is None or (line.writes, len(line.schedule), line.schedule) < (
                old.writes, len(old.schedule), old.schedule):
            by_slope[line.reviews] = line
    envelope = []
    for slope in sorted(by_slope, reverse=True):
        line = by_slope[slope]
        while envelope:
            old_price, old = envelope[-1]
            price = Fraction(line.writes - old.writes, old.reviews - slope)
            if price > old_price:
                break
            envelope.pop()
        else:
            price = Fraction(0)
        envelope.append((price, line))
    return envelope


def minimize_all_prices(nodes, edges):
    incoming = {n: [] for n in nodes}
    incoming[0].append(Budget(0, 0, (0,)))
    for start in nodes:
        envelope = lower_envelope(incoming.pop(start))
        for end, (writes, reviews) in edges[start].items():
            incoming[end].extend(line.append(end, writes, reviews) for _, line in envelope)
    return envelope


@lru_cache(maxsize=None)
def single_miss(n, cap, end_cut, p0, q):
    if n == 0:
        return UNIT
    cut = sufficient_count(n, cap, end_cut, p0)
    law = binomial(n, q)
    return divide_up(law.cdf_upper_numerator(cut) * UNIT, law.lo)


def one_look_marginals(nodes, initial, groups):
    for g in groups:
        for k, p0 in zip(g.cuts, P0):
            terminal = binomial(g.old + g.new, p0)
            assert 1 - Fraction(terminal.cdf_lower_numerator(k), terminal.hi) <= ANCHOR_ALPHA
    results = {}
    for t in nodes:
        weights = []
        for g in groups:
            count = g.eligible_count(t, initial)
            miss = sum(single_miss(count, g.old + g.new, k, p0, q)
                       for k, p0, q in zip(g.cuts, P0, (QX, g.qz)))
            weights.extend([miss] * (g.last - g.first + 1))
        results[t] = tuple(weights)
    return results


@lru_cache(maxsize=None)
def paired_miss(m, n, cap, end_cut, p0, q):
    early = sufficient_count(m, cap, end_cut, p0)
    if early > m:
        return UNIT
    late = sufficient_count(n, cap, end_cut, p0)
    return two_look_upper(binomial(m, q), early, binomial(n - m, q), late)


def latched_misses(counts, cap, end_cut, p0, q):
    bounds = {0: UNIT}
    for index, n in enumerate(counts[1:], 1):
        current = min(bounds[counts[index - 1]], single_miss(n, cap, end_cut, p0, q))
        for m in counts[max(1, index - EARLIER_LOOKS):index]:
            current = min(current, paired_miss(m, n, cap, end_cut, p0, q))
        bounds[n] = current
    return bounds


def latched_marginals(looks, initial, groups):
    by_time = {t: [] for t in looks}
    for g in groups:
        assigned = {t: g.eligible_count(t, initial) for t in looks}
        counts = tuple(sorted(set(assigned.values())))
        x, z = [latched_misses(counts, g.old + g.new, k, p0, q)
                for k, p0, q in zip(g.cuts, P0, (QX, g.qz))]
        for t, n in assigned.items():
            by_time[t].extend([x[n] + z[n]] * (g.last - g.first + 1))
    return by_time


def activity(nodes, initial, groups):
    masks = []
    for start, end in zip(nodes, nodes[1:]):
        mask = 0
        for g in groups:
            count = g.eligible_count(end, initial) - g.eligible_count(start, initial)
            assert count in (0, end - start)
            if count:
                mask |= (1 << (g.last + 1)) - (1 << g.first)
        assert mask > 0
        masks.append(mask)
    return masks


def exposure(weights, mask):
    """Sum write probabilities, then bound having any new bath to review."""
    score = summed = 0
    for window in range(LAST, -1, -1):
        if mask & (1 << window):
            score += weights[window]
        summed += min(UNIT, score)
    return summed, min(UNIT, score)


def outgoing(nodes, masks, i, gate, weights, last_index):
    """Hold the same flags across mechanical quota boundaries until next review."""
    used = 0
    union = 0
    per_mask = {}
    for k in range(i, last_index):
        mask = masks[k]
        if mask not in per_mask:
            per_mask[mask] = exposure(weights, mask)
        used += (nodes[k + 1] - nodes[k]) * per_mask[mask][0]
        union |= mask
        if union not in per_mask:
            per_mask[union] = exposure(weights, union)
        yield nodes[k + 1], (used, per_mask[union][1])
        if nodes[k + 1] == gate:
            return


def certify_schedule(nodes, masks, initial, groups, looks):
    weights = latched_marginals(looks, initial, groups)
    indices = {t: i for i, t in enumerate(nodes)}
    line = Budget(0, 0, (0,))
    for t, u in zip(looks, looks[1:]):
        end, cost = list(outgoing(nodes, masks, indices[t], initial, weights[t], indices[u]))[-1]
        assert end == u
        line = line.append(u, *cost)
    return line


def regular_schedule(nodes, initial, fresh, step):
    required = {0, initial, initial + fresh}
    return tuple(t for t in nodes if t in required
                 or (FIRST_OLD_LOOK <= t < initial and (t - FIRST_OLD_LOOK) % step == 0)
                 or (t > initial and (t - initial) % step == 0))


def describe(line):
    return {
        "scheduled_review_cap": len(line.schedule) - 1,
        "expected_reviews_upper": decimal(line.reviews),
        "expected_writes_upper": decimal(line.writes),
        "review_at_planned_indices": line.schedule[1:],
    }


def summarize_envelope(envelope):
    return [{"from_price_in_writes_per_review": str(price), **describe(line)}
            for price, line in envelope]


def calculate(scenario, baseline, details):
    initial, fresh, groups = group_plan(scenario["plan"])
    nodes = tuple(baseline["looks_at_planned_index"])
    assert nodes == tuple(sorted(set(nodes)))
    assert nodes[0] == 0 and nodes[-1] == initial + fresh and initial in nodes
    masks = activity(nodes, initial, groups)
    hard_writes = sum((u - t) * mask.bit_length() for t, u, mask in zip(nodes, nodes[1:], masks))
    assert hard_writes == scenario["plan"]["max_total_writes"] == baseline["write_cap"]
    weights = one_look_marginals(nodes, initial, groups)
    single_edges = {t: dict(outgoing(nodes, masks, i, initial, weights[t], len(nodes) - 1))
                    for i, t in enumerate(nodes)}
    one_look = minimize_all_prices(nodes, single_edges)

    plans = {"PR225": nodes, "mandatory_only": tuple(sorted({0, initial, initial + fresh}))}
    plans.update({f"regular_{gap}": regular_schedule(nodes, initial, fresh, gap) for gap in REGULAR_GAPS})
    pool = {line.schedule for _, line in one_look} | set(plans.values())
    certified = {looks: certify_schedule(nodes, masks, initial, groups, looks) for looks in sorted(pool)}
    dense = certified[nodes]
    assert divide_up(dense.writes, UNIT) == baseline["resources"]["adaptive_depth_latched"]["expected_writes_upper"]
    for _, line in one_look:
        richer = certified[line.schedule]
        assert richer.writes <= line.writes and richer.reviews <= line.reviews
    frontier = lower_envelope(certified.values())
    assert frontier[-1][1].schedule == plans["mandatory_only"]

    examples = []
    for price in PRICE_EXAMPLES:
        winner = min(certified.values(), key=lambda line: (
            line.writes + price * line.reviews, line.reviews, len(line.schedule), line.schedule))
        examples.append({
            "price": price, **describe(winner),
            "expected_writes_plus_review_cost_upper": decimal(winner.writes + price * winner.reviews),
            "dense_reference_expected_cost_upper": decimal(dense.writes + price * dense.reviews),
        })
    result = {
        "minimum_far_windows": scenario["minimum_far_windows"],
        "bath_preparation_cap": baseline["preparation_cap"], "write_cap": hard_writes,
        "nominal_joint_pass_lower": baseline["nominal_joint_pass_lower"],
        "nominal_extension_given_short_pass_lower": baseline["nominal_extension_given_short_pass_lower"],
        "allowed_review_indices": nodes[1:],
        "schedules_rechecked": len(certified),
        "optimal_single_look_segments": len(one_look),
        "rechecked_segments": len(frontier),
        "mandatory_only_from_price": str(frontier[-1][0]),
        "reference_schedules": {name: describe(certified[looks]) for name, looks in plans.items()},
        "examples": examples,
    }
    if details:
        result["optimal_single_look_envelope"] = summarize_envelope(one_look)
        result["rechecked_envelope"] = summarize_envelope(frontier)
    return result


def verify_envelopes():
    """Compare the graph recurrence with exhaustive tiny review schedules."""
    nodes = tuple(range(7))
    gate = 3
    edges = {}
    for t in nodes:
        edges[t] = {u: ((u - t) * (18 - 2 * t), 15 - 2 * t)
                    for u in nodes if t < u and not t < gate < u}
    candidates = []
    optional = [t for t in nodes[1:-1] if t != gate]
    for size in range(len(optional) + 1):
        for subset in combinations(optional, size):
            visits = tuple(sorted((0, gate, nodes[-1], *subset)))
            line = Budget(0, 0, (0,))
            for t, u in zip(visits, visits[1:]):
                line = line.append(u, *edges[t][u])
            candidates.append(line)
    dynamic = minimize_all_prices(nodes, edges)
    exhaustive = lower_envelope(candidates)
    assert dynamic == exhaustive
    assert len(dynamic) >= 3
    prices = {Fraction(0)}
    for left, right in combinations(candidates, 2):
        if left.reviews != right.reviews:
            price = Fraction(right.writes - left.writes, left.reviews - right.reviews)
            if price > 0:
                prices.add(price)
    prices = sorted(prices)
    probes = prices + [(a + b) / 2 for a, b in zip(prices, prices[1:])] + [prices[-1] + 20]
    for p in probes:
        expected = min(line.writes + p * line.reviews for line in candidates)
        achieved = min(line.writes + p * line.reviews for _, line in dynamic)
        assert expected == achieved
    return len(candidates)


def verify_interval():
    # Window 1 and window 2 are unresolved on disjoint quarter-probability events.
    weights = (0, UNIT // 4, UNIT // 4) + (0,) * (LAST - 2)
    nodes = (0, 2, 5)
    edges = dict(outgoing(nodes, (0b111, 0b011), 0, 5, weights, 2))
    assert edges[2] == (5 * UNIT // 2, UNIT // 2)
    assert edges[5] == (4 * UNIT, UNIT // 2)
    assert set(dict(outgoing(nodes, (0b111, 0b011), 0, 2, weights, 2))) == {2}


def main():
    parser = argparse.ArgumentParser()
    parser.add_argument("--plan", type=Path, default=HERE / "u1-short-cohort-retention-budget-check-20261204.json")
    parser.add_argument("--baseline", type=Path, default=HERE / "u1-sequential-write-depth-check-20261204.json")
    parser.add_argument("--details", action="store_true", help="include all exact price intervals and schedules")
    args = parser.parse_args()
    plan = json.loads(args.plan.read_text(encoding="utf-8"))
    baseline = json.loads(args.baseline.read_text(encoding="utf-8"))
    assert baseline["source"] == PR224
    assert plan["joint_power_target"] == "0.951" and plan["whole_prefix_false_acceptance_limit"] == "0.01"
    verify_interval()
    result = {"review_grid_source": PR225, "quota_source": PR224,
              "tiny_exhaustive_schedules": verify_envelopes(), "scenarios": []}
    baseline_rows = {s["minimum_far_windows"]: s for s in baseline["scenarios"]}
    for scenario in plan["scenarios"]:
        result["scenarios"].append(calculate(scenario, baseline_rows[scenario["minimum_far_windows"]], args.details))
    print(json.dumps(result, indent=2))


if __name__ == "__main__":
    main()
