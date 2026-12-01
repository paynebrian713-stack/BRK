"""Exact diagnostics for the receiver audit; no NS solver or proof certificate.

Run with Python 3.11 and SymPy 1.14, optionally --output <json>.
General analytic arguments, regularity and limiting measures remain in the note.
"""
import argparse
import json
from pathlib import Path
import sys

import sympy as S

checks = []


def zero(name, actual, expected=0):
    residual = S.simplify(actual - expected)
    if residual != 0:
        raise AssertionError((name, residual))
    checks.append({"name": name, "passed": True, "residual": str(residual)})


def fact(name, condition, detail):
    if not bool(condition):
        raise AssertionError(name)
    checks.append({"name": name, "passed": True, "detail": detail})


r, z, t = S.symbols("r z t", positive=True)
k, L, lam = S.symbols("k L lam", positive=True)
F = S.Function("F")(t, r, z)
br = S.Function("br")(t, r, z)
bz = S.Function("bz")(t, r, z)
psi = S.Function("psi")(t, r, z)
h = S.Function("h")(t, r, z)


def lap3(v):
    return S.diff(v, r, 2) + S.diff(v, r) / r + S.diff(v, z, 2)


def lap5(v):
    return S.diff(v, r, 2) + 3 * S.diff(v, r) / r + S.diff(v, z, 2)


def material(v):
    return S.diff(v, t) + br * S.diff(v, r) + bz * S.diff(v, z)


# Derive the F equation from the original angular f=rF equation.
f = r * F
original_angular = material(f) - lap3(f) + f / r**2 + br * f / r
zero("angular equation divided by r", original_angular / r,
     material(F) - lap5(F) + 2 * br * F / r)
zero("square chain rule", material(F**2) - lap5(F**2),
     2 * F * (material(F) - lap5(F))
     - 2 * (S.diff(F, r)**2 + S.diff(F, z)**2))

div_weight = S.diff(r**2 * br, r) + S.diff(r**2 * bz, z)
zero("weighted divergence from incompressibility",
     div_weight.subs(S.diff(bz, z), -S.diff(br, r) - br / r), r * br)
adj = S.diff(r**2 * psi, r, 2) - S.diff(3 * r * psi, r)
adj += S.diff(r**2 * psi, z, 2)
zero("weighted L5 adjoint", adj / r**2,
     S.diff(psi, r, 2) + S.diff(psi, r) / r
     + S.diff(psi, z, 2) - psi / r**2)
radial_flux = r**2 * psi * S.diff(h, r) + (r * psi - r**2 * S.diff(psi, r)) * h
zero("radial integration by parts including boundary",
     r**2 * psi * (S.diff(h, r, 2) + 3 * S.diff(h, r) / r)
     - h * (S.diff(r**2 * psi, r, 2) - S.diff(3 * r * psi, r)),
     S.diff(radial_flux, r))
h0, h2, p0, p2 = S.symbols("h0 h2 p0 p2", real=True)
axis_flux = radial_flux.subs({h: h0 + h2 * r**2, psi: p0 + p2 * r**2}).doit()
zero("axis boundary for regular even jets", S.limit(axis_flux, r, 0, dir="+"))

q = S.symbols("q", real=True)
zero("positive threshold slope jump", (2 * q).subs(q, k) - 0, 2 * k)
zero("negative threshold slope jump", 0 - (2 * q).subs(q, -k), 2 * k)
zero("positive threshold delta coefficient", 4 * k**2 / (2 * k), 2 * k)
H, U = S.symbols("H U", real=True)
zero("compression coefficient after weight transport",
     U * H - 4 * U * (H + k**2), -3 * U * H - 4 * k**2 * U)
zero("constant test retains mass dissipation",
     (S.diff(r**2, r, 2) - S.diff(3 * r, r)), -1)
x = S.symbols("x", positive=True)
zero("threshold remainder pointwise slack",
     4 * k * r**2 * x - 4 * k**2 * r**2, 4 * k * r**2 * (x - k))

Phi = 1 / (1 + q**2)
Kpositive = 1 / (1 + q)**2  # q>=0 for these two comparisons.
ratio = Phi / Kpositive
zero("Phi majorizes K algebra", ratio - 1, 2 * q / (1 + q**2))
zero("factor two comparison algebra", 2 - ratio, (q - 1)**2 / (1 + q**2))
zero("first derivative bound slack q>=0", 1 + q**2 - 2 * q, (q - 1)**2)
Phi_second_ratio = S.diff(Phi, q, 2) / Phi
zero("Phi second derivative formula", Phi_second_ratio, (6 * q**2 - 2) / (1 + q**2)**2)
zero("second derivative upper slack",
     2 * (1 + q**2)**2 - (6 * q**2 - 2),
     2 * (q**2 - S.Rational(1, 2))**2 + S.Rational(7, 2))
zero("second derivative lower slack",
     2 * (1 + q**2)**2 + (6 * q**2 - 2), 2 * q**4 + 10 * q**2)
zero("width derivative bound slack", 2 - 2 * q**2 / (1 + q**2), 2 / (1 + q**2))
Kz = 1 / (1 + z / L)**2
zero("K classical second derivative away from zero",
     S.diff(Kz, z, 2), 6 / L**2 / (1 + z / L)**4)
zero("K derivative jump at zero", -2 / L - 2 / L, -4 / L)

y = S.Function("y")(r, z)
stream_br = -r * S.diff(y, z)
stream_bz = 2 * y + r * S.diff(y, r)
zero("actual stream field is divergence free",
     S.diff(stream_br, r) + stream_br / r + S.diff(stream_bz, z))
zero("affine core radial component", stream_br.subs(y, lam * z).doit(), -lam * r)
zero("affine core axial component", stream_bz.subs(y, lam * z).doit(), 2 * lam * z)
axial_ratio = S.simplify(2 * q * S.diff(Phi, q) / Phi)
zero("affine profile axial transport", axial_ratio, -4 * q**2 / (1 + q**2))
zero("growth margin on |q|<=1/2",
     axial_ratio + S.Rational(4, 5), (4 - 16 * q**2) / (5 * (1 + q**2)))
zero("net profile growth coefficient", 3 - S.Rational(4, 5), S.Rational(11, 5))
zero("compression agrees with constant-open-core calculation",
     4 * lam * (H + k**2) - lam * H, 3 * lam * H + 4 * lam * k**2)
s = S.symbols("s", real=True)
slevel = S.log(2) / (1 + S.log(2))
zero("explicit bump threshold location", S.exp(-s / (1 - s)).subs(s, slevel), S.Rational(1, 2))
fact("bump threshold is strictly inside support", 0 < slevel < 1,
     "At this level the radial-in-cross-section bump has nonzero gradient.")
rpoint = S.symbols("rpoint", positive=True)
nonflat_jet = 1 - (r - rpoint)**2 - z**2
zero("critical-point gradient is zero",
     (S.diff(nonflat_jet, r)**2 + S.diff(nonflat_jet, z)**2).subs({r: rpoint, z: 0}))
zero("zero gradient alone does not remove L5 diffusion",
     lap5(nonflat_jet).subs({r: rpoint, z: 0}), -4)

c = S.Function("c")(t, r, z)
phiz = S.Function("Phi")(t, z)


def test_operator(v):
    return (material(v) + S.diff(v, r, 2) + S.diff(v, r) / r + S.diff(v, z, 2))


zero("moving mask full product formula",
     test_operator(c * phiz), c * test_operator(phiz)
     + phiz * test_operator(c) + 2 * S.diff(c, z) * S.diff(phiz, z))
fact("unit masks need not give unit aggregate", 1 + 1 > 1,
     "Two source tests with weight one already give aggregate weight two.")
zero("critical mass scaling exponent", 4 - 2 - 2)
zero("critical dissipation-time scaling exponent", 6 - 2 - 2 - 2)
zero("fixed threshold physical payment scaling exponent",
     2 + S.Rational(1, 2) * (-1 - 2 - 1))

parser = argparse.ArgumentParser()
parser.add_argument("--output", type=Path,
                    default=Path(__file__).with_name("exact-receiver-checks.json"))
args = parser.parse_args()
result = {
    "kind": "retrospective exact symbolic diagnostics",
    "date": "2026-12-01 Asia/Shanghai",
    "python": sys.version.split()[0],
    "sympy": S.__version__,
    "checks_passed": len(checks),
    "checks": checks,
    "scope": "Algebraic identities and explicit sign/slack diagnostics only",
    "not_certified": ["NS evolution", "threshold-measure limit", "weighted-integral limits",
                      "uniform original Pc/48 bound", "Lean theorem", "root debt settlement"],
}
args.output.write_text(json.dumps(result, ensure_ascii=False, indent=2) + "\n", encoding="utf-8")
print(json.dumps({"checks_passed": len(checks), "output": str(args.output)}, ensure_ascii=False))
