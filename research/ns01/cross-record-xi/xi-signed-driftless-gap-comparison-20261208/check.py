"""Finite diagnostics for the signed reference and its budget; not a PDE solver."""
from decimal import Decimal as D, localcontext
from fractions import Fraction as F
from itertools import product


def heat_kernel(x, y, time):
    forward = (-(x - y) ** 2 / (4 * time)).exp()
    reflected = (-(x + y) ** 2 / (4 * time)).exp()
    # The positive factor (4*pi*time)^(-1/2) is omitted in both terms.
    return forward - reflected, ((y - x) * forward + (x + y) * reflected) / (2 * time)


def check_reference_sign():
    checks = 0
    with localcontext() as ctx:
        ctx.prec = 64
        lengths = (D("0.001"), D("0.05"), D("0.5"), D("1"), D("1.4"), D("1.41421356"))
        receivers = (D("0.0002"), D("0.1"), D("0.6"), D("2"), D("4"), D("12"), D("26"))
        for scale, x0, y0 in product((D("0.03125"), D("0.5"), D("1"), D("4")), lengths, receivers):
            time, x, y = scale**2, x0 * scale, y0 * scale
            kernel, slope = heat_kernel(x, y, time)
            bound = (1 / x - x / (2 * time)) * kernel
            assert kernel > 0 and slope >= bound >= 0
            checks += 1
        # Just outside the universal band the sign can reverse for small y.
        _, exterior_slope = heat_kernel(D(2), D("0.125"), D(1))
        assert exterior_slope < 0
    return checks


def intervals(cells):
    start = None
    out = []
    for axis, occupied in enumerate((*cells, 0)):
        if occupied and start is None:
            start = axis
        if not occupied and start is not None:
            out.append((start, axis))
            start = None
    return out


def check_gap_telescope():
    checks = 0
    for cells, profile in product(product((0, 1), repeat=5), product((0, 1, 3), repeat=5)):
        occupied = intervals(cells)
        trace = (0, *profile)
        last, gap_sum = 0, 0
        direct = sum(trace[lo] - trace[hi] for lo, hi in occupied)
        for lo, hi in occupied:
            gap_sum += trace[lo] - trace[last]
            last = hi
        assert direct == gap_sum - trace[last]
        if trace == tuple(sorted(trace)):
            assert direct <= 0
        checks += 1
    return checks


def check_both_radial_weights():
    checks = 0
    values = (F(1, 512), F(1, 4), F(1), F(5), F(32))
    for r, rate, lag_length in product(values, repeat=3):
        chi = min(1, (rate * r)**2)
        reference = min(1, (r / lag_length)**2)
        geom = min(1, rate * r) * min(1, r / lag_length)
        constant = max(1, 1 / (rate * lag_length)**2)
        assert reference <= constant * chi
        assert geom <= constant * chi
        checks += 1
    return checks


def matvec(matrix, vector):
    return tuple(sum(a * x for a, x in zip(row, vector)) for row in matrix)


def difference(lhs, rhs):
    return tuple(x - y for x, y in zip(lhs, rhs))


def check_common_terminal_split():
    checks = 0
    matrices = (
        ((F(1, 3), F(1, 2)), (F(1, 4), F(0))),
        ((F(1, 8), F(1, 7)), (F(2, 3), F(1, 3))),
        ((F(0), F(0)), (F(3, 5), F(1, 5))),
    )
    for ua, ub, za, zb, terminal in product(
        matrices, matrices, matrices, matrices, ((F(1), F(-1)), (F(4), F(-1, 3)))
    ):
        actual, reference = matvec(ub, terminal), matvec(zb, terminal)
        whole = difference(matvec(ua, actual), matvec(za, reference))
        first = matvec(ua, difference(actual, reference))
        second = difference(matvec(ua, reference), matvec(za, reference))
        assert whole == tuple(a + b for a, b in zip(first, second))
        checks += 1
    return checks


def check_same_layer_budget():
    checks = 0
    values = (F(0), F(1, 8), F(1, 2), F(1), F(4))
    for width, remaining, paid, error in product(values, repeat=4):
        for baseline in tuple(-v for v in values) + values[1:]:
            reference_cap = max(0, baseline + error * width)
            original = min(width, remaining + paid, reference_cap)
            bound = min(width, remaining, reference_cap)
            assert original <= paid + bound
            if baseline <= 0:
                assert bound <= error * width
            checks += 1
    return checks


def main():
    print(f"central heat sign cases: {check_reference_sign()}")
    print(f"signed level telescoping cases: {check_gap_telescope()}")
    print(f"early radial normalization cases: {check_both_radial_weights()}")
    print(f"common terminal composition cases: {check_common_terminal_split()}")
    print(f"same-layer clipping and budgets: {check_same_layer_budget()}")
    assert F(1, 768) + F(1, 256) == F(1, 192)
    print("original budget split: passed")


if __name__ == "__main__":
    main()
