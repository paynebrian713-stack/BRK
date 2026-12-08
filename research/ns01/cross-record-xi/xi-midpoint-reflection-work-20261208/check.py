from fractions import Fraction as Q
from itertools import product


def check_signed_split():
    count = 0
    for n_left, n_right, cross_left, cross_right in product(range(-4, 5), repeat=4):
        stay = n_right - n_left
        net = stay + cross_right - cross_left
        assert max(0, net) <= max(0, stay) + abs(cross_right) + abs(cross_left)
        if n_left >= 0 and n_right <= 0:
            assert max(0, net) <= abs(cross_right) + abs(cross_left)
        count += 1
    # Two left-side endpoints can have positive stay data with increasing values.
    n_left, n_right = Q(1, 4), Q(3, 4)
    assert n_right - n_left > 0
    return count


def check_reflection_and_survival():
    count = 0
    # The first two outcomes never reach the plane and the last two reach it
    # but are killed. Only the middle two affect the reflected live readout.
    for amplitudes in product(range(3), repeat=6):
        squares = [a * a for a in amplitudes]
        base = sum(squares)
        if base == 0:
            continue
        reflected = list(amplitudes)
        reflected[2], reflected[3] = amplitudes[3], amplitudes[2]
        reflected[4], reflected[5] = amplitudes[5], amplitudes[4]
        p = [Q(a * a, base) for a in amplitudes]
        phat = [Q(a * a, base) for a in reflected]
        hit_live = (2, 3)
        mass = sum(p[i] for i in hit_live)
        assert sum(phat[i] for i in hit_live) == mass
        variation = sum(abs(p[i] - phat[i]) for i in hit_live)
        hellinger_squared = sum(Q((a - b) ** 2, base) for a, b in zip(amplitudes, reflected))
        assert variation <= 2 * mass
        assert variation**2 <= 4 * mass * hellinger_squared
        for phi in (Q(0), Q(1, 7), Q(1)):
            readout = [Q(2), Q(1), phi, -phi, Q(0), Q(0)]
            hit_work = sum(p[i] * readout[i] for i in hit_live)
            difference = sum((a - b) * f for a, b, f in zip(p, phat, readout))
            assert difference == 2 * hit_work
            count += 1
    return count


def check_weak_kernel_integration():
    count = 0
    for scale_root, fraction in product(range(1, 10), range(1, 10)):
        a_root = Q(scale_root, 3)
        a = a_root**2
        w = Q(fraction, 10)
        delta = w**6
        cut3 = a / w**2
        cut15 = a / w**4
        # Evaluate both layer-cake tails using their exact primitives.
        below3 = delta * cut3
        above3 = a**3 / (2 * cut3**2)
        assert below3 + above3 == Q(3, 2) * a * w**4
        below15 = delta * cut15
        above15 = 2 * a_root**3 / (a_root / w**2)
        assert below15 + above15 == 3 * a * w**2
        count += 2
    return count


if __name__ == "__main__":
    print("Signed split cases:", check_signed_split())
    print("Reflection and rare survival cases:", check_reflection_and_survival())
    print("Weak-kernel layer-cake cases:", check_weak_kernel_integration())
