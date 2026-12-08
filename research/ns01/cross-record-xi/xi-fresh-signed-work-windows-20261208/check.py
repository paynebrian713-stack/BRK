from fractions import Fraction as Q
from itertools import product


def check_endpoints():
    cases = 0
    for kernels in product(range(3), repeat=4):
        total = sum(kernels)
        for mask in (Q(0), Q(1, 3), Q(1)):
            left_left, left_right, right_left, right_right = kernels
            signed = mask * (-left_left + left_right + right_left - right_right)
            assert abs(signed) <= total
            cases += 1
    for root_m, root_r, root_rho, g_left, g_right in product(range(1, 4), repeat=5):
        source_weight = Q(root_m * root_r, 2 * g_left)
        receive_weight = Q(root_m * root_rho, 2 * g_right)
        factor = Q(4 * g_left * g_right, root_m**2 * root_r * root_rho)
        assert factor * source_weight * receive_weight == 1
        cases += 1
    return cases


def check_time_masks():
    cases = 0
    times = range(5)
    for receive in product((Q(0), Q(1, 7), Q(3, 4)), repeat=5):
        birth = [Q(1 + s, 4) for s in times]
        gates = {(s, t): Q((s + t) % 3, 2) for s in times for t in times if s < t}
        weights = {
            (s, t): (-1) ** s * gates[s, t] * birth[s] * receive[t] / (t - s)
            for s in times for t in times if s < t
        }
        gated_tail = [
            sum(gates[s, t] * receive[t] for t in range(s + 1, len(times)))
            for s in times
        ]
        # Integer lags at least one ensure 1/d <= 1/sqrt(d).
        for cut in times:
            old = sum(abs(w) for (s, t), w in weights.items() if s < cut)
            assert old <= sum(birth[:cut]) * sum(receive)
            for receive_cut in range(cut, len(times)):
                cross = sum(
                    abs(w) for (s, t), w in weights.items()
                    if s < cut and t >= receive_cut
                )
                assert cross <= sum(birth[:cut]) * sum(receive[receive_cut:])
                cases += 1
        for eps in (Q(1, 9), Q(1, 2), Q(2)):
            for start in times:
                for end in range(start, len(times)):
                    window = {
                        (s, t): w for (s, t), w in weights.items()
                        if start <= s < t <= end
                    }
                    theta = sum(receive[start:end + 1])
                    long_work = {
                        pair: w for pair, w in window.items()
                        if pair[1] - pair[0] >= (theta / eps) ** 2
                    }
                    short_work = {pair: w for pair, w in window.items() if pair not in long_work}
                    assert sum(abs(w) for w in long_work.values()) <= eps * sum(birth[start:end + 1])
                    assert sum(long_work.values()) + sum(short_work.values()) == sum(window.values())
                    cases += 1
            tail_long_work = [
                abs(w) for (s, t), w in weights.items()
                if t - s >= (gated_tail[s] / eps) ** 2
            ]
            assert sum(tail_long_work) <= eps * sum(birth)
            cases += 1
    return cases


def check_window_budget():
    beta = Q(1, 256)
    eps = beta / 2
    total_work = Q(0)
    total_critical = Q(0)
    total_variation = Q(0)
    cross_allowance = Q(0)
    previous_end = Q(0)
    for i in range(1, 25):
        theta = Q(1, 2 ** (i + 1))
        start = 1 - Q(1, 4**i)
        end = start + theta**2
        scale = 1 / theta
        sqrt_lag = 1 / scale
        critical = 256 + i
        net_work = beta * critical + 1
        assert previous_end < start < end < 1
        assert end - start == sqrt_lag**2
        assert end - start < (theta / eps) ** 2
        assert scale * theta > eps
        assert net_work <= critical * theta / sqrt_lag
        # Inter-window contributions can be negative and are charged once per
        # arrival window. This is a finite bookkeeping model.
        cross = -theta if i > 1 else Q(0)
        total_work += net_work + cross
        total_critical += critical
        total_variation += theta
        cross_allowance += abs(cross)
        assert total_work >= beta * total_critical + i - cross_allowance
        assert total_variation < Q(1, 2)
        previous_end = end
    assert Q(1, 768) + beta == Q(1, 192)
    return 24


if __name__ == "__main__":
    print("Endpoint and normalization cases:", check_endpoints())
    print("Time-mask and complement cases:", check_time_masks())
    print("Separated window budgets:", check_window_budget())
