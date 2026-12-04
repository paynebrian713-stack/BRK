"""Certify BL-01 depth profiles on a finite grid with fixed far retention."""

import argparse
import hashlib
import json
from fractions import Fraction
from itertools import combinations_with_replacement
from math import ceil, comb
from pathlib import Path


OLD_BATHS = 1_240_000
WINDOWS, FULL_WRITES = 48, 65
RANKS, FAR_RANK = 496, 155
STEP = OLD_BATHS // RANKS
BUFFER = STEP
FAR_OLD_MEAN = FAR_RANK * STEP
MIN_BASE = 700_000
MAX_LEVEL = RANKS - FAR_RANK
P0 = (Fraction("0.535"), Fraction("0.495"))
P1 = (Fraction(69, 128), Fraction(9947, 20_000))
ANCHOR_ALPHA = Fraction("0.0081")
SHORT_POWER = Fraction("0.960178406768")
CAP_FAILURE = Fraction("0.0001")
TARGETS = (
    (1_370_000, Fraction("0.047020207305"), 82_164_531),
    (1_600_000, Fraction("0.009586857056"), 97_114_531),
)

# Integer directed rounding for masses relative to the binomial mode.
MASS_UNIT = 10**34
TRUNCATE_WEIGHT = 10**10
TAIL_UNIT = 10**15


def divide_up(numerator, denominator):
    return (numerator + denominator - 1) // denominator


def side_masses(n, mode, success, failure, step):
    stop = n + 1 if step == 1 else -1
    lower = upper = MASS_UNIT
    side = []
    for count in range(mode + step, stop, step):
        if step == 1:
            numerator, denominator = (n - count + 1) * success, count * failure
        else:
            numerator, denominator = (count + 1) * failure, (n - count) * success
        lower = lower * numerator // denominator
        upper = divide_up(upper * numerator, denominator)
        side.append((lower, upper))
        if upper <= TRUNCATE_WEIGHT and numerator < denominator:
            # The ratios continue to decrease outward from the mode.
            rest = divide_up(upper * numerator, denominator - numerator)
            return side, rest
    return side, 0


def enclosure(n, p):
    success, failure = p.numerator, p.denominator - p.numerator
    mode = (n + 1) * success // p.denominator
    left, left_rest = side_masses(n, mode, success, failure, -1)
    right, right_rest = side_masses(n, mode, success, failure, 1)
    total_lower = MASS_UNIT + sum(x[0] for x in left) + sum(x[0] for x in right)
    total_upper = MASS_UNIT + sum(x[1] for x in left) + sum(x[1] for x in right) + left_rest + right_rest
    return mode, left, left_rest, right, right_rest, total_lower, total_upper


def certified_cut(n, p):
    mode, _, _, right, rest, total_lo, total_hi = enclosure(n, p)
    lower, upper = 0, rest
    assert upper * ANCHOR_ALPHA.denominator <= total_lo * ANCHOR_ALPHA.numerator
    for offset in range(len(right), 0, -1):
        lo, hi = right[offset - 1]
        if (upper + hi) * ANCHOR_ALPHA.denominator > total_lo * ANCHOR_ALPHA.numerator:
            assert (lower + lo) * ANCHOR_ALPHA.denominator > total_hi * ANCHOR_ALPHA.numerator
            return mode + offset + 1
        lower += lo
        upper += hi
    raise ValueError("The search range did not include the critical count")


def miss_enclosure(n, cutoff, p):
    """Bounds for the probability of fewer than cutoff successes."""
    mode, left, left_rest, right, right_rest, total_lo, total_hi = enclosure(n, p)
    if cutoff <= mode:
        weights = left[mode - cutoff:]
        lower = sum(x[0] for x in weights)
        upper = sum(x[1] for x in weights) + left_rest
    else:
        weights = left + right[:max(0, cutoff - mode - 1)]
        lower = MASS_UNIT + sum(x[0] for x in weights)
        upper = MASS_UNIT + sum(x[1] for x in weights) + left_rest + right_rest
    return Fraction(lower, total_hi), min(Fraction(1), Fraction(upper, total_lo))


def terminal_row(n):
    cuts = tuple(certified_cut(n, p) for p in P0)
    edges = [miss_enclosure(n, k, q) for k, q in zip(cuts, P1)]
    lower = sum(edge[0] for edge in edges) * TAIL_UNIT
    upper = sum(edge[1] for edge in edges) * TAIL_UNIT
    return cuts, lower.numerator // lower.denominator, ceil(upper)


def exp_neg_upper(x):
    x = Fraction(x)
    term = total = Fraction(1)
    for i in range(1, 61):
        term *= x / i
        total += term
    return 1 / total


def check_cap():
    dkw = 2 * exp_neg_upper(Fraction(2 * BUFFER**2, OLD_BATHS))
    positive_part = OLD_BATHS * dkw / (4 * BUFFER)
    excess_old = OLD_BATHS * exp_neg_upper(40)
    assert Fraction(2 * (MIN_BASE - FAR_OLD_MEAN)**2, OLD_BATHS) > 40
    assert dkw < CAP_FAILURE and positive_part + excess_old < 1
    return dkw


def sample_count(n, level):
    return n + max(0, level * STEP - BUFFER)


def certifiable_levels(losses):
    """Lower convex envelope ordered by increasing old-write cost."""
    hull = []
    for j, loss in enumerate(losses):
        if hull and loss >= losses[hull[-1]]:
            continue
        while len(hull) >= 2:
            previous, last = hull[-2:]
            if (losses[last] - losses[previous]) * (j - last) < (loss - losses[last]) * (last - previous):
                break
            hull.pop()
        hull.append(j)
    return hull


def relaxation(losses, remaining, limit):
    """Return the supporting rate pair and the real count of the higher rate."""
    if remaining * losses[0] <= limit:
        return 0, 0, Fraction(0)
    hull = certifiable_levels(losses)
    for small, large in zip(hull, hull[1:]):
        if remaining * losses[large] <= limit:
            return small, large, Fraction(remaining * losses[small] - limit, losses[small] - losses[large])
    return None


def make_profile(far, allocations):
    histogram = {0: far}
    for rate, windows in allocations:
        if windows:
            histogram[rate] = histogram.get(rate, 0) + windows
    return tuple(sorted(histogram.items(), reverse=True))


def base_budget(n):
    return FULL_WRITES * (n - FAR_OLD_MEAN + 1) + WINDOWS * FAR_OLD_MEAN


def budget(n, profile):
    return base_budget(n) + STEP * sum(rate * count for rate, count in profile)


def rounded_profile(solution, far, remaining):
    small, large, larger_count = solution
    larger = ceil(larger_count)
    return make_profile(far, ((small, remaining - larger), (large, larger)))


def best_binary_profile(losses, far, total_limit):
    deficit = WINDOWS * losses[0] - total_limit
    if deficit <= 0:
        return make_profile(WINDOWS, ())
    best = None
    for rate, value in enumerate(losses[1:], 1):
        gain = losses[0] - value
        if gain <= 0:
            continue
        needed = divide_up(deficit, gain)
        if needed <= WINDOWS - far and (best is None or rate * needed < best[0] * best[1]):
            best = rate, needed
    if best is None:
        return None
    rate, needed = best
    return make_profile(WINDOWS - needed, ((rate, needed),))


def candidate_levels(losses, solution, remaining, limit, max_index):
    """Discard a level if its individual distance above the supporting line is too large."""
    a, b, _ = solution
    if a == b:
        return (0,)
    distance = b - a
    fall = losses[a] - losses[b]
    slack = distance * (limit - remaining * losses[a]) + fall * (max_index - remaining * a)
    if slack < 0:
        return ()
    selected = []
    for j, h in enumerate(losses):
        defect = distance * (h - losses[a]) + fall * (j - a)
        assert defect >= 0
        if defect <= slack:
            selected.append(j)
    return tuple(selected)


def exact_profile(losses, rates, remaining, limit, max_index, far):
    """Best integer profile under a rate-index cap on a surviving grid row."""
    if not rates:
        return None
    least_rate, least_loss = rates[0], min(losses[j] for j in rates)
    histories = [{0: 0}]
    for number in range(1, remaining + 1):
        rest = remaining - number
        updated = {}
        for prior_index, prior_loss in histories[-1].items():
            for rate in rates:
                index = prior_index + rate
                if index + rest * least_rate > max_index:
                    break
                value = prior_loss + losses[rate]
                if value + rest * least_loss <= limit and value < updated.get(index, limit + 1):
                    updated[index] = value
        if not updated:
            return None
        histories.append(updated)
    index = min(histories[-1])
    allocations = []
    for length in range(remaining, 0, -1):
        value = histories[length][index]
        rate = next(r for r in rates if histories[length - 1].get(index - r) == value - losses[r])
        allocations.append((rate, 1))
        index -= rate
    return make_profile(far, allocations)


def exact_three_depth_profile(losses, rates, remaining, limit, max_index, far):
    deficit = remaining * losses[0] - limit
    if deficit <= 0:
        return make_profile(far + remaining, ())
    can_use_zero = 0 in rates
    positive = [rate for rate in rates if rate and losses[rate] < losses[0]]
    best_index = max_index + 1
    best = None
    for small, large in combinations_with_replacement(positive, 2):
        small_gain, large_gain = losses[0] - losses[small], losses[0] - losses[large]
        for count_small in range(remaining + 1):
            if can_use_zero:
                count_large = max(0, divide_up(deficit - count_small * small_gain, large_gain))
            else:
                count_large = remaining - count_small
            if count_small + count_large > remaining:
                continue
            cost = small * count_small + large * count_large
            gain = small_gain * count_small + large_gain * count_large
            if cost < best_index and gain >= deficit:
                best_index = cost
                full_far = far + remaining - count_small - count_large
                best = make_profile(full_far, ((small, count_small), (large, count_large)))
    return best


def tighten(contenders, best, ceiling, far, solver):
    remaining = WINDOWS - far
    unresolved = []
    dynamic_rows = 0
    for bound, n, relaxed, lower, upper in sorted(contenders, key=lambda x: x[:2]):
        if bound >= budget(*best):
            break
        dynamic_rows += 1
        max_index = (budget(*best) - 1 - base_budget(n)) // STEP
        lower_limit = ceiling - far * lower[0]
        allowed = candidate_levels(lower, relaxed, remaining, lower_limit, max_index)
        below = solver(lower, allowed, remaining, lower_limit, max_index, far)
        if below is None:
            continue
        upper_limit = ceiling - far * upper[0]
        certified = solver(upper, allowed, remaining, upper_limit, max_index, far)
        if certified is not None:
            best = n, certified
        unresolved.append(budget(n, below))
    return best, min([budget(*best), *unresolved]), dynamic_rows


def search(anchors, max_base, target, fixed_far_windows):
    ceiling = int(target * TAIL_UNIT)
    remaining = WINDOWS - fixed_far_windows
    contenders = []
    feasible_three = []
    two_lower = []
    two_upper = []
    for n in range(MIN_BASE, max_base + STEP, STEP):
        rows = [anchors[sample_count(n, j)] for j in range(MAX_LEVEL + 1)]
        lower = [r[1] for r in rows]
        upper = [r[2] for r in rows]
        limit = ceiling - fixed_far_windows * lower[0]
        relaxed = relaxation(lower, remaining, limit)
        if relaxed is None:
            continue
        small, large, count = relaxed
        old_units = small * remaining + (large - small) * count
        contenders.append((base_budget(n) + STEP * ceil(old_units), n, relaxed, lower, upper))
        solution = relaxation(upper, remaining, ceiling - fixed_far_windows * upper[0])
        if solution is not None:
            feasible_three.append((n, rounded_profile(solution, fixed_far_windows, remaining)))
        bound_two = best_binary_profile(lower, fixed_far_windows, ceiling)
        exact_two = best_binary_profile(upper, fixed_far_windows, ceiling)
        if bound_two is not None:
            two_lower.append((n, bound_two))
        if exact_two is not None:
            two_upper.append((n, exact_two))

    best_two = min(two_upper, key=lambda x: budget(*x))
    two_bound = min(budget(*candidate) for candidate in two_lower)
    seed = min([best_two, *feasible_three], key=lambda x: (budget(*x), len(x[1])))
    best_three, three_bound, three_rows = tighten(
        contenders, seed, ceiling, fixed_far_windows, exact_three_depth_profile,
    )
    best, certificate_lower, dynamic_rows = tighten(
        contenders, best_three, ceiling, fixed_far_windows, exact_profile,
    )
    return {
        "minimum_far_windows": fixed_far_windows,
        "certified_grid_budget_lower": certificate_lower,
        "two_depth_grid_budget_lower": two_bound,
        "two_depth_plan": summary(anchors, *best_two),
        "three_depth_grid_budget_lower": three_bound,
        "three_depth_plan": summary(anchors, *best_three),
        "best_plan": summary(anchors, *best),
        "extra_grid_rows_checked_for_three_depths": three_rows,
        "extra_grid_rows_checked_by_dynamic_programming": dynamic_rows,
    }


def summary(anchors, n, profile):
    groups = []
    loss = 0
    start = 17
    for rate, windows in profile:
        samples = sample_count(n, rate)
        cuts, _, miss = anchors[samples]
        groups.append({
            "first_write": start,
            "last_write": start + windows - 1,
            "uniform_rank_cut": FAR_RANK + rate,
            "terminal_baths": samples,
            "terminal_success_counts": cuts,
        })
        loss += windows * miss
        start += windows
    assert start == 65 and profile[-1][0] == 0
    miss = Fraction(loss, TAIL_UNIT)
    return {
        "groups": groups,
        "far_terminal_baths": n,
        "expected_new_baths_budget": n - FAR_OLD_MEAN + 1,
        "new_bath_cap": n - FAR_OLD_MEAN + BUFFER,
        "expected_write_budget": budget(n, profile),
        "suffix_nominal_failure_upper": f"{loss // TAIL_UNIT}.{loss % TAIL_UNIT:015d}",
        "nominal_conditional_power_lower": decimal_floor(1 - miss / SHORT_POWER - CAP_FAILURE),
        "nominal_joint_power_lower": decimal_floor(SHORT_POWER - miss - CAP_FAILURE),
    }


def decimal_floor(value):
    integer = (value * TAIL_UNIT).numerator // (value * TAIL_UNIT).denominator
    return f"{integer // TAIL_UNIT}.{integer % TAIL_UNIT:015d}"


def check_small_masses():
    checked = 0
    for n in range(1, 14):
        for cutoff in range(n + 2):
            for p in (*P0, *P1):
                low, high = miss_enclosure(n, cutoff, p)
                exact = sum(comb(n, i) * p**i * (1 - p)**(n - i) for i in range(cutoff))
                assert low <= exact <= high
                checked += 1
    return checked


def check_small_profiles():
    checked = 0
    for losses in ((17, 12, 8, 6, 3), (21, 17, 17, 6, 5), (19, 17, 11, 12, 2)):
        for windows in (2, 3, 4):
            all_profiles = tuple(combinations_with_replacement(range(len(losses)), windows))
            for limit in range(4, 50, 3):
                relaxed = relaxation(losses, windows, limit)
                for cap in range(0, 13, 2):
                    if relaxed is None:
                        rates = ()
                    else:
                        rates = candidate_levels(losses, relaxed, windows, limit, cap)
                    brute = [levels for levels in all_profiles if sum(levels) <= cap
                             and sum(losses[rate] for rate in levels) <= limit]
                    triple = [levels for levels in brute if len(set(levels) - {0}) <= 2]
                    for solver, expected in ((exact_profile, brute), (exact_three_depth_profile, triple)):
                        selected = solver(losses, rates, windows, limit, cap, 1)
                        actual = None if selected is None else sum(level * count for level, count in selected)
                        assert actual == min((sum(levels) for levels in expected), default=None)
                        checked += 1
    return checked


def check_reference(path):
    payload = json.loads(path.read_text(encoding="utf-8"))
    assert Fraction(payload["whole_prefix_false_acceptance_limit"]) == Fraction("0.01")
    previous = payload["budgets"]["plans"]
    assert len(previous) == len(TARGETS)
    for row, (_, miss, writes) in zip(previous, TARGETS):
        assert Fraction(row["suffix_nominal_miss_upper_without_cap"]) == miss
        assert row["expected_additional_writes_upper"] == writes


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--reference", type=Path, help="Pinned PR #219 budget archive")
    args = parser.parse_args()
    if args.reference:
        check_reference(args.reference)
    cap = check_cap()
    small = check_small_masses()
    small_profiles = check_small_profiles()
    assert STEP == 2500 and Fraction(FAR_RANK, RANKS) == Fraction(5, 16)
    stop = max(row[0] for row in TARGETS) + MAX_LEVEL * STEP - BUFFER
    anchors = {n: terminal_row(n) for n in range(MIN_BASE, stop + STEP, STEP)}
    far_min_cut = anchors[MIN_BASE][0][1]
    early_miss, _ = miss_enclosure(MIN_BASE, far_min_cut - 1, P1[1])
    assert early_miss > Fraction("0.06") > max(row[1] for row in TARGETS)

    results = []
    for max_base, target, previous_writes in TARGETS:
        scenarios = []
        for far_windows in (16, 1):
            found = search(anchors, max_base, target, far_windows)
            assert found["best_plan"]["expected_write_budget"] < previous_writes
            scenarios.append(found)
            print(f"target={target}, minimum far windows={far_windows}: "
                  f"grid lower {found['certified_grid_budget_lower']:,}, "
                  f"upper {found['best_plan']['expected_write_budget']:,}, "
                  f"two depths {found['two_depth_plan']['expected_write_budget']:,}, "
                  f"three depths {found['three_depth_plan']['expected_write_budget']:,}")
        results.append({"suffix_failure_target": str(target), "previous_write_budget": previous_writes,
                        "scenarios": scenarios})

    digest = hashlib.sha256(json.dumps(anchors, separators=(",", ":")).encode("ascii")).hexdigest()
    output = {
        "source": "PR219@7abc1cb70da6c21c672ea12c8ec34bd63bed202f",
        "evidence": "directed integer binomial enclosures, convex relaxation and exact integer search",
        "rank_grid_size": RANKS,
        "far_rank": FAR_RANK,
        "sample_grid_step": STEP,
        "simultaneous_old_count_buffer": BUFFER,
        "simultaneous_shortfall_upper": decimal_floor(Fraction(ceil(cap * TAIL_UNIT), TAIL_UNIT)),
        "sample_sizes_checked": len(anchors),
        "small_exact_binomial_tails_checked": small,
        "small_exact_profile_comparisons": small_profiles,
        "far_700000_relaxed_mark_failure_lower": decimal_floor(early_miss),
        "tail_grid_sha256": digest,
        "grid_results": results,
    }
    path = Path(__file__).with_name("u1-retention-depth-optimization-check-20261204.json")
    path.write_text(json.dumps(output, indent=2) + "\n", encoding="utf-8")


if __name__ == "__main__":
    main()
