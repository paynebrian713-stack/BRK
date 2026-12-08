"""Exact diagnostics for path bookkeeping, widths, and critical time weights."""
from fractions import Fraction as F
from itertools import product


def first_zero(path, start):
    return next((v for v in range(start, len(path)) if path[v] == 0), len(path))


def receiver_value(z):
    return -z * (1 + abs(z))


def check_path_partition():
    checks = 0
    for path in product(range(-2, 3), repeat=6):
        if any(abs(v - u) > 1 for u, v in zip(path, path[1:])):
            continue
        end = len(path) - 1
        for cut in range(1, end):
            first_hit = first_zero(path, 0)
            late_hit = first_zero(path, cut)
            never = first_hit > end
            early_only = first_hit < cut and late_hit > end
            touches_after_cut = late_hit <= end
            assert sum((never, early_only, touches_after_cut)) == 1
            reflected = path[:late_hit] + tuple(-z for z in path[late_hit:])
            assert first_zero(reflected, cut) == late_hit
            assert reflected[:cut] == path[:cut]
            for killed_at in (0, cut, end, end + 1):
                lives = killed_at > end
                value = int(lives) * receiver_value(path[end])
                assert value == sum(
                    flag * value for flag in (never, early_only, touches_after_cut)
                )
                difference = value - int(lives) * receiver_value(reflected[end])
                assert difference == 2 * touches_after_cut * value
                if never and lives:
                    assert path[0] * value <= 0
                checks += 1
    return checks


def check_average_kernel():
    # h=1. For the cut w in [1/2,1], the mean is
    # 4(sqrt(v-1/2) - sqrt(max(0,v-1))) for v>1/2.
    checks = 0
    for i in range(1, 71):
        root = F(i, 100)
        v = F(1, 2) + root**2
        assert v <= 1
        mean = 4 * root
        assert mean**2 * v <= 64
        checks += 1
    for i in range(1, 70):
        gap = F(i, 100)
        total = F(1, 2) / gap
        left, right = (total + gap) / 2, (total - gap) / 2
        v = F(1, 2) + left**2
        assert right >= 0 and v == 1 + right**2
        mean = 4 * (left - right)
        assert mean**2 * v <= 64
        if v >= 2:
            assert mean**2 * v <= 2
        checks += 1
    return checks


def check_clipped_width_products():
    checks = 0
    for alpha, q, root, early_side in product(
        (F(1, 64), F(1, 4), F(1)),
        (F(1, 100), F(1, 2), F(1), F(5)),
        (F(0), F(1, 16), F(1, 4), F(1, 2), F(1)),
        (F(0), F(1, 32), F(1, 3), F(2)),
    ):
        beta = min(F(1), q)
        full_width = alpha * beta
        late = alpha * min(root**2, q * root)
        joint = min(full_width, beta * early_side + late)
        assert late <= full_width * root
        if q >= 1:
            assert late == full_width * root**2
        assert joint <= full_width * (min(F(1), early_side / alpha) + root)
        checks += 1
    for n in (2, 4, 8, 16, 32):
        root = F(1, n)
        alpha = root**2
        late_factor = min(root**2, root)
        separate_bound = min(alpha, late_factor)
        assert alpha * late_factor == separate_bound**2 < separate_bound
        checks += 1
    return checks


def check_weighted_moment():
    checks = 0
    weights = (F(1, 3), F(3, 2), F(4, 7), F(1, 8))
    total = sum(weights)
    for roots in product((F(0), F(1, 16), F(1, 3), F(3, 4), F(1)), repeat=4):
        moment = sum(weight * root**6 for weight, root in zip(weights, roots))
        signed_envelope = sum(weight * root for weight, root in zip(weights, roots))
        assert signed_envelope**6 <= total**5 * moment
        for early in (F(0), F(1, 8), total / 2, total):
            lower_bound = early + signed_envelope
            if early < lower_bound / 2:
                assert moment >= lower_bound**6 / (2**6 * total**5)
        checks += 1
    return checks


def check_critical_tail_model():
    checks = 0
    t_star = F(8)
    for j, gap in product(range(1, 13), range(1, 7)):
        source_rate, source_square = 2**j, 4**j
        n = j + gap
        source_time = t_star - t_star / source_square
        source_duration = 6 * F(1, source_square)
        source = source_time + source_duration / 4
        receiver_time = t_star - t_star / 4**n
        receiver_duration = F(6, 4**n)
        receiver = receiver_time + receiver_duration / 2
        lag = receiver - source
        delta = F(1, 16 * source_square)
        assert source + delta < source_time + source_duration
        assert F(1, source_square) <= lag and delta <= lag / 4
        mass = 64 * 4**gap
        full_quota = mass * receiver_duration
        prefix_quota = full_quota / 2
        assert lag**2 < 4**gap * full_quota * prefix_quota
        dissipation_parameter = 2 * mass
        dissipation_density = dissipation_parameter * source_rate
        # Integrate (v-source)^(-1/2) over [source+9*delta/16, source+delta].
        lower_root, upper_root = F(3, 16 * source_rate), F(1, 4 * source_rate)
        assert lower_root**2 == 9 * delta / 16
        assert upper_root**2 == delta
        weighted_block = 2 * dissipation_density * (upper_root - lower_root)
        assert weighted_block == F(dissipation_parameter, 8)
        tail = F(12 * dissipation_parameter, source_rate)
        next_tail = tail / 2
        assert tail - next_tail == source_duration * dissipation_density
        checks += 1
    return checks


def main():
    print(f"path partitions and terminal reflections: {check_path_partition()}")
    print(f"averaged cut kernel cases: {check_average_kernel()}")
    print(f"width and entropy product cases: {check_clipped_width_products()}")
    print(f"weighted parity moment cases: {check_weighted_moment()}")
    print(f"critical tail cases with receiver gate: {check_critical_tail_model()}")
    assert F(1, 768) + F(1, 256) == F(1, 192)
    print("original budget split: passed")


if __name__ == "__main__":
    main()
