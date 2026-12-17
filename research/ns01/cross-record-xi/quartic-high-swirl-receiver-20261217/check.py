"""Exact arithmetic checks for (1)–(6). The inputs are finite weighted lists."""

from fractions import Fraction as F
from itertools import product


def pointwise_viscosity():
    grid = [F(0), F(1, 5), F(1), F(7, 3)]
    count = 0
    for w, k, gradient, inv_radius2 in product(grid, repeat=4):
        full = 3 * w * gradient + w**2 * inv_radius2
        high = F(0)
        if w > k:
            high = (3 * w - k) * gradient + w * (w - k) * inv_radius2
            assert full - high == k * (gradient + w * inv_radius2)
        else:
            assert high == 0
        assert 0 <= full - high <= k * (3 * gradient + w * inv_radius2)
        count += 1
    return count


def finite_profile(states, weights, k):
    def integrate(values):
        return sum(weight * value for weight, value in zip(weights, values))

    energy = integrate(states)
    quartic = integrate(w**2 for w in states)
    excess = [max(F(0), w - k) for w in states]
    moment = integrate(y**2 for y in excess)
    if not moment:
        return 0
    # Prescribe k first. A=k/K makes it the unique self-consistent cap.
    a = k / moment
    mass = integrate(excess)
    normalizer = 1 + 2 * a * mass
    theta = moment * normalizer / quartic
    receiver = [w * y / (moment * normalizer) for w, y in zip(states, excess)]
    assert quartic == moment * normalizer + integrate(min(w, k)**2 for w in states)
    assert 0 < theta <= 1 and moment <= quartic <= (1 + 2 * a * energy) * moment
    assert F(1, 2) < integrate(receiver) == (1 + a * mass) / normalizer <= 1
    assert all(rho == 0 for w, rho in zip(states, receiver) if w <= k)
    for upper_energy in [energy, 2 * energy]:
        x = k * upper_energy / quartic
        alpha = a * upper_energy
        assert x >= 1 or alpha * (1 - x)**2 <= x
        if len(set(states)) == 1 and upper_energy == energy:
            assert x < 1 and alpha * (1 - x)**2 == x

    # Test the moving cap and the signed correction for arbitrary angular
    # absorption and a signed local reaction. No spatial PDE is discretized.
    compressions = [F(-2), F(1, 3), F(3)]
    inverse_radii = [F(2, 3), F(1), F(0)]
    velocities = [2 * w * (c - inv) for w, c, inv in zip(states, compressions, inverse_radii)]
    quartic_rate = 2 * integrate(w * dw for w, dw in zip(states, velocities))
    full_work = integrate(c * w**2 for c, w in zip(compressions, states)) / quartic
    full_debit = integrate(inv * w**2 for inv, w in zip(inverse_radii, states)) / quartic
    high_work = integrate(c * rho for c, rho in zip(compressions, receiver))
    high_debit = integrate(inv * rho for inv, rho in zip(inverse_radii, receiver))
    low_debit = full_debit - theta * high_debit
    reserve = (1 - theta) * high_debit
    assert full_work - full_debit == quartic_rate / (4 * quartic)
    assert 0 <= low_debit <= a * integrate(w * inv for w, inv in zip(states, inverse_radii))

    for da in [F(0), F(1, 3), F(2)]:
        moment_rate = 2 * (integrate(y * dw for y, dw in zip(excess, velocities)) - moment * mass * da) / normalizer
        cutoff_rate = a * moment_rate + moment * da
        assert moment_rate == 2 * integrate(y * (dw - cutoff_rate) for y, dw in zip(excess, velocities))
        clock_debit = mass * da / (2 * normalizer)
        assert 0 <= clock_debit <= da / (4 * a)
        assert moment_rate / (4 * moment) == high_work - high_debit - clock_debit
        correction_rate = quartic_rate / (4 * quartic) - moment_rate / (4 * moment) + low_debit - clock_debit
        assert full_work - full_debit == high_work - full_debit - reserve + correction_rate
    return 1


def main():
    values = [F(0), F(1, 2), F(1), F(3)]
    caps = [F(1, 4), F(1, 2), F(1), F(3, 2), F(5, 2)]
    measures = [[F(1), F(1), F(1)], [F(1, 2), F(3, 2), F(2)]]
    count = sum(finite_profile(states, weights, k)
                for states, weights, k in product(product(values, repeat=3), measures, caps))
    print(f"{pointwise_viscosity()} pointwise cases; {count} weighted profiles; "
          f"{3 * count} cap-derivative and signed-balance cases.")


if __name__ == "__main__":
    main()
