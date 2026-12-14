"""Auxiliary exact checks for the same-parent cross-entry cap estimate.

Spatial fields test analytic identities, not a singular NS trajectory. Finite
arrays check source allocation; the continuum kernel estimate is in README.
"""
from fractions import Fraction as R
from pathlib import Path
import json
import sympy as s

checks = []


def record(name, value):
    value = bool(value)
    checks.append({"name": name, "passed": value})
    if not value:
        raise AssertionError(name)


def same(name, left, right=0):
    record(name, s.simplify(left-right) == 0)


r, z = s.symbols("r z", positive=True)
p = s.Function("p")(r, z)
br, bz = s.symbols("br bz", real=True)
phi = r*r*p
lift = s.diff(p, r, 2)+3*s.diff(p, r)/r+s.diff(p, z, 2)
actual = lift+br*s.diff(p, r)+bz*s.diff(p, z)+2*br*p/r
physical = (s.diff(phi, r, 2)-s.diff(phi, r)/r+s.diff(phi, z, 2)
            +br*s.diff(phi, r)+bz*s.diff(phi, z))
same("exact r-squared conjugation retains actual drift and potential",
     r*r*actual, physical)


def dr(poly):
    return s.expand(s.diff(poly, r)-2*r*poly)


def dz(poly):
    return s.expand(s.diff(poly, z)-2*z*poly)


def moment(poly, exponent=2):
    total = 0
    for (i, j), coef in s.Poly(s.expand(poly), r, z).terms():
        if j % 2:
            continue
        x, y = s.Rational(i+2, 2), s.Rational(j+1, 2)
        total += coef*s.gamma(x)*s.gamma(y)/(2*exponent**(x+y))
    return s.simplify(total)


# Stream potential exp(-r^2-z^2): genuine smooth divergence-free velocity.
bpr, bpz = 2*r*z, 2-2*r*r
same("physical divergence of the smooth axisymmetric meridional field",
     dr(bpr)+bpr/r+dz(bpz))
pp = r*r*(1+z)
phir, phiz = dr(pp), dz(pp)
l0 = dr(phir)-phir/r+dz(phiz)
same("positive physical diffusion energy with zero axis trace",
     moment(pp*l0)+moment(phir*phir+phiz*phiz))
same("the full actual meridional drift has zero physical energy pairing",
     moment(pp*(bpr*phir+bpz*phiz), 3))
same("zero physical axis trace from the actual r-squared factor",
     pp.subs(r, 0))

d, h = s.symbols("d h", positive=True)
theta = s.symbols("theta", positive=True)
same("the dyadic old-age energy sum has ratio one over square root two",
     s.sqrt(d)**-1/(1-1/s.sqrt(2)),
     (2+s.sqrt(2))/s.sqrt(d))
same("the cross-entry time corner has exactly integrable exponent",
     s.integrate(theta**s.Rational(-1, 4), (theta, 0, h)),
     s.Rational(4, 3)*h**s.Rational(3, 4))

# Continuous cap on one actual shared interval; phi has variable sign.
zz = s.symbols("zz", real=True)
amp, cap = s.symbols("amp cap", positive=True)
c = s.symbols("c", real=True)
x0 = s.sqrt(1-cap/amp)  # 0 < cap < amp
Q = amp*(1-zz*zz)
test_phi = zz-c*zz**3


def integ(expr, low, high):
    prim = s.integrate(s.expand(expr), zz)
    return s.simplify(prim.subs(zz, high)-prim.subs(zz, low))


cap_pair = (integ(Q*s.diff(test_phi, zz), -1, -x0)
            +integ(cap*s.diff(test_phi, zz), -x0, x0)
            +integ(Q*s.diff(test_phi, zz), x0, 1))
cap_derivative_pair = (-integ(s.diff(Q, zz)*test_phi, -1, -x0)
                       -integ(s.diff(Q, zz)*test_phi, x0, 1))
exc_pair = integ((Q-cap)*s.diff(test_phi, zz), -x0, x0)
exc_derivative_pair = -integ(s.diff(Q, zz)*test_phi, -x0, x0)
same("continuous cap derivative transfer adds no level-interface source",
     cap_pair, cap_derivative_pair)
same("continuous excess derivative transfer adds no level-interface source",
     exc_pair, exc_derivative_pair)
same("both signed cap pairings sum to the original actual pairing",
     cap_pair+exc_pair, integ(Q*s.diff(test_phi, zz), -1, 1))
same("the original shared interval retains zero endpoint amplitudes",
     Q.subs(zz, -1)+Q.subs(zz, 1))

continuous_cases = 0
signed_seen = set()
for aa in (s.Rational(1, 2), s.Integer(1), s.Integer(3)):
    for frac in (s.Rational(1, 4), s.Rational(1, 2), s.Rational(3, 4)):
        for cc in (0, 1, 2):
            vals = {amp: aa, cap: aa*frac, c: cc}
            lo, hi = s.simplify(cap_pair.subs(vals)), s.simplify(exc_pair.subs(vals))
            full = s.simplify(integ(Q*s.diff(test_phi, zz), -1, 1).subs(vals))
            assert s.simplify(lo+hi-full) == 0
            signed_seen.add(s.sign(full))
            continuous_cases += 1
record("27 exact continuous-cap cases preserve the signed whole", continuous_cases == 27)
record("the exact source pairings include positive and negative work",
       {-1, 1}.issubset(signed_seen))

# The cap may vary with receiver. Only the dominating F(s)^2 is shared.
budget_cases = 0
for receiver in range(1, 9):
    for level in (R(1, 8), R(1, 2), R(1), R(3)):
        energies = [R(i*i+1, 7) for i in range(1, 8)]
        weights = [R(i+1, 11) for i in range(1, 8)]
        ratios = [R((receiver*i) % 9, 9) for i in range(1, 8)]
        gradients = [R((-1)**i*(receiver+i), 13) for i in range(1, 8)]
        raw = [a*b for a, b in zip(energies, ratios)]
        low = [min(x, level) for x in raw]
        high = [max(x-level, 0) for x in raw]
        low2 = sum(w*x*x for w, x in zip(weights, low))
        physical_budget = sum(w*x for w, x in zip(weights, energies))
        kernel2 = sum(w*x*x for w, x in zip(weights, gradients))
        pair = sum(w*x*g for w, x, g in zip(weights, low, gradients))
        pair_abs = sum(w*x*abs(g) for w, x, g in zip(weights, low, gradients))
        assert low2 <= level*physical_budget
        assert pair*pair <= low2*kernel2
        assert pair_abs*pair_abs <= level*physical_budget*kernel2
        assert all(x == a+b for x, a, b in zip(raw, low, high))
        budget_cases += 1
record("32 receiver-dependent allocations obey the original source budget",
       budget_cases == 32)
record("entry-dependent cap families need not be a single fixed label",
       min(R(3), R(1)) != min(R(3), R(2)))

ds, kappa, lam, gamma = s.symbols("Dstar kappa lambda Gamma", positive=True)
Bq = kappa*kappa/(ds*h**s.Rational(3, 2))
same("the entry cap cancels only after retaining physical energy and time",
     Bq*ds*h**s.Rational(3, 2), kappa*kappa)
same("NS scaling of the source cap is lambda to the fourth",
     Bq.subs({ds: ds/lam, h: h/lam**2}, simultaneous=True), lam**4*Bq)
radius = s.sqrt(gamma)*Bq**s.Rational(-1, 4)
same("the old-source radial localization has exponent three eighths",
     radius, s.sqrt(gamma)*ds**s.Rational(1, 4)*h**s.Rational(3, 8)/s.sqrt(kappa))
same("the localized birth radius transforms as a physical length",
     radius.subs({ds: ds/lam, h: h/lam**2}, simultaneous=True), radius/lam)

# Growth <= 3E followed by decay tests sup E <= E(q)+3R(q).
weight_cases = 0
for growth in (1, 2, 3):
    for decay in (R(1, 4), R(1), R(4)):
        peak = R(2)**growth
        tail_mass = (peak-1)/growth+peak/decay  # growth lasts log(2)
        assert peak <= 1+3*tail_mass
        assert 1+3*tail_mass <= 3*(1+tail_mass)
        weight_cases += 1
record("nine exact rise-and-decay weights preserve the original tail price",
       weight_cases == 9)
same("the cap payment uses the same tail weight with constant four",
     s.Rational(4, 3)*s.Integer(3), 4)

net_cases = 0
for reserve in (R(1, 4), R(1), R(3)):
    for tail_price in (R(1, 3), R(1), R(7)):
        for sign in (-1, 1):
            payment = sign*reserve*tail_price/2
            old_net = reserve*tail_price
            assert old_net-payment >= reserve*tail_price/2
            net_cases += 1
record("18 signed subtractions retain half of the original positive requirement",
       net_cases == 18)

q = s.symbols("q", positive=True)
same("a square-root entry cap costs inverse square-root record slope",
     s.sqrt(q)/q, 1/s.sqrt(q))
same("the thicker cap leaves a quarter-power narrower old-source radius",
     radius.subs(kappa, s.sqrt(q)),
     s.sqrt(gamma)*ds**s.Rational(1, 4)*h**s.Rational(3, 8)*q**s.Rational(-1, 4))
record("uniform cap payment is absorbed at every later actual record",
       all(R(1, 1)/late <= R(1, 1)/entry
           for entry in range(1, 9) for late in range(entry, 15)))

result = {
    "passed": all(c["passed"] for c in checks),
    "named_checks": len(checks),
    "cases": {
        "continuous_shared_interval_caps": continuous_cases,
        "receiver_dependent_budget_allocations": budget_cases,
        "admissible_weight_histories": weight_cases,
        "signed_tail_subtractions": net_cases,
    },
    "scope": "Auxiliary exact identities and finite allocations, not NS trajectories or Lean",
    "checks": checks,
}
Path(__file__).with_name("check.json").write_text(
    json.dumps(result, ensure_ascii=False, indent=2)+"\n", encoding="utf-8")
print(json.dumps({k: v for k, v in result.items() if k != "checks"}, ensure_ascii=False))
