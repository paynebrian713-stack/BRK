from fractions import Fraction as F
from itertools import product

gate_checks = 0
birth_loss_example = False
prefix_loss_example = False
for width, birth_end, n_start, t_offset, fraction, an, g in product(
    [F(1,8), F(1,2), F(1)], [F(0), F(1,4)], [F(1,4), F(1,2)],
    [F(0), F(1,16), F(1,4), F(1,2)], [F(0), F(1,16), F(1,2), F(1)],
    [F(1,4), F(1), F(3)], [1, 2, 4]
):
    t = n_start + t_offset
    birth = birth_end - width
    delta = t - birth
    d0 = max(F(1,8), n_start - birth_end)
    d = max(F(1,8), t - birth_end)
    B = F(1,4)
    Q = fraction * B
    scale = an * 2**g
    threshold = d0**2 / (scale**2 * B)
    if delta >= F(1,8) and delta**2 < scale**2 * B * Q:
        assert d0 <= d <= delta
        assert Q > threshold and t < birth_end + scale * B
        assert d**2 < scale**2 * B * Q
        gate_checks += 1
    if fraction == 0 and d < scale * B:
        prefix_loss_example = True
    if d >= scale * B and d0 < scale * B and fraction > 0:
        birth_loss_example = True
assert birth_loss_example and prefix_loss_example

mass_checks = 0
for rates in product([F(0), F(1,5), F(2,3), F(5,4)], repeat=4):
    for cutoff, floor in product([F(1,3), F(1), F(5,2), F(4)], [F(0), F(1,10), F(1,2), F(2)]):
        cumulative = F(0)
        included = F(0)
        for index, rate in enumerate(rates):
            length = max(F(0), min(F(1), cutoff-index))
            gained = length * rate
            included += max(F(0), cumulative + gained - max(floor, cumulative))
            cumulative += gained
        assert included == max(F(0), cumulative - floor)
        mass_checks += 1

delay_checks = 0
for n in range(1, 38):
    for j in range(n):
        actual_min = sum(F(1, 2**i) for i in range(j+1,n)) + F(3, 4*2**n)
        lower = F(1, 2**(j+2))
        max_original_cap = F((n+1)*2**(n-j), 4**n)
        assert actual_min >= lower
        if 2**n >= 4*8*(n+1):
            assert actual_min >= 8 * max_original_cap
            delay_checks += 1

active_checks = 0
for J, j in product(range(1, 9), range(24)):
    n = j + J
    L = F(3)
    d0 = F(1, 4**j)
    t_from_band_start = F(3, 4) * L / 4**n
    d = max(d0, sum(L / 4**i for i in range(j+1,n)) + t_from_band_start)
    B = F(8*2**J) * L / 4**n
    assert d <= d0
    assert d**2 < 4**J * B**2 / 4
    active_checks += 1

kernel_checks = 0
for transverse_sq, axial_gap in product(range(17), range(7,15)):
    assert F(transverse_sq) - 4*axial_gap**2 < 0
    kernel_checks += 1
assert F(1,48) + F(1,96) + F(1,192) + F(1,192) == F(1,24)
for label, count in (
    ("effective birth gates", gate_checks),
    ("prefix mass identities", mass_checks),
    ("late arrival exclusions", delay_checks),
    ("positive receiver gates", active_checks),
    ("off-source kernel signs", kernel_checks),
):
    print(f"{label}: {count}")
