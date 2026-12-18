"""Exact finite checks accompanying the physical-measure sign calculation."""

from fractions import Fraction as Q
from itertools import product
from math import comb


def derivative(poly):
    return [j * value for j, value in enumerate(poly) if j]


def integral_square(poly):
    """Integrate a polynomial squared on [-1,1], using even monomials."""
    return sum(
        a * b * Q(2, i + j + 1)
        for i, a in enumerate(poly)
        for j, b in enumerate(poly)
        if (i + j) % 2 == 0
    )


def radial_witness():
    poly = [0] * 13
    for power in range(7):
        poly[2 * power] = (-1) ** power * comb(6, power)
    first = derivative(poly)
    moments = tuple(integral_square(p) for p in [poly, first, derivative(first)])
    assert moments == (Q(8388608, 16900975), Q(25165824, 7436429),
                       Q(20971520, 323323))
    a0, a1, a2 = moments

    def form(length):
        return a2 / length**3 - 2 * a1 / length - 3 * length * a0

    assert form(2) > 0
    assert form(3) == Q(-21688745984, 5019589575) < -4
    scale = Q(1, 1000)
    # Majorize e by 3 in the two terms which scaling does not preserve.
    extra = 25 * 3**6 * scale**2 + Q(3**12, 4) * scale**4
    assert extra < Q(1, 40)
    print("radial moments", *moments)
    print("L=3 form", form(3), "extra <", extra, "< 1/40")


def split(radii, kernel, axial_values):
    """Return the physical pair, its positive square and both corrections."""
    physical = square = geometric = opposite = Q(0)
    for i, r in enumerate(radii):
        for j, s in enumerate(radii):
            u, v = axial_values[i], axial_values[j]
            corr = u[0] * v[0] + u[1] * v[1]
            coefficient = kernel[i][j] * r * s * (r - s)**2 / 2
            physical += kernel[i][j] * r * s**3 * corr
            square += kernel[i][j] * r**2 * s**2 * corr
            geometric += coefficient * corr
            opposite += coefficient * max(-corr, 0)
    return physical, square, geometric, opposite


def geometric_signs():
    # Positive kernels made of positive rank-one forms in natural weights.
    rs = list(map(Q, [1, 2, 4]))
    factors = [(1, 2, 1), (2, 1, 3)]
    kernel = [[sum(v[i] * v[j] for v in factors) for j in range(3)]
              for i in range(3)]
    phases = [(-2, 1), (-1, 0), (0, 0), (1, 1), (3, -1)]
    count = aligned = 0
    for values in product(phases, repeat=len(rs)):
        physical, square, geometric, opposite = split(rs, kernel, values)
        assert square >= 0 and physical == square + geometric
        assert -2 * physical <= 2 * (opposite - square)
        if all(u[0] * v[0] + u[1] * v[1] >= 0 for u, v in product(values, repeat=2)):
            assert physical >= square and opposite == 0
            aligned += 1
        count += 1
    witness = split(list(map(Q, [1, 2])), [[1, 1], [1, 1]], [(3, 0), (-1, 0)])
    assert witness == (-5, 1, -6, 6)
    print("signed radial splits", count, "aligned", aligned, "two-radius pair", *witness)


def add(u, v):
    return tuple(a + b for a, b in zip(u, v))


def scale(factor, vector):
    return tuple(factor * value for value in vector)


def derivative_model(u):
    return -u[1], u[0]


def integrate_vector(f, time):
    # The test integrands have degree at most four. Boole's rule is exact.
    samples = [(w, f(j * time / 4)) for j, w in enumerate([7, 32, 12, 32, 7])]
    return tuple(time * sum(w * v[i] for w, v in samples) / 90 for i in range(2))


def moving_density():
    count = 0
    for drift, time, c in product([Q(0), Q(1, 2), Q(-4, 3)],
                                  [Q(1, 3), Q(1), Q(3, 2)],
                                  [Q(-2), Q(0), Q(1, 3), Q(1), Q(3)]):
        def generator(u):
            return drift * u[1], 0

        def propagate(s, u):
            # The generator squares to zero, so its exponential is exact.
            return add(u, scale(s - time, generator(u)))

        def density(s):
            return 1 + c * s + 2 * s**2, c - (2 + c) * s + c * s**2

        def correction(s):
            q = density(s)
            q_prime = c + 4 * s, -(2 + c) + 2 * c * s
            equation = add(q_prime, generator(q))
            commutator = add(generator(derivative_model(q)),
                             scale(-1, derivative_model(generator(q))))
            return scale(-s, propagate(s, add(derivative_model(equation), commutator)))

        tag = integrate_vector(lambda s: propagate(s, derivative_model(density(s))), time)
        frozen_terminal = scale(time, derivative_model(density(time)))
        assert tag == add(frozen_terminal, integrate_vector(correction, time))
        count += 1
    print("co-evolving density and commutator", count)


if __name__ == "__main__":
    radial_witness()
    geometric_signs()
    moving_density()
