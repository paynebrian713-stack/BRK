"""Exact finite instrument audit of the actual rotating-qubit example in BL #270.

This is not the infinite U(1) bath or a device experiment. Standard library only.
"""
from __future__ import annotations

import argparse
import itertools
import json
import time
from collections import defaultdict
from fractions import Fraction as F
from pathlib import Path

ETA, KAPPA = F(4, 5), F(3, 5)
# Non-normalized state is (trace, sqrt(3)*Bloch-x, Bloch-z).
INITIAL = (F(1), F(0), F(0))


def select_and_rotate(state, outcome, *, skip=False):
    """Luders Z selection, then rotate frame by -pi/3; all coefficients rational."""
    p, x3, z = state
    if outcome not in (-1, 1):
        raise ValueError("binary measurement required")
    if skip:
        # Wrong physical protocol: skip the interaction, attach an independent bit.
        p2, xp, zp = p / 2, x3 / 2, z / 2
    else:
        p2 = (p + outcome * ETA * z) / 2
        xp = KAPPA * x3 / 2
        zp = (z + outcome * ETA * p) / 2
    return p2, xp / 2 - F(3, 2) * zp, xp / 2 + zp / 2


def branches(length, skipped=frozenset()):
    states = {(): INITIAL}
    for j in range(length):
        states = {h + (y,): select_and_rotate(s, y, skip=j in skipped)
                  for h, s in states.items() for y in (-1, 1)}
    return states


def physical_state(state):
    p, x3, z = state
    return p >= 0 and p * p >= x3 * x3 / 3 + z * z


def state_sum(states):
    return tuple(sum(s[k] for s in states) for k in range(3))


def conditional_reports(states, keep):
    if keep < 0:
        raise ValueError("negative memory")
    masses, signed = defaultdict(F), defaultdict(F)
    for history, (p, _, z) in states.items():
        label = history[-keep:] if keep else ()
        masses[label] += p
        signed[label] += ETA * z
    return {key: signed[key] / p for key, p in masses.items() if p > 0}


def risk(states, reports, label):
    result = F(0)
    for history, (p, _, z) in states.items():
        prediction = reports[label(history)]
        for y in (-1, 1):
            mass = (p + y * ETA * z) / 2
            result += mass * (y - prediction) ** 2
    return result


def joint_identity(states, keep, approximate=None):
    length = len(next(iter(states)))
    full = conditional_reports(states, length)
    recent = conditional_reports(states, keep)
    projection = lambda h: h[-keep:] if keep else ()
    full_risk = risk(states, full, lambda h: h)
    recent_risk = risk(states, recent, projection)
    deleted = sum(s[0] * (full[h] - recent[projection(h)]) ** 2 for h, s in states.items())
    fixed = recent if approximate is None else approximate
    calibration = sum(s[0] * (fixed[projection(h)] - recent[projection(h)]) ** 2 for h, s in states.items())
    actual = risk(states, fixed, projection)
    return {"full_risk": full_risk, "recent_risk": recent_risk, "delete_loss": deleted,
            "calibration": calibration, "actual_risk": actual,
            "identity": actual - full_risk == deleted + calibration,
            "recent": recent, "full": full}


def check_resource_claim(claim, needs):
    """Three-valued applicability, not a theorem or approval to erase evidence."""
    missing = [key for key in needs if claim.get(key) is None]
    return "unknown" if missing else "inputs-present-not-verified"


def run_audit():
    checks, rows = [], []

    def require(name, value):
        checks.append({"name": name, "passed": bool(value)})
        if not value:
            raise AssertionError(name)

    require("instrument-eta-kappa-normalization", ETA * ETA + KAPPA * KAPPA == 1)
    for t in range(1, 10):
        states = branches(t)
        require(f"t{t}-normalized", sum(s[0] for s in states.values()) == 1)
        require(f"t{t}-positive-actual-branch-states", all(physical_state(s) and s[0] > 0 for s in states.values()))
        for m in range(1, t + 1):
            ans = joint_identity(states, m)
            require(f"t{t}-m{m}-same-law-risk-identity", ans["identity"])
            require(f"t{t}-m{m}-positive-delete-loss", ans["delete_loss"] >= 0)
            require(f"t{t}-m{m}-source-purification-bound", ans["delete_loss"] <= F(16, 25) * F(3, 5) ** m)
            # Coarsening is the sum of actual selective post-states, not a reset of bath.
            coarse = defaultdict(list)
            for h, state in states.items():
                coarse[h[-m:]].append(state)
            require(f"t{t}-m{m}-coarsened-physical-states", all(physical_state(state_sum(v)) for v in coarse.values()))
            if m == 2:
                require(f"t{t}-m2-tight-bound", ans["delete_loss"] <= F(432, 4675))
                r, q = F(8, 25), -F(16, 125)
                expected = {(v, z): (q * v + r * z) / (1 + r * v * z)
                            for v, z in itertools.product((-1, 1), repeat=2)}
                require(f"t{t}-m2-source-fixed-table", ans["recent"] == expected)
            rows.append({"t": t, "m": m, "delete_loss": ans["delete_loss"],
                         "purification_bound": F(16, 25) * F(3, 5) ** m})

    exact = joint_identity(branches(3), 2)
    require("source-exact-Delta3-2", exact["delete_loss"] == F(5120064, 159300625))
    table = exact["recent"]
    # A finite calibration error must be paid in addition to deletion risk.
    shifted = {key: v + F(1, 100) for key, v in table.items()}
    require("calibrated-report-stays-in-range", all(abs(x) <= 1 for x in shifted.values()))
    calibrated = joint_identity(branches(3), 2, shifted)
    require("calibrated-risk-identity", calibrated["identity"])
    require("calibration-not-free", calibrated["calibration"] == F(1, 10000))
    single = joint_identity(branches(3), 1)
    require("erase-before-report-loses-source-gain", single["recent_risk"] - exact["recent_risk"] == F(6912, 116875))

    # Changed measurement schedule cannot inherit the original joint law by labels.
    nominal = branches(3)
    changed = branches(3, skipped=frozenset({1}))
    nominal_pairs = defaultdict(F)
    changed_pairs = defaultdict(F)
    for h, s in nominal.items():
        nominal_pairs[(h[0], h[2])] += s[0]
    for h, s in changed.items():
        changed_pairs[(h[0], h[2])] += s[0]
    corr0 = sum(a * b * p for (a, b), p in nominal_pairs.items())
    corr1 = sum(a * b * p for (a, b), p in changed_pairs.items())
    require("source-ignored-middle-measurement-correlation", corr0 == -F(16, 125))
    require("source-skipped-middle-measurement-correlation", corr1 == -F(8, 25))
    require("same-label-different-instrument-law-refused", nominal_pairs != changed_pairs)
    adjacent = sum(h[0] * h[1] * s[0] for h, s in nominal.items())
    lag_three = sum(h[0] * h[3] * s[0] for h, s in branches(4).items())
    require("source-adjacent-correlation", adjacent == F(8, 25))
    require("source-lag-three-correlation", lag_three == -F(184, 625))

    # Capacity / chronology: report reads current two slots before either is reset.
    for history in itertools.product((-1, 1), repeat=6):
        slots = ()
        writes = resets = reports = 0
        for t, y in enumerate(history):
            if t >= 2:
                reports += 1
                require(f"memory-{history}-t{t}-report-before-reset", slots == history[t-2:t])
                slots = slots[1:]
                resets += 1
            slots += (y,)
            writes += 1
            require(f"memory-{history}-t{t}-two-persistent-slots", len(slots) <= 2)
        require(f"memory-{history}-resource-counts", (writes, resets, reports) == (6, 4, 4))

    costs = {"persistent_bits": 2, "score_windows": 4, "couplings": 6,
             "slot_resets_and_disposals": 4, "initialized_auxiliary_supply": 6,
             "clock_cost": None, "calibration_cost": None, "report_cost": None,
             "work": None, "heat": None}
    require("unknown-work-and-heat-not-zero", check_resource_claim(costs, ["work", "heat"]) == "unknown")
    require("operation-counts-do-not-pay-total-cost", check_resource_claim(costs, ["clock_cost", "calibration_cost", "report_cost"]) == "unknown")
    return {"scope": "actual finite rotating-qubit instrument; exact rational enumeration through nine observed windows",
            "checks": checks, "risk_rows": rows,
            "Delta3_2": exact["delete_loss"], "tight_m2_bound": F(432, 4675),
            "fixed_m2_table": {str(k): v for k, v in table.items()},
            "calibration_example": {k: v for k, v in calibrated.items() if k not in {"recent", "full"}},
            "protocol_negative": {"ignored_middle_correlation": corr0, "skipped_middle_correlation": corr1},
            "erase_before_report_extra_risk": single["recent_risk"] - exact["recent_risk"],
            "resource_example": costs, "total_physical_cost_status": "unknown",
            "U1_bath_theorem_verified": False, "independent_Lean_acceptance": False,
            "debt_settlement": False, "passed": True}


def encode(obj):
    if isinstance(obj, F):
        return str(obj)
    raise TypeError(type(obj).__name__)


if __name__ == "__main__":
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--output", type=Path)
    args = parser.parse_args()
    start_wall, start_cpu = time.perf_counter(), time.process_time()
    report = run_audit()
    cpu = time.process_time() - start_cpu
    report["actual_cost"] = {"wall_seconds": time.perf_counter() - start_wall,
                             "cpu_seconds": cpu if cpu > 0 else None,
                             "cpu_timer_delta": cpu, "model_tokens": None,
                             "external_model_API_calls": 0}
    text = json.dumps(report, ensure_ascii=False, indent=2, default=encode) + "\n"
    if args.output:
        args.output.parent.mkdir(parents=True, exist_ok=True)
        args.output.write_text(text, encoding="utf-8")
    print(json.dumps({"passed": report["passed"], "checks": len(report["checks"]),
                      "Delta3_2": str(report["Delta3_2"]), "actual_cost": report["actual_cost"]}, ensure_ascii=False))
