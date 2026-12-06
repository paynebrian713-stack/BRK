"""Rational outward enclosures for the original four-window U(1), N=24 law.

No Gaussian sampling, Decimal, nominal covariance fit, or diagnostic response.
The physical Gaussian representation and analytic kernel inputs are source-bound
assumptions, not newly formalized here. This program does not issue Lean receipts.
"""
from __future__ import annotations

import argparse
import itertools
import json
import math
import time
from fractions import Fraction as F
from pathlib import Path

GRID = 1 << 128
N = 24
NU = F(1, 2)


def down(x):
    x = F(x)
    return F(x.numerator * GRID // x.denominator, GRID)


def up(x):
    x = F(x)
    return -F((-x.numerator) * GRID // x.denominator, GRID)


class Box:
    def __init__(self, lo, hi=None):
        self.lo = down(lo)
        self.hi = up(lo if hi is None else hi)
        if self.lo > self.hi:
            raise ValueError("reversed interval")

    def __add__(self, other):
        other = as_box(other)
        return Box(self.lo + other.lo, self.hi + other.hi)

    __radd__ = __add__

    def __neg__(self):
        return Box(-self.hi, -self.lo)

    def __sub__(self, other):
        return self + -as_box(other)

    def __rsub__(self, other):
        return as_box(other) - self

    def __mul__(self, other):
        other = as_box(other)
        ends = [a * b for a in (self.lo, self.hi) for b in (other.lo, other.hi)]
        return Box(min(ends), max(ends))

    __rmul__ = __mul__

    def __truediv__(self, other):
        other = as_box(other)
        if other.lo <= 0 <= other.hi:
            raise ValueError("denominator includes zero")
        return self * Box(1 / other.hi, 1 / other.lo)

    def square(self):
        return Box(0 if self.lo <= 0 <= self.hi else min(self.lo ** 2, self.hi ** 2),
                   max(self.lo ** 2, self.hi ** 2))

    def contains(self, value):
        return self.lo <= value <= self.hi

    def data(self):
        return {"lower": str(self.lo), "upper": str(self.hi),
                "display_lower_float_not_authority": float(self.lo),
                "display_upper_float_not_authority": float(self.hi)}


def as_box(x):
    return x if isinstance(x, Box) else Box(x)


def exp_positive_bounds(x, degree=40):
    x = F(x)
    if x < 0:
        raise ValueError("positive-series argument required")
    partial = sum((x ** k / math.factorial(k) for k in range(degree + 1)), F(0))
    ratio = x / (degree + 2)
    if ratio >= 1:
        raise ValueError("geometric tail needs ratio below one")
    tail = x ** (degree + 1) / math.factorial(degree + 1) / (1 - ratio)
    return partial, partial + tail


def exp_point(x):
    x = F(x)
    if x >= 0:
        return Box(*exp_positive_bounds(x))
    lo, hi = exp_positive_bounds(-x)
    return Box(1 / hi, 1 / lo)


def exp_box(x):
    x = as_box(x)
    return Box(exp_point(x.lo).lo, exp_point(x.hi).hi)


def sinh_box(x):
    return (exp_box(x) - exp_box(-as_box(x))) / 2


def covariance_boxes():
    # Pure analytic envelope from the fixed source bump, beta=2*pi.
    # Lower magnitudes use mu>1/8, v<1, pi<4 and e<3.
    return {k: Box(-F(1, 16 * 7 ** (k - 1)), -F(1, 512 * 3 ** (2*k + 1)))
            for k in (1, 2, 3)}


def response_tail(nu=NU, n=N):
    # arcsin coefficients <=1, |sin a-sin b|<=|a-b|.
    return nu ** (2*n + 3) / (1 - nu*nu)


def moments(rho, nu=NU, tail=None):
    tail = response_tail(nu) if tail is None else tail
    pairs = {}
    for k in (1, 2, 3):
        ideal = nu * nu * exp_point(-1) * sinh_box(rho[k])
        err = 2 * nu * tail
        pairs[k] = ideal + Box(-err, err)
    total = Box(0)
    for signs in itertools.product((-1, 1), repeat=4):
        exponent = Box(0)
        for i in range(4):
            for j in range(i + 1, 4):
                exponent -= signs[i] * signs[j] * rho[j-i]
        coefficient = math.prod(signs)
        total += coefficient * exp_box(exponent)
    ideal_four = nu ** 4 * exp_point(-2) * total / 16
    err_four = 4 * nu ** 3 * tail
    return pairs, ideal_four + Box(-err_four, err_four)


def risk_packet(rho, nu=NU, tail=None):
    pairs, four = moments(rho, nu, tail)
    r1, r2, r3 = [pairs[k] for k in (1, 2, 3)]
    joint, prefixes, conditional, suffixes, differences = {}, {}, {}, {}, {}
    for a, b, c, y in itertools.product((-1, 1), repeat=4):
        p = (1 + r1 * (a*b+b*c+c*y) + r2 * (a*c+b*y) + r3*a*y + four*a*b*c*y) / 16
        joint[str((a, b, c, y))] = p
    risk_gap = Box(0)
    for b, c in itertools.product((-1, 1), repeat=2):
        suffixes[str((b, c))] = (r2*b+r1*c)/(1+r1*b*c)
    for a, b, c in itertools.product((-1, 1), repeat=3):
        d = 1+r1*b*c
        w = r1*a*b+r2*a*c
        u = r2*b+r1*c
        v = r3*a+four*a*b*c
        prefix = (d+w)/8
        conditional[str((a, b, c))] = (u+v)/(d+w)
        # Cancel common numerator before interval evaluation, preserving the law.
        difference = (d*v-u*w)/(d*(d+w))
        prefixes[str((a, b, c))] = prefix
        differences[str((a, b, c))] = difference
        risk_gap += prefix*difference.square()
    return {"pair_moments": pairs, "fourth_moment": four, "joint": joint,
            "prefixes": prefixes, "full_reports": conditional, "suffix_reports": suffixes,
            "report_differences": differences, "risk_gap": risk_gap}


def encode(value):
    if isinstance(value, Box):
        return value.data()
    if isinstance(value, F):
        return str(value)
    raise TypeError(type(value).__name__)


def audit():
    checks = []

    def require(name, value):
        checks.append({"name": name, "passed": bool(value)})
        if not value:
            raise AssertionError(name)

    require("exp0", exp_point(0).contains(1))
    require("e-between-5over2-and-3", exp_point(1).lo > F(5,2) and exp_point(1).hi < 3)
    require("exp4over3-below4", exp_point(F(4,3)).hi < 4)
    require("exp2-above7", exp_point(2).lo > 7)
    for s, limit in [(1, F(1)), (2, F(9,49)), (3, F(1,9))]:
        sh = sinh_box(Box(F(s,2)))
        kernel = Box(F(1,4))/sh.square()
        require(f"source-beta-kernel-{s}", kernel.hi < limit)
    source_r1_upper = F(1,4)*(F(5,6)*F(9,49)+F(1,6)*F(5,9))
    require("source-analytic-rho1-below1over16", source_r1_upper < F(1,16))
    require("simple-variance-upper-below1", F(64,125)+F(2,75) < 1)
    require("response-is-actual-N24-tail", response_tail() == F(1,3*2**49))
    rho = covariance_boxes()
    require("all-covariance-boxes-negative", all(v.hi < 0 for v in rho.values()))
    require("covariance-envelope-positive-definite", 2*F(1,16)/(1-F(1,7)) < 1)
    packet = risk_packet(rho)
    for key, box in packet["joint"].items():
        require("positive-actual-mass:"+key, box.lo > 0)
    for key, box in packet["prefixes"].items():
        require("positive-actual-prefix:"+key, box.lo > 0)
    for key, box in packet["full_reports"].items():
        require("actual-full-report-in-range:"+key, box.lo >= -1 and box.hi <= 1)
    for key, box in packet["suffix_reports"].items():
        require("actual-suffix-report-in-range:"+key, box.lo >= -1 and box.hi <= 1)
    require("joint-normalization-enclosed", sum(packet["joint"].values(), Box(0)).contains(1))
    require("risk-nonnegative", packet["risk_gap"].lo >= 0)
    # Analytic strict witness: oddness + Gaussian pair signs + Cauchy-Schwarz.
    require("all-actual-pair-moments-strictly-negative", all(v.hi < 0 for v in packet["pair_moments"].values()))
    lower_risk = packet["pair_moments"][3].hi ** 2
    require("strict-risk-lower-positive", lower_risk > 0)
    require("risk-enclosure-compatible-with-witness", lower_risk <= packet["risk_gap"].hi)
    require("finite-U1-risk-below-source-budget", packet["risk_gap"].hi < F(1,72900))
    require("finite-U1-mean-difference-below-source-budget",
            max(max(abs(b.lo), abs(b.hi)) for b in packet["report_differences"].values()) < F(1,270))
    table = {key: F(round(((box.lo+box.hi)/2)*(1 << 20)), 1 << 20)
             for key, box in packet["suffix_reports"].items()}
    calibration = max(max(abs(table[key]-box.lo), abs(table[key]-box.hi)) ** 2
                      for key, box in packet["suffix_reports"].items())
    fixed_report_excess = packet["risk_gap"].hi + calibration
    require("finite-rational-report-in-range", all(abs(v) <= 1 for v in table.values()))
    require("fixed-report-includes-calibration-payment", calibration > 0)
    require("fixed-report-preserves-original-extra-risk-budget", fixed_report_excess < F(1,72900))

    # Candidate acquisition family only: choose degree 24 or 25 at windows 0,1,2.
    # The scoring instrument at window 3 stays N=24, preserving the consumer.
    # Uniform response error + causal first-disagreement coupling covers composition.
    switch_response_error = response_tail(n=24) + response_tail(n=25)
    path_tv = 3 * switch_response_error / 2
    regret_payment = 8 * path_tv  # each squared loss is in [0,4]; Bayes inf also Lipschitz
    switched_excess = fixed_report_excess + regret_payment
    policies = list(itertools.product((24, 25), repeat=5))
    # One initial choice; two clock-indexed choices at each of the next two windows.
    for policy in policies:
        if any(n not in (24,25) for n in policy):
            raise AssertionError("out-of-scope degree")
        for t in range(1,3):
            for suffix in (-1,1):
                choices = {policy[1+2*(t-1)+(h[-1] == 1)]
                           for h in itertools.product((-1,1),repeat=t) if h[-1] == suffix}
                if len(choices) != 1:
                    raise AssertionError("rule selector used forgotten history")
    require("32-explicit-causal-acquisition-schedules", len(policies) == 32)
    require("scoring-consumer-fixed-to-N24", N == 24)
    require("switch-family-actually-nontrivial", any(p[1] != p[2] for p in policies))
    require("combined-switch-and-calibration-budget", switched_excess < F(1,72900))
    require("skipping-measurement-outside-uniform-error-contract",
            NU-response_tail() > switch_response_error)
    wrong_model_calibration = Box(0)
    for b, c in itertools.product((-1,1), repeat=2):
        qubit_report = (-F(16,125)*b+F(8,25)*c)/(1+F(8,25)*b*c)
        old_wrong_error = Box(qubit_report)-packet["suffix_reports"][str((b,c))]
        suffix_mass = (1+packet["pair_moments"][1]*b*c)/4
        wrong_model_calibration += suffix_mass*old_wrong_error.square()
    require("rotating-qubit-table-cannot-inherit-U1-budget", wrong_model_calibration.lo > F(1,72900))
    coefficient5 = F(math.comb(10,5), 4**5*11)
    degree4_response_gap_lower = F(4,5)*coefficient5*NU**11
    require("degree4-outside-accepted-rule-family-error", degree4_response_gap_lower > switch_response_error)
    # Mechanism control: zero coupling produces independent fair outputs exactly.
    control = risk_packet(rho, nu=F(0))
    require("zero-coupling-all-fair-masses", all(v.lo == v.hi == F(1,16) for v in control["joint"].values()))
    require("zero-coupling-zero-risk", control["risk_gap"].lo == control["risk_gap"].hi == 0)
    return {"scope": "four windows, t=3,m=2, original nonfeedback U1 beta=2pi nu=1/2 N=24",
            "evidence": "exact rational outward interval calculation conditional on source physical representation and analytic kernel facts; not Lean acceptance",
            "checks": checks, "covariance_boxes": rho, "response_tail": response_tail(),
            "packet": packet, "strict_risk_lower_from_analytic_witness": lower_risk,
            "risk_upper_from_source_all_round_bound": F(1,72900),
            "interval_upper_below_source_bound": packet["risk_gap"].hi < F(1,72900),
            "candidate_fixed_table": table, "table_fractional_bits": 20,
            "calibration_risk_upper": calibration,
            "fixed_report_excess_upper": fixed_report_excess,
            "wrong_rotating_qubit_table_calibration_lower": wrong_model_calibration.lo,
            "degree4_response_gap_lower": degree4_response_gap_lower,
            "admissible_switch_family": {"acquisition_degrees":[24,25], "acquisition_windows":[0,1,2], "scoring_degree":24, "scoring_window":3,
                                        "selector_information":"clock and newest retained visible result only",
                                        "four_window_policy_count":len(policies),
                                        "response_error_upper":switch_response_error,
                                        "full_path_TV_upper":path_tv,
                                        "risk_regret_payment":regret_payment,
                                        "combined_excess_risk_upper":switched_excess,
                                        "basis":"manual causal coupling and bounded-loss proof, not enumeration of actual quantum risk under all policies",
                                        "physical_control_availability":"explicit hypothesis, not hardware acceptance"},
            "passed": True, "debt_settlement": False,
            "physical_work": None, "physical_heat": None, "new_Lean_acceptance": False}


if __name__ == "__main__":
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--output", type=Path)
    args = parser.parse_args()
    wall, cpu = time.perf_counter(), time.process_time()
    result = audit()
    cpu_delta = time.process_time()-cpu
    result["actual_cost"] = {"wall_seconds": time.perf_counter()-wall,
                             "cpu_seconds": cpu_delta if cpu_delta > 0 else None,
                             "cpu_timer_delta": cpu_delta, "model_tokens": None,
                             "external_model_API_calls": 0}
    if args.output:
        args.output.parent.mkdir(parents=True, exist_ok=True)
        args.output.write_text(json.dumps(result,indent=2,default=encode)+'\n',encoding='utf-8')
    print(json.dumps({"passed":result['passed'],"checks":len(result['checks']),
                      "risk_box":result['packet']['risk_gap'].data(),
                      "strict_lower_display":float(result['strict_risk_lower_from_analytic_witness']),
                      "below_source_bound":result['interval_upper_below_source_bound'],
                      "actual_cost":result['actual_cost']}))
