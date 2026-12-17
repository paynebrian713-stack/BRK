"""Exact algebra and finite-window checks for the radial-path estimates."""

from fractions import Fraction as F
from itertools import product


def exponential_algebra():
    grid = [F(-2), F(-1, 2), F(0), F(1, 3), F(2)]
    count = 0
    for strain, log_ratio, tilt, clock in product(grid, grid, grid, [F(0), F(1, 7), F(1), F(8)]):
        deviation = strain - log_ratio - 2 * clock
        offset = tilt - 1
        log_martingale = tilt * (strain - log_ratio) - tilt**2 * clock
        gaussian_shift = deviation / (2 * (1 + clock))
        constant = strain - log_ratio - clock + deviation**2 / (4 * (1 + clock))
        assert log_martingale - offset**2 == constant - (1 + clock) * (offset - gaussian_shift)**2
        # exp(I-Q) is the endpoint radial ratio times M_1.
        assert strain - clock == log_ratio + (strain - log_ratio - clock)
        if strain == 2 * clock and log_ratio == 0:
            assert log_martingale - (strain - clock) == -(tilt - 1)**2 * clock
        count += 1
    return count


def residual_margin():
    count = 0
    ell_values = [F(-8), F(-2), F(-1, 3), F(0), F(1), F(4)]
    for clock, logarithm, k, ell in product([F(1, 8), F(1), F(8), F(100)],
                                            [F(0), F(1, 2), F(1), F(5)], [F(0), F(1), F(3)], ell_values):
        # The scalar implication even holds for independent nonnegative logarithm.
        for deviation in [F(-4), F(-1), F(0), F(1, 2), F(7)]:
            if 2 * ell > k or deviation**2 >= 4 * (1 + clock) * (ell + 3 * logarithm / 2 - k):
                continue
            assert k < 3 * logarithm
            assert abs(ell) <= 3 * logarithm / 2
            assert deviation**2 < 6 * (1 + clock) * logarithm
            count += 1
    assert count > 0
    return count


def annulus_and_time():
    annuli = 0
    for width, birth_bin, offset, relative_excursion in product([F(2), F(5), F(9)], range(-5, 6),
                                                                [F(0), F(1, 2), F(9, 10)], [-1, 0, 1]):
        birth = (birth_bin + offset) * width
        later = birth + relative_excursion * (width - 1)
        assert (birth_bin - 1) * width < later < (birth_bin + 2) * width
        hits = sum((j - 1) * width < later < (j + 2) * width for j in range(-10, 11))
        assert 1 <= hits <= 3
        annuli += 1
    pairs = 0
    for m in range(18):
        hm = F(1, 4**m)
        for n in range(m + 2, m + 17):
            hn = F(1, 4**n)
            assert hm / 4 - hn >= 3 * hm / 16
            assert hn / hm == F(1, 2**(n - m))**2
            pairs += 1
    for length in [1, 2, 9, 18]:
        source = [F((-1)**m * (m + 1), m + 2) for m in range(length)]
        receive = [sum(F(1, 2**(n - m)) * source[m] for m in range(n + 1)) for n in range(length)]
        assert sum(x*x for x in receive) <= 4 * sum(x*x for x in source)
    return annuli, pairs


if __name__ == "__main__":
    annulus_cases, block_pairs = annulus_and_time()
    print(f"{exponential_algebra()} exponential algebra cases; {residual_margin()} residual cases; "
          f"{annulus_cases} annular inclusions; {block_pairs} long block pairs; 4 convolution checks.")
