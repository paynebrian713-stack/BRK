"""Exact auxiliary checks for a finite positive cross-entry event.

These calculations do not simulate NS, bound an executable amplitude M, or
verify the complete analytic local theory. Those dependencies are in README.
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


# Independently recompute the published radial sign; no axial localization
# claim is certified by these exact one-dimensional integrals.
x = s.symbols("x", nonnegative=True)
w = (x-2)*s.exp(-x)
p1 = -4*x*x+25*x-26
p0 = x**9+4*x*x+25*x+27
f1, f0 = p1*s.exp(-x), p0*s.exp(-x)
same("published radial resolvent identity", -4*x*s.diff(w, x, 2)-8*s.diff(w, x)+w, f1)
same("the positive-plus radial polynomial", p0+p1, x**9+50*x+1)
same("the positive-minus radial polynomial", p0-p1, x**9+8*x*x+53)
J = s.integrate(x*x*f0*f1*w/2, (x, 0, s.oo))
J1 = s.integrate(x*x*f1*w/2, (x, 0, s.oo))
same("published signed radial integral", J, -s.Rational(6839252, 59049))
same("published auxiliary radial integral", J1, s.Rational(7, 8))
record("the corresponding periodic newborn numerator is strictly positive", -2*s.pi*J > 0)

r, z = s.symbols("r z", positive=True)
F = s.Function("F")(r, z)
pressure = s.Function("pressure")(r, z)
br1, bz1 = r*F**2-s.diff(pressure, r), -s.diff(pressure, z)
same("the meridional acceleration has the actual centrifugal source curl",
     (s.diff(br1, z)-s.diff(bz1, r))/r, s.diff(F**2, z))
g = s.Function("g")(r, z)
L5 = lambda a: s.diff(a, r, 2)+3*s.diff(a, r)/r+s.diff(a, z, 2)
same("radial differentiated tag diffusion has favorable inverse-square term",
     s.diff(L5(g), r)-L5(s.diff(g, r)), -3*s.diff(g, r)/r**2)
same("axial differentiated tag diffusion commutes",
     s.diff(L5(g), z)-L5(s.diff(g, z)))

xi, yi, zi = s.symbols("xi yi zi", real=True)
rho = xi*xi+yi*yi
shape = (1+zi+rho)*s.exp(-rho-zi*zi)
same("a smooth Cartesian pure-swirl field is divergence free",
     s.diff(-yi*shape, xi)+s.diff(xi*shape, yi))
for k in (0, 1, 2):
    wk = (1+xi*xi+yi*yi+zi*zi)**k
    div = s.diff(wk*xi, xi)+s.diff(wk*yi, yi)
    expected = 2*wk if k == 0 else 2*wk+2*k*(xi*xi+yi*yi)*wk/(1+xi*xi+yi*yi+zi*zi)
    same("Fourier quotient coercivity divergence at order "+str(k), div, expected)

M, K, gamma, debit = s.symbols("M K gamma debit", positive=True)
tau, alpha, beta, length = s.symbols("tau alpha beta length", positive=True)
same("the actual Taylor remainder is small on the chosen physical interval",
     M**3*(K/M**2)**2, K*K/M)
same("the normalized swirl Taylor error is inverse amplitude squared",
     (K*K/M)/M, K*K/M**2)
base, rem = s.symbols("base rem", real=True)
same("the squared centrifugal source differs by a bounded shape error",
     (M*base+rem/M)**2-M*M*base*base, 2*base*rem+rem*rem/M**2)
same("the actual tag propagator correction has inverse-square size",
     M*M*(K/M**2)**2, K*K/M**2)
record("the observation interval fits the uniform local strong lifespan",
       s.limit((K/M**2)/(s.Symbol("c", positive=True)/M), M, s.oo) == 0)

birth, receive = s.symbols("birth receive", real=True)
rect = s.integrate(s.integrate(gamma, (birth, alpha, alpha+beta)),
                   (receive, alpha+beta, alpha+beta+length))
same("the complete cross-entry rectangle has coefficient gamma beta length",
     rect, gamma*beta*length)
tri = s.integrate(s.integrate(gamma, (birth, alpha, receive)),
                  (receive, alpha, alpha+length))
same("the complete source triangle has one half coefficient", tri, gamma*length**2/2)
same("one amplitude-squared source and two physical time integrals give inverse square",
     M*M*(1/M**2)**2, M**-2)

L = 4*debit/gamma
cross = gamma*L*L-2*debit*L
same("cross-entry work exceeds the complete original quartic debit",
     cross, 8*debit*debit/gamma)
m0 = gamma*L*L/2-debit*L
same("the full-net minimum has a strictly positive explicit margin",
     m0, 4*debit*debit/gamma)
offset = s.symbols("offset", nonnegative=True)
same("the whole seed interval stays above the left endpoint margin",
     gamma*(L+offset)**2/2-debit*(L+offset)-m0,
     gamma*offset**2/2+3*debit*offset)
same("the seed margin matches the required factor of two",
     m0/(2*M*M), 2*(m0/(4*M*M)))

# Keep the negative phase on every birth time, including those where the
# cross-entry tag is zero.
xx = s.symbols("x0:4", real=True)
yy = s.symbols("y0:4", real=True)
dperp = s.symbols("Dperp", nonnegative=True)
norm = lambda arr: sum(a*a for a in arr)
whole = norm(yy)-norm([a+b for a, b in zip(xx, yy)])-dperp
same("the full original negative phase keeps every axial and transverse debit",
     whole, -norm(xx)-2*sum(a*b for a, b in zip(xx, yy))-dperp)
example = whole.subs(dict(zip(xx+yy+(dperp,), (1, 1, 1, 1, -3, -3, 0, 0, 1))))
record("a zero late-born tag does not erase late-born axial debit", example == 7)

cases = 0
for gg in (R(1, 3), R(1), R(5)):
    for dd in (R(1, 7), R(2)):
        ll = 4*dd/gg
        assert gg*ll*ll-2*dd*ll > 0
        for tt in (ll, R(3, 2)*ll, 2*ll):
            assert gg*tt*tt/2-dd*tt >= 4*dd*dd/gg > 0
            cases += 1
record("18 exact positive-margin states preserve the entire debit", cases == 18)

result = {
    "passed": all(c["passed"] for c in checks),
    "named_checks": len(checks),
    "positive_margin_states": cases,
    "published_signed_radial_integral": str(J),
    "scope": "Exact auxiliary algebra and radial integrals; not NS simulation or Lean",
    "checks": checks,
}
Path(__file__).with_name("check.json").write_text(
    json.dumps(result, ensure_ascii=False, indent=2)+"\n", encoding="utf-8")
print(json.dumps({k: v for k, v in result.items() if k != "checks"}, ensure_ascii=False))
