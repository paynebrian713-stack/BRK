"""Retrospective exact and diagnostic checks for receiver-threshold evolution.

No NS simulation is run. Local existence, strong continuity and stability of
regular level surfaces are analytic dependencies in README.md. Numerical
quadrature below does not certify the two strict signs, whose proof uses
explicit rational/exponential inequalities.
"""
from fractions import Fraction as R
from math import factorial
from pathlib import Path
import json
import sympy as s
import mpmath as mp

checks = []


def record(name, condition):
    passed = bool(condition)
    checks.append({"name": name, "passed": passed})
    if not passed:
        raise AssertionError(name)


def same(name, left, right=0):
    record(name, s.simplify(left-right) == 0)


r, z = s.symbols("r z", positive=True)
F = s.Function("F")(r, z)
br, bz = s.Function("br")(r, z), s.Function("bz")(r, z)
U = br/r
D3 = lambda h: s.diff(h, r, 2)+s.diff(h, r)/r+s.diff(h, z, 2)
D5 = lambda h: s.diff(h, r, 2)+3*s.diff(h, r)/r+s.diff(h, z, 2)
transport = lambda h: br*s.diff(h, r)+bz*s.diff(h, z)
swirl = r*F
swirl_dt = D3(swirl)-swirl/r**2-transport(swirl)-U*swirl
F_dt = s.simplify(swirl_dt/r)
same("actual swirl equation gives D_b F=-2UF",
     F_dt+transport(F)-D5(F), -2*U*F)
Q_dt = 2*F*F_dt
same("actual squared swirl gives both dissipation and compression",
     Q_dt+transport(F**2)-D5(F**2),
     -2*(s.diff(F, r)**2+s.diff(F, z)**2)-4*U*F**2)
ff = s.Function("ff")(r, z)
ff_dt = D3(ff)-ff/r**2-transport(ff)-U*ff
d4_local = 3*ff**2*(s.diff(ff, r)**2+s.diff(ff, z)**2)+ff**4/r**2
same("actual quartic receiver has no hard-threshold measure",
     4*ff**3*ff_dt+transport(ff**4)-D3(ff**4),
     -4*d4_local-4*U*ff**4)
v4, diss4, umean, pi4 = s.symbols("v4 diss4 umean pi4", real=True)
v4_dt = -4*diss4-4*v4*umean
dden, uv = s.symbols("dden uv", real=True)
same("normalized quartic receiver retains both compensation terms",
     (-4*dden-4*uv*v4*pi4)/v4-v4_dt*pi4/v4,
     -4*(dden/v4-diss4*pi4/v4)-4*(uv-umean)*pi4)

Q = s.Function("Q")(r, z)
beta = s.Function("beta")
same("smooth convex chain has minus beta'' times spatial gradient square",
     D5(beta(Q)),
     s.diff(beta(Q), Q)*D5(Q)
     +s.diff(beta(Q), Q, 2)*(s.diff(Q, r)**2+s.diff(Q, z)**2))
same("extra two-over-r drift has no additional convex defect",
     2*s.diff(beta(Q), r)/r,
     s.diff(beta(Q), Q)*2*s.diff(Q, r)/r)
H = s.Function("H")(r, z)
same("receiver axial derivative retains true drift commutator",
     transport(s.diff(H, z))-s.diff(transport(H), z),
     -s.diff(br, z)*s.diff(H, r)-s.diff(bz, z)*s.diff(H, z))
v = s.Function("v")(r, z)
physical_adjoint = (s.diff(r*v, r, 2)-s.diff(3*v, r)+s.diff(r*v, z, 2))/r
same("Delta5 physical-measure adjoint is Lminus1",
     physical_adjoint, s.diff(v, r, 2)-s.diff(v, r)/r+s.diff(v, z, 2))

P = s.Function("P")(r, z)
vr = -r*s.diff(P, z)
vz = 2*P+r*s.diff(P, r)
same("Newton source velocity is physically divergence free",
     s.diff(vr, r)+vr/r+s.diff(vz, z))
same("Newton source velocity has exactly normalized vorticity AP",
     (s.diff(vr, z)-s.diff(vz, r))/r, -D5(P))
same("readout spatial integration-by-parts keeps minus radial velocity",
     r*r*s.diff(P, z), -r*vr)
sink, vr_symbol = s.symbols("sink vr_symbol", real=True)
same("negative receiver defect enters J derivative with plus vr",
     -vr_symbol*(-sink), vr_symbol*sink)

# Explicit physical Gaussian initial field and its 5D source response.
x, y, zz = s.symbols("x y zz", real=True)
amp, width = s.symbols("amp width", positive=True)
gauss = amp*s.exp(-(x*x+y*y+zz*zz)/width**2)
initial = s.Matrix([-y*gauss, x*gauss, 0])
same("Cartesian Gaussian pure-swirl initial field is divergence free",
     s.diff(initial[0], x)+s.diff(initial[1], y)+s.diff(initial[2], zz))
same("Cartesian angular velocity equals the actual Gaussian F",
     -y*initial[0]+x*initial[1], (x*x+y*y)*gauss)
f00 = r*s.exp(-r*r-z*z)
f00_dt = D3(f00)-f00/r**2
d400 = 3*f00**2*(s.diff(f00, r)**2+s.diff(f00, z)**2)+f00**4/r**2
moment_residual = s.integrate(
    s.integrate(s.expand((4*f00**3*f00_dt+4*d400)*r), (r, 0, s.oo)),
    (z, -s.oo, s.oo))
same("actual Gaussian NS initial quartic moment obeys V4'=-4D4",
     moment_residual)
rho = s.symbols("rho", positive=True)
Qrho = amp**2*s.exp(-2*rho*rho)
I = s.Integral(s.Symbol("yy")**4*s.exp(-2*s.Symbol("yy")**2),
               (s.Symbol("yy"), 0, rho))
C = amp**2*I/rho**5
same("Gaussian Newton radial ODE rho C'=Q-5C",
     rho*s.diff(C, rho), Qrho-5*C)
cc = s.Function("C")(rho)
qq = s.Function("q")(rho)
cp = (qq-5*cc)/rho
cpp = s.diff(cp, rho).subs(s.diff(cc, rho), cp)
same("radial l=1 Poisson ODE gives the original axial source",
     cpp+6*cp/rho, s.diff(qq, rho)/rho)
cfun = s.Function("Cfun")
rrho = s.sqrt(r*r+z*z)/width
same("physical Gaussian Poisson formula retains the width L factor",
     -D5(-z*cfun(rrho)),
     z/width**2*(s.diff(cfun(rho), rho, 2).subs(rho, rrho)
                  +6/rrho*s.diff(cfun(rho), rho).subs(rho, rrho)))
same("radial flux identity for complete signed work",
     s.diff(rho**4*cc, rho).subs(s.diff(cc, rho), cp),
     rho**3*(qq-cc))
same("Gaussian high-side derivative gives complete negative-work coefficient",
     -s.diff(Qrho, rho)*rho**4*cc/8,
     rho**5*Qrho*cc/2)

angle = s.symbols("angle", real=True)
same("physical angular coefficient integral sin squared",
     s.integrate(s.sin(angle)**2, (angle, 0, s.pi)), s.pi/2)
same("physical angular coefficient integral sin squared cos squared",
     s.integrate(s.sin(angle)**2*s.cos(angle)**2, (angle, 0, s.pi)), s.pi/8)
radius, kval, cval, cprime = s.symbols("radius kval cval cprime", positive=True)
threshold_pair = 4*width**2*radius**4*kval**2*(cval*s.pi/2
                                                           +radius*cprime*s.pi/8)
same("coarea threshold coefficient is pi/2 times Q-C",
     threshold_pair.subs(cprime, (kval**2-5*cval)/radius),
     s.pi*width**2*radius**4*kval**2*(kval**2-cval)/2)
whole_pair = s.pi*width**4*radius**3/8*(4*cval+radius*cprime)
same("complete physical pairing has the correct L^4 factor",
     whole_pair.subs(cprime, (qq-5*cval)/radius),
     s.pi*width**4*radius**3*(qq-cval)/8)

# Strict signs are certified by these exact bounds, with the exponential
# inequalities proved in the accompanying text by positive series.
exp6_lower = sum((R(6)**j/R(factorial(j)) for j in range(6)), R(0))
record("negative-case exponential lower bound is exact and exceeds 160",
       exp6_lower == R(899, 5) and exp6_lower > 160)
negative_bracket_upper = 1-exp6_lower/160
record("negative threshold bracket has strict rational margin",
       negative_bracket_upper == -R(99, 800))
record("negative threshold coefficient margin is minus 99/100",
       R(1, 2)*R(2)**4*negative_bracket_upper == -R(99, 100))
positive_bracket_lower = 1-R(2, 5)  # e^(1/2)<2 and C/A^2<=1/5.
record("positive threshold coefficient margin is 3/160",
       R(1, 2)*R(1, 2)**4*positive_bracket_lower == R(3, 160))
same("inner-unit-ball lower mass at R=2 has denominator 160",
     s.integrate(rho**4, (rho, 0, 1))/s.Integer(2)**5, s.Rational(1, 160))
same("any-radius upper bound on normalized Gaussian mass is 1/5",
     s.integrate(rho**4, (rho, 0, radius))/radius**5, s.Rational(1, 5))

# The birth-state Abel identity is applied to a new LINEAR receiver functional.
# This finite identity does not create NS histories or original-gate examples.
Z1 = s.Matrix([R(2, 3), -R(1, 5)])
Z2 = s.Matrix([-R(7, 6), R(4, 3)])
Z3 = s.Matrix([R(3, 8), R(5, 7)])
linear_receiver = s.Matrix([R(5, 4), -R(3, 2)])
f = lambda zzv: (linear_receiver.T*zzv)[0]
weights = [s.Rational(1, 2), -s.Rational(1, 3), s.Rational(1, 6)]
combined = weights[0]*Z1+weights[1]*Z2+weights[2]*Z3
same("complete endpoint state sum commutes with signed receiver trace",
     f(combined), sum(w*f(vv) for w, vv in zip(weights, (Z1, Z2, Z3))))

# Exact NS scaling degrees. Theta is a derivative of a time density, not W.
scales = {
    "L": -1, "F_amplitude": 2, "k": 2, "b": 1, "H": 4,
    "physical_mu": -3, "threshold_measure_mu": 3, "dt": -2,
}
record("original instantaneous work density has degree two",
       scales["b"]+scales["H"]+scales["physical_mu"] == 2)
record("interface receiver-derivative term has degree four",
       scales["b"]+scales["threshold_measure_mu"] == 4)
record("strict beta margins scale as degree six",
       2*scales["L"]+4*scales["k"] == 6)
record("complete short-time coefficient S has degree four",
       4*scales["L"]+4*scales["F_amplitude"] == 4)
record("time-integrated original work is critical but Theta integral is not",
       2+scales["dt"] == 0 and 4+scales["dt"] == 2)

# Independent raw-vs-integrated radial quadratures, for diagnostics only.
mp.mp.dps = 45


def c_normalized(rr):
    if rr == 0:
        return mp.mpf(1)/5
    return mp.gammainc(mp.mpf("2.5"), 0, 2*rr**2)/(2*2**mp.mpf("2.5")*rr**5)


diagnostics = []
for rr in (mp.mpf("0.5"), mp.mpf(2)):
    aa = mp.exp(rr**2)  # k=L=1 for the diagnostic only.
    cr = lambda vv: aa*aa*c_normalized(vv)
    qr = lambda vv: aa*aa*mp.exp(-2*vv*vv)
    raw = mp.pi/8*mp.quad(lambda vv: vv**3*(qr(vv)-1)*(qr(vv)-cr(vv)), [0, rr])
    integrated = mp.pi/2*mp.quad(lambda vv: vv**5*qr(vv)*cr(vv), [0, rr])
    record("diagnostic raw and integrated complete work agree at R="+str(rr),
           abs(raw-integrated) < mp.mpf("1e-36") and integrated > 0)
    multiplier = rr**4/2*(1-mp.exp(2*rr*rr)*c_normalized(rr))
    diagnostics.append({
        "R": str(rr), "beta_over_pi_L2_k4": mp.nstr(multiplier, 25),
        "S_at_k1_L1": mp.nstr(integrated, 25),
        "raw_vs_integrated_abs_error": mp.nstr(abs(raw-integrated), 5),
        "status": "non-interval quadrature; strict signs use analytic rational margins",
    })

result = {
    "date": "2026-12-09",
    "base_main": "1c927fc8a54f4b99e84e98f1e30d73e00ece2029",
    "classification": "retrospective symbolic checks and non-interval diagnostics",
    "passed": all(row["passed"] for row in checks),
    "named_checks": len(checks),
    "strict_analytic_margins": {
        "R_half": "beta > (3*pi/160)*L^2*k^4",
        "R_two": "beta < -(99*pi/100)*L^2*k^4",
        "both_complete_work": "W(0,t)=-(S/2)t^2+o(t^2), S>0",
    },
    "checks": checks,
    "diagnostics": diagnostics,
    "limits": [
        "No NS numerical simulation or formal PDE certificate.",
        "Local NS existence, strong continuity and regular-level persistence remain analytic dependencies.",
        "The two signs belong to two parent solutions, each with its own actual source history.",
        "The short-history calibration is ungated; original peak gate can be empty.",
        "No original Pc share, whole-gate estimate, first-singular exclusion or Hall family is paid.",
        "Not independent peer review, originality confirmation or a Lean certificate.",
    ],
}
Path(__file__).with_name("check.json").write_text(
    json.dumps(result, ensure_ascii=False, indent=2)+"\n", encoding="utf-8")
print(json.dumps({"passed": result["passed"], "named_checks": len(checks),
                  "strict_analytic_margins": result["strict_analytic_margins"]}))
