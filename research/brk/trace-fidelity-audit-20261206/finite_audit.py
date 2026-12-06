"""Exact finite trace/consumer audit examples; never a PDE or debt certificate.

Run with Python's standard library. No network, model API, or BRK writes.
"""
from __future__ import annotations

import argparse
import itertools
import json
import time
from fractions import Fraction as F
from pathlib import Path


def subsets(values):
    values = tuple(values)
    return [frozenset(values[i] for i in range(len(values)) if mask & (1 << i))
            for mask in range(1 << len(values))]


def sup_distance(x, y):
    if len(x) != len(y) or not x:
        raise ValueError("full traces must have a common positive length")
    return max(abs(F(a) - F(b)) for a, b in zip(x, y))


def directed_gap(old, new):
    """Finite nonempty sets only: sup_new inf_old, with complete-trace sup metric."""
    if not old or not new:
        raise ValueError("empty family: feasibility/vacuity needs separate treatment")
    length = len(next(iter(old)))
    if any(len(t) != length for t in list(old) + list(new)):
        raise ValueError("time-window mismatch")
    return max(min(sup_distance(y, x) for x in old) for y in new)


def parent_gaps(old, new):
    """Each new parent must match old trajectories from that very parent."""
    if not new:
        raise ValueError("no actual new parent")
    if any(h not in old for h in new):
        raise ValueError("missing old evidence for this parent")
    return {h: directed_gap(old[h], new[h]) for h in new}


def trace(state, policy):
    out = [state[0]]
    for rule in policy:
        if rule not in {"A", "B"}:
            raise ValueError("unknown rule")
        a, b = state
        state = (b, b) if rule == "A" else (1 - b, b)
        out.append(state[0])
    return tuple(out)


def family(policies):
    if any(not p or set(p) - {"A", "B"} for p in policies):
        raise ValueError("unknown policy word")
    return frozenset(trace((0, b), p) for b in (0, 1) for p in policies)


def generator(n, forward, backward):
    if n < 3:
        raise ValueError("distinct clockwise and anticlockwise edges require n >= 3")
    q = [[F(0) for _ in range(n)] for _ in range(n)]
    for i in range(n):
        q[i][(i + 1) % n] = F(forward)
        q[i][(i - 1) % n] = F(backward)
        q[i][i] = -sum(q[i])
    return q


def stationary(q, pi):
    return all(sum(pi[i] * q[i][j] for i in range(len(q))) == 0
               for j in range(len(q)))


def detailed_balance(q, pi):
    return all(pi[i] * q[i][j] == pi[j] * q[j][i]
               for i in range(len(q)) for j in range(len(q)))


def independent_visible_product(hidden):
    states = [(v, h) for v in (0, 1) for h in range(3)]
    q = []
    for v, h in states:
        row = []
        for w, k in states:
            row.append(hidden[h][k] if v == w else (F(1) if h == k else F(0)))
        row[states.index((v, h))] -= 1
        q.append(row)
    # Sum rates to each visible block. Equality for all hidden states establishes
    # strong lumpability; the full path-law implication is a CTMC theorem.
    lumped_rows = [[sum(q[i][j] for j, (w, _) in enumerate(states) if w == target)
                    for target in (0, 1)] for i in range(6)]
    return q, lumped_rows


def unique_payments(items, ceiling):
    """Illustrative additive slot guard, not physical-measure/PDE certification."""
    seen, total = set(), F(0)
    for token, amount in items:
        if token in seen:
            return False
        seen.add(token)
        total += amount
    return total <= ceiling


def audit():
    checks, observations = [], {}

    def require(name, condition):
        checks.append({"name": name, "passed": bool(condition)})
        if not condition:
            raise AssertionError(name)

    # Independent exhaustive oracle over all predicates on a three-point space.
    universe = frozenset(range(3))
    all_sets = subsets(universe)
    for old in all_sets:
        for new in all_sets:
            universal_inheritance = all(not old <= p or new <= p for p in all_sets)
            require(f"universal-subset:{sorted(old)}:{sorted(new)}",
                    universal_inheritance == (new <= old))

    fixed_a, fixed_b = family(("AA",)), family(("BB",))
    old = family(("AA", "BB"))
    switched = family(("AA", "AB", "BA", "BB"))
    stable = lambda t: t[1] == t[2]
    require("fixed-A-and-B-same-complete-traces", fixed_a == fixed_b == {(0, 0, 0), (0, 1, 1)})
    require("fixed-rule-universal-stability", all(map(stable, old)))
    require("switching-adds-unsafe-traces", not switched <= old and any(not stable(t) for t in switched))
    require("switching-compensation-one", directed_gap(old, switched) == 1)
    observations["switching"] = {"old": sorted(old), "allowed_new_policies": ["AA", "AB", "BA", "BB"],
                                  "new": sorted(switched), "new_counterexamples": sorted(switched - old),
                                  "directed_gap": directed_gap(old, switched)}

    # Safety and feasibility have opposite quantifier directions.
    require("tightening-preserves-universal-safety", {0} <= {0, 1})
    require("tightening-can-delete-selected-witness", not any(x == 1 for x in {0}))
    require("pointwise-actions-exist", all(any(action == h for action in (0, 1)) for h in (0, 1)))
    require("one-uninformed-strategy-does-not-exist", not any(all(action == h for h in (0, 1)) for action in (0, 1)))

    old_f = {"h0": {(0, 0)}, "h1": {(1, 1)}}
    new_f = {"h0": {(1, 1)}, "h1": {(0, 0)}}
    require("pooled-parent-false-positive", directed_gap(set.union(*old_f.values()), set.union(*new_f.values())) == 0)
    require("same-parent-detects-gap", parent_gaps(old_f, new_f) == {"h0": F(1), "h1": F(1)})
    require("incompatible-middle-witnesses-exist-separately", min(abs(0 - x) for x in (0, 2)) == min(abs(x - 2) for x in (0, 2)) == 0)
    require("incompatible-witnesses-do-not-compose", not any(abs(0 - x) + abs(x - 2) == 0 for x in (0, 2)))

    # All integer-valued 1-Lipschitz losses on a four-point metric domain.
    before, after = {(0,), (2,)}, {(1,), (3,)}
    gap = directed_gap(before, after)
    excesses = []
    for vals in itertools.product(range(-3, 4), repeat=4):
        if all(abs(vals[i] - vals[j]) <= abs(i - j) for i in range(4) for j in range(4)):
            excesses.append(max(vals[1], vals[3]) - max(vals[0], vals[2]))
    distance_loss = [min(abs(i - j) for j in (0, 2)) for i in range(4)]
    require("all-enumerated-Lipschitz-bounds", max(excesses) <= gap)
    require("distance-loss-attains-minimum", max(distance_loss[i] for i in (1, 3)) - max(distance_loss[i] for i in (0, 2)) == gap)
    observations["finite_Lipschitz"] = {"directed_gap": gap, "losses_enumerated": len(excesses),
                                          "max_excess": max(excesses), "distance_loss": distance_loss}

    # Same support says nothing about expected risk without probability coupling.
    p_old, p_new = {0: F(3, 4), 1: F(1, 4)}, {0: F(1, 4), 1: F(3, 4)}
    risk_old = sum(x * p for x, p in p_old.items())
    risk_new = sum(x * p for x, p in p_new.items())
    require("equal-support-zero-trace-gap", directed_gap({(x,) for x in p_old}, {(x,) for x in p_new}) == 0)
    require("equal-support-risk-differs", risk_old == F(1, 4) and risk_new == F(3, 4))
    observations["expected_risk"] = {"same_support": True, "old": risk_old, "new": risk_new,
                                      "unpaid_risk_increase": risk_new - risk_old}

    pi = [F(1, 3)] * 3
    ring, reversible = generator(3, 2, 1), generator(3, F(3, 2), F(3, 2))
    require("both-uniform-stationary", stationary(ring, pi) and stationary(reversible, pi))
    require("same-exit-rates", [-ring[i][i] for i in range(3)] == [-reversible[i][i] for i in range(3)] == [3, 3, 3])
    require("detailed-balance-separated", not detailed_balance(ring, pi) and detailed_balance(reversible, pi))
    currents = [pi[i] * ring[i][(i + 1) % 3] - pi[(i + 1) % 3] * ring[(i + 1) % 3][i] for i in range(3)]
    require("stationary-directed-current-one-third", currents == [F(1, 3)] * 3)
    prod0, visible0 = independent_visible_product(ring)
    prod1, visible1 = independent_visible_product(reversible)
    require("hidden-ring-same-visible-generator", visible0 == visible1 == [[-1, 1]] * 3 + [[1, -1]] * 3)
    require("hidden-ring-full-reversibility-differs", not detailed_balance(prod0, [F(1, 6)] * 6) and detailed_balance(prod1, [F(1, 6)] * 6))
    observations["three_state"] = {"ring_generator": ring, "reversible_generator": reversible,
                                     "stationary": pi, "directed_currents": currents,
                                     "visible_generator_rows": visible0}

    # #204 coefficients: conditional remaining estimate + already-paid branch +
    # endpoint estimate. This arithmetic does not establish the analytic estimates.
    valid = [("eta-act", F(1, 192)), ("kappa-cut", F(1, 192)), ("kappa-end", F(1, 96))]
    require("204-fraction-sum", sum(x[1] for x in valid) == F(1, 48))
    require("204-distinct-payments-fit", unique_payments(valid, F(1, 48)))
    require("204-duplicate-endpoint-refused", not unique_payments(valid + [valid[-1]], F(1, 48)))
    require("204-duplicate-refused-even-with-slack", not unique_payments(valid + [valid[-1]], F(1, 24)))
    # Exact term identity supplied by source (1)-(2), not inferred from labels.
    # Coordinates: eta-cut, eta-end, kappa-cut, kappa-end.
    expansion = {"eta-act": (1, 1, 0, 0), "kappa-cut": (0, 0, 1, 0),
                 "kappa-end": (0, 0, 0, 1), "eta-end-renamed": (0, 1, 0, 0)}
    expand = lambda names: tuple(sum(expansion[n][i] for n in names) for i in range(4))
    correct_terms = ("eta-act", "kappa-cut", "kappa-end")
    require("204-equation-two-expansion", expand(correct_terms) == (1, 1, 1, 1))
    require("204-reintroduce-eta-end-changes-identity", expand(correct_terms + ("eta-end-renamed",)) == (1, 2, 1, 1))
    observations["204_arithmetic_only"] = {"conditional_shares": valid, "sum": F(1, 48),
                                             "remaining_eta_estimate": "not proved by this program",
                                             "analytic_payment_identity": "manual source audit only"}

    power, dimension = F(3, 2), F(3)
    require("NS-energy-scaling-exponent", 2 * power - dimension == 0)
    require("NS-Linfinity-scaling-exponent", power == F(3, 2))
    require("NS-initial-dissipation-exponent", 2 * (power + 1) - dimension == 2)
    observations["NS_scaling"] = {"energy_exponent": 0, "Linfinity_exponent": power,
                                    "initial_dissipation_exponent": 2,
                                    "scope": "change-of-variables exponents; no PDE solution computation"}

    for name, fn in [
        ("empty-old-family", lambda: directed_gap(set(), {(0,)})),
        ("empty-new-family", lambda: directed_gap({(0,)}, set())),
        ("time-window-mismatch", lambda: directed_gap({(0,)}, {(0, 0)})),
        ("unknown-parent", lambda: parent_gaps(old_f, {"missing": {(0, 0)}})),
    ]:
        try:
            fn()
        except ValueError:
            require(name + "-refused", True)
        else:
            require(name + "-refused", False)

    return {"scope": "finite exact counterexamples and arithmetic; not general semantic acceptance",
            "checks": checks, "observations": observations, "passed": True,
            "debt_settlement": False, "consumer_binding": "not-established"}


def json_default(obj):
    if isinstance(obj, F):
        return str(obj)
    raise TypeError(type(obj).__name__)


if __name__ == "__main__":
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--output", type=Path)
    args = parser.parse_args()
    started_wall, started_cpu = time.perf_counter(), time.process_time()
    report = audit()
    cpu_delta = time.process_time() - started_cpu
    report["actual_process_cost"] = {"wall_seconds": time.perf_counter() - started_wall,
                                     "cpu_seconds": cpu_delta if cpu_delta > 0 else None,
                                     "cpu_timer_observed_delta": cpu_delta,
                                     "cpu_note": "non-positive timer delta is below measurement resolution, not zero actual cost",
                                     "model_tokens": None, "external_model_API_calls": 0}
    encoded = json.dumps(report, ensure_ascii=False, indent=2, default=json_default) + "\n"
    if args.output:
        args.output.parent.mkdir(parents=True, exist_ok=True)
        args.output.write_text(encoded, encoding="utf-8")
    print(json.dumps({"passed": report["passed"], "checks": len(report["checks"]),
                      "actual_process_cost": report["actual_process_cost"]}, ensure_ascii=False))
