"""Recompute the rational posterior diagnostic explicitly specified in BL #272.

The rational response and fixed spectral vectors are diagnostics, not N=24 or a
Gaussian-bath integration. Do not export these results as the U(1) theorem.
"""
from __future__ import annotations

import itertools
import argparse
import json
import math
import time
from collections import defaultdict
from fractions import Fraction as F
from pathlib import Path


def response(x):
    return x / (2 * (1 + abs(x)))


def joint(spectrum, memory, alpha=F(1, 3), activation=F(1, 11)):
    states = {((), ()): F(1)}
    for t, w in enumerate(spectrum):
        out = {}
        for (ys, zs), mass in states.items():
            phase = -sum(alpha * zs[t-lag] * ys[t-lag] / lag
                         for lag in range(1, min(memory, t) + 1))
            mu = response(w + phase)
            for y, z in itertools.product((-1, 1), (0, 1)):
                out[(ys + (y,), zs + (z,))] = mass * (1 + y * mu) / 2 * (activation if z else 1 - activation)
        states = out
    return states


def reports_and_risks(hidden_joint, keep=2):
    visible = defaultdict(F)
    for (ys, _zs), mass in hidden_joint.items():
        visible[ys] += mass
    full_mass, full_score = defaultdict(F), defaultdict(F)
    short_mass, short_score = defaultdict(F), defaultdict(F)
    for ys, mass in visible.items():
        h, y = ys[:-1], ys[-1]
        label = h[-keep:]
        full_mass[h] += mass
        full_score[h] += y * mass
        short_mass[label] += mass
        short_score[label] += y * mass
    full = {h: full_score[h] / p for h, p in full_mass.items()}
    short = {h: short_score[h] / p for h, p in short_mass.items()}
    full_risk = sum(p * (ys[-1] - full[ys[:-1]]) ** 2 for ys, p in visible.items())
    short_risk = sum(p * (ys[-1] - short[ys[:-1][-keep:]]) ** 2 for ys, p in visible.items())
    gap = sum(p * (full[h] - short[h[-keep:]]) ** 2 for h, p in full_mass.items())

    latent_mass, latent_score = defaultdict(F), defaultdict(F)
    post_active = defaultdict(F)
    for (ys, zs), mass in hidden_joint.items():
        key = (ys[:-1], zs[:-1])
        latent_mass[key] += mass
        latent_score[key] += ys[-1] * mass
        post_active[ys[:-1]] += zs[0] * mass
    latent_mean = {h: latent_score[h] / p for h, p in latent_mass.items()}
    leaked_risk = sum(p * (ys[-1] - latent_mean[(ys[:-1], zs[:-1])]) ** 2
                      for (ys, zs), p in hidden_joint.items())
    active = {h: post_active[h] / p for h, p in full_mass.items()}
    return {"normalization": sum(visible.values()), "full_risk": full_risk,
            "suffix_risk": short_risk, "gap": gap, "leaked_flag_risk": leaked_risk,
            "active_posteriors": active, "short_table": short,
            "risk_identity": short_risk - full_risk == gap}


def exp_upper(x, n=12):
    # All terms positive. Ratios after term n+1 are at most x/(n+2).
    ratio = x / (n + 2)
    if not 0 <= ratio < 1:
        raise ValueError("tail ratio must be below one")
    partial = sum(x ** k / math.factorial(k) for k in range(n + 1))
    next_term = x ** (n + 1) / math.factorial(n + 1)
    return partial + next_term / (1 - ratio)


def audit():
    checks, runs = [], []

    def require(name, value):
        checks.append({"name": name, "passed": bool(value)})
        if not value:
            raise AssertionError(name)

    spectra = [(F(0), F(1, 8), -F(1, 4), F(2, 5)),
               (-F(1, 8), F(1, 6), F(0), -F(1, 3))]
    for si, spectrum in enumerate(spectra):
        for memory in (1, 2, 3):
            data = joint(spectrum, memory)
            out = reports_and_risks(data)
            name = f"spectrum{si}-M{memory}"
            require(name + "-hidden-masses-normalized", sum(data.values()) == 1)
            require(name + "-all-branches-positive", all(p > 0 for p in data.values()))
            require(name + "-visible-law-normalized", out["normalization"] == 1)
            require(name + "-same-visible-law-orthogonality", out["risk_identity"])
            require(name + "-suffix-risk-at-least-full", out["gap"] >= 0)
            require(name + "-unread-flags-improve-apparent-risk", out["leaked_flag_risk"] < out["full_risk"])
            require(name + "-posterior-activation-is-not-prior",
                    any(p != F(1, 11) for p in out["active_posteriors"].values()))
            runs.append({"spectrum": spectrum, "M": memory,
                         **{k: v for k, v in out.items() if k not in {"active_posteriors", "short_table"}},
                         "activation_prior": F(1, 11),
                         "activation_posterior_min": min(out["active_posteriors"].values()),
                         "activation_posterior_max": max(out["active_posteriors"].values())})

    d4 = sum(F(1, k) for k in range(1, 5))
    e_bound = exp_upper(F(5, 4))
    require("source-exp-five-fourths-below-four", e_bound < 4)
    require("source-M4-harmonic-sum", d4 == F(25, 12))
    require("source-alpha1-p1per1000-M4-admissible", F(4, 999) * d4 ** 2 < F(1, 49))
    d64 = sum(F(1, k) for k in range(1, 65))
    require("same-p-does-not-justify-M64", F(1, 1000) * d64 ** 2 > F(1, 49))
    return {"scope": "#272 explicitly specified rational posterior diagnostic, not actual Gaussian/N24 response",
            "checks": checks, "runs": runs,
            "source_condition": {"alpha": 1, "p": F(1, 1000), "M4_upper": F(4, 999) * d4 ** 2,
                                 "limit": F(1, 49), "M64_lower": F(1, 1000) * d64 ** 2},
            "passed": True, "independent_Lean_acceptance": False,
            "U1_bath_theorem_verified": False, "debt_settlement": False}


def encode(obj):
    if isinstance(obj, F):
        return str(obj)
    raise TypeError(type(obj).__name__)


if __name__ == "__main__":
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--output", type=Path)
    args = parser.parse_args()
    started, cpu_started = time.perf_counter(), time.process_time()
    result = audit()
    cpu = time.process_time() - cpu_started
    result["actual_cost"] = {"wall_seconds": time.perf_counter() - started,
                             "cpu_seconds": cpu if cpu > 0 else None,
                             "cpu_timer_delta": cpu, "model_tokens": None, "external_model_API_calls": 0}
    if args.output:
        args.output.parent.mkdir(parents=True, exist_ok=True)
        args.output.write_text(json.dumps(result, indent=2, ensure_ascii=False, default=encode) + "\n", encoding="utf-8")
    print(json.dumps({"passed": True, "checks": len(result["checks"]), "actual_cost": result["actual_cost"]}))
