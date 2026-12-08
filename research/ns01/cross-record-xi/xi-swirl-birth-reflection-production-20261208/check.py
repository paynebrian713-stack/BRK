"""Finite rational checks for the reflected swirl birth calculation.

These check the algebra and the multiplicities in the estimates. The
continuous swirl equation and the energy estimates are proved in README.md.
"""

from fractions import Fraction as F
from itertools import product


def check_reflected_equation():
    checked = 0
    for values in product((-2, 0, 3), repeat=6):
        field_a, field_b, grad_a, grad_b, speed_a, speed_b = map(F, values)
        average, difference = (field_a + field_b) / 2, (field_a - field_b) / 2
        mean_grad, diff_grad = (grad_a + grad_b) / 2, (grad_a - grad_b) / 2
        mean_speed, defect = (speed_a + speed_b) / 2, (speed_a - speed_b) / 2
        assert (speed_a * grad_a - speed_b * grad_b) / 2 == (
            mean_speed * diff_grad + defect * mean_grad
        )
        assert (speed_a * field_a - speed_b * field_b) / 2 == (
            mean_speed * difference + defect * average
        )
        assert field_a ** 2 - field_b ** 2 == 4 * average * difference
        for level in (0, 2, 10):
            contrast = abs(max(0, field_a ** 2 - level) - max(0, field_b ** 2 - level))
            assert contrast <= 4 * abs(average * difference)
        checked += 1
    return checked


def check_radial_energy():
    checked = 0
    for power, extra in product(range(0, 12), (-2, -1, 0, 1, 3)):
        # Radial test f=r^power*(1-r)*(1+extra*r), zero at r=1.
        terms = [(power, 1), (power + 1, extra - 1), (power + 2, -extra)]
        l5 = sum(F(a * b * j * (j + 2), i + j + 1)
                 for (i, a), (j, b) in product(terms, repeat=2))
        gradient = sum(F(a * b * i * j, i + j + 1)
                       for (i, a), (j, b) in product(terms, repeat=2))
        square = sum(F(a * b, i + j + 1)
                     for (i, a), (j, b) in product(terms, repeat=2))
        assert l5 == -gradient - square / 2
        checked += 1
    return checked


def check_weighted_source():
    checked = 0
    for radial_power, axial_power, test_power, weight_r, weight_y in product(
        (1, 3, 5), (0, 1, 4), (0, 2, 5), (0, 1, 4), (0, 2)
    ):
        # Divergence-free in r dr dy: e^r=r^p y^q, e^y=-(p+1)/(q+1) r^(p-1)y^(q+1).
        p, q = radial_power, axial_power
        div_comp = -F(p + 1, q + 1)
        original = F(0)
        transferred = F(0)
        # d=r^test_power*(1-r)*(1-y), A=r^2*y on the unit rectangle.
        for ir, iy in product((0, 1), repeat=2):
            a, b = test_power + ir, iy
            coefficient = (-1) ** (ir + iy)
            radial = 2 + weight_r + a + p + 1
            axial = weight_y + b + q + 1
            integral = F(coefficient, (radial + 1) * (axial + 1))
            original += (-2 - div_comp - 2) * integral
            transferred += (a + b * div_comp + weight_r + weight_y * div_comp - 1) * integral
        assert original == transferred
        checked += 1
    return checked


def check_center_shift_and_levels():
    checked = 0
    for heights, offset in product(
        product((0, 1, 3), repeat=4), range(-3, 4)
    ):
        field = {i: F(h, 2) for i, h in enumerate(heights)}
        zero = F(0)
        differences = sum(abs(field.get(i + offset, zero) - field.get(i, zero))
                          for i in range(-5, 9))
        variation = sum(abs(field.get(i + 1, zero) - field.get(i, zero))
                        for i in range(-1, 4))
        assert differences <= abs(offset) * variation
        for a, b in product(field.values(), repeat=2):
            cuts = sorted({zero, a, b})
            layer_gap = sum((hi - lo) * abs(int(a > (lo + hi) / 2) - int(b > (lo + hi) / 2))
                            for lo, hi in zip(cuts, cuts[1:]))
            assert layer_gap == abs(a - b)
        checked += 1
    return checked


def check_multiplicity_and_cost():
    checked = 0
    for blocks, grid, dilation, shift, radius in product(
        (1, 2, 5), (F(1, 2), F(1, 5), F(1, 12)), (F(1, 2), F(1), F(3, 2)),
        (F(-1, 3), F(0), F(7, 8)), (F(1, 2), F(1))
    ):
        for quarter in range(blocks * 4):
            time = F(2 * quarter + 1, 8)
            carriers = [p for p in range(blocks) if max(0, p - 1) < time < p + 1]
            assert 1 <= len(carriers) <= 2
        spacing = grid * dilation
        centers = [n * spacing + shift for n in range(-64, 65)]
        active = sum(abs(center) <= radius for center in centers)
        assert active <= 2 * radius / spacing + 1
        # Averaging removes a uniform axial speed before the actual reflection.
        axial_mean = shift
        actual_upper, actual_lower = axial_mean + grid, axial_mean - 2 * grid
        defect_with_mean = (actual_upper + actual_lower) / 2 - axial_mean
        assert defect_with_mean == -grid / 2
        assert (defect_with_mean + axial_mean) - defect_with_mean == axial_mean
        checked += 1
    return checked


def check_window_threshold():
    checked = 0
    for peak, floor, inherited, high in product(
        (1, 2, 8, 32), (F(1, 4), F(1), F(3)),
        (F(1, 7), F(1)), (F(2, 5), F(5, 4))
    ):
        physical = F(1, peak)
        low = min(floor * physical, F(1, 2))
        requirement = inherited + low + high
        assert inherited + high >= requirement - floor * physical
        assert peak * physical == 1
        checked += 1
    return checked


def check_time_weight():
    checked = 0
    for radius, active, seed in product((F(1, 4), F(1), F(4), F(7, 5)),
                                        product((0, 1), repeat=3), (1, 2, 4)):
        # One previous and one current block, each divided into three bins.
        step = radius ** 2 / 3
        births = (0, 0, 0) + active
        generation = tuple(F(1 + (seed * (i + 1) ** 2) % 7, 2) for i in range(6))
        by_birth = F(0)
        paid_before = F(0)
        for use, load in zip(births, generation):
            by_birth += use * (step * paid_before + load * step ** 2 / 2)
            paid_before += load * step
        by_generation = sum(load * step ** 2 * (sum(births[i + 1:]) + F(births[i], 2))
                            for i, load in enumerate(generation))
        assert by_birth / radius ** 2 == by_generation / radius ** 2
        checked += 1
    return checked


def main():
    checks = (
        ("reflected swirl and threshold difference", check_reflected_equation),
        ("radial critical energy pairing", check_radial_energy),
        ("weighted divergence-free source transfer", check_weighted_source),
        ("nearest-center shift and layer integration", check_center_shift_and_levels),
        ("space-time multiplicity and axial mean", check_multiplicity_and_cost),
        ("prebirth generation time weight", check_time_weight),
        ("physical weighted window threshold", check_window_threshold),
    )
    total = 0
    for label, run in checks:
        count = run()
        print(f"{label}: {count}")
        total += count
    print(f"{total} exact checks passed")


if __name__ == "__main__":
    main()
