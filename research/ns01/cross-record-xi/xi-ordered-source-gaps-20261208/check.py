"""Finite checks of ordered gaps, signs, and the original payment split."""
from fractions import Fraction as F
from itertools import accumulate, product


def ordered_bound(intervals, capacity=1):
    score = 0
    state = 0
    previous = 0
    for left, right in intervals:
        state = min(capacity, state + left - previous)
        used = min(state, right - left)
        score += used
        state -= used
        previous = right
    return score


def all_endpoint_states(lengths, capacity):
    scores = {0: 0}
    for index, length in enumerate(lengths):
        occupied = index % 2 == 1
        best = {}
        for state, score in scores.items():
            for next_state in range(capacity + 1):
                if abs(state - next_state) <= length:
                    value = score + (state - next_state if occupied else 0)
                    best[next_state] = max(best.get(next_state, value), value)
        scores = best
    return max(scores.values())


def check_endpoint_optimum():
    checks = 0
    for capacity in (1, 2, 3):
        for lengths in product(range(4), repeat=6):
            intervals = []
            previous = 0
            for gap, width in zip(lengths[::2], lengths[1::2]):
                left = previous + gap
                previous = left + width
                intervals.append((left, previous))
            actual = ordered_bound(intervals, capacity)
            assert actual == all_endpoint_states(lengths, capacity)
            assert actual <= sum(min(capacity, gap) for gap in lengths[::2])
            assert actual <= sum(min(capacity, width) for width in lengths[1::2])
            checks += 1
    return checks


def components(cells, start=0):
    intervals = []
    left = None
    for coord, occupied in enumerate((*cells, 0), start=start):
        if occupied and left is None:
            left = coord
        elif not occupied and left is not None:
            intervals.append((left, coord))
            left = None
    return intervals


def check_two_sides():
    checks = 0
    sample = (
        (0, 0, 1, 2, 1),
        (0, 1, 1, 0, 0),
        (0, 1, 2, 1, 2),
        (0, 0, 0, 0, 0),
    )
    for cells in product((0, 1), repeat=8):
        left_cells = cells[3::-1]
        right_cells = cells[4:]
        complete = components(cells, start=-4)
        left_intervals = components(left_cells)
        right_intervals = components(right_cells)
        bound = ordered_bound(left_intervals, 2) + ordered_bound(right_intervals, 2)
        assert bound <= sum(min(2, hi - lo) for lo, hi in complete)
        for left_profile, right_profile in product(sample, repeat=2):
            n = {
                z: left_profile[-z] if z < 0 else -right_profile[z]
                for z in range(-4, 5)
            }
            direct = sum(n[hi] - n[lo] for lo, hi in complete)
            by_side = sum(left_profile[lo] - left_profile[hi] for lo, hi in left_intervals)
            by_side += sum(right_profile[lo] - right_profile[hi] for lo, hi in right_intervals)
            assert direct == by_side <= bound
            checks += 1
    return checks


def check_strict_examples():
    checks = 0
    for denominator in (4, 16, 64, 256, 1024):
        width = F(1, denominator)
        intervals = [(0, 1), (3, 3 + width)]
        mass_bound = min(1 + width, 1)
        assert ordered_bound(intervals) == width < mass_bound
        intervals = [(0, 1), (1 + width, 2 + width)]
        assert 2 * ordered_bound(intervals) == 2 * width < 2
        assert ordered_bound(intervals[1:]) == 1
        checks += 1
    return checks


def check_level_integral():
    checks = 0
    cells = (F(1, 4), F(1, 2), F(1, 8), F(1, 3), F(4, 3))
    edges = tuple(accumulate(cells, initial=F(0)))
    for heights in product(range(4), repeat=len(cells)):
        tails = tuple(max(heights[i:]) for i in range(len(cells)))
        for floor in range(3):
            raw_gap_integral = F(0)
            ordered_integral = F(0)
            for level in range(floor, max(heights)):
                active = components(tuple(height > level for height in heights))
                intervals = [(edges[lo], edges[hi]) for lo, hi in active]
                raw_gap_integral += sum(
                    left - previous
                    for previous, (left, _) in zip(
                        (F(0), *(right for _, right in intervals)), intervals
                    )
                )
                ordered_integral += ordered_bound(intervals)
            deficit = sum(
                width * (max(0, tail - floor) - max(0, height - floor))
                for width, height, tail in zip(cells, heights, tails)
            )
            assert ordered_integral <= raw_gap_integral == deficit
            checks += 1
    return checks


def check_window_bound():
    checks = 0
    widths = (F(1, 3), F(1, 2), F(2, 3))
    weights = (F(3, 2), F(1, 6), F(5, 4))
    mass = sum(weight * width for weight, width in zip(weights, widths))
    relative_values = (F(0), F(1, 8), F(1))
    for rel_gap, rel_early, tail_root in product(product(relative_values, repeat=3), repeat=3):
        gap = [width * rel for width, rel in zip(widths, rel_gap)]
        early = [width * rel for width, rel in zip(widths, rel_early)]
        core = sum(
            weight * min(width, gap_part + early_part + width * tail)
            for weight, width, gap_part, early_part, tail in zip(weights, widths, gap, early, tail_root)
        )
        initial = sum(
            weight * min(width, gap_part + early_part)
            for weight, width, gap_part, early_part in zip(weights, widths, gap, early)
        )
        later = sum(weight * width * tail for weight, width, tail in zip(weights, widths, tail_root))
        moment = sum(weight * width * tail**6 for weight, width, tail in zip(weights, widths, tail_root))
        assert core <= initial + later
        assert later**6 <= mass**5 * moment
        checks += 1
    return checks


def check_original_budget():
    outside = F(1, 1536) + 2 * F(1, 3072)
    assert outside == F(1, 768)
    assert outside + F(1, 256) == F(1, 192)
    # Upper-bounded cut contributions may be negative.
    old_remainder, excluded = F(8), F(-13)
    restored = old_remainder + excluded
    assert excluded < 0 and restored < old_remainder


def main():
    print(f"ordered bounds versus endpoint optimization: {check_endpoint_optimum()}")
    print(f"two-side signed coarea cases: {check_two_sides()}")
    print(f"strict ordering and restoration examples: {check_strict_examples()}")
    print(f"level integrals and spatial deficit cases: {check_level_integral()}")
    print(f"weighted window inequalities: {check_window_bound()}")
    check_original_budget()
    print("original budget and signed restoration: passed")


if __name__ == "__main__":
    main()
