from fractions import Fraction as F
from itertools import product


def positive(x):
    return max(F(0), x)


def variation_cells(profile):
    levels = sorted(set(profile))
    rising = [F(0)] * (len(profile) - 1)
    falling = rising.copy()
    for lo, hi in zip(levels, levels[1:]):
        middle = F(lo+hi, 2)
        left = [i for i, (x, y) in enumerate(zip(profile, profile[1:])) if x < middle < y]
        right = [i for i, (x, y) in enumerate(zip(profile, profile[1:])) if y < middle < x]
        assert len(left) == len(right)
        assert all(l < r for l, r in zip(left, right))
        assert all(r < l for r, l in zip(right, left[1:]))
        for i in left:
            rising[i] += hi-lo
        for i in right:
            falling[i] += hi-lo
    return rising, falling


profiles = 0
for values in product(range(4), repeat=5):
    H = (0, *values, 0)
    rising, falling = variation_cells(H)
    diff = [y-x for x, y in zip(H, H[1:])]
    assert [a-b for a, b in zip(rising, falling)] == diff
    assert sum(rising) == sum(falling)
    assert sum(rising) + sum(falling) == sum(map(abs, diff))
    profiles += 1


def kernel(z, y, offset):
    return 1 / (1 + offset**2 + (z-y)**2)


def pair_at(z, left, right, offset, radius):
    near_left = (z-left)**2 + offset**2 <= radius**2
    near_right = (z-right)**2 + offset**2 <= radius**2
    near_union = near_left or near_right
    a, b = kernel(z, left, offset), kernel(z, right, offset)
    delta = (a-b) if near_union else F(0)
    midpoint = (left+right)/2
    assert positive(delta) == ((a-b) if near_left and z < midpoint else 0)
    assert positive(-delta) == ((b-a) if near_right and z > midpoint else 0)
    return near_left, near_right, near_union, a, b, delta


arrival_cases = 0
for z1, z2, left, width, offset, radius in product(
    map(F, range(-3, 4)), map(F, range(-3, 4)),
    (F(-1), F(0), F(1)), (F(1, 4), F(1), F(3)),
    (F(0), F(1, 3)), (F(1, 4), F(1), F(4)),
):
    right = left + width
    k = pair_at(z1, left, right, offset, radius)
    l = pair_at(z2, left, right, offset, radius)
    signed = l[-1]-k[-1]
    assert positive(signed) <= positive(l[-1]) + positive(-k[-1])
    full = (l[3]-l[4])-(k[3]-k[4])
    outside = (l[3]-l[4])*(not l[2])-(k[3]-k[4])*(not k[2])
    assert signed + outside == full
    if z1 <= (left+right)/2 <= z2:
        assert signed <= 0
    for flags in ((True, True, True, True), (False, True, True, False)):
        weights = (-k[3], k[4], l[3], -l[4])
        near_edges = (*k[:2], *l[:2])
        unions = (k[2], k[2], l[2], l[2])
        old = sum(w for w, near, keep in zip(weights, near_edges, flags) if near and keep)
        restored_far = sum(w for w, near, both in zip(weights, near_edges, unions) if both and not near)
        restored_low = sum(w for w, near, keep in zip(weights, near_edges, flags) if near and not keep)
        assert old + restored_far + restored_low == signed
    arrival_cases += 1

same_side = pair_at(F(-1), F(-2), F(2), F(0), F(100)), pair_at(F(1), F(-2), F(2), F(0), F(100))
assert all(edge[0] and edge[1] for edge in same_side)
assert same_side[1][-1]-same_side[0][-1] < 0
assert same_side[0][4] + same_side[1][3] > 0

endpoint_weights = 0
for root, root_ma, q, amplitude, speeds in product(
    (F(1, 3), F(1), F(2)), (F(1, 2), F(1), F(3)),
    range(1, 6), range(6, 10), ((2, -1), (-4, 10), (1, -17)),
):
    r = root**2
    Gamma = r**2 * amplitude
    assert amplitude**2 - q**2 > 0
    interval_weight = root_ma*root*r/(2*Gamma)
    for W in speeds:
        abs_slope = 2 * amplitude * abs(W) / r
        density = root_ma * abs(W) * r / root**5
        assert density / abs_slope == interval_weight
    endpoint_weights += 1

contrast_cases = 0
for x, a in product(range(81), range(1, 21)):
    q = F(x,a)
    bound = 1-F(3, 2)*q
    if bound > 0:
        assert bound**2*(1+q)**3 <= 1
    contrast_cases += 1

width_cases = 0
for H, s_length, j_length, L in product(
    (F(1, 2), F(1), F(2), F(16), F(128)),
    (F(1, 128), F(1, 4), F(1), F(3)),
    (F(1, 128), F(1, 4), F(1), F(3)),
    (F(1, 8), F(1), F(4)),
):
    envelope = H*min(1, s_length)*min(1, j_length)
    assert envelope <= H
    if s_length <= 1 and j_length <= 1:
        assert envelope == H*s_length*j_length
    if envelope <= L:
        assert (H*s_length*j_length <= L) or (max(s_length,j_length) > 1)
    width_cases += 1

assert F(1, 1536) + 2*F(1, 3072) == F(1, 768)
assert F(1, 768) + F(1, 256) == F(1, 192)
assert sum(F(1, n) for n in (48, 96, 192, 768, 256)) == F(1, 24)

for label, n in (
    ("level interval endpoints", profiles),
    ("level endpoint measure", endpoint_weights),
    ("signed arrival recovery", arrival_cases),
    ("positive-kernel contrast", contrast_cases),
    ("two axial widths", width_cases),
):
    print(f"{label}: {n}")
