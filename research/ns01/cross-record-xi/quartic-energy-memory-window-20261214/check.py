"""Exact auxiliary checks for energy-constrained quartic window estimates.

Gaussian potentials and Cartesian fields check spatial identities. Rational
Bernoulli histories check ODE algebra only; none is a singular NS trajectory.
Continuum density and the cited continuation inputs are proved/cited in README.
"""
from functools import lru_cache
from fractions import Fraction as R
from pathlib import Path
import json
import sympy as s

checks = []


def record(name, condition):
    condition = bool(condition)
    checks.append({"name": name, "passed": condition})
    if not condition:
        raise AssertionError(name)


def same(name, left, right=0):
    record(name, s.simplify(left-right) == 0)


r, z = s.symbols("r z", real=True)
k, e, a = s.symbols("k e a", real=True)
poly = 1+k*r*r*z*z+e*z+a*z*z
dr = lambda p: s.expand(s.diff(p, r)-2*r*p)
dz = lambda p: s.expand(s.diff(p, z)-2*z*p)
ap = lambda p: s.expand(-dr(dr(p))-3*s.cancel(dr(p)/r)-dz(dz(p)))


@lru_cache(None)
def raw_moment(i, j, weight):
    if j % 2:
        return s.Integer(0)
    rr = s.Rational(i+weight+1, 2)
    zz = s.Rational(j+1, 2)
    return s.gamma(rr)/(2*2**rr)*s.gamma(zz)/2**zz


def moment(p, weight=1):
    return s.expand(sum(coef*raw_moment(i, j, weight)
                        for (i, j), coef in s.Poly(s.expand(p), r, z).terms()))


Rrad = s.symbols("Rrad", nonnegative=True)


def radial_tail(p):
    total = 0
    for (i, j), coef in s.Poly(s.expand(p), r, z).terms():
        if j % 2:
            continue
        rr, zz = s.Rational(i+2, 2), s.Rational(j+1, 2)
        total += coef*s.uppergamma(rr, 2*Rrad**2)/(2*2**rr)*s.gamma(zz)/2**zz
    return s.simplify(total)


def z_line(p):
    return s.expand(sum(coef*s.gamma(s.Rational(j+1, 2))/2**s.Rational(j+1, 2)
                        for (j,), coef in s.Poly(s.expand(p), z).terms() if j % 2 == 0))


gp = ap(poly)
pr, pz = dr(poly), dz(poly)
prr, pzz, prz = dr(pr), dz(pz), dr(pz)
quot = s.cancel(pr/r)
I = moment(gp*gp)
D = moment(dr(gp)**2+dz(gp)**2)
Ep = moment(pr*pr+pz*pz, 3)
E1 = moment(pr*pr+pz*pz)
axis = z_line((pz*pz).subs(r, 0))
rellich = moment(prr*prr+pzz*pzz+2*prz*prz)+9*moment(quot*quot)+2*axis
same("full nonseparable Rellich identity keeps coefficient nine and axis trace", I, rellich)
record("axis contribution is genuinely nonzero for the Gaussian family",
       axis.subs({k: 0, e: 0, a: 0}) > 0)
same("radial mixed boundary Pr(0)=0", pr.subs(r, 0))
same("all-radius trace equals the positive axial tail pairing",
     s.exp(-2*Rrad**2)*z_line((pz*pz).subs(r, Rrad)),
     2*radial_tail(pzz*quot))
same("source pairing has the physical-measure correction minus two",
     I, moment(dr(gp)*pr+dz(gp)*pz)-2*moment(gp*quot))

field_cases = [(0, 0, 0), (1, 0, 0), (-2, 0, 0),
               (1, 1, 0), (-1, 1, 1), (3, -1, -1), (R(1, 2), R(2, 3), -2)]
coercive_ok = intermediate_ok = True
for kk, ee, aa in field_cases:
    sub = {k: s.Rational(kk), e: s.Rational(ee), a: s.Rational(aa)}
    yy, dd, ep, e1 = [s.simplify(q.subs(sub)) for q in (I, D, Ep, E1)]
    coercive_ok &= s.simplify(90*ep*dd*dd-yy**3) >= 0
    intermediate_ok &= s.simplify(s.Rational(10, 9)*ep*yy-e1*e1) >= 0
record("seven signed nonseparable fields obey the weighted coercive inequality", coercive_ok)
record("same seven fields obey the intermediate physical-gradient interpolation", intermediate_ok)

rad, yy, pot = s.symbols("rad yy pot", positive=True)
near_a = s.Rational(5, 18)
same("near-axis split constant is 1/9+1/6", s.Rational(1, 9)+s.Rational(1, 6), near_a)
same("radius optimization has coefficient sqrt(10)/3",
     2*s.sqrt(near_a), s.sqrt(10)/3)
same("physical-measure correction leaves exactly one third of I", 1-s.Rational(2, 3), s.Rational(1, 3))
same("weighted interpolation constant squared is ninety", (3*s.sqrt(10))**2, 90)

# The same actual Cartesian field binds paired vorticity and total energy.
br, bz = -r*pz, 2*poly+r*pr
same("actual meridional velocity is physically divergence free",
     dr(br)+s.cancel(br/r)+dz(bz))
same("actual meridional vorticity ratio equals AP",
     s.cancel((dz(br)-dr(bz))/r), gp)
Eb = moment(br*br+bz*bz)
same("actual meridional kinetic energy equals the 5D potential energy", Eb, Ep)
Fpoly = 5-2*r*r-2*z*z
Jpoly = -dz(Fpoly)
PJpoly = z
same("actual swirl source J=-Fz has its stated Poisson potential", Jpoly, ap(PJpoly))
EpJ = moment(dr(PJpoly)**2+dz(PJpoly)**2, 3)
Etheta = moment(Fpoly*Fpoly, 3)
record("J potential consumes at most the same swirl kinetic energy", s.simplify(Etheta-EpJ) > 0)
same("J potential dual energy is the actual same-field axial pairing",
     EpJ, moment(dz(PJpoly)*Fpoly, 3))
YJ = moment(Jpoly*Jpoly)
ZJ = moment(dr(Jpoly)**2+dz(Jpoly)**2)
paired_ok = True
for kk, ee, aa in field_cases:
    sub = {k: s.Rational(kk), e: s.Rational(ee), a: s.Rational(aa)}
    yp = s.simplify((I+YJ).subs(sub))
    zp = s.simplify((D+ZJ).subs(sub))
    energy = s.simplify((Eb+Etheta).subs(sub))
    paired_ok &= s.simplify(90*energy*zp*zp-yp**3) >= 0
record("same-field paired Y,Z and full kinetic energy obey constant ninety", paired_ok)

# A rational integrating-factor history tests entry forgetting without floats.
t = s.symbols("t", nonnegative=True)
b0, beta = s.symbols("b0 beta", positive=True)
B = (b0+beta*(t+t*t/2)/2)/(1+t)  # H(t)=2 log(1+t).
same("Bernoulli comparison has the correct half coefficient",
     s.diff(B, t)+B/(1+t)-beta/2)
nu, E = s.symbols("nu E", positive=True)
same("entry-free coefficient is 360 with unhalved kinetic energy",
     4/(nu/(3*s.sqrt(10*E)))**2, 360*E/nu**2)
ode_cases, ode_ok = 0, True
for initial_inverse in (R(1), R(1, 10), R(1, 1000000)):
    for beta_q in (R(1, 5), R(1), R(3)):
        for time_q in (R(1, 4), R(1), R(4)):
            exact_y = (1+time_q)**2/(initial_inverse+beta_q*(time_q+time_q*time_q/2)/2)**2
            cap_y = 4*(1+time_q)**2/(beta_q*beta_q*time_q*time_q)
            ode_ok &= exact_y <= cap_y
            ode_cases += 1
record("entry-free bound holds for 27 rational ODE states including huge Y entrance", ode_ok)
h, lam = s.symbols("h lam", positive=True)
same("one logarithmic waiting unit keeps h^(-1/2) and nu^(-5/2)",
     nu**(-s.Rational(1, 2))*(h*lam)**s.Rational(3, 2)
        *360*E/(nu**2*(h*(1-lam))**2),
     360*nu**(-s.Rational(5, 2))*E/h**s.Rational(1, 2)
        *lam**s.Rational(3, 2)/(1-lam)**2)

# Recheck the exact Young/phi constants used by the upstream window lemma.
A, C, W = s.symbols("A C W", nonnegative=True)
same("Young constant 1728 is a nonnegative polynomial factorization",
     A**4/4-4*C*A**3*W+1728*C**4*W**4,
     (A-12*C*W)**2*(A*A+8*C*A*W+48*C*C*W*W)/4)
same("fixed upstream K leaves one full weighted dissipation coefficient",
     2*(864*C**4+s.Rational(1, 2))-1728*C**4, 1)
phi = s.symbols("phi", real=True)
same("upstream phi drift is uniformly at least one half on [-1,1)",
     6*phi**2/(1-phi)+(1-phi*phi)/2-s.Rational(1, 2),
     phi**2*(11+phi)/(2*(1-phi)))

# Short-window accumulated H cancels; do not pay it twice.
delta, d, ellD = s.symbols("delta d ellD", real=True)
Cwin = (3+s.log(4))/2
same("window waiting constant is exactly 3+log(2)", s.Rational(3, 2)+Cwin, 3+s.log(2))
same("same short-window H increment cancels out of the continuation test",
     d+s.Rational(3, 2)*(delta-1)-d-ellD/2-Cwin,
     s.Rational(3, 2)*delta-(3+s.log(2))-ellD/2)
factor, value = s.symbols("factor value", nonnegative=True)
same("logarithm envelope uses exp(2d)>=1 without a lost factor",
     factor*(1+value)-(1+factor*value), factor-1)

# Original NS scaling with viscosity fixed.
degrees = {"E": -1, "Y": 3, "Z": 5, "h": -2, "L": -1, "V4": 1}
record("coercive inequality is exactly scale consistent",
       R(3, 2)*degrees["Y"] == R(1, 2)*degrees["E"]+degrees["Z"])
record("entry-free energy-times-inverse-time-square has degree Y",
       degrees["E"]-2*degrees["h"] == degrees["Y"])
record("energy price in the logarithm is dimensionless",
       2*degrees["E"]-degrees["h"] == 0
       and 2*degrees["E"]-2*degrees["L"] == 0)
record("normalized entrance y and original V4 squared block mass are dimensionless",
       R(3, 2)*degrees["h"]+degrees["Y"] == 0
       and 2*degrees["V4"]+degrees["h"] == 0)

result = {
    "date": "2026-12-14",
    "base_main": "5f5b1bab8099b481fe687992c95f474feaf94131",
    "classification": "retrospective symbolic identities and exact finite diagnostics",
    "passed": all(c["passed"] for c in checks),
    "named_checks": len(checks),
    "cases": {"actual_spatial_field_instances": len(field_cases),
              "rational_Bernoulli_states": ode_cases},
    "constants": {"weighted_coercivity": "3*sqrt(10)",
                  "entry_free_coefficient": 360,
                  "window_waiting_constant": "3+log(2)",
                  "permitted_upstream_K": "864*C_H^4+1/2"},
    "checks": checks,
    "limits": [
        "Instantaneous Gaussian/Cartesian fields are not singular NS histories.",
        "Rational ODE examples check comparison algebra, not realization by NS.",
        "Density and the actual paired-vorticity energy remain analytic dependencies.",
        "Continuation implication depends on the explicitly cited #403 and external strong-solution criterion.",
        "No actual low-cumulative window, global regularity or original Xi budget is certified.",
        "No independent peer review, novelty confirmation or Lean acceptance.",
    ],
}
Path(__file__).with_name("check.json").write_text(
    json.dumps(result, ensure_ascii=False, indent=2)+"\n", encoding="utf-8")
print(json.dumps({"passed": result["passed"], "named_checks": result["named_checks"],
                  "cases": result["cases"], "constants": result["constants"]}))
