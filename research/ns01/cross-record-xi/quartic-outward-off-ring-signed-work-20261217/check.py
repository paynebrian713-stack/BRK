"""Independent finite checks for the off-ring Hodge estimates. Uses only the standard library."""

from fractions import Fraction
from itertools import product
from math import cos, isclose, pi, sin, sqrt


def scalar_maximum():
    total = 0
    for i in range(1, 25):
        for j in range(49):
            a, b = Fraction(i, 3), Fraction(j, 12)
            gap = 256 * (a + b) ** 5 - 3125 * a**4 * b
            quotient = 16 * b**3 + 88 * a * b**2 + 203 * a**2 * b + 256 * a**3
            assert gap == (4 * b - a) ** 2 * quotient
            assert gap >= 0 and ((gap == 0) == (4 * b == a))
            total += 1
    return total


def angular_quadrature():
    n = 192
    nodes = []
    for i in range(n):
        theta = (i + 0.5) * pi / n
        nodes.append((cos(theta), 2 * sin(theta) ** 2 / n))
    count, max_error = 0, 0.0
    for rho, ratio in product((0.375, 1.0, 2.0), (2.0, 2.25, 3.0, 4.5, 8.0)):
        radius = ratio * rho
        angular = [(radius**2 + rho**2 - 2 * radius * rho * x, w) for x, w in nodes]
        integral = sum(w / a**2 for a, w in angular)
        scaled = radius**2 * (radius**2 - rho**2) * integral
        max_error = max(max_error, abs(scaled - 1))
        assert isclose(scaled, 1.0, abs_tol=3e-13, rel_tol=0)
        for y in (-3.0, -0.5, 0.0, 0.125, 0.5, 3.0):
            kernel = 0.75 * radius**2 * sum(w * y / (a + y**2) ** 2.5 for a, w in angular)
            reflected = 0.75 * radius**2 * sum(w * (-y) / (a + y**2) ** 2.5 for a, w in angular)
            assert abs(kernel + reflected) < 1e-14
            assert abs(kernel) <= 12 / (25 * sqrt(5) * (radius**2 - rho**2)) + 1e-13
            assert isclose(0.75 * kernel + 0.25 * reflected, 0.5 * kernel, abs_tol=1e-14)
            count += 1
    return count, max_error


def clipped_birth_variation():
    count = 0
    data = (0, 6, 3, 9, 1, 5, 0)
    for low, high in product(range(6), range(9)):
        profile = [max(min(x, high) - low, 0) for x in data]
        negative_source = [a - b for a, b in zip(profile, profile[1:])]
        pos = sum(max(x, 0) for x in negative_source)
        neg = sum(max(-x, 0) for x in negative_source)
        variation = sum(abs(x) for x in negative_source)
        assert pos == neg and 2 * pos == variation
        # Allow different survival probabilities for each signed birth.
        for up, down in product((0, Fraction(1, 3), 2), repeat=2):
            matched = sum(
                Fraction(i + 1, len(negative_source)) * (up * max(x, 0) + down * max(-x, 0))
                for i, x in enumerate(negative_source)
            )
            assert matched <= (up + down) * variation / 2
            count += 1
    return count


def energy_identity():
    count = 0
    for r, u, drift, eta in product(
        (Fraction(1, 4), 1, 3), (Fraction(1, 7), 3),
        (Fraction(-2), Fraction(1, 3), 1, 17), (Fraction(1, 4), Fraction(3, 4)),
    ):
        r, u = Fraction(r), Fraction(u)
        k, p = u / r, u / r**2
        excess = max(drift - eta / r**2, 0)
        assert k**2 == u * p
        assert drift * k**2 <= eta * p**2 + excess * u * p
        count += 1
    return count



def cumulative_birth_checks():
    levels = (0, 8, 1, 6, 3, 12, 0)  # Piecewise-linear F^2 along a complete axial slice.
    thresholds = (1, 3, 7)
    weights = (Fraction(1, 3), Fraction(2, 3), Fraction(3, 2))
    cases = 0
    for radius, quartic, block in product((Fraction(1, 2), 1, 2), (1, 4, 9), (0, 1, 3)):
        radius = Fraction(radius)
        for reports in range(1, 4):
            active = list(zip(thresholds[:reports], weights[:reports]))
            endpoints = set(map(Fraction, levels + thresholds + (10,)))
            cumulative = Fraction(0)
            for _, price in active:
                cumulative += price
                endpoints.add(quartic * cumulative**2 / ((1 + block) * radius**4))
            breaks = sorted(x for x in endpoints if 0 <= x <= max(levels))
            variation = {(n, paid): [Fraction(0), Fraction(0)] for n in range(reports) for paid in (False, True)}
            grouped = {False: Fraction(0), True: Fraction(0)}
            for lo, hi in zip(breaks, breaks[1:]):
                y = (lo + hi) / 2
                if y >= 10:
                    continue
                eligible = [n for n, (threshold, _) in enumerate(active) if y > threshold]
                reading = sum((active[n][1] for n in eligible), Fraction(0))
                paid = quartic * reading**2 <= (1 + block) * radius**4 * y
                for left, right in zip(levels, levels[1:]):
                    if min(left, right) <= lo < hi <= max(left, right):
                        for n in eligible:
                            variation[n, paid][int(left > right)] += hi - lo
                        grouped[paid] += reading * (hi - lo)
            for paid in (False, True):
                assert all(variation[n, paid][0] == variation[n, paid][1] for n in range(reports))
                assert grouped[paid] == sum(active[n][1] * sum(variation[n, paid]) for n in range(reports))
            cases += 1
    return cases


def axial_budget_checks():
    count = 0
    for quartic, block, window in product((1, 3, 9), range(4), range(1, 7)):
        physical, viscous, work = Fraction(0), Fraction(0), Fraction(0)
        for i in range(1, 11):
            radius, swirl_ratio = Fraction(i + 1, 8), Fraction(i, 3)
            circulation = radius**2 * swirl_ratio
            derivative = Fraction((-1) ** i * (i + 1), 4)
            reading = Fraction((i + window) % 7, window + 1)
            if quartic * reading**2 <= (1 + block) * circulation**2:
                physical += (1 + block) * swirl_ratio**2
                viscous += 3 * circulation**2 * derivative**2 / quartic
                work += 2 * abs(swirl_ratio * derivative) * reading
        assert 3 * work**2 <= 4 * physical * viscous
        count += 1
    return count

if __name__ == "__main__":
    print(f"sharp scalar bound and equality, exact: {scalar_maximum()}")
    cases, error = angular_quadrature()
    print(f"signed kernels, numerical: {cases}; maximum normalized Poisson error: {error:.3g}")
    print(f"clipped birth variations and signed masks, exact: {clipped_birth_variation()}")
    print(f"weighted energy factors, exact: {energy_identity()}")
    print(f"cumulative eligibility and axial variation, exact: {cumulative_birth_checks()}")
    print(f"joint axial charge, exact: {axial_budget_checks()}")
