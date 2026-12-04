"""Enclose nominal audit power under explicit marginal and correlation perturbations."""

import argparse
import json
from dataclasses import dataclass
from fractions import Fraction
from functools import lru_cache
from math import ceil
from pathlib import Path

from verify_u1_fine_quota_floor import profile_from
from verify_u1_joint_window_budget import (
    FIRST_DEEP, PRICE, X_GAP_TWO_CORR_LOWER, Z_NEIGHBOR_LIFT_CORR_LOWER, Z_PASS_UPPER,
    Look, identical_overlap, review_intervals,
)
from verify_u1_recalibrated_quota_budget import plan_for
from verify_u1_review_retiming import extra_credit, observed
from verify_u1_review_schedule_budget import activity
from verify_u1_sequential_write_depth import LAST, P0, QX, SUFFIX_QZ, UNIT, decimal, divide_up, group_plan


HERE = Path(__file__).resolve().parent
RAW_Z_SIGN_COV_LOWER = Fraction("0.4225")
JOINT_TARGET = 951 * UNIT // 1000
CONDITIONAL_TARGET = ceil(Fraction("0.963077717639945") * UNIT)
RESERVE_STEP = 500
RESERVE_MAX = 10_000
REVIEW_SHIFT_MAX = 3500


@dataclass(frozen=True)
class Box:
    dx: Fraction = Fraction(0)
    dz: Fraction = Fraction(0)
    rx: Fraction = Fraction(0)
    rz: Fraction = Fraction(0)

    def correlations(self):
        xmin, xmax = QX - self.dx, QX + self.dx
        zmin, zmax = SUFFIX_QZ - self.dz, Z_PASS_UPPER + self.dz
        raw_x = X_GAP_TWO_CORR_LOWER - self.rx
        raw_z = RAW_Z_SIGN_COV_LOWER - self.rz
        assert 0 < xmin <= xmax < 1 and 0 < zmin <= zmax < 1
        assert raw_x >= 0 and raw_z >= 0
        lift_x = raw_x * (1 - xmax) * xmin / (xmax * (1 - xmin))
        lift_z = raw_z * (1 - zmax) / (4 * zmax * (1 - zmin)**2)
        return lift_x, min(Z_NEIGHBOR_LIFT_CORR_LOWER, lift_z)


NOMINAL = Box()
RESERVE_TARGET = Box(Fraction("0.0000001"), Fraction("0.000001"),
                     Fraction("0.005"), Fraction("0.005"))


def parameters(g, box):
    return (QX - box.dx, QX + box.dx, g.qz - box.dz,
            Z_PASS_UPPER + box.dz if g.first >= FIRST_DEEP else g.qz)


@lru_cache(maxsize=4096)
def window_evidence(counts, cap, cuts, ps, deep):
    x_lo, x_hi, z_lo, z_hi = ps
    value_x = observed(counts, cap, cuts[0], P0[0], x_lo)
    value_z = observed(counts, cap, cuts[1], P0[1], z_lo)
    if not deep:
        return value_x, value_z, None, None
    high_x = observed(counts, cap, cuts[0], P0[0], x_hi)
    high_z = observed(counts, cap, cuts[1], P0[1], z_hi)
    return value_x, value_z, high_x, high_z


def prepared_groups(plan, looks):
    initial, fresh, groups = group_plan(plan)
    assert fresh == 0 and looks[0] == 0 and looks[-1] == initial
    counts = [{t: tuple(sorted({g.eligible_count(s, initial) for s in looks if s <= t}))
               for t in looks} for g in groups]
    return initial, groups, counts


def make_box_look(groups, sequences, t, box):
    rho_x, rho_z = box.correlations()
    weights = [0] * (LAST + 1)
    lower_x, lower_z = ([0] * (LAST + 1) for _ in range(2))
    credit_x, credit_z = ([0] * (LAST + 1) for _ in range(2))
    group_index = [0] * (LAST + 1)
    for j_group, (g, counts) in enumerate(zip(groups, sequences)):
        local = counts[t]
        n = local[-1]
        ps = parameters(g, box)
        deep = g.first >= FIRST_DEEP
        x, z, hx, hz = window_evidence(local, g.old + g.new, g.cuts, ps, deep)
        for j in range(g.first, g.last + 1):
            weights[j] = x.ordinary.upper + z.ordinary.upper
            if deep:
                lower_x[j], lower_z[j] = hx.ordinary.lower, hz.ordinary.lower
                group_index[j] = j_group
        if deep:
            xx = identical_overlap(hx.ordinary, n, ps[1], rho_x) + extra_credit(hx, n, ps[1], rho_x)
            zz = identical_overlap(hz.ordinary, n, ps[3], rho_z) + extra_credit(hz, n, ps[3], rho_z)
            for j in range(g.first, g.last - 1):
                credit_x[j] = xx
            for j in range(g.first, g.last):
                credit_z[j] = zz
    for j in range(FIRST_DEEP, LAST):
        if group_index[j] != group_index[j+1]:
            credit_z[j] = lower_z[j] * lower_z[j+1] // UNIT
        if j + 2 <= LAST and group_index[j] != group_index[j+2]:
            credit_x[j] = lower_x[j] * lower_x[j+2] // UNIT
    # Only nonnegative-correlation edges are used in the perturbed model.
    return Look(tuple(weights), (0,) * (LAST + 1), tuple(credit_x), tuple(credit_z))


def power(look):
    short = sum(look.weights[:FIRST_DEEP])
    tail = sum(look.weights[FIRST_DEEP:]) - sum(look.x_two) - sum(look.z_one)
    assert 0 <= tail < UNIT - short
    return (UNIT - short - tail, UNIT - divide_up(tail * UNIT, UNIT - short))


def passes(r):
    return r[0] >= JOINT_TARGET and r[1] >= CONDITIONAL_TARGET


def describe(r):
    return {"joint_lower": decimal(r[0]), "conditional_lower": decimal(r[1]),
            "meets_both_targets": passes(r)}


def expectation(plan, looks, box):
    initial, groups, counts = prepared_groups(plan, looks)
    nodes = tuple(sorted(set(looks) | {g.old for g in groups}))
    masks = activity(nodes, initial, groups)
    hard = sum((u - t) * m.bit_length() for t, u, m in zip(nodes, nodes[1:], masks))
    assert hard == plan["max_total_writes"]
    points = {t: make_box_look(groups, counts, t, box) for t in looks}
    intervals = list(review_intervals(nodes, initial, masks, looks, points))
    w = sum(x[-1] for x, _ in intervals)
    r = sum(y[-1] for _, y in intervals)
    return {"expected_writes_upper": decimal(w), "expected_reviews_upper": decimal(r),
            "priced_expectation_upper": decimal(w + PRICE * r)}


def axes(plan, looks):
    initial, groups, counts = prepared_groups(plan, looks)
    nominal = power(make_box_look(groups, counts, initial, NOMINAL))
    assert passes(nominal)
    axes = {}
    for axis, unit, largest in (("dx", Fraction("0.000000001"), 256),
                                ("dz", Fraction("0.0000001"), 2048),
                                ("rx", Fraction("0.0001"), 3220),
                                ("rz", Fraction("0.0005"), 845)):
        @lru_cache(maxsize=None)
        def at(k):
            return power(make_box_look(groups, counts, initial, Box(**{axis: k * unit})))

        low, upper = 0, largest
        if passes(at(upper)):
            low = upper
        else:
            while upper - low > 1:
                m = (low + upper) // 2
                if passes(at(m)):
                    low = m
                else:
                    upper = m
        assert passes(at(low))
        result = {"unit": str(unit), "certified_endpoint": str(low * unit), "at_endpoint": describe(at(low))}
        if low < largest:
            assert upper == low + 1 and not passes(at(upper))
            result["first_following_test"] = str(upper * unit)
            result["at_following_test"] = describe(at(upper))
        axes[axis] = result
    return nominal, axes


def nearby_quotas(plan, steps):
    profile = profile_from(plan)
    first = max(j for j, n in enumerate(profile) if n > profile[-1]) + 1
    count = len(profile) - first
    each, boosted = divmod(steps, count)
    distributed = (*profile[:first], *(profile[-1] + RESERVE_STEP * (each + (j < boosted)) for j in range(count)))
    concentrated = (*profile[:first], profile[-1] + steps * RESERVE_STEP, *profile[first + 1:])
    return {p for p in (distributed, concentrated)
            if all(a >= b for a, b in zip(p, p[1:]))}


def reserve(plan, looks):
    rows = []
    for k in range(1, 1 + RESERVE_MAX // RESERVE_STEP):
        options = []
        for profile in sorted(nearby_quotas(plan, k)):
            candidate = plan_for(plan["initial_baths"], 0, profile)
            assert candidate["max_total_writes"] - plan["max_total_writes"] == k * RESERVE_STEP
            initial, groups, counts = prepared_groups(candidate, looks)
            r = power(make_box_look(groups, counts, initial, RESERVE_TARGET))
            rows.append({"additional_writes": k * RESERVE_STEP, "last_group_quotas": profile[-11:],
                         **describe(r)})
            if passes(r):
                options.append((r, candidate))
        if options:
            stressed, winner = max(options, key=lambda r: r[0])
            initial, groups, counts = prepared_groups(winner, looks)
            normal = power(make_box_look(groups, counts, initial, NOMINAL))
            return {"rows": rows, "plan": winner, "under_joint_stress": describe(stressed),
                    "under_nominal": describe(normal), "nominal_expectation": expectation(winner, looks, NOMINAL),
                    "stressed_expectation": expectation(winner, looks, RESERVE_TARGET)}
    return {"rows": rows}


def retime(plan, looks):
    """Check nearby penultimate reviews with the original hard resource caps."""
    tested = []
    feasible = []
    for delta in range(-REVIEW_SHIFT_MAX, REVIEW_SHIFT_MAX + 1, RESERVE_STEP):
        shifted = (*looks[:-2], looks[-2] + delta, looks[-1])
        assert shifted[-3] < shifted[-2] < shifted[-1]
        initial, groups, counts = prepared_groups(plan, shifted)
        stressed = power(make_box_look(groups, counts, initial, RESERVE_TARGET))
        tested.append({"penultimate": shifted[-2], **describe(stressed)})
        if passes(stressed):
            envelope = expectation(plan, shifted, RESERVE_TARGET)
            feasible.append((Fraction(envelope["priced_expectation_upper"]), shifted, stressed, envelope))
    if not feasible:
        return {"tested": tested}
    _, chosen, stressed, envelope = min(feasible)
    initial, groups, counts = prepared_groups(plan, chosen)
    normal = power(make_box_look(groups, counts, initial, NOMINAL))
    return {"tested": tested, "selected_looks": chosen[1:],
            "under_joint_stress": describe(stressed), "under_nominal": describe(normal),
            "stressed_expectation": envelope, "nominal_expectation": expectation(plan, chosen, NOMINAL)}


def verify_lift():
    grid = (Fraction("0.501"), Fraction("0.51"))
    upper = Fraction("0.512")
    bound = (1 - upper) * grid[0] / (upper * (1 - grid[0]))
    for x in grid:
        for y in grid:
            squared_ratio = ((1-upper)/upper)**2 * x * y / ((1 - x) * (1 - y))
            assert squared_ratio >= bound**2
            cov = Fraction(1, 20)
            p11 = x * y + cov
            gx, gy = (upper - x) / (1 - x), (upper - y) / (1 - y)
            lifted_11 = p11 + (x - p11) * gy + (y - p11) * gx + (1 - x - y + p11) * gx * gy
            assert lifted_11 - upper**2 == (1 - gx) * (1 - gy) * cov
    assert NOMINAL.correlations() == (X_GAP_TWO_CORR_LOWER, Z_NEIGHBOR_LIFT_CORR_LOWER)
    return len(grid)**2


def main():
    parser = argparse.ArgumentParser()
    parser.add_argument("--source", type=Path, default=HERE / "u1-quadratic-quota-budget-check-20261205.json")
    args = parser.parse_args()
    old = json.loads(args.source.read_text(encoding="utf-8"))
    chosen = old["selected_lower_preparation_plan"]
    plan, cert = chosen["plan"], chosen["metrics"]
    looks = (0, *cert["planned_reviews"])
    initial, groups, counts = prepared_groups(plan, looks)
    normal, one_by_one = axes(plan, looks)
    assert describe(normal)["joint_lower"] == cert["nominal_joint_pass_lower"]
    assert describe(normal)["conditional_lower"] == cert["nominal_extension_given_short_pass_lower"]
    stressed = power(make_box_look(groups, counts, initial, RESERVE_TARGET))
    retimed = retime(plan, looks)
    if "selected_looks" in retimed:
        _, retimed_axes = axes(plan, (0, *retimed["selected_looks"]))
        retimed["marginal_x_axis"] = retimed_axes["dx"]
    result = {
        "source": "PR234@3bc014d0460dd2d6cad200762e11168ae72706ff",
        "joint_target": decimal(JOINT_TARGET), "conditional_target": decimal(CONDITIONAL_TARGET),
        "write_cap": plan["max_total_writes"], "preparation_cap": initial, "looks": looks[1:],
        "lift_checks": verify_lift(), "nominal": describe(normal),
        "axis_checks": one_by_one,
        "stress_box": {name: str(getattr(RESERVE_TARGET, name)) for name in ("dx","dz","rx","rz")},
        "without_reserve": describe(stressed),
        "nominal_expectation_without_adjacent_x_credit": expectation(plan, looks, NOMINAL),
        "retiming_at_original_caps": retimed,
        "reserve": reserve(plan, looks),
    }
    print(json.dumps(result, indent=2))


if __name__ == "__main__":
    main()
