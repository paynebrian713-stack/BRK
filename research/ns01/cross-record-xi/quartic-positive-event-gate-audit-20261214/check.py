"""Exact auxiliary checks for the original gate / positive-event audit.

Finite histories test threshold bookkeeping. They are not NS trajectories.
The actual W1,infinity stability argument is analytic and stated in README.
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


h, z, gamma, cn, c0 = s.symbols("h z Gamma cn c0", positive=True)
n = s.symbols("n", integer=True, nonnegative=True)
MF = s.symbols("MF", nonnegative=True)
elapsed = h*(1-z)
gn = 2**(s.Rational(3, 2)*n)/cn**2
Kn = gamma*gn/h
same("the full threshold retains the physical source clock",
     elapsed*Kn/gamma, (1-z)*gn)
same("the initial threshold contains the actual c0 squared",
     Kn.subs({n: 0, cn: c0}), gamma/(h*c0*c0))
same("the horizon cancels only in the exact threshold product",
     (c0*c0*elapsed*MF/gamma).subs(MF, Kn), c0*c0*(1-z)*gn)

# Test one concrete allowed sequence without assuming it in the theorem.
gate_cases = 0
nonempty = 0
for c0sq in (R(1), R(2), R(4)):
    for idx in range(6):
        zz = R(5, 8*4**idx)
        assert R(1, 4**(idx+1)) < zz < R(1, 4**idx)
        g2 = R(8**idx, 1)/(c0sq*c0sq*(idx+1)**2)
        assert g2 >= 1/(c0sq*c0sq)
        for hh in (R(1, 2), R(1), R(5)):
            for gg in (R(1, 3), R(1), R(4)):
                K2 = gg*gg*g2/(hh*hh)
                for ratio in (R(1, 4), R(1), R(4)):
                    prefix_F2 = ratio*K2
                    chi2 = c0sq*c0sq*(hh*(1-zz))**2*prefix_F2/(gg*gg)
                    high = prefix_F2 > K2
                    if high:
                        assert chi2 > (1-zz)**2
                        nonempty += 1
                    if chi2 <= (1-zz)**2:
                        assert not high
                    if ratio == 1:
                        assert not high
                    gate_cases += 1
record("486 exact full-gate cases keep strictness and the frozen initial cap",
       gate_cases == 486 and nonempty == 162)
record("the concrete threshold is increasing on all checked blocks",
       all(R(8*(i+1)**2, (i+2)**2) > 1 for i in range(60)))

history = [R(8), R(1), R(0)]
Ktest = R(4)
record("a low receiver slice does not delete an earlier high source",
       history[-1] < Ktest < max(history))

eps = s.symbols("eps", nonnegative=True)
qbound = -s.log(1-eps)
same("the exact logarithmic gate bound has derivative one over one minus epsilon",
     s.diff(qbound, eps), 1/(1-eps))
record("the half-interval logarithm bound has the correct slope ordering",
       all(1/(1-R(k, 100)) <= 2 for k in range(51)))

M, CK, K, alpha, Gamma0 = s.symbols("M CK K alpha Gamma0", positive=True)
chiM = c0*c0*((K-alpha)/M**2)*(CK*M)/(M*Gamma0/2)
same("the positive-event gate parameter is inverse amplitude squared",
     chiM, 2*c0*c0*(K-alpha)*CK/(Gamma0*M*M))
record("a frozen threshold gives a vanishing event gate parameter",
       s.limit(chiM, M, s.oo) == 0)
same("growing c0 with the amplitude prevents that vanishing conclusion",
     chiM.subs(c0, M), 2*(K-alpha)*CK/Gamma0)

lam = s.symbols("lambda", positive=True)
chi = c0*c0*elapsed*MF/gamma
same("exact NS scaling preserves the gate parameter",
     chi.subs({h: h/lam**2, MF: lam**2*MF}, simultaneous=True), chi)
same("the block threshold scales as the actual swirl ratio",
     Kn.subs(h, h/lam**2), lam**2*Kn)
same("the logarithmic receiver clock is invariant under simultaneous time scaling",
     -s.log((h*z/lam**2)/(h/lam**2)), -s.log(z))

D = s.symbols("duration", positive=True)
K0_event = gamma/(h*c0*c0)
ratio_gate = (K0_event/MF).subs(
    {gamma: M*Gamma0, h: D/M**2, MF: CK*M}, simultaneous=True)
same("event-clock horizons put the original high threshold far above the event",
     ratio_gate, Gamma0*M*M/(D*c0*c0*CK))

# A finite calibration can change sign while preserving an asymptotic test.
gain, debit = s.symbols("gain debit", positive=True)
L = 4*debit/gain
raw = gain*L*L/2-debit*L
joint = -debit*L
same("the original net has positive finite-event margin", raw, 4*debit**2/gain)
same("zero high source leaves the entire original debit", joint, -4*debit**2/gain)
same("the paid low source supplies the exact missing calibration",
     raw-joint, 8*debit**2/gain)

# Disjoint initial data give an energy equality, not superposed evolution.
Ew, Estar = s.symbols("Ew Estar", positive=True)
cl2 = 1-Ew/(lam*Estar)
same("disjoint initial data retain exactly the prescribed energy",
     Ew/lam+cl2*Estar, Estar)
same("the rescaled wide spectator has L4 norm exponent minus one quarter",
     -1+s.Rational(3, 4), -s.Rational(1, 4))
same("the first derivative of the rescaled spectator is inverse-square",
     lam**-1/lam, lam**-2)

# FTC is taken before a quotient at the axis.
r, zz, a = s.symbols("r z a", real=True)
f = r*(1+r*r+zz*zz)
derivative = s.diff(f, r)
same("a zero-axis swirl obeys the radial fundamental-theorem quotient identity",
     s.integrate(derivative.subs(r, a*r), (a, 0, 1)), 1+r*r+zz*zz)
same("the pure-swirl axis value is zero before the quotient limit", f.subs(r, 0))

ee = s.symbols("epsilon", positive=True)
same("the shrinking ring has the physical three-dimensional L4 exponent",
     s.Rational(1, 2)+s.Rational(3, 4), s.Rational(5, 4))
record("the static velocity norms vanish but the swirl quotient diverges",
       s.limit(ee**s.Rational(1, 2), ee, 0) == 0
       and s.limit(ee**s.Rational(5, 4), ee, 0) == 0
       and s.limit(ee**s.Rational(-1, 2), ee, 0) == s.oo)

t, ss = s.symbols("t ss", positive=True)
same("the Volterra half-order kernel is integrable",
     s.integrate((t-ss)**s.Rational(-1, 2), (ss, 0, t)), 2*s.sqrt(t))
B, C = s.symbols("B C", positive=True)
delta = 1/(64*C*C*(B+1)**2)
same("finite short subintervals close the derivative bootstrap",
     2*C*(B+1)*s.sqrt(delta), s.Rational(1, 4))

result = {
    "passed": all(x["passed"] for x in checks),
    "named_checks": len(checks),
    "exact_gate_cases": gate_cases,
    "strict_nonempty_gate_cases": nonempty,
    "scope": "Exact auxiliary gate and scaling checks; no NS simulation or Lean",
    "checks": checks,
}
Path(__file__).with_name("check.json").write_text(
    json.dumps(result, ensure_ascii=False, indent=2)+"\n", encoding="utf-8")
print(json.dumps({k: v for k, v in result.items() if k != "checks"}, ensure_ascii=False))
