"""Exact diagnostics for signed measures, mean drift, and a prescribed shift."""
from fractions import Fraction as F
from itertools import product


def energy(times, weights, samples, shift):
    return sum(
        dt * sum(weight * (radial**2 + (axial - a) ** 2)
                 for weight, (radial, axial) in zip(node_weights, nodes))
        for dt, node_weights, nodes, a in zip(times, weights, samples, shift)
    )


def check_axial_variance():
    checks = 0
    times = (F(1, 8), F(3, 4))
    weights = ((F(1, 8), F(3, 4)), (F(1, 8), F(1, 4)))
    velocities = (F(-3), F(0), F(1, 2), F(4))
    for u0, u1, u2, u3, radial in product(velocities, velocities, velocities, velocities, (F(0), F(2, 3))):
        samples = (((radial, u0), (0, u1)), ((0, u2), (radial, u3)))
        alive = tuple(sum(row) for row in weights)
        means = tuple(
            sum(p * pair[1] for p, pair in zip(row, sample)) / mass
            for row, sample, mass in zip(weights, samples, alive)
        )
        variance = energy(times, weights, samples, means)
        natural = sum(t * mean for t, mean in zip(times, means))
        clock = sum(t / mass for t, mass in zip(times, alive))
        zero = (F(0), F(0))
        assert energy(times, weights, samples, zero) == variance + sum(
            dt * mass * mean**2 for dt, mass, mean in zip(times, alive, means)
        )
        for target in (F(-4), F(0), F(1, 3), F(2)):
            wanted = target - natural
            best = tuple(mean + wanted / (clock * mass) for mean, mass in zip(means, alive))
            assert sum(t * a for t, a in zip(times, best)) == target
            minimum = variance + wanted**2 / clock
            assert energy(times, weights, samples, best) == minimum
            for variation in (F(-2, 3), F(0), F(7, 5)):
                competitor = (best[0] + variation, best[1] - variation * times[0] / times[1])
                assert sum(t * a for t, a in zip(times, competitor)) == target
                assert energy(times, weights, samples, competitor) >= minimum
            checks += 1
    return checks


def check_shifted_band():
    checks = 0
    for c, low, width, half_band, natural in product(
        (F(-1), F(0), F(3, 2)),
        (F(-3), F(0), F(2)),
        (F(1, 4), F(2), F(3), F(8)),
        (F(1), F(2)),
        (F(-3), F(0), F(1), F(4)),
    ):
        high = low + width
        left, right = c - low - half_band, c - high + half_band
        if left <= right:
            projection = min(right, max(left, natural))
            assert c - projection - half_band <= low <= high <= c - projection + half_band
            for candidate in (left, right, (left + right) / 2):
                assert (projection - natural) ** 2 <= (candidate - natural) ** 2
        else:
            assert width > 2 * half_band
        checks += 1
    return checks


def propagate(masses, kernel):
    return tuple(sum(weight * row[i] for weight, row in zip(masses, kernel)) for i in range(3))


def check_signed_propagation():
    checks = 0
    transitions = (
        (F(1, 2), F(1, 8), F(1, 8)),
        (F(1, 10), F(3, 7), F(0)),
        (F(5, 6), F(0), F(1, 7)),
        (F(0), F(0), F(0)),
    )
    for masses, kernel in product(product((F(-1), F(0), F(1, 3), F(2)), repeat=3),
                                  product(transitions, repeat=3)):
        signed = propagate(masses, kernel)
        bound = propagate(tuple(abs(mass) for mass in masses), kernel)
        assert all(abs(actual) <= upper for actual, upper in zip(signed, bound))
        assert sum(abs(m) for m in signed) <= sum(bound) <= sum(abs(m) for m in masses)
        checks += 1
    return checks


def check_layer_bookkeeping():
    checks = 0
    for actual, paid, old, shifted in product(range(7), repeat=4):
        allowed = actual <= old + paid and actual <= shifted
        if allowed:
            assert actual <= min(old, shifted) + paid
        checks += 1
    return checks


def main():
    print(f"variance and prescribed displacement: {check_axial_variance()}")
    print(f"shifted sign-band projection: {check_shifted_band()}")
    print(f"total variation after signed propagation: {check_signed_propagation()}")
    print(f"original layer budget cases: {check_layer_bookkeeping()}")
    assert F(1, 768) + F(1, 256) == F(1, 192)
    print("original budget split: passed")


if __name__ == "__main__":
    main()

