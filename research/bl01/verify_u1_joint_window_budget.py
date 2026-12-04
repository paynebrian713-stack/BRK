"""Bound joint non-latching on the frozen PR #227 review schedules."""

import argparse
import json
from dataclasses import dataclass
from fractions import Fraction
from functools import lru_cache
from itertools import product
from math import ceil, floor, isqrt
from pathlib import Path

from verify_u1_review_schedule_budget import activity, latched_marginals, outgoing
from verify_u1_sequential_write_depth import (
    LAST, P0, QX, SUFFIX_QZ, UNIT, binomial, decimal, divide_up, group_plan, sufficient_count,
)


HERE = Path(__file__).resolve().parent
FIRST_DEEP = 17
PRICE = 100_000
Z_PASS_UPPER = Fraction("0.50064115")
X_NEIGHBOR_CORR_ABS = Fraction("0.00113")
X_GAP_TWO_CORR_LOWER = Fraction("0.322")
Z_NEIGHBOR_LIFT_CORR_LOWER = Fraction("0.422")
PACK_BYTES = (2 * UNIT.bit_length() + 7) // 8
LABELS = ("all_looks_marginal", "adjacent_pairs", "adjacent_and_gap_two_pairs")


def signed_bounds():
    h, kappa, eta = Fraction(7, 8), Fraction(29, 32), Fraction(5, 64)
    d_mean_times_kappa = Fraction("0.426530048076923")
    block_corr = Fraction("0.0184")
    product_abs = Fraction("0.0012823")
    z_cov = d_mean_times_kappa - (kappa * h + eta) * block_corr / 4 - product_abs**2
    x_cov_two = h**2 * d_mean_times_kappa - kappa * h * block_corr / 4
    lift = (1 - Z_PASS_UPPER) / (1 - SUFFIX_QZ)
    assert h * product_abs / (1 - eta**2) < X_NEIGHBOR_CORR_ABS
    assert x_cov_two > X_GAP_TWO_CORR_LOWER
    assert z_cov > Fraction(".4225")
    assert z_cov * lift**2 > Z_NEIGHBOR_LIFT_CORR_LOWER
    return {
        "adjacent_X_correlation_abs_upper": str(X_NEIGHBOR_CORR_ABS),
        "lag_two_X_correlation_lower": str(X_GAP_TWO_CORR_LOWER),
        "adjacent_Z_sign_covariance_lower": "0.4225",
        "lifted_adjacent_Z_correlation_lower": str(Z_NEIGHBOR_LIFT_CORR_LOWER),
    }


@dataclass(frozen=True)
class Surviving:
    first: int
    mass: tuple
    lost: int


@dataclass(frozen=True)
class Marginal:
    lower: int
    upper: int
    centered_count_lower: Fraction


@lru_cache(maxsize=128)
def lower_increment(n, p):
    law = binomial(n, p)
    masses = tuple((b - a) * UNIT // law.hi for a, b in zip(law.lower_prefix, law.lower_prefix[1:]))
    return law.start, masses, UNIT - sum(masses)


def pack(masses):
    return int.from_bytes(b"".join(x.to_bytes(PACK_BYTES, "little") for x in masses), "little")


def advance(old, gap, n, p, cut):
    start, inc, missing = lower_increment(gap, p)
    if not old.mass:
        return Surviving(0, (), old.lost)
    first = old.first + start
    # Each exact convolution coefficient is at most UNIT squared, so there is no carry.
    length = len(old.mass) + len(inc) - 1
    packed = (pack(old.mass) * pack(inc)).to_bytes(length * PACK_BYTES, "little")
    law = binomial(n, p)
    stop = min(length, max(0, cut - first))
    keep_lo = max(0, law.start - first)
    keep_hi = min(stop, law.end - first)
    kept = []
    raw_surviving = 0
    for k in range(stop):
        index = k * PACK_BYTES
        coefficient = int.from_bytes(packed[index:index + PACK_BYTES], "little")
        raw_surviving += coefficient
        if keep_lo <= k < keep_hi:
            kept.append(coefficient // UNIT)
    stored = sum(kept)
    propagation = divide_up(sum(old.mass) * missing, UNIT)
    rounding_and_trim = divide_up(raw_surviving, UNIT) - stored
    return Surviving(first + keep_lo, tuple(kept),
                     min(UNIT - stored, old.lost + propagation + rounding_and_trim))


def marginal(state, n, p, cut):
    lower = sum(state.mass)
    center = n * p
    moment = (center - state.first) * lower - sum(k * m for k, m in enumerate(state.mass))
    moment -= max(Fraction(0), cut - 1 - center) * state.lost
    return Marginal(lower, lower + state.lost, max(Fraction(0), moment))


@lru_cache(maxsize=None)
def survival_series(counts, cap, end_cut, p0, p):
    result = {0: Marginal(UNIT, UNIT, Fraction(0))}
    state = Surviving(0, (UNIT,), 0)
    for m, n in zip(counts, counts[1:]):
        cut = sufficient_count(n, cap, end_cut, p0)
        state = advance(state, n - m, n, p, cut)
        result[n] = marginal(state, n, p, cut)
    return result


def pair_overlap(low_a, low_b, high_a, high_b, negative):
    root = isqrt(high_a * high_b)
    root += root * root < high_a * high_b
    return max(0, low_a * low_b // UNIT - ceil(negative * root))


def identical_overlap(base, size, p, rho):
    if size == 0:
        return UNIT
    extra = rho * base.centered_count_lower**2 / (size * p * (1 - p))
    return floor((base.lower**2 + extra) / UNIT)


@dataclass(frozen=True)
class Look:
    # Window-indexed arrays. Each edge uses the smaller index as its position.
    weights: tuple
    x_one: tuple
    x_two: tuple
    z_one: tuple


def make_look(groups, t, initial, rows, old_weights):
    weights, x_data, z_data, counts, quotas = [], [], [], [], []
    for g, (xs, zs, z_adverse) in zip(groups, rows):
        n = g.eligible_count(t, initial)
        x, z = xs[n], zs[n]
        for j in range(g.first, g.last + 1):
            weights.append(min(x.upper + z.upper, old_weights[j]))
            x_data.append(x)
            z_data.append(z_adverse[n])
            counts.append(n)
            quotas.append((g.old, g.new, g.cuts))
    x_one, x_two, z_one = ([0] * (LAST + 1) for _ in range(3))
    for j in range(FIRST_DEEP, LAST):
        x, y = x_data[j:j + 2]
        x_one[j] = pair_overlap(x.lower, y.lower, x.upper, y.upper, negative=X_NEIGHBOR_CORR_ABS)
        z, w = z_data[j:j + 2]
        z_one[j] = z.lower * w.lower // UNIT
        if quotas[j] == quotas[j + 1]:
            z_one[j] = identical_overlap(z, counts[j], Z_PASS_UPPER, Z_NEIGHBOR_LIFT_CORR_LOWER)
        if j + 2 <= LAST:
            y = x_data[j + 2]
            x_two[j] = x.lower * y.lower // UNIT
            if quotas[j] == quotas[j + 2]:
                x_two[j] = identical_overlap(x, counts[j], QX, X_GAP_TWO_CORR_LOWER)
    return Look(tuple(weights), tuple(x_one), tuple(x_two), tuple(z_one))


def exposures(look, mask):
    raw = c1 = c2 = cz = 0
    write = [0, 0, 0]
    for j in range(LAST, -1, -1):
        if (mask >> j) & 1:
            raw += look.weights[j]
            if (mask >> (j + 1)) & 1:
                c1 += look.x_one[j]
                cz += look.z_one[j]
            if (mask >> (j + 2)) & 1:
                c2 += look.x_two[j]
        baths = (min(UNIT, raw), min(UNIT, raw - c1 - cz), min(UNIT, raw - max(c1, c2) - cz))
        assert baths[-1] >= 0
        for i, b in enumerate(baths):
            write[i] += b
    return write, baths


def review_intervals(nodes, initial, masks, looks, data):
    by_index = {n: i for i, n in enumerate(nodes)}
    for start, end in zip(looks, looks[1:]):
        a, b = by_index[start], by_index[end]
        current = data[start]
        union = 0
        totals = [0, 0, 0]
        for k in range(a, b):
            assert not nodes[k] < initial < end
            mask = masks[k]
            union |= mask
            write, _ = exposures(current, mask)
            for i, w in enumerate(write):
                totals[i] += (nodes[k + 1] - nodes[k]) * w
        _, reviews = exposures(current, union)
        yield totals, reviews


def chosen_budget(scenario, review):
    initial, _, groups = group_plan(scenario["plan"])
    variant = next(e for e in review["examples"] if e["price"] == PRICE)
    looks = (0, *variant["review_at_planned_indices"])
    nodes = (0, *review["allowed_review_indices"])
    masks = activity(nodes, initial, groups)
    old = latched_marginals(looks, initial, groups)
    rows = []
    for g in groups:
        counts = tuple(sorted({g.eligible_count(t, initial) for t in looks}))
        cap = g.old + g.new
        assert counts[-1] == cap
        xs = survival_series(counts, cap, g.cuts[0], P0[0], QX)
        zs = survival_series(counts, cap, g.cuts[1], P0[1], g.qz)
        upper_p = Z_PASS_UPPER if g.first >= FIRST_DEEP else g.qz
        z_adverse = survival_series(counts, cap, g.cuts[1], P0[1], upper_p)
        rows.append((xs, zs, z_adverse))
    data = {t: make_look(groups, t, initial, rows, old[t]) for t in looks}
    costs = list(review_intervals(nodes, initial, masks, looks, data))
    indices = {n: i for i, n in enumerate(nodes)}
    baseline = [list(outgoing(nodes, masks, indices[t], initial, old[t], indices[u]))[-1][1]
                for t, u in zip(looks, looks[1:])]
    base_w, base_r = map(sum, zip(*baseline))
    assert decimal(base_w) == variant["expected_writes_upper"]
    assert decimal(base_r) == variant["expected_reviews_upper"]
    _, last_miss = exposures(data[looks[-1]], (1 << (LAST + 1)) - 1)
    assert last_miss[-1] <= 49 * UNIT // 1000
    summaries = {}
    for i, label in enumerate(LABELS):
        writes = sum(w[i] for w, _ in costs)
        reviews = sum(r[i] for _, r in costs)
        assert writes <= base_w and reviews <= base_r
        summaries[label] = {
            "expected_writes_upper": decimal(writes),
            "expected_reviews_upper": decimal(reviews),
            "priced_expectation_upper": decimal(writes + PRICE * reviews),
            "nominal_joint_pass_lower": decimal(UNIT - last_miss[i]),
        }
    result = {
        "minimum_far_windows": scenario["minimum_far_windows"],
        "write_cap": scenario["plan"]["max_total_writes"],
        "planned_reviews": list(looks[1:]),
        "previous_writes_upper": decimal(base_w),
        "previous_reviews_upper": decimal(base_r),
        "previous_priced_upper": decimal(base_w + PRICE * base_r),
        "refined": summaries,
        "look_costs": [{"from": t, "to": u, "write_upper_in_model_order": [decimal(w) for w in writes],
                        "review_upper_in_model_order": [decimal(r) for r in reviews]}
                       for t, u, (writes, reviews) in zip(looks, looks[1:], costs)],
    }
    if scenario["minimum_far_windows"] == 0:
        example = data[445_000]
        x = rows[-1][0][445_000]
        result["deep_pair_example"] = {
            "planned_review_index": 445_000, "first_write": 62,
            "both_X_62_63_unlatched_lower": decimal(example.x_one[62]),
            "both_X_62_63_unlatched_upper": decimal(divide_up(x.upper**2, UNIT)),
            "both_Z_62_63_unlatched_lower": decimal(example.z_one[62]),
            "both_X_62_64_unlatched_lower": decimal(example.x_two[62]),
        }
    return result


def verify_tiny_paths():
    p = Fraction(3, 7)
    exact = {0: Fraction(1)}
    state = Surviving(0, (UNIT,), 0)
    n = 0
    for gap, cut in ((2, 2), (1, 2), (3, 4), (2, 4)):
        for _ in range(gap):
            new = {}
            for k, v in exact.items():
                new[k] = new.get(k, 0) + (1 - p) * v
                new[k + 1] = new.get(k + 1, 0) + p * v
            exact = new
        exact = {k: v for k, v in exact.items() if k < cut}
        n += gap
        state = advance(state, gap, n, p, cut)
        interval = marginal(state, n, p, cut)
        assert all(Fraction(m, UNIT) <= exact.get(k, 0) for k, m in enumerate(state.mass, state.first))
        assert interval.lower <= sum(exact.values()) * UNIT <= interval.upper
        target = sum((n * p - k) * m * UNIT for k, m in exact.items())
        assert interval.centered_count_lower <= max(0, target)
    return 4


def verify_tiny_pairs():
    p = Fraction(3, 7)
    for rho in (Fraction(-1, 10), Fraction(1, 3)):
        cov = rho * p * (1 - p)
        pair = {(0, 0): (1 - p)**2 + cov, (0, 1): p * (1 - p) - cov,
                (1, 0): p * (1 - p) - cov, (1, 1): p**2 + cov}
        joint = probability = moment = Fraction(0)
        for word in product(pair, repeat=4):
            a, b = zip(*word)
            weight = pair[word[0]] * pair[word[1]] * pair[word[2]] * pair[word[3]]
            if sum(a[:2]) < 2 and sum(a) < 3:
                probability += weight
                moment += (4 * p - sum(a)) * weight
                if sum(b[:2]) < 2 and sum(b) < 3:
                    joint += weight
        lower, upper = floor(probability * UNIT), ceil(probability * UNIT)
        base = Marginal(lower, upper, moment * UNIT)
        if rho > 0:
            bound = identical_overlap(base, 4, p, rho)
            assert bound >= lower**2 // UNIT
        else:
            bound = pair_overlap(lower, lower, upper, upper, -rho)
        assert Fraction(bound, UNIT) <= joint
    return 2


def main():
    parser = argparse.ArgumentParser()
    parser.add_argument("--plan", type=Path, default=HERE / "u1-short-cohort-retention-budget-check-20261204.json")
    parser.add_argument("--review", type=Path, default=HERE / "u1-review-schedule-budget-check-20261204.json")
    args = parser.parse_args()
    plan = json.loads(args.plan.read_text(encoding="utf-8"))
    review = json.loads(args.review.read_text(encoding="utf-8"))
    data = {s["minimum_far_windows"]: s for s in review["scenarios"]}
    result = {
        "review_source": "PR227@b88ae35949c7208683dcd7ccf0040a76dff2216c",
        "signed_slot_source": "PR222@24bea7056e6d071cd2afe024e542da7befa98ffe",
        "review_price": PRICE,
        "deep_first_write": FIRST_DEEP,
        "interval_model_order": LABELS,
        "signed_bounds": signed_bounds(),
        "tiny_update_checks": verify_tiny_paths(),
        "tiny_pair_checks": verify_tiny_pairs(),
        "scenarios": [chosen_budget(s, data[s["minimum_far_windows"]]) for s in plan["scenarios"]],
    }
    print(json.dumps(result, indent=2))


if __name__ == "__main__":
    main()
