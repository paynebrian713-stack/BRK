"""Finite checks for the path-tail split, compensators, and dyadic loads."""
from decimal import Decimal as D, localcontext
from fractions import Fraction as F
from itertools import product


def check_radial_comparison_moment():
    checks = 0
    with localcontext() as ctx:
        ctx.prec = 56
        a0 = D("0.005")
        for drift, duration, radius, distance in product(
            (D(0), D(1), D(4)), (D("0.02"), D("0.15"), D("0.25")),
            (D("0.005"), D("0.2"), D(1), D(3), D(12)), (D(1), D(2), D(5), D(9))
        ):
            if drift:
                growth = (2 * drift * duration).exp()
                moment = a0 * growth / (1 - 2 * a0 * (growth - 1) / drift)
            else:
                moment = a0 / (1 - 4 * a0 * duration)
            assert moment <= 8 * a0
            cutoff = 3 * radius + distance
            bound = ((moment * radius**2).exp() - 1) / ((a0 * cutoff**2).exp() - 1)
            chi = min(1, radius**2)
            assert bound <= 10 * chi * (-a0 * distance**2 / 2).exp()
            checks += 1
    return checks


def check_midpoint_density_event():
    checks = 0
    for start, middle, end, distance in product(range(-4, 5), range(-4, 5),
                                                 range(-4, 5), range(1, 6)):
        axial = abs(end - start) >= distance
        if axial:
            assert 2 * abs(middle - start) >= distance or 2 * abs(end - middle) >= distance
        if end - start >= distance:
            # The second leg is examined backwards from end.
            assert 2 * (middle - start) >= distance or 2 * (end - middle) >= distance
        checks += 1
    return checks


def check_volume_compensation():
    checks = 0
    for force, mask, volumes in product(
        product((-3, 0, 1), repeat=3), product((0, 1), repeat=4),
        ((1, 1, 1, 1), (1, 2, 3, 2))
    ):
        # 'force' stores total axial mass per cell.
        axial = (*force, -sum(force))
        core_total = sum(f * keep for f, keep in zip(axial, mask))
        tail_total = sum(f * (1 - keep) for f, keep in zip(axial, mask))
        volume = sum(w * keep for w, keep in zip(volumes, mask))
        if volume:
            compact = tuple(keep * (F(f, w) - F(core_total, volume))
                            for f, w, keep in zip(axial, volumes, mask))
            assert sum(g * w for g, w in zip(compact, volumes)) == 0
            assert core_total == -tail_total
        checks += 1
    return checks


def check_grid_and_shell_sum():
    checks = 0
    for shell, z_index, t_index in product(range(1, 6), range(-4, 5), range(-3, 6)):
        factor = 2**shell
        z_coarse = z_index // factor
        time_coarse = t_index // factor**2
        assert z_coarse * factor <= z_index < (z_coarse + 1) * factor
        assert time_coarse * factor**2 <= t_index < (time_coarse + 1) * factor**2
        count = factor**3
        assert (factor**2 * count) == 2**(5 * shell)
        cases = [1 + point % 4 for point in range(count)]
        assert sum(cases)**2 <= count * sum(x**2 for x in cases)
        # q_shell=2^(-2^shell) models exponential tails. Squared shell bounds
        # include enlargement and the number of merged fine cells.
        cost_squared = F(2**(5 * shell), 2**(2 * 2**shell))
        next_squared = F(2**(5 * (shell + 1)), 2**(2 * 2**(shell + 1)))
        if shell >= 3:
            assert next_squared <= cost_squared / 4
        checks += 1
    return checks


def check_time_overlap_and_window_bound():
    checks = 0
    for radius, v_grid, restrict in product((1, 2, 4, 8), range(-12, 13), (0, 1)):
        position = F(v_grid, 3)
        duration = radius**2
        possible = [
            p for p in range(-20, 21)
            if p * duration <= position < (p + 2) * duration and (not restrict or p % 2 == 0)
        ]
        assert len(possible) <= 2
        checks += 1
    for widths, theta in product(product((F(0), F(1, 4), F(1), F(6)), repeat=3),
                                 (F(1, 8), F(1), F(7))):
        scales = (F(1, 8), F(1, 3), F(2))
        coefficients = [p * theta**2 / scale for p, scale in zip(widths, scales)]
        assert sum(p * c for p, c in zip(widths, coefficients)) <= max(coefficients) * sum(widths)
        checks += 1
    return checks


def main():
    print(f"radial comparison moment diagnostics: {check_radial_comparison_moment()}")
    print(f"actual/dual midpoint tail events: {check_midpoint_density_event()}")
    print(f"volume compensator cases: {check_volume_compensation()}")
    print(f"dyadic shell and cell mergers: {check_grid_and_shell_sum()}")
    print(f"temporal overlaps and window weights: {check_time_overlap_and_window_bound()}")
    assert F(1, 768) + F(1, 256) == F(1, 192)
    print("original budget split: passed")


if __name__ == "__main__":
    main()
