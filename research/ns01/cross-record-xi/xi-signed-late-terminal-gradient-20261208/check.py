"""Exact checks of signed propagation, centering, and terminal energy algebra."""
from fractions import Fraction as F
from itertools import product


def dot(a, b):
    return sum(x * y for x, y in zip(a, b))


def check_centered_terminal():
    checks = 0
    weights = (F(1, 11), F(2, 7))
    mass = sum(weights)
    values = (F(-2), F(0), F(3, 2))
    signs = (F(-1), F(-1, 4), F(1, 2), F(1))
    for axial, radial, terminal_r, terminal_z, h in product(
        product(values, repeat=2), product(values, repeat=2),
        product(values, repeat=2), product(values, repeat=2), product(signs, repeat=2)
    ):
        a0 = dot(weights, axial) / mass
        a_mean = dot(weights, tuple(a * z for a, z in zip(h, terminal_z))) / mass
        t_r = tuple(a * x for a, x in zip(h, terminal_r))
        t_z = tuple(a * z - a_mean for a, z in zip(h, terminal_z))
        centered_work = sum(
            weight * (x * u + (y - a0) * v)
            for weight, x, y, u, v in zip(weights, radial, axial, t_r, t_z)
        )
        test_energy = sum(weight * (x**2 + y**2)
                          for weight, x, y in zip(weights, t_r, t_z))
        drift_energy = sum(weight * (x**2 + (y - a0)**2)
                           for weight, x, y in zip(weights, radial, axial))
        full_terminal_energy = sum(weight * (x**2 + y**2)
                                   for weight, x, y in zip(weights, terminal_r, terminal_z))
        assert centered_work**2 <= drift_energy * test_energy
        assert test_energy + mass * a_mean**2 <= full_terminal_energy
        a_actual = a0 + F(2, 3)
        direct = sum(
            weight * sig * (x * u + (y - a_actual) * v)
            for weight, sig, x, y, u, v in zip(weights, h, radial, axial, terminal_r, terminal_z)
        )
        assert direct == centered_work - (a_actual - a0) * mass * a_mean
        checks += 1
    return checks


def matvec(matrix, vector):
    return tuple(dot(row, vector) for row in matrix)


def evolve(steps, terminal):
    for matrix in reversed(steps):
        terminal = matvec(matrix, terminal)
    return terminal


def check_signed_duhamel():
    choices = (
        ((F(1, 2), F(1, 4)), (F(0), F(1, 3))),
        ((F(1, 3), F(1, 7)), (F(1, 5), F(4, 7))),
        ((F(0), F(1)), (F(1, 2), F(0))),
    )
    checks = 0
    for stages in product(choices, repeat=6):
        actual, reference = stages[:3], stages[3:]
        terminal = (F(1, 3), F(-2))
        difference = tuple(
            a - b for a, b in zip(evolve(actual, terminal), evolve(reference, terminal))
        )
        late_parts = []
        for i in range(3):
            end = evolve(reference[i + 1:], terminal)
            change = tuple(a - b for a, b in zip(matvec(actual[i], end), matvec(reference[i], end)))
            late_parts.append(evolve(actual[:i], change))
        assert difference == tuple(sum(coordinate) for coordinate in zip(*late_parts))
        checks += 1
    return checks


def check_weak_kernel_integral_and_powers():
    checks = 0
    for rho, width, root in product(
        (F(1, 32), F(1, 3), F(3)), (F(1, 16), F(2), F(9)), (F(1, 16), F(1, 3), F(1))
    ):
        crossover = rho / width
        # Integrating lambda^(1-3/2) to the crossover cancels the square roots.
        small = 4 * rho**2 * width
        large = 2 * rho**3 / crossover
        assert small + large == 6 * rho**2 * width
        energy = root**6
        assert (root**3)**2 == energy
        assert root**3 <= root
        checks += 1
    return checks


def check_signed_gram():
    checks = 0
    for f, g, mask in product(product((-2, 0, 1), repeat=3),
                              product((-2, 0, 1), repeat=3), product((0, 1), repeat=3)):
        first, second = (tuple(s * v for s, v in zip(mask, field)) for field in (f, g))
        total = tuple(x + y for x, y in zip(first, second))
        exact = dot(first, first) + 2 * dot(first, second) + dot(second, second)
        assert dot(total, total) == exact
        if second == tuple(-v for v in first):
            assert exact == 0
        checks += 1
    return checks


def main():
    print(f"centered terminal covariance cases: {check_centered_terminal()}")
    print(f"noncommuting signed Duhamel cases: {check_signed_duhamel()}")
    print(f"weak kernel integrals and square-root comparisons: {check_weak_kernel_integral_and_powers()}")
    print(f"signed Gram cases with physical masks: {check_signed_gram()}")
    assert F(1, 768) + F(1, 256) == F(1, 192)
    print("original budget split: passed")


if __name__ == "__main__":
    main()
