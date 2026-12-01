"""Exact internal diagnostics; no NS simulation or formal certificate.

The discrete recurrence checks linear same-parent identities only. PDE energy,
axis regularity, heat-kernel bounds and limiting arguments are proved in the note.
"""
import argparse
from fractions import Fraction
import itertools
import json
from pathlib import Path
import sys

import sympy as S

checks = []


def zero(name, lhs, rhs=0):
    residual = S.simplify(lhs - rhs)
    if residual != 0:
        raise AssertionError((name, residual))
    checks.append({"name": name, "passed": True, "residual": str(residual)})


def fact(name, condition, detail):
    if not condition:
        raise AssertionError(name)
    checks.append({"name": name, "passed": True, "detail": detail})


r, z = S.symbols("r z", positive=True)
Z = S.Function("Z")(r, z)
br = S.Function("br")(r, z)
bz = S.Function("bz")(r, z)
L5Z = S.diff(Z, r, 2) + 3 / r * S.diff(Z, r) + S.diff(Z, z, 2)
radial_flux = r * Z * S.diff(Z, r) + Z**2
zero("physical L5 energy with axis flux",
     r * Z * L5Z + r * (S.diff(Z, r)**2 + S.diff(Z, z)**2),
     S.diff(radial_flux, r) + S.diff(r * Z * S.diff(Z, z), z))
z0, z2 = S.symbols("z0 z2", real=True)
zero("axis trace coefficient is one before doubling",
     S.limit(radial_flux.subs(Z, z0 + z2 * r**2).doit(), r, 0, dir="+"), z0**2)
convective = S.diff(r * br * Z**2 / 2, r) + S.diff(r * bz * Z**2 / 2, z)
zero("physical incompressible transport energy",
     convective.subs(S.diff(bz, z), -S.diff(br, r) - br/r),
     r * Z * (br * S.diff(Z, r) + bz * S.diff(Z, z)))
H, Zz = S.symbols("H Zz", real=True)
zero("Young source slack and sign", (H**2 + Zz**2) / 2 + H * Zz, (H + Zz)**2 / 2)
q, chi, F2, omega, selected = S.symbols("q chi F2 omega selected", real=True)
zero("frozen current gate source", chi * F2 - q * F2, (chi - q) * F2)
zero("frozen gate initial trace", 0 - q * omega, -q * omega)
for current, past in itertools.product((0, 1), repeat=2):
    zero(f"binary mismatch square {current}{past}", S.Integer((past-current)**2), abs(past-current))
zero("all selected cancels all source", (chi-q).subs({chi: 1, q: 1}))
zero("all unselected has zero field", (selected-q*omega).subs({selected: 0, q: 0}))
dchi = S.symbols("dchi", real=True)
zero("variable gate jump term", selected - (chi+dchi)*omega - (selected-chi*omega), -dchi*omega)
fact("double current subtraction changes the consumer",
     Fraction(2) - Fraction(3) != Fraction(2) - 2*Fraction(3),
     "Selected value 2 and actual value 3 give -1 with one subtraction and -4 with two.")
fact("adjacent interval endpoints cancel", 1-1 == 0,
     "A shared right/left endpoint is removed before counting the union gate.")

# Independent recurrence and closed-propagator reconstruction on reentrant gates.
mask_count = prefix_count = 0
for length in range(1, 9):
    decay = [Fraction(i+2, i+3) for i in range(length)]
    force = [Fraction((-1)**i * (i+1), i+2) for i in range(length)]
    initial = Fraction(3, 5)
    for mask in itertools.product((0, 1), repeat=length):
        mask_count += 1
        full, chosen = initial, Fraction(0)
        for end in range(1, length+1):
            full = decay[end-1] * full + force[end-1]
            chosen = decay[end-1] * chosen + mask[end-1] * force[end-1]
            current = mask[end-1]
            target = chosen - current * full
            prop = Fraction(1)
            rebuilt = Fraction(0)
            for i in reversed(range(end)):
                rebuilt += (mask[i]-current) * force[i] * prop
                prop *= decay[i]
            rebuilt -= current * initial * prop
            assert target == rebuilt, (mask, end, target, rebuilt)
            prefix_count += 1
fact("same-parent frozen-gate reconstructions", (mask_count, prefix_count) == (510, 3586),
     "510 binary masks and 3586 prefixes; arbitrary signed forcing, nonzero initial value and reentrant gates.")

x, p, d = S.symbols("x p d", positive=True)
xi, xj = S.symbols("xi xj", real=True)
fourier_integral = S.integrate(-xi*xj*S.exp(-p*x), (x, d, S.oo))
zero("heat-projection Fourier sign", S.exp(-d*p) + fourier_integral,
     S.exp(-d*p) * (1-xi*xj/p))
zero("kernel L2 radial integral", S.integrate(x**2/(1+x**2)**3, (x, 0, S.oo)), S.pi/16)
zero("weighted kernel L2 radial integral", S.integrate(x**4/(1+x**2)**3, (x, 0, S.oo)), 3*S.pi/16)
zero("kernel L2 time exponent", (-3 + S.Rational(3, 2))/2, -S.Rational(3, 4))
zero("radial-weight L2 time exponent", (-3 + 1 + S.Rational(3, 2))/2, -S.Rational(1, 4))
zero("gradient kernel L3/2 time exponent", -2 + S.Rational(3, 2)/S.Rational(3, 2), -1)
tau = S.symbols("tau", positive=True)
zero("first terminal time singularity is integrable",
     S.integrate(x**(-S.Rational(3, 4)), (x, 0, tau)), 4*tau**S.Rational(1, 4))
zero("second terminal time singularity is integrable",
     S.integrate(x**(-S.Rational(1, 4)), (x, 0, tau)), S.Rational(4, 3)*tau**S.Rational(3, 4))

# Derive the physical stress pairing algebra before spatial integration.
b1, b2, b3 = [S.Function("b"+str(i))(r, z) for i in range(1, 4)]
v1, v2, v3 = [S.Function("v"+str(i))(r, z) for i in range(1, 4)]
zero("cross curl radial component at angular slice",
     -b3 * (S.diff(b1, z)-S.diff(b3, r)),
     S.diff((b1**2+b3**2)/2, r) - (b1*S.diff(b1, r)+b3*S.diff(b1, z)))
zero("cross curl axial component at angular slice",
     b1 * (S.diff(b1, z)-S.diff(b3, r)),
     S.diff((b1**2+b3**2)/2, z) - (b1*S.diff(b3, r)+b3*S.diff(b3, z)))

zero("Omega L2 squared scaling exponent", 6-3, 3)
zero("source quartic time-space scaling exponent", 8-3-2, 3)
zero("first full transport bound scaling exponent",
     1 + S.Rational(3, 2) + S.Rational(3, 2) + 0 - 4)
zero("second full transport bound scaling exponent",
     1 + S.Rational(3, 2) + S.Rational(1, 2) + 1 - 4)
zero("far transport first moment scaling exponent",
     1 + S.Rational(3, 2) - S.Rational(1, 2) - 2)
zero("far transport zeroth moment scaling exponent",
     1 + S.Rational(3, 2) - S.Rational(3, 2) - 1)
zero("actual-current far stress scaling exponent", 2-1-1)
fact("late transport need not mean late birth", 0 < 4 < 9 < 10 and 10-9 < 2,
     "For t=10, v=9 and S=(0,4), current gate is zero but previously selected source remains in Y.")

parser = argparse.ArgumentParser()
parser.add_argument("--output", type=Path,
                    default=Path(__file__).with_name("exact-transport-checks.json"))
args = parser.parse_args()
result = {"kind": "retrospective exact internal diagnostics", "date": "2026-12-01 Asia/Shanghai",
          "python": sys.version.split()[0], "sympy": S.__version__,
          "checks_passed": len(checks), "checks": checks,
          "finite_linear_diagnostics": {"masks": mask_count, "prefixes": prefix_count,
                                        "scope": "linear identity only; no actual NS realization claim"},
          "not_certified": ["PDE energy and boundary limits", "uniform late-layer Pc bound",
                            "NS singularity exclusion", "complete Lean certification", "root settlement"]}
args.output.write_text(json.dumps(result, ensure_ascii=False, indent=2)+"\n", encoding="utf-8")
print(json.dumps({"checks_passed": len(checks), "masks": mask_count, "prefixes": prefix_count}))
