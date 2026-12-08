"""Exact diagnostics for local physical gradients and repeated readings."""
from fractions import Fraction as F
from itertools import product


def check_radial_from_axial():
    checks = 0
    radii = (F(1, 16), F(1, 2), F(1), F(9, 4))
    for coefficients, radius in product(product((-2, 0, 1, 3), repeat=3), radii):
        radial = -sum(a * radius**(2 * i + 1) / (2 * i + 2)
                      for i, a in enumerate(coefficients))
        axial_energy = sum(
            ai * aj * radius**(2 * i + 2 * j + 2) / (2 * i + 2 * j + 2)
            for i, ai in enumerate(coefficients) for j, aj in enumerate(coefficients)
        )
        assert radial**2 <= axial_energy / 2
        integrated_radial = sum(
            F(ai * aj, (2 * i + 2) * (2 * j + 2))
            * radius**(2 * i + 2 * j + 4) / (2 * i + 2 * j + 4)
            for i, ai in enumerate(coefficients) for j, aj in enumerate(coefficients)
        )
        assert integrated_radial <= radius**2 * axial_energy / 4
        checks += 1
    return checks


def check_cylinder_variance():
    checks = 0
    for radius, length, a, b, c in product(
        (F(1, 7), F(1), F(5, 2)), (F(1, 9), F(2), F(4)),
        (-2, 0, 3), (-1, 0, 4), (-4, 0, 2)
    ):
        mean_r2 = radius**2 / 2
        mean_r4 = radius**4 / 3
        mean_z2 = length**2 / 3
        axial_gradient = b**2 + 2 * b * c * mean_r2 + c**2 * mean_r4
        radial_gradient = 4 * mean_r2 * (a**2 + c**2 * mean_z2)
        variance = a**2 * (mean_r4 - mean_r2**2) + mean_z2 * axial_gradient
        assert variance <= radius**2 * radial_gradient + length**2 * axial_gradient
        checks += 1
    return checks


def check_exterior_and_between_means():
    checks = 0
    for x, y, a, b in product(range(1, 8), range(0, 8), (-2, 1, 4), (-3, 0, 1)):
        m_in, m_out = x**3, y**3
        if x >= y:
            assert F(m_out, x) <= y**2
        else:
            assert (m_in + m_out)**2 <= 8 * m_out**2
        mean = F(m_in * a + m_out * b, m_in + m_out)
        variance = m_in * (a - mean)**2 + m_out * (b - mean)**2
        assert variance == F(m_in * m_out, m_in + m_out) * (a - b)**2
        checks += 1
    return checks


def check_bounded_reuse():
    checks = 0
    for values, subset, ceiling in product(
        product((0, 1, 3), repeat=6), product((0, 1), repeat=2), (F(1, 2), F(3), F(7))
    ):
        coefficients = (values[:3], values[3:])
        weights = (F(3, 2), F(5, 3))
        energies = (F(1, 3), F(5), F(7, 4))
        reuse = [sum(weight * row[i] for weight, row in zip(weights, coefficients))
                 for i in range(3)]
        physical = sum(
            weight * selected * sum(
                alpha * energy for alpha, energy, total in zip(row, energies, reuse)
                if total <= ceiling)
            for weight, selected, row in zip(weights, subset, coefficients)
        )
        assert physical <= ceiling * sum(energies)
        checks += 1
    return checks


def check_holder_and_regular_scaling():
    holder_cases = 0
    masses = (F(1, 9), F(1, 3), F(3), F(2, 5))
    for roots in product((F(0), F(1, 9), F(1, 2), F(1), F(3, 2)), repeat=4):
        charge = sum(n * value for n, value in zip(masses, roots))
        energy = sum(n * value**6 for n, value in zip(masses, roots))
        assert charge**6 <= sum(masses)**5 * energy
        holder_cases += 1
    scale_cases = 0
    vals = (F(1, 64), F(1, 4), F(1), F(7, 4), F(8))
    for rate, radius, gap, lag in product(vals, repeat=4):
        clock_length = (1 + gap) / rate
        time_age_root = (1 + lag) / rate
        survival = min(1, (rate * radius)**2)
        assert survival**6 / radius**3 <= rate**3
        assert survival**6 / (radius**3 * clock_length**6 * time_age_root) <= rate**10
        scale_cases += 1
    return holder_cases, scale_cases


def main():
    print(f"radial control by axial gradient: {check_radial_from_axial()}")
    print(f"anisotropic column variance: {check_cylinder_variance()}")
    print(f"exterior weighting and between-region variance: {check_exterior_and_between_means()}")
    print(f"bounded total reuse cases: {check_bounded_reuse()}")
    holder, scale = check_holder_and_regular_scaling()
    print(f"window Holder cases: {holder}")
    print(f"regular-prefix weight cases: {scale}")
    assert F(1, 768) + F(1, 256) == F(1, 192)
    print("original budget split: passed")


if __name__ == "__main__":
    main()
