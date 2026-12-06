from fractions import Fraction as F
from itertools import product


def positive_part(value):
    return max(0, value)


angle_cases = 0
for r, rho, cosine, z, zeta in product(
    (F(1, 4), F(1), F(4)), (F(1, 4), F(1), F(4)),
    (F(0), F(1, 4), F(1, 2), F(3, 4)),
    (F(1, 5), F(1, 2), F(1), F(3)),
    (F(1, 3), F(1, 2), F(1), F(2)),
):
    near = (z-zeta)**2 + r*r + rho*rho
    far = (z+zeta)**2 + r*r + rho*rho
    offset = 2*r*rho*cosine
    assert 0 < near-offset <= near+offset
    assert far-near == 4*z*zeta
    assert far-offset >= near-offset and far+offset >= near+offset
    # Cross-products for the paired inverse-square-root terms and their slope.
    assert (near+offset)**3 >= (near-offset)**3
    angle_cases += 1

phase_cases = 0
min_cases = 0
for same_pp, same_mm, opp_pm, opp_mp in product(range(9), repeat=4):
    total = same_pp + same_mm + opp_pm + opp_mp
    signed = opp_pm + opp_mp - same_pp - same_mm
    omega = F(positive_part(signed), total) if total else F(0)
    assert 0 <= omega <= 1
    assert omega * total == positive_part(signed)
    phase_cases += 1
    for scale in (F(1, 2), F(2), F(3)):
        delay = scale**2
        mass = abs(signed) * delay
        variation = (total + F(1, 2)) * scale
        assert positive_part(signed) <= min(mass/delay, omega*variation/scale)
        min_cases += 1

# The bound on the signed mass readout need not bound the total positive kernel.
original = F(1)
unsigned = F(10)
phase_imbalance = original / unsigned
assert min(original, phase_imbalance * unsigned) == original
assert phase_imbalance * min(original, unsigned) < original

budget_cases = 0
for J, count in product(range(1, 19), range(1, 25)):
    nmax = J + count - 1
    weights = sum(F(1, 2**g) for g in range(J, nmax+1))
    assert weights == F(2, 2**J) - F(1, 2**nmax)
    assert weights < F(2, 2**J)
    assert sum(F(1, k) for k in (48, 96, 192, 192)) == F(1, 24)
    budget_cases += 1

stretch_cases = 0
for m in range(1, 101):
    R, length = F(1, m), m**4
    energy_scale, mass_scale, variation_scale = R**4 * length, R**3 * length, R**3
    assert energy_scale == 1
    assert mass_scale == m
    assert variation_scale / mass_scale == F(1, length)
    stretch_cases += 1

for label, n in (
    ("angular denominators and reflection order", angle_cases),
    ("four-sign identities", phase_cases),
    ("correct simultaneous bounds", min_cases),
    ("dyadic budget sums", budget_cases),
    ("uniform-energy stretch identities", stretch_cases),
):
    print(f"{label}: {n}")
