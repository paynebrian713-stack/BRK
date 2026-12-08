"""Exact arithmetic checks for the cell estimates and their scalar limits."""

from fractions import Fraction as F
from itertools import product


def positive(x):
    return max(0, x)


def prefix(rates, time):
    return sum(rate * max(0, min(1, time - i)) for i, rate in enumerate(rates))


def clipped_mass(rates, start, end, threshold):
    mass = F(0)
    past = F(0)
    for i, rate in enumerate(rates):
        if rate > 0:
            crossing = i + (threshold - past) / rate
            mass += rate * positive(min(end, i + 1) - max(start, i, crossing))
        past += rate
    return mass


def check_prefix():
    count = 0
    endpoints = [F(i, 2) for i in range(9)]
    for rates in product(map(F, (0, 1, 2)), repeat=4):
        for start, end in product(endpoints, repeat=2):
            if end < start:
                continue
            for q0 in (F(0), F(1, 3), F(1), F(3), F(6)):
                actual = clipped_mass(rates, start, end, q0)
                bound = positive(prefix(rates, end) - max(prefix(rates, start), q0))
                assert actual == bound
                count += 1
    return count


def check_original_gate():
    count = 0
    birth_times = [F(i, 8) for i in range(8)]
    receiver_times = [F(i, 8) for i in range(1, 17)]
    for s_lo, s_hi in product(birth_times, repeat=2):
        if s_lo > s_hi:
            continue
        for s, t in product(birth_times, receiver_times):
            if not s_lo <= s <= s_hi:
                continue
            for q, q_full, tau in product(
                (F(0), F(1, 16), F(1, 4), F(1)),
                (F(1, 8), F(1)),
                (F(3, 8), F(2)),
            ):
                d = t - s
                floor = F(1, 4)
                scale = F(4)  # A_rec * 2^(n-j) in this example
                if q > q_full or not floor <= d <= 1 or d >= tau:
                    continue
                if d * d >= scale * scale * q_full * q:
                    continue
                d_min = max(floor, t - s_hi)
                assert d_min <= 1 and d_min < tau and t - s_lo >= d_min
                assert d_min * d_min < scale * scale * q_full * q
                assert t <= s_hi + 1
                assert t < s_hi + min(tau, scale * q_full)
                count += 1
    assert F(1, 4) ** 2 == 4**2 * F(1, 8) * F(1, 32)
    return count + 1


def weight(rho, z, center):
    return (1 + rho + abs(z - center)) ** -2


def check_receiver_weight():
    count = 0
    for rho, z in product((F(0), F(1, 8), F(1), F(21)), (F(i, 8) for i in range(-17, 18))):
        centers = [F(i) + F(1, 2) for i in range(-30, 31)]
        assert sum(weight(rho, z, center) for center in centers) <= 4 / (1 + rho)
        for center, offset in product(centers[26:35], (F(-1), F(-1, 2), F(0), F(1, 2), F(1))):
            at_midpoint = weight(rho, z, center)
            nearby = weight(rho, z + offset, center)
            assert at_midpoint / 4 <= nearby <= 4 * at_midpoint
            count += 1
    assert weight(F(1), F(100), F(0)) < weight(F(1), F(0), F(0)) / 2000
    return count + 1


def check_birth_cap():
    count = 0
    for power, peak, scaled_radius, speed, slope in product(
        range(12),
        (F(1, 2), F(1), F(2)),
        (F(1, 64), F(1, 2), F(1), F(3)),
        (F(-1), F(0), F(2, 3), F(1)),
        (F(-2), F(1, 3), F(3)),
    ):
        length = F(1, 2**power)
        m = peak / length
        radius = scaled_radius * length
        chi = min(1, m * m * radius * radius)
        swirl = speed * m
        f = swirl / radius
        assert chi * f**2 <= m**4
        assert m * chi * f**2 * length**5 <= peak**5
        assert 2 * abs(f * slope) <= f**2 + slope**2
        count += 1
    return count


def check_shared_signed_budget():
    count = 0
    threshold = F(1, 4)
    records = []
    for baseline, early, late, capacity in product(
        map(F, (-1, 0, 1)), (F(-1, 2), F(0), F(1, 2)),
        (F(-1), F(0), F(1)), (F(1, 8), F(1), F(5, 2)),
    ):
        net = baseline + early + late
        if abs(net) > capacity:
            continue
        signed_bound = positive(baseline + abs(early) + abs(late))
        assert positive(net) <= min(capacity, signed_bound)
        records.append((net, capacity, signed_bound))
        count += 1
    for first, second, third in product(records, repeat=3):
        cells = (first, second, third)
        total = sum(record[0] for record in cells)
        if total < 3 * threshold + F(1, 8):
            continue
        remaining = sum(net for net, load, signed in cells if min(load, signed) > threshold)
        assert remaining >= total - 3 * threshold
        count += 1
    return count


def check_shells_and_critical_scale():
    count = 0
    for shell, halo in product(range(10), (F(1), F(2), F(8), F(64), F(256))):
        scale = F(2**shell)
        # Compare squared factors to keep the 3/2 halo exponent exact.
        factor_squared = min(1, (scale / halo)**3)
        assert (scale * scale) * factor_squared <= scale**5 / halo**3
        count += 1

    physical_cost = F(0)
    receiver_mass = F(0)
    for index in range(1, 31):
        length = F(1, 2**index)
        d = length**2 / 2
        mass = length**2
        q = mass / 2
        assert d**2 < 16 * mass * q
        raw_enstrophy = length
        raw_variation = length
        assert raw_enstrophy / length == raw_variation / length == 1
        assert mass / length**2 == 1
        assert F(1, 256) + F(1, 768) == F(1, 192)
        physical_cost += raw_enstrophy
        receiver_mass += mass
        count += 1
    assert physical_cost < 1 and receiver_mass < F(1, 3)
    return count


if __name__ == "__main__":
    tests = (
        ("prefix", check_prefix),
        ("original gate", check_original_gate),
        ("receiver weight", check_receiver_weight),
        ("birth cap", check_birth_cap),
        ("joint signed filter", check_shared_signed_budget),
        ("shells and critical scale", check_shells_and_critical_scale),
    )
    total = 0
    for label, check in tests:
        count = check()
        print(f"{label}: {count}")
        total += count
    print(f"{total} exact checks passed")
