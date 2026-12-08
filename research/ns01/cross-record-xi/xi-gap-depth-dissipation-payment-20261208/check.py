"""Exact diagnostics for level multiplicity, receiver reuse, and ordered gaps."""
from fractions import Fraction as F
from itertools import product


def strip_energy(vertices, low, high, radius):
    energy = F(0)
    for (z0, f0), (z1, f1) in zip(vertices, vertices[1:]):
        difference = abs(f1 - f0)
        if difference:
            overlap = max(F(0), min(high, max(f0, f1)) - max(low, min(f0, f1)))
            energy += radius**2 * difference * overlap / (z1 - z0)
    return energy


def check_actual_transition():
    checks = 0
    for amplitude, theta, radius, length, turn in product(
        (F(2, 3), F(1), F(7, 3)),
        (F(1, 4), F(1, 2), F(7, 8)),
        (F(1, 16), F(1), F(3)),
        (F(1, 8), F(2, 3), F(2)),
        (F(1, 5), F(1, 2), F(4, 5)),
    ):
        floor = theta * amplitude
        middle = (floor + amplitude) / 2
        profile = ((0, floor / 2), (turn * length, middle), (length, amplitude))
        energy = strip_energy(profile, floor, amplitude, radius)
        assert energy >= radius**2 * (amplitude - floor)**2 / length
        mirrored = tuple((-z, f) for z, f in reversed(profile)) + profile[1:]
        energy_two = strip_energy(mirrored, floor, amplitude, radius)
        assert energy_two >= radius**2 * (amplitude - floor)**2 / (2 * length)
        checks += 1
    return checks


def check_level_reuse():
    checks = 0
    for m, value, threshold, count in product(
        range(12), (F(1, 4), F(1), F(7, 2)), (F(0), F(1, 2), F(2)), (1, 3, 12)
    ):
        eps = F(1, 2**(m + 1))
        theta = 1 - eps
        lower, upper = max(value, threshold), value / theta
        if lower < upper:
            step = (upper - lower) / count
            bins = [lower + i * step for i in range(count)]
            inverse_area_bound = sum(2 * step / left for left in bins)
            assert inverse_area_bound <= 2 * (1 / theta - 1) <= 4 * eps
        assert (2 * (1 / theta - 1) / eps**2) * F(1, 4**m) <= F(8, 2**m)
        checks += 1
    return checks


def check_receiver_allocation():
    checks = 0
    for base_weights, active, gradient in product(
        list(product((F(0), F(1, 7), F(3)), repeat=3)),
        list(product((0, 1), repeat=3)),
        (F(0), F(2, 5), F(5)),
    ):
        full_load = sum(base_weights)
        if full_load:
            allocations = tuple(
                gradient * weight * selected / full_load
                for weight, selected in zip(base_weights, active)
            )
            assert sum(allocations) <= gradient
            if all(active):
                assert sum(allocations) == gradient
        checks += 1
    return checks


def gap_response(gaps, occupied, suppress):
    capacity = 3
    state = 0
    consumed = 0
    for gap, demand, cut in zip(gaps, occupied, suppress):
        state = min(capacity, state + (0 if cut else gap))
        use = min(state, demand)
        state -= use
        consumed += use
    return consumed


def check_suppression():
    checks = 0
    for values, suppress in product(product(range(4), repeat=6), product((0, 1), repeat=3)):
        gaps, occupied = values[:3], values[3:]
        full = gap_response(gaps, occupied, (0, 0, 0))
        still = gap_response(gaps, occupied, suppress)
        paid = sum(min(3, gap) for gap, cut in zip(gaps, suppress) if cut)
        assert 0 <= full - still <= paid
        for capacity_sum, other in ((0, 2), (4, 1), (8, 3), (10, 0)):
            assert min(capacity_sum, full + other) <= min(capacity_sum, still + other) + paid
        checks += 1
    return checks


def check_time_and_scale():
    checks = 0
    for n, coefficient in product(range(1, 18), (F(1, 8), F(1), F(5))):
        scale = 2**n
        radius = gap = F(1, scale)
        load = coefficient
        clipped_width = min(1, scale * gap)
        price = load * gap * clipped_width / radius**2
        assert price == coefficient * scale
        density = F(scale**4, scale**3)
        duration = F(1, scale**2)
        raw = duration * density
        assert raw == F(1, scale)
        assert price * raw == coefficient
        # A geometric tail permits an unbounded linear-in-index multiplier.
        weighted_prefix = sum(F(k + 1, 2**k) for k in range(1, n + 1))
        weighted_tail = F(n + 3, scale)
        assert weighted_prefix + weighted_tail == 3
        checks += 1
    return checks


def main():
    print(f"physical slope transition cases: {check_actual_transition()}")
    print(f"relative band multiplicity cases: {check_level_reuse()}")
    print(f"same-birth receiver allocations: {check_receiver_allocation()}")
    print(f"ordered gap suppression cases: {check_suppression()}")
    print(f"time and critical scale checks: {check_time_and_scale()}")
    assert F(1, 768) + F(1, 256) == F(1, 192)
    print("original budget split: passed")


if __name__ == "__main__":
    main()
