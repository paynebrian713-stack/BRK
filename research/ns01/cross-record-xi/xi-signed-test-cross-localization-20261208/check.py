"""Finite checks for centered cores, far dipoles, and weighted crossing sums."""
from fractions import Fraction as F
from itertools import product


def check_centering_and_tail_mass():
    checks = 0
    for loads, response, selected in product(
        product((1, 2, 4), repeat=3),
        product((-2, 0, 3), repeat=3),
        product((0, 1), repeat=3)
    ):
        mass = sum(loads)
        core_mass = sum(w * flag for w, flag in zip(loads, selected))
        tail_mass = mass - core_mass
        average = F(sum(w * s for w, s in zip(loads, response)), mass)
        full = tuple(w * (s - average) for w, s in zip(loads, response))
        if core_mass:
            inner_average = F(sum(w * s * flag for w, s, flag in zip(loads, response, selected)),
                              core_mass)
        else:
            inner_average = F(0)
        core = tuple(flag * w * (s - inner_average)
                     for flag, w, s in zip(selected, loads, response))
        tail = tuple(x - y for x, y in zip(full, core))
        assert sum(full) == sum(core) == sum(tail) == 0
        assert F(tail_mass**3 * core_mass, mass**3) <= tail_mass
        assert F(core_mass**3 * tail_mass**5, mass**6) <= tail_mass**2
        checks += 1
    return checks


def check_axial_force_dipoles():
    checks = 0
    for left, right, gap, orientation in product(
        (F(1, 8), F(1), F(4)),
        (F(1, 16), F(2), F(3)),
        (F(8), F(20), F(99)),
        (-1, 1)
    ):
        distance = 4 * (left + right) + gap
        # Oseen zz on the axis, omitting the common factor 1/(4*pi).
        mixed = (
            1 / (distance + left - right) - 1 / (distance + left)
            - 1 / (distance - right) + 1 / distance
        )
        dipole = -2 * left * right / distance**3
        remainder = 6 * left * right * (left + right) / (distance - left - right)**4
        assert abs(orientation * (mixed - dipole)) <= remainder
        assert (orientation * mixed < 0) == (orientation > 0)
        checks += 1
    return checks


def upper_shell_bound(ratio, gap, shell):
    return ratio**3 * F(1 + 2 * gap + shell, 2**(3 * shell))


def axial_schur_entry(i, j):
    ik, im = i
    jk, jm = j
    scale_i, scale_j = 4**ik, 4**jk
    zi, zj = im * scale_i, jm * scale_j
    separation = abs(zi - zj)
    maximum = max(scale_i, scale_j)
    gap = abs(jk - ik)
    ratio = F(1, 2**gap)  # Square root of the smaller-to-larger scale ratio.
    if separation <= 8 * maximum:
        kernel = ratio**2
    else:
        normalized = F(separation, maximum)
        shell = 0
        while 2**(shell + 1) <= normalized:
            shell += 1
        kernel = upper_shell_bound(ratio, gap, shell)
    weight = F(2**jk, 2**ik)
    return kernel * weight, gap, F(separation, maximum)


def check_finite_schur_sums():
    checks = 0
    layout = tuple(product(range(6), range(-12, 13)))
    for center in layout:
        contributions = tuple(axial_schur_entry(center, other) for other in layout)
        assert sum(value for value, _, _ in contributions) < 300
        for cutoff in range(4):
            remote = sum(value for value, gap, _ in contributions if gap > cutoff)
            # The base-4 scales permit an exact 2^(-cutoff) coefficient.
            assert remote <= F(300, 2**cutoff)
            horizon = 16 * 2**cutoff
            far = sum(value for value, _, separation in contributions if separation > horizon)
            envelope = F(2000 * (1 + cutoff + 4), horizon**2)
            assert far <= envelope
            checks += 1
    return checks


def check_near_far_signed_budget():
    checks = 0
    for a, b, r, late in product(range(5), range(5), range(5), range(5)):
        near = F(a - b, 4)
        off_diagonal = F(r - 2, 4)
        ceiling = abs(off_diagonal)
        core_squared = near + off_diagonal
        if core_squared >= 0:
            assert (core_squared <= max(0, near + ceiling))
            assert core_squared <= late + max(0, near + ceiling)
        checks += 1
    return checks


def main():
    print(f"centered core and tail mass cases: {check_centering_and_tail_mass()}")
    print(f"axial dipole sign and remainder cases: {check_axial_force_dipoles()}")
    print(f"finite weighted axial Schur rows: {check_finite_schur_sums()}")
    print(f"signed near/far budget cases: {check_near_far_signed_budget()}")
    assert F(1, 768) + F(1, 256) == F(1, 192)
    print("original budget split: passed")


if __name__ == "__main__":
    main()
