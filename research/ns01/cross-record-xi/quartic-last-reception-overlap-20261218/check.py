"""Exact scalar checks for the last-reception and overlap formulas."""

from fractions import Fraction as Q
from itertools import product


def integral(weights, left, right):
    """Integrate a density which is constant on each unit time cell."""
    return sum(w * max(0, min(i + 1, right) - max(i, left))
               for i, w in enumerate(weights))


def block_weight(weights, s, start, end):
    middle = max(s, start)
    later = integral(weights, middle, end)
    earlier = integral(weights, s, middle)
    return later * (later + 2 * earlier)


def twice_ordered_pairs(masses):
    # Each cell is an interval with a time density. Its own doubled triangle is m².
    return sum(m * m + 2 * m * sum(masses[:i]) for i, m in enumerate(masses))


def geometry():
    levels = [1, 8, 64, 512, 4096]
    starts = [3 * n for n in range(5)]
    base = [0 if i < 3 else Q(1 + (i % 3), 4 + (i % 5)) for i in range(15)]
    trials = shortened = strict_mask = equal_levels = 0
    for openings, report, sparse in product(
        ([0, 1, 2, Q(9, 2), 8], [0, 5, 9, 9, Q(29, 2)]),
        (Q(9), Q(21, 2), Q(15)), (False, True),
    ):
        weights = [w if not sparse or i % 4 in (0, 2) else 0 for i, w in enumerate(base)]
        for s, amplitude in product(
            (Q(1), Q(7, 2), Q(9, 2), Q(8), Q(9), Q(19, 2), Q(29, 2)),
            (7, 8, 9, 64, 65, 512, 513, 4096, 5000),
        ):
            if s >= report:
                continue
            allowed = [n for n in range(1, 5)
                       if starts[n] < report and openings[n] <= s and levels[n] < amplitude]
            end = min(report, starts[max(allowed)] + 3) if allowed else s
            raw, masked = [], []
            actual_last = None
            for i, weight in enumerate(weights):
                n = i // 3
                length = max(0, min(i + 1, report) - max(i, s))
                mass = weight * length if n in allowed else 0
                keep = (i + int(2 * s)) % 4 not in (1, 2)
                raw.append(mass)
                masked.append(mass if keep else 0)
                if masked[-1]:
                    actual_last = min(i + 1, report)
            gated = [w if (i + int(2 * s)) % 4 not in (1, 2) else 0
                     for i, w in enumerate(weights)]
            assert integral(gated, s, end) == sum(masked)
            assert twice_ordered_pairs(masked) == sum(masked) ** 2
            window = sum(block_weight(weights, s, starts[n], min(report, starts[n] + 3))
                         for n in allowed if s < starts[n] + 3)
            assert sum(masked) ** 2 <= window == twice_ordered_pairs(raw) == sum(raw) ** 2
            shortened += actual_last is not None and actual_last < end
            strict_mask += sum(masked) ** 2 < window
            equal_levels += amplitude in levels
            trials += 1
    assert shortened and strict_mask and equal_levels
    return trials, shortened, strict_mask, equal_levels


def weighted_balance():
    rates = [Q(0), Q(2), Q(1, 3), Q(3, 4), Q(0), Q(1), Q(2, 3)]
    start, end = Q(3), Q(13, 2)

    def energy(t):
        return 1 + t + t * t / 3

    for left in (Q(1, 2), Q(3), Q(9, 2), Q(6)):
        points = sorted({left, end, *(Q(i) for i in range(len(rates)) if left < i < end)})
        change = 0
        for lo, hi in zip(points, points[1:]):
            rate = rates[int(lo)]

            def derivative(t):
                a = block_weight(rates, t, start, end)
                p = integral(rates, max(t, start), end)
                return a * (1 + 2 * t / 3) - 2 * rate * p * energy(t)

            # On a cell the integrand has degree at most three; Simpson is exact.
            mid = (lo + hi) / 2
            change += (hi - lo) * (derivative(lo) + 4 * derivative(mid) + derivative(hi)) / 6
        assert change == -block_weight(rates, left, start, end) * energy(left)
    return 4


def original_gate():
    beta, allowance = Q(1, 16), Q(1, 2)
    # Rows are births, columns are unit-mass receivers; only the second overspends.
    access = [[1, 1], [0, 1]]
    source = [2, 5]
    required = [Q(3, 32), Q(1, 32)]
    eligible = [beta * sum(row) > price for row, price in zip(access, required)]
    bill = [2 * beta * sum(source[i] * access[i][j] for i in range(2) if eligible[i])
            for j in range(2)]
    selected = [j for j in range(2) if bill[j] > allowance]
    assert selected == [1]
    read = [beta * sum(row[j] for j in selected) for row in access]
    residual = sum(bill[j] - allowance for j in selected)
    true_pairing = 2 * sum(g * h for g, h, take in zip(source, read, eligible) if take)
    assert residual + allowance * len(selected) == true_pairing == Q(7, 8)
    repriced = 2 * sum(g * h for g, h, price in zip(source, read, required) if h > price)
    assert repriced == Q(5, 8) < true_pairing


def time_and_threshold():
    for m in range(1, 41):
        p = max(m + 2, (3 * m + 1) // 2)
        assert Q(2 ** m, 4 ** (p - m)) <= 1
        for j in range(m, m + 3):
            y = 8 ** j + 1
            assert (Q(1, 4 ** (j + 1)) * 4) ** 3 * y ** 2 > 1
    # The damped zero-order evolution in (13) permits lowering the inlet threshold.
    for damping, new_fraction, old, k in product(
        (Q(1, 2), Q(7, 8), Q(1)), (Q(0), Q(2, 3), Q(1)),
        (Q(0), Q(3, 2), Q(6)), (Q(1), Q(2), Q(7)),
    ):
        new = old * new_fraction / damping
        assert damping ** 2 * max(0, new - k) ** 2 <= max(0, old - damping * k) ** 2


def one_block_receipts():
    c, allowance = Q(1, 16), Q(1, 2)
    for count in (1, 8, 32):
        moment = residual = 0
        for n in range(count):
            f, j = Q(1, n + 1), Q(n + 1) / c
            residual += max(0, 2 * c * f * j - allowance)
            moment += c * c * j * j
        assert residual == count * Q(3, 2)
        assert moment == Q(count * (count + 1) * (2 * count + 1), 6)


if __name__ == "__main__":
    cases, shortened, strict, equal = geometry()
    print(f"geometry: {cases} cases; {shortened} earlier last reads; "
          f"{strict} strict mask bounds; {equal} threshold equalities")
    print(f"weighted balance: {weighted_balance()} exact integrations")
    original_gate()
    time_and_threshold()
    one_block_receipts()
    print("original gate, distant times, damped threshold, cubic schedule: OK")
