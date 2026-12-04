"""Bound the writes and preparations of the PR #224 staged audit."""

import argparse
import json
from dataclasses import dataclass
from fractions import Fraction
from functools import lru_cache
from itertools import accumulate, product
from math import comb, floor
from pathlib import Path

from verify_u1_retention_depth_optimization import MASS_UNIT, divide_up, enclosure


REFERENCE = "PR224@3819ed7d13eef81b41d958d2c1d57d9a23bca345"
UNIT = 10**15
ALPHA = Fraction("0.01")
ANCHOR_ALPHA = Fraction("0.0081")
ETA = Fraction("0.0001")
BRIDGE_TARGET = ANCHOR_ALPHA / (ALPHA - ETA)
P0 = (Fraction("0.535"), Fraction("0.495"))
QX = Fraction(69, 128)
SHORT = ((0, 0, ".5"), (1, 1, ".5003368"), (2, 2, ".5004805"),
         (3, 5, ".5005418"), (6, 16, ".5005839"))
SUFFIX_QZ = Fraction(".5005874")
LAST = 64
STEP = 5000
FIRST_OLD_LOOK = 300_000
EARLIER_LOOKS = 3


class Binomial:
    """Directed prefix sums of explicitly enclosed relative masses."""

    def __init__(self, n, p):
        mode, left, self.left_rest, right, self.right_rest, self.lo, self.hi = enclosure(n, p)
        masses = left[::-1] + [(MASS_UNIT, MASS_UNIT)] + right
        self.n = n
        self.start = mode - len(left)
        self.upper = [hi for _, hi in masses]
        self.end = self.start + len(masses)
        self.lower_prefix = list(accumulate((lo for lo, _ in masses), initial=0))
        self.upper_prefix = list(accumulate(self.upper, initial=0))

    def cdf_lower_numerator(self, cutoff):
        """Lower bound on the probability of fewer than cutoff, times hi."""
        if cutoff > self.n:
            return self.hi
        index = min(self.end, max(self.start, cutoff)) - self.start
        return self.lower_prefix[index]

    def cdf_upper_numerator(self, cutoff):
        """Upper bound on the probability of fewer than cutoff, times lo."""
        if cutoff <= 0:
            return 0
        if cutoff > self.n:
            return self.lo
        index = min(self.end, max(self.start, cutoff)) - self.start
        tail = self.left_rest
        if cutoff > self.end:
            tail += self.right_rest
        return min(self.lo, self.upper_prefix[index] + tail)


@lru_cache(maxsize=64)
def binomial(n, p):
    return Binomial(n, p)


@dataclass(frozen=True)
class WindowGroup:
    first: int
    last: int
    old: int
    new: int
    cuts: tuple
    qz: Fraction

    def eligible_count(self, t, initial):
        return min(t, self.old) + max(0, min(t - initial, self.new))


def group_plan(plan):
    initial = plan["initial_baths"]
    fresh = plan["post_short_new_baths_cap"]
    assert plan["initial_baths_used_in_short_test"] == initial
    groups = [WindowGroup(a, b, initial, 0, tuple(plan["short_count_thresholds"]), Fraction(q))
              for a, b, q in SHORT]
    for record in plan["groups"]:
        old = record["old_quota_per_window"]
        assert record["terminal_baths"] == old + fresh
        groups.append(WindowGroup(record["first_write"], record["last_write"], old, fresh,
                                  tuple(record["count_thresholds"]), SUFFIX_QZ))
    assert [j for g in groups for j in range(g.first, g.last + 1)] == list(range(LAST + 1))
    assert initial + fresh == plan["total_bath_preparation_cap"]
    assert all(0 <= g.old <= initial for g in groups)
    assert all(a.old >= b.old for a, b in zip(groups, groups[1:]))
    return initial, fresh, groups


@lru_cache(maxsize=None)
def sufficient_count(n, cap, terminal_cut, p0):
    if n == cap:
        return terminal_cut
    remaining = binomial(cap - n, p0)
    low, high = -1, n + 1
    while high - low > 1:
        k = (low + high) // 2
        low_tail = remaining.cdf_upper_numerator(terminal_cut - k)
        if ((remaining.lo - low_tail) * BRIDGE_TARGET.denominator
                >= remaining.lo * BRIDGE_TARGET.numerator):
            high = k
        else:
            low = k
    return high


def two_look_upper(early, cut_early, increment, cut_late):
    """Upper bound for staying below both counts, in probability units."""
    cutoff = min(cut_early, cut_late)
    if cutoff <= 0:
        return 0
    omitted = early.left_rest
    if cutoff > early.end:
        omitted += early.right_rest
    total = omitted * increment.lo
    for h in range(early.start, min(early.end, cutoff)):
        total += early.upper[h - early.start] * increment.cdf_upper_numerator(cut_late - h)
    return min(UNIT, divide_up(total * UNIT, early.lo * increment.lo))


@lru_cache(maxsize=None)
def evidence_series(counts, terminal_cut, p0, q):
    cap = counts[-1]
    terminal = binomial(cap, p0)
    upper_null = 1 - Fraction(terminal.cdf_lower_numerator(terminal_cut), terminal.hi)
    assert upper_null <= ANCHOR_ALPHA
    series = {0: (None, UNIT, UNIT)}
    for ix, n in enumerate(counts[1:], 1):
        cut = sufficient_count(n, cap, terminal_cut, p0)
        current = binomial(n, q)
        miss = divide_up(current.cdf_upper_numerator(cut) * UNIT, current.lo)
        latching = min(miss, series[counts[ix - 1]][2])
        for m in counts[max(1, ix - EARLIER_LOOKS):ix]:
            if latching == 0:
                break
            early_cut = series[m][0]
            if early_cut > m:
                continue
            pair = two_look_upper(binomial(m, q), early_cut, binomial(n - m, q), cut)
            latching = min(latching, pair)
        series[n] = (cut, miss, latching)
    return series


def terminal_failure(cap, cut, p):
    table = binomial(cap, p)
    return Fraction(table.cdf_upper_numerator(cut), table.lo)


def decimal(units):
    return f"{units // UNIT}.{units % UNIT:015d}"


def new_totals():
    return {"whole_batch_one_look": [0] * (LAST + 1),
            "whole_batch_latched": [0] * (LAST + 1),
            "adaptive_depth_one_look": [0] * (LAST + 1),
            "adaptive_depth_latched": [0] * (LAST + 1)}


def block_bounds(t, next_t, initial, groups, series):
    marginal = [[], []]
    active = [[], []]
    active_last = -1
    for group, (x, z) in zip(groups, series):
        n = group.eligible_count(t, initial)
        eligible = group.eligible_count(next_t, initial) > n
        if eligible:
            assert group.eligible_count(next_t, initial) - n == next_t - t
            active_last = group.last
        windows = group.last - group.first + 1
        for kind in range(2):
            joint = x[n][kind + 1] + z[n][kind + 1]
            marginal[kind].extend([joint] * windows)
            active[kind].extend([joint if eligible else 0] * windows)
    assert active_last >= 0
    totals = new_totals()
    for kind, tag in enumerate(("one_look", "latched")):
        whole = min(UNIT, sum(marginal[kind]))
        suffix = 0
        for j in range(active_last, -1, -1):
            suffix += active[kind][j]
            totals["whole_batch_" + tag][j] = whole
            totals["adaptive_depth_" + tag][j] = min(UNIT, suffix)
    return active_last, totals


def calculate(scenario, details):
    plan = scenario["plan"]
    initial, fresh, groups = group_plan(plan)
    cap = initial + fresh
    looks = sorted({0, initial, cap, *(g.old for g in groups),
                    *range(FIRST_OLD_LOOK, initial, STEP), *range(initial, cap, STEP)})
    series = []
    short_fail = tail_fail = 0
    for group in groups:
        counts = tuple(sorted({group.eligible_count(t, initial) for t in looks}))
        sx, sz = (evidence_series(counts, k, p0, q)
                  for k, p0, q in zip(group.cuts, P0, (QX, group.qz)))
        series.append((sx, sz))
        fail = (group.last - group.first + 1) * sum(
            terminal_failure(counts[-1], k, q) for k, q in zip(group.cuts, (QX, group.qz))
        )
        if group.last <= 16:
            short_fail += fail
        else:
            tail_fail += fail
    joint_lower = 1 - short_fail - tail_fail
    conditional_lower = 1 - tail_fail / (1 - short_fail)
    assert joint_lower >= Fraction("0.951")
    assert joint_lower >= Fraction(plan["nominal_both_pass_probability_lower"])
    assert conditional_lower >= Fraction(plan["nominal_extension_given_short_pass_lower"])
    totals, blocks = new_totals(), []
    write_cap = 0
    for t, next_t in zip(looks, looks[1:]):
        length = next_t - t
        depth, bounds = block_bounds(t, next_t, initial, groups, series)
        write_cap += length * (depth + 1)
        for name, budget in totals.items():
            for j, probability in enumerate(bounds[name]):
                budget[j] += length * probability
        if details:
            blocks.append({
                "from": t, "to": next_t, "planned_last_write": depth,
                "preparation_probability_upper": decimal(bounds["adaptive_depth_latched"][0]),
                "expected_writes_upper": decimal(length * sum(bounds["adaptive_depth_latched"])),
            })
    assert write_cap == plan["max_total_writes"]
    resources = {name: {"expected_preparations_upper": divide_up(budget[0], UNIT),
                        "expected_writes_upper": divide_up(sum(budget), UNIT)}
                 for name, budget in totals.items()}
    assert resources["adaptive_depth_latched"]["expected_writes_upper"] <= resources["whole_batch_latched"]["expected_writes_upper"]
    assert resources["adaptive_depth_latched"]["expected_writes_upper"] < write_cap
    result = {
        "minimum_far_windows": scenario["minimum_far_windows"],
        "preparation_cap": cap, "write_cap": write_cap,
        "nominal_joint_pass_lower": decimal(floor(joint_lower * UNIT)),
        "nominal_extension_given_short_pass_lower": decimal(floor(conditional_lower * UNIT)),
        "resources": resources,
        "looks_at_planned_index": looks,
        "expected_writes_by_window_upper": [decimal(w) for w in totals["adaptive_depth_latched"]],
    }
    if details:
        result["look_table_columns"] = ["eligible_baths_seen", "cut_X", "cut_Z",
                                        "unlatched_X_upper", "unlatched_Z_upper"]
        result["look_table"] = [{
            "first_write": group.first, "last_write": group.last,
            "old_quota": group.old, "new_quota": group.new,
            "local_looks": [[n, x[n][0], z[n][0], decimal(x[n][2]), decimal(z[n][2])]
                            for n in x if n],
        } for group, (x, z) in zip(groups, series)]
        result["blocks"] = blocks
    return result


def verify_small():
    checks = 0
    q = Fraction(3, 7)
    for m, r in product(range(1, 5), repeat=2):
        early, inc = binomial(m, q), binomial(r, q)
        for a, b in product(range(m + 2), range(m + r + 2)):
            exact = sum(comb(m, k) * comb(r, h) * q**(k + h) * (1 - q)**(m + r - k - h)
                        for k, h in product(range(m + 1), range(r + 1))
                        if k < a and k + h < b)
            bound = Fraction(two_look_upper(early, a, inc, b), UNIT)
            assert exact <= bound < exact + Fraction(1, 10**13)
            checks += 1
    return checks


def main():
    parser = argparse.ArgumentParser()
    parser.add_argument("--reference", type=Path,
                        default=Path(__file__).with_name("u1-short-cohort-retention-budget-check-20261204.json"))
    parser.add_argument("--details", action="store_true", help="include live count thresholds and all block bounds")
    args = parser.parse_args()
    reference = json.loads(args.reference.read_text(encoding="utf-8"))
    assert reference["whole_prefix_false_acceptance_limit"] == "0.01"
    assert reference["joint_power_target"] == "0.951"
    output = {
        "source": REFERENCE, "evidence": "directed integer binomial enclosures for a predictable depth policy",
        "first_regular_old_look": FIRST_OLD_LOOK, "regular_batch_size": STEP,
        "earlier_looks_compared": EARLIER_LOOKS,
        "small_exact_two_look_checks": verify_small(),
        "scenarios": [calculate(scenario, args.details) for scenario in reference["scenarios"]],
    }
    print(json.dumps(output, indent=2))


if __name__ == "__main__":
    main()
