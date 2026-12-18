"""Exact scalar checks of the marked continuous-time balances in (1) and (3)."""

from fractions import Fraction as Q
from itertools import product


def integrate_polynomial(f, left, right, breaks=()):
    """Piecewise polynomials of degree at most three integrate exactly by Simpson."""
    if left >= right:
        return Q(0)
    grid = sorted({left, right, *(x for x in breaks if left < x < right)})
    return sum((hi - lo) * (f(lo) + 4 * f((lo + hi) / 2) + f(hi)) / 6
               for lo, hi in zip(grid, grid[1:]))


def taper_integral(h, d):
    if h <= 0:
        return Q(0)
    if h <= d:
        return h
    if h >= 2 * d:
        return 3 * d / 2
    return h - (h - d) ** 2 / (2 * d)


def positive_components(restart):
    # On a component X(t)=(14-t)Y(t), and b(t)=1/(14-t).
    if not restart:
        return [(Q(0), Q(12), lambda t: 1 + (t - 7) ** 2 / 4, lambda t: (t - 7) / 2)]
    left, right = Q(13, 2), Q(15, 2)
    return [
        (Q(0), left, lambda t: (left - t) ** 2, lambda t: 2 * (t - left)),
        (right, Q(12), lambda t: (t - right) ** 2, lambda t: 2 * (t - right)),
    ]


def check_pair(first, second, d, q, report, restart):
    shares = [Q(1), Q(1, 4), Q(3, 4), Q(1, 2), Q(0), Q(1), Q(2, 3), Q(1, 3), Q(1)]
    direct = from_q = old = fresh = pre_q = upper = Q(0)
    for lo, hi, y, dy in positive_components(restart):
        cells = []
        for i, weight in enumerate(shares):
            start, end = max(q, lo, Q(i + 3)), min(report, hi, Q(i + 4))
            if first[i] and second[i] and weight and start < end:
                cells.append((start, end, weight))
                direct += weight * integrate_polynomial(y, start, end)
        cuts = [x - shift for a, b, _ in cells for x in (a, b) for shift in (0, d, 2 * d)]

        def full_time(t):
            return sum(w * (max(Q(0), b - t) - max(Q(0), a - t)) for a, b, w in cells)

        def recent_time(t):
            return sum(w * (taper_integral(b - t, d) - taper_integral(a - t, d))
                       for a, b, w in cells)

        def older_intersection(t):
            return sum(w * max(Q(0), min(b, t + 2 * d) - max(a, t + d))
                       for a, b, w in cells)

        if lo <= q <= hi:
            from_q += y(q) * full_time(q)
        from_q += integrate_polynomial(lambda t: dy(t) * full_time(t), max(q, lo), hi, cuts)
        old += integrate_polynomial(lambda t: y(t) * older_intersection(t) / d, lo, hi, cuts)
        before = integrate_polynomial(lambda t: dy(t) * recent_time(t), lo, min(q, hi), cuts)
        after = integrate_polynomial(lambda t: dy(t) * recent_time(t), max(lo, q), hi, cuts)
        pre_q += before
        fresh += before + after
        upper += (1 - d / 14) * integrate_polynomial(lambda t: (14 - t) * y(t), lo, hi) / d
        for t in (lo, (lo + hi) / 2, hi):
            assert 0 <= recent_time(t) <= full_time(t) <= 14 - t

    assert direct == from_q == old + fresh
    assert 0 <= old <= upper
    return direct == 0, fresh < 0, pre_q != 0


def marked_balances():
    masks = [[c == "1" for c in pattern] for pattern in
             ("111111111", "101010101", "010101010", "100011001")]
    count = empty = negative = inherited = 0
    for a, b, d, q, end, restart in product(
        masks, masks, (Q(1), Q(3, 2)), (Q(2), Q(9, 2)), (Q(19, 2), Q(12)), (False, True)
    ):
        is_empty, net_loss, before_q = check_pair(a, b, d, q, end, restart)
        count += 1
        empty += is_empty
        negative += net_loss
        inherited += before_q
    assert empty and negative and inherited
    return count, empty, negative, inherited


def support_clock():
    # A(t)=r^3 on each time cell. Cube the Holder bound to stay in the rationals.
    cases = equalities = 0
    for radius in product((Q(1, 2), Q(1), Q(2), Q(3)), repeat=3):
        for lengths in ((1, 1, 1), (1, 2, 3), (Q(1, 3), Q(1, 2), 2)):
            mass = sum(dt * r ** 3 for dt, r in zip(lengths, radius))
            clock = sum(dt / r ** 2 for dt, r in zip(lengths, radius))
            difference = clock ** 3 * mass ** 2 - sum(lengths) ** 5
            assert difference >= 0
            assert (difference == 0) == (len(set(radius)) == 1)
            cases += 1
            equalities += difference == 0
    return cases, equalities


if __name__ == "__main__":
    cases, empty, loss, pre = marked_balances()
    print(f"marked intervals: {cases} cases, {empty} zero reads, "
          f"{loss} negative recent production, {pre} with a pre-record contribution")
    sizes, equality = support_clock()
    print(f"support clock: {sizes} exact inequalities, {equality} equalities")
