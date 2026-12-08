"""Exact arithmetic checks for the coarea and receiver-gate algebra."""
from fractions import Fraction as F
from itertools import product


def clipped_count(widths, length):
    return sum(min(F(1), width / length) for width in widths)


def span_widths(values, cell_widths, height):
    widths = []
    current = F(0)
    for value, cell in zip(values, cell_widths):
        if value > height:
            current += cell
        elif current:
            widths.append(current)
            current = F(0)
    if current:
        widths.append(current)
    return widths


def check_coarea():
    checks = 0
    cell_widths = (F(1, 3), F(2), F(4, 3), F(1, 7), F(5, 2))
    for values in product(range(4), repeat=len(cell_widths)):
        mass = sum(v * w for v, w in zip(values, cell_widths))
        padded = (0,) + values + (0,)
        variation = sum(abs(v - u) for u, v in zip(padded, padded[1:]))
        layers = [span_widths(values, cell_widths, F(2 * h + 1, 2))
                  for h in range(max(values))]
        assert mass == sum(sum(layer) for layer in layers)
        assert variation == sum(2 * len(layer) for layer in layers)
        responses = []
        for length in (F(1, 4), F(1), F(2), F(7)):
            clipped = 2 * sum(clipped_count(layer, length) for layer in layers)
            assert 0 <= clipped <= min(variation, 2 * mass / length)
            responses.append(clipped / length)
        assert responses == sorted(responses, reverse=True)
        checks += 1
    return checks


def check_pair_weights():
    checks = 0
    for rr, pp, mm, g_i, g_j in product(range(1, 5), repeat=5):
        r, rho, m_a = rr**2, pp**2, mm**2
        nu_i = F(mm * rr * r, 2 * g_i)
        nu_j = F(mm * pp * rho, 2 * g_j)
        pair_prefactor = F(4 * g_i * g_j, m_a * rr * pp)
        assert nu_i * nu_j * pair_prefactor == r * rho
        arrival_bound = F(g_i * g_j * pp, m_a * rr)
        assert nu_i * nu_j * arrival_bound == F(r * rho**2, 4)
        checks += 1
    return checks


def check_mixed_width_and_clock():
    checks = 0
    for count in (2, 8, 32, 128, 512):
        widths = [F(count)] + [F(1, count**2)] * count
        clipped = clipped_count(widths, F(1))
        assert clipped == 1 + F(1, count)
        aggregate = min(len(widths), sum(widths))
        assert aggregate / clipped >= F(count, 2)
        # Scale time mass so that the interval-wise readout pays d >= 1.
        epsilon = F(1, 512)
        duration = epsilon / (2 * clipped)
        assert duration * 2 * clipped == epsilon
        assert min(duration * 2 * len(widths), duration * 2 * sum(widths)) > epsilon
        checks += 1
    return checks


def check_dyadic_width_scaling():
    checks = 0
    for j, gap, normalized_width in product(range(8), range(1, 9),
                                               (F(1, 32), F(1), F(3), F(50))):
        n = j + gap
        birth_rate, receiver_rate = 2**j, 2**n
        width = normalized_width / receiver_rate
        lag_sqrt = F(1, birth_rate)
        duration = F(1, receiver_rate**2)
        count = F(3 * receiver_rate)
        value = duration * 2 * count * min(1, width / lag_sqrt) / lag_sqrt
        scaled_value = receiver_rate * duration * 2 * count * min(
            1, normalized_width / 2**gap
        )
        assert value == scaled_value / 2**gap
        assert value <= normalized_width * duration * 2 * count * receiver_rate / 4**gap
        checks += 1
    return checks


def check_receiver_prefix_model():
    t_star = F(8)
    checks = 0
    for j, gap in product(range(1, 12), range(1, 7)):
        n = j + gap
        k = 512 * 4**gap
        t_j = t_star - t_star / 4**j
        t_j_next = t_star - t_star / 4**(j + 1)
        t_n = t_star - t_star / 4**n
        t_n_next = t_star - t_star / 4**(n + 1)
        duration = t_n_next - t_n
        full_quota = k * duration
        s = t_j + (t_j_next - t_j) / 4
        for fraction in (F(1, 4), F(1, 2), F(3, 4)):
            t = t_n + fraction * duration
            prefix = k * (t - t_n)
            lag = t - s
            floor = max(F(1, 4**j), t - t_j_next)
            assert floor <= lag < F(8, 4**j)
            assert lag**2 < 4**gap * full_quota * prefix
            theta_n = 2 * k * 2**n * duration
            assert lag < theta_n**2
            assert F(1, 2**n)**2 <= floor
            assert 2 * k / floor >= k * 4**j
            # Once the lag is on the short-width branch, V/sqrt(lag) = 2K/lag.
            assert duration * k * 4**j / 2 == 3 * k / 4**gap
            checks += 1
    return checks


def main():
    print(f"coarea profiles: {check_coarea()}")
    print(f"pair-weight cancellations: {check_pair_weights()}")
    print(f"strict mixed-width clock cases: {check_mixed_width_and_clock()}")
    print(f"dyadic width cases: {check_dyadic_width_scaling()}")
    print(f"receiver-prefix model cases: {check_receiver_prefix_model()}")
    assert F(1, 768) + F(1, 256) == F(1, 192)
    print("original budget split: passed")


if __name__ == "__main__":
    main()
