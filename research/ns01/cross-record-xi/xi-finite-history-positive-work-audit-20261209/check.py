"""Retrospective exact checks for the finite-history positive-work audit.

The continuum and small-amplitude NS arguments are in README.md. This file
checks their algebra and rational sign margins; it does not solve NS or
determine a finite frequency threshold, amplitude, or active original gate.
"""
from fractions import Fraction as Q
import json
from pathlib import Path
import sympy as s

checks = []


def record(name, condition):
    ok = bool(condition)
    checks.append({"name": name, "passed": ok})
    if not ok:
        raise AssertionError(name)


def same(name, lhs, rhs=0):
    record(name, s.simplify(s.expand(lhs - rhs)) == 0)


X, a, b = s.symbols("X a b", nonzero=True)
cos = lambda n: (X**n + X**(-n)) / 2
square = s.expand((a * cos(1) - b * cos(3))**2)
coeff = {
    0: (a*a + b*b) / 2,
    2: a*a/2 - a*b,
    4: -a*b,
    6: b*b/2,
}
for n, value in coeff.items():
    same(f"current harmonic {n}", square.coeff(X, n), value if n == 0 else value/2)
    if n:
        same(f"current negative harmonic {-n}", square.coeff(X, -n), value/2)
same("initial square", square.subs({a: 1, b: 1}), 1-cos(2)/2-cos(4)+cos(6)/2)
same("current Fourier expansion", square, sum(v * (1 if n == 0 else cos(n)) for n, v in coeff.items()))

x = s.symbols("x", positive=True)
covariance = s.Rational(1, 2) * (
    (-x**2/2) * (x/2-x**5) + (-x**8) * (-x**5)
    + (x**18/2) * (x**9/2)
)
same("inherited-current covariance", covariance, -x**3/8+x**7/4+x**13/2+x**27/8)

r, z, k = s.symbols("r z k", positive=True)
f = s.Function("f")(r, z)
radial = lambda g: s.diff(g, r, 2)+3*s.diff(g, r)/r
minus_laplacian = lambda g: -radial(g)-s.diff(g, z, 2)
v = -f*s.sin(k*z)/k
same("high-frequency corrector identity", minus_laplacian(v)-s.diff(f*s.cos(k*z), z),
     s.diff(s.diff(f, z)*s.sin(k*z)/k, z)+radial(f)*s.sin(k*z)/k)

alpha, beta, t = s.symbols("alpha beta t", positive=True)
dR, dZ = 1+4*alpha*t, 1+4*beta*t
log_heat = -2*s.log(dR)-s.log(dZ)/2-alpha*r*r/dR-beta*z*z/dZ-k*k*t/dZ+s.I*k*z/dZ
lap_log = s.diff(log_heat, r, 2)+s.diff(log_heat, r)**2+3*s.diff(log_heat, r)/r+s.diff(log_heat, z, 2)+s.diff(log_heat, z)**2
same("Gaussian complex heat PDE", s.diff(log_heat, t), lap_log)
same("Gaussian complex heat initial value", log_heat.subs(t, 0), -alpha*r*r-beta*z*z+s.I*k*z)

L = s.symbols("L", positive=True)
envelope = s.exp(-2*r*r-z*z/(2*L*L))
moment = lambda p: s.integrate(s.integrate(p, (r, 0, s.oo)), (z, -s.oo, s.oo))
M = moment(r*r*envelope**2)
H_bound = 2*moment(r**4*s.diff(envelope, z)**2)
same("Gaussian high-mode mass", M, s.pi*L/32)
same("Gaussian low-mode energy bound", H_bound, 3*s.pi/(256*L))
same("low-to-high ratio bound", H_bound/M, 3/(8*L*L))
same("L=4 mass", M.subs(L, 4), s.pi/8)
same("L=4 low-mode bound", H_bound.subs(L, 4), 3*s.pi/1024)
same("strict limiting sign margin", s.Rational(3, 8)*H_bound.subs(L, 4)-M.subs(L, 4)/64, -7*s.pi/8192)

# Exact exponential enclosures. For y >= 0, a positive Taylor partial sum
# bounds exp(y) below. Ratios after term n+1 are <= y/(n+2), giving a
# geometric upper tail. Inverting the bounds encloses exp(-y).
def exp_negative_bounds(y, n=40):
    term, partial = Q(1), Q(1)
    for j in range(1, n+1):
        term *= y / j
        partial += term
    ratio = y / (n+2)
    assert 0 <= ratio < 1
    next_term = term*y/(n+1)
    upper = partial+next_term/(1-ratio)
    return Q(1)/upper, Q(1)/partial


tau = Q(1, 5)
intervals = {j: exp_negative_bounds(j*tau) for j in (2, 6, 14, 18, 26, 54)}
C_lo = -intervals[6][1]/8+intervals[14][0]/4+intervals[26][0]/2+intervals[54][0]/8
C_hi = -intervals[6][0]/8+intervals[14][1]/4+intervals[26][1]/2+intervals[54][1]/8
C0_lo = (intervals[2][0]+intervals[18][0])/2
C0_hi = (intervals[2][1]+intervals[18][1])/2
record("rational covariance interval ordered", C_lo < C_hi)
record("strict covariance upper bound -1/64", C_hi < -Q(1, 64))
record("rational mean interval positive", 0 < C0_lo < C0_hi)
record("strict mean upper bound 3/8", C0_hi < Q(3, 8))
record("normalized negative sign margin", C_hi+Q(3, 128)*C0_hi < -Q(7, 1024))

# Weighted transport energy: Y^2 = integral r^4 Z^2 dr dz.
# Integration by parts gives the radial zeroth-order coefficient 3/2;
# Hardy's constant 4/9 leaves radial dissipation 1/3. div_4(b)=3U.
same("weighted diffusion residual coefficient", s.Rational(1, 2)*s.diff(r**4, r, 2)-s.Rational(3, 2)*s.diff(r**3, r), s.Rational(3, 2)*r*r)
same("weighted Hardy constant", (s.Rational(2, 3))**2, s.Rational(4, 9))
same("weighted residual radial dissipation", 1-s.Rational(3, 2)*s.Rational(4, 9), s.Rational(1, 3))
same("lifted transport divergence", 4-1, 3)

xx, yy, zz = s.symbols("xx yy zz", real=True)
N = s.symbols("N", positive=True, integer=True)
F_cart = s.exp(-(xx*xx+yy*yy)-zz*zz/64)*(s.cos(N*zz)-s.cos(3*N*zz))
u0 = (-yy*F_cart, xx*F_cart, s.S(0))
same("Cartesian divergence zero", sum(s.diff(vv, var) for vv, var in zip(u0, (xx, yy, zz))))
same("axis swirl factor", xx*u0[1]-yy*u0[0], (xx*xx+yy*yy)*F_cart)

# Amplitude rescaling is NOT parabolic rescaling. The NS comparison fixes N
# before epsilon -> 0. Parabolic powers below use physical r,z coordinates.
same("source potential scaling", 5-2, 3)
same("two-time B scaling", -2+2*(3+1)-2, 4)
same("two-time integrated work scaling", 4-2*2, 0)
same("critical budget scaling", -2+2*(2+1)-2-2, 0)
same("circulation scaling", 2-2, 0)
same("physical energy scaling", 2-3, -1)
same("running peak floor scaling", s.Rational(-1, 2)*(-2), 1)


def fraction_string(q):
    return f"{q.numerator}/{q.denominator}"


def public_interval(lo, hi):
    den = 10**12
    low = (lo.numerator*den)//lo.denominator
    high = -((-hi.numerator*den)//hi.denominator)
    assert Q(low, den) <= lo <= hi <= Q(high, den)
    return {"lower": fraction_string(Q(low, den)), "upper": fraction_string(Q(high, den)),
            "decimal_display": [float(Q(low, den)), float(Q(high, den))]}


result = {
    "task": "xi-finite-history-positive-work-audit-20261209",
    "classification": "retrospective internal exact algebra; continuum proof in README.md",
    "passed": all(x["passed"] for x in checks),
    "named_check_count": len(checks),
    "checks": checks,
    "rational_certificates": {
        "tau": "1/5", "positive_exponential_taylor_degree": 40,
        "negative_exponential_intervals": {str(j): public_interval(*intervals[j]) for j in intervals},
        "C_interval": public_interval(C_lo, C_hi),
        "C0_interval": public_interval(C0_lo, C0_hi),
        "C_upper_below": "-1/64", "C0_upper_below": "3/8",
        "L": 4, "limiting_B_strict_upper_bound": "-7*pi/8192",
    },
    "scope": {
        "analytic_finite_N_existence": True,
        "computed_minimum_N": None,
        "computed_epsilon_or_scaling_lambda": None,
        "actual_NS_numerical_simulation": False,
        "original_running_peak_gate": "empty on the constructed finite window",
        "original_gated_Pc_bound_proved_or_disproved": False,
        "independent_peer_review": False, "new_Lean_receipt": False,
    },
}
output = Path(__file__).with_name("check.json")
output.write_text(json.dumps(result, ensure_ascii=False, indent=2)+"\n", encoding="utf-8")
print(json.dumps({"passed": result["passed"], "named_check_count": len(checks),
                  "C": result["rational_certificates"]["C_interval"],
                  "C0": result["rational_certificates"]["C0_interval"]}, ensure_ascii=False))
