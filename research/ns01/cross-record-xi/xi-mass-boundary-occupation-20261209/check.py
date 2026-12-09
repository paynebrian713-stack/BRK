"""Retrospective exact algebra checks for mass-boundary occupation.

Piecewise paths and the self-consistent mass profile are scalar tests, not
NS solutions or original-gate counterexamples. Continuous PDE smoothing,
energy, finite-overlap and trace estimates are proved in README.md; these
checks do not formally certify those arguments.
"""
from fractions import Fraction as R
from pathlib import Path
import json
import sympy as s

checks = []


def record(name, condition):
    passed = bool(condition)
    checks.append({"name": name, "passed": passed})
    if not passed:
        raise AssertionError(name)


def same(name, lhs, rhs=0):
    record(name, s.simplify(lhs-rhs) == 0)


x, K, mass = s.symbols("x K mass", positive=True)
q = s.Function("q")(x)
d = K*s.sqrt(mass*q)
same("mass-clock derivative has K*B/(2V) coefficient",
     s.diff(d, x), K*mass*s.diff(q, x)/(2*s.sqrt(mass*q)))
same("mass-clock derivative has K^2*B/(2d) coefficient",
     s.diff(d, x), K*K*mass*s.diff(q, x)/(2*d))
same("old mass-clock integral is derivative of 2sqrt(Q/B)",
     s.diff(2*s.sqrt(q/mass), x), s.diff(q, x)/s.sqrt(mass*q))

N0 = (8-44*x+96*x*x)/(3*K)
N1 = (4*x+2)/(3*K)
Q0 = (8*x-22*x*x+32*x**3)/(3*K)
Q1 = 2*(x+s.Rational(1, 2))**2/(3*K)
mass0 = s.Rational(3, 2)/K
join = s.Rational(1, 4)
same("self-consistent Q'=N on both pieces",
     (s.diff(Q0, x)-N0)**2+(s.diff(Q1, x)-N1)**2)
same("mass profile is continuous at seam", N0.subs(x, join), N1.subs(x, join))
same("mass profile has matching first derivative at seam",
     s.diff(N0, x).subs(x, join), s.diff(N1, x).subs(x, join))
same("cumulative Q is continuous at seam", Q0.subs(x, join), Q1.subs(x, join))
same("mass profile integrates to its own B",
     s.integrate(N0, (x, 0, join))+s.integrate(N1, (x, join, 1)), mass0)
record("Q endpoints and strict positivity of mass",
       Q0.subs(x, 0) == 0 and s.simplify(Q1.subs(x, 1)-mass0) == 0
       and s.discriminant(8-44*x+96*x*x, x) == -1136
       and 96 > 0 and N1.subs(x, join).is_positive)
P = 4*x-11*x*x+16*x**3
same("initial lag square uses same B and Q", K*K*mass0*Q0, P)
same("late lag square gives exact old-time stall",
     K*K*mass0*Q1, (x+s.Rational(1, 2))**2)
same("initial lag joins linear stalled lag with cubic deficit",
     (x+s.Rational(1, 2))**2-P, (1-4*x)**3/4)
same("strict initial retreat polynomial identity",
     s.diff(P, x)**2-4*P,
     16*(1-4*x)**2*(9*x*x-4*x+1))
record("initial retreat has positive P' and positive residual factor",
       s.discriminant(s.diff(P, x), x) == -284
       and s.discriminant(9*x*x-4*x+1, x) == -20)
same("stalled occupation atom is exactly 3/4", 1-join, s.Rational(3, 4))
same("receiver-mass weighting retains a positive stalled atom",
     s.integrate(N1, (x, join, 1)), s.Rational(9, 8)/K)

# Exact affine paths. d=t-sigma is nondecreasing; d(0)=0.
# Including slopes 0, positive <1, and 1 exercises both stalls and folds.
def path(pieces):
    out, start_t, start_sig = [], R(0), R(0)
    for duration, slope in pieces:
        duration, slope = R(duration), R(slope)
        assert duration > 0 and slope <= 1
        end_t = start_t+duration
        out.append((start_t, end_t, start_sig, slope))
        start_sig += slope*duration
        start_t = end_t
    return out


def poly_integral(segment, degree):
    ta, tb, va, slope = segment
    if slope == 0:
        return (tb-ta)*va**degree
    vb = va+slope*(tb-ta)
    return (vb**(degree+1)-va**(degree+1))/(slope*(degree+1))


def occupation(segment, lo, hi):
    """dt occupation of the closed source interval, including singleton atoms."""
    ta, tb, va, slope = segment
    if slope == 0:
        return tb-ta if lo <= va <= hi else R(0)
    left, right = sorted((ta+(lo-va)/slope, ta+(hi-va)/slope))
    return max(R(0), min(tb, right)-max(ta, left))


profiles = []
for first in (R(-1), R(-2), R(-3)):
    for later in (R(0), R(1, 2), R(1)):
        profiles.append(path([
            (1, first), (R(3, 4), 0),
            (R(1, 2), later), (R(1, 3), -1),
            (R(2, 3), R(1, 2))]))
profiles.append(path([(1, -2), (1, R(1, 2)), (R(1, 2), 0)]))
profiles.append(path([(1, 1), (R(1, 2), 0), (1, R(-1, 2)), (1, 1)]))
profiles.append(path([(1, 0), (1, 0), (1, 1)]))
poly_count = 0
poly_ok = True
for profile in profiles:
    last = profile[-1]
    sig_end = last[2]+last[3]*(last[1]-last[0])
    for power in range(5):
        dt_value = sum((poly_integral(seg, power) for seg in profile), R(0))
        dd_value = sum(((1-seg[3])*poly_integral(seg, power)
                        for seg in profile), R(0))
        oriented = sig_end**(power+1)/R(power+1)
        poly_ok &= dt_value == oriented+dd_value
        poly_count += 1
record("oriented occupation balance on 60 exact polynomial/path pairs", poly_ok)

old_sets = [(R(-4), R(-2)), (R(-2), R(-1, 2)),
            (R(-7, 4), R(-3, 4)), (R(-3, 4), R(-1, 8)),
            (R(-1), R(-1)), (R(-2), R(-2))]
indicator_count = 0
indicator_ok = subset_ok = True
for profile in profiles:
    last = profile[-1]
    sig_end = last[2]+last[3]*(last[1]-last[0])
    total_age = sum(((1-seg[3])*(seg[1]-seg[0]) for seg in profile), R(0))
    for lo, hi in old_sets:
        occ = [occupation(seg, lo, hi) for seg in profile]
        dt_value = sum(occ, R(0))
        dd_value = sum(((1-seg[3])*v for seg, v in zip(profile, occ)), R(0))
        negative_oriented = (max(R(0), min(R(0), hi)-max(sig_end, lo))
                             if sig_end < 0 else R(0))
        indicator_ok &= (dt_value == dd_value-negative_oriented
                         and dt_value <= dd_value <= total_age)
        # A proper receiving-time subset must use the FULL age measure.
        subset_value = sum((v for i, v in enumerate(occ) if i % 2), R(0))
        subset_ok &= subset_value <= dd_value
        indicator_count += 1
record("old-set domination with 72 exact intervals including atoms", indicator_ok)
record("actual-subset inequality keeps full receiver-band age measure", subset_ok)

forward_profile = profiles[9]
old_lo, old_hi = R(-19, 10), R(-8, 5)
forward_dt = occupation(forward_profile[1], old_lo, old_hi)
forward_dd = (1-forward_profile[1][3])*forward_dt
whole_dd = sum(((1-seg[3])*occupation(seg, old_lo, old_hi)
                for seg in forward_profile), R(0))
record("old occupation comparison is not a pointwise dt<=dd claim",
       forward_dt == R(3, 5) and forward_dd == R(3, 10)
       and forward_dt <= whole_dd == R(3, 4))

# Time dependence cannot be hidden inside the one-variable balance.
# sigma=-t, d=2t on [0,1], and F(t,s)=t*s.
t, y = s.symbols("t y", real=True)
time_dependent = t*y
dt_curve = s.integrate(time_dependent.subs(y, -t), (t, 0, 1))
dd_curve = 2*dt_curve
frozen_terminal = s.integrate(time_dependent.subs(t, 1), (y, 0, -1))
record("freezing receiver dependence produces a false occupation identity",
       s.simplify(dt_curve-frozen_terminal-dd_curve) != 0)
primitive = s.integrate(time_dependent, y)
correction = s.integrate(s.diff(primitive, t).subs(y, -t), (t, 0, 1))
same("time-dependent primitive needs its extra receiver derivative",
     dt_curve, frozen_terminal-correction+dd_curve)

# Spatial measure conversion, endpoint sign and actual coefficient bookkeeping.
r, omega, adj = s.symbols("r omega adj", real=True, nonzero=True)
same("five-dimensional Omega norm is physical meridional vorticity norm",
     (omega/r)**2*r**3, omega**2*r)
inner = s.symbols("inner", real=True)
weight = s.symbols("weight", nonnegative=True)
same("left Abel endpoint keeps original minus J sign", -weight*(-inner), weight*inner)
Arec, Mn = s.symbols("Arec Mn", positive=True)
gap = s.symbols("gap", integer=True, positive=True)
same("source trace coefficient equals critical receiver mass times 2^-gap",
     (Arec*2**gap)*(Mn/2**gap)**2*mass,
     Arec*2**(-gap)*Mn**2*mass)
h, tau, C0, Mj = s.symbols("h tau C0 Mj", positive=True)
same("time-translated clock preserves the same square-root mass definition",
     K*K*(h*mass0)*(h*Q1), h*h*(x+s.Rational(1, 2))**2)
same("small absolute B does not force small critical stall duration",
     (Mj**2*s.Rational(3, 4)*h).subs(h, C0/Mj**2), 3*C0/4)

scales = {
    "M": 1, "B": -2, "e": -1, "Omega_L25_squared": 1,
    "source_trace_dt": -1, "H_L25_squared": 3,
    "receiver_exposure_dt": 1, "dt": -2, "Pc": 0,
}
record("moving source trace has physical length scaling",
       scales["Omega_L25_squared"]+scales["dt"] == scales["source_trace_dt"])
record("actual receiver exposure has opposite length scaling",
       scales["H_L25_squared"]+scales["dt"] == scales["receiver_exposure_dt"])
record("Cauchy edge work and source critical coefficient are scale invariant",
       2*scales["M"]+scales["B"] == 0
       and (2*scales["M"]+scales["B"]+scales["e"]
            +scales["receiver_exposure_dt"])/2 == scales["Pc"])

result = {
    "date": "2026-12-09",
    "classification": "retrospective exact auxiliary checks; not an NS realization",
    "base_main": "77d062953434e60ffe5249c773c20cb49f703293",
    "passed": all(row["passed"] for row in checks),
    "named_checks": len(checks),
    "exact_case_counts": {
        "affine_paths": len(profiles),
        "polynomial_occupation_identities": poly_count,
        "old_interval_and_atom_comparisons": indicator_count,
    },
    "stall_model": {
        "receiver_interval": "[0,1]",
        "old_source_atom": "-1/2",
        "occupation_atom": "3/4",
        "mass_weighted_atom": "9/(8K)",
        "model_type": "positive C1 self-consistent scalar mass clock; not NS",
    },
    "checks": checks,
    "limits": [
        "No NS solution or actual-gate counterexample is constructed by the scalar tests.",
        "PDE smoothing, full enstrophy energy, finite overlap and Tonelli trace proof are analytic dependencies.",
        "No bound is supplied for critical receiver masses or actual adjoint exposures.",
        "No original Pc/256+C, late-row kappa bound or continuation theorem is certified.",
        "Not peer review, originality verification or a Lean certificate.",
    ],
}
target = Path(__file__).with_name("check.json")
target.write_text(json.dumps(result, ensure_ascii=False, indent=2)+"\n", encoding="utf-8")
print(json.dumps({key: result[key] for key in ("passed", "named_checks", "exact_case_counts")}))
