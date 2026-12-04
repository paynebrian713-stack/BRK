"""Check early/late conditional residual bounds in the nominal U(1) audit."""

import argparse
import json
from fractions import Fraction as F
from itertools import product
from pathlib import Path


H = F(7, 8)
KAPPA = F(29, 32)
ETA = F(5, 64)
DECAY = F(1, 2)
EARLY_RATE = (1 + ETA) / 2
EARLY_VAR = EARLY_RATE * (1 - EARLY_RATE)
SIGN_VAR = 1 - ETA**2
SPECTRAL_X = F("0.0015629") / F("0.08999")
EIGEN_LOWER = 1 - F(8, 3) * SPECTRAL_X
K1, K2, K_PARITY = F("0.0184"), F("0.0046"), F("0.036")
M_NORM, M_SUP = F(1, 4), F(3, 8)
WRITE_NORM = M_NORM / (1 - DECAY * H**2)
V_NORM = H * WRITE_NORM
PROPENSITY_OLD = (F(1, 4), F(3, 8))
PROPENSITY_UNIFORM = F(5, 16)
Z_MEAN_ERROR = F("0.00265")
OLD_BATHS = 1_240_000
OLD_CAP_FAIL = F("0.0001")
SHORT_POWER = F("0.960178406768")
PLANS = ((1_370_000, F("0.047036377145")), (1_600_000, F("0.009623183008")))


def outward(value, places=15, *, up=False):
    if value < 0:
        return "-" + outward(-value, places, up=not up)
    scale = 10**places
    rounded, remainder = divmod(value.numerator * scale, value.denominator)
    if up and remainder:
        rounded += 1
    return f"{rounded // scale}.{rounded % scale:0{places}d}"


def interval(low, high, places=15):
    return [outward(low, places), outward(high, places, up=True)]


def exp_bounds(x, terms=35):
    assert 0 < x < terms + 2
    term = total = F(1)
    for k in range(1, terms + 1):
        term *= x / k
        total += term
    return total, total + term * x / (terms + 1) / (1 - x / (terms + 2))


def near_window_bounds():
    assert K1**2 * F(15, 16) * EIGEN_LOWER > SPECTRAL_X**2
    assert K2**2 * F(15, 16) * EIGEN_LOWER > (SPECTRAL_X / 4)**2
    assert (100 * SPECTRAL_X / 49) / (1 - 100 * SPECTRAL_X / (4 * 49)) < K_PARITY

    exp_lo, exp_hi = exp_bounds(F(2))
    pulse_tail = F(2, 3 * 2**50)  # full rotation angle error at N=24
    assert (1 - 1 / exp_lo) / 8 - pulse_tail > F("0.108")
    assert (1 - 1 / exp_hi) / 8 + pulse_tail < F("0.109") < F(1, 9)
    d_lo = (1 - F(7, 13) * F("0.109")) / 2
    d_hi = (1 - F("0.108") / 2) / 2

    g_even_integral = K_PARITY * M_NORM * V_NORM / (1 - KAPPA * DECAY)
    g_odd_norm = DECAY * ETA * WRITE_NORM / (1 - KAPPA * DECAY)
    cross_two = K2 * M_NORM * V_NORM

    x_one = KAPPA * H * g_even_integral / SIGN_VAR
    x_error = KAPPA**2 * H * cross_two
    x_two = ((KAPPA * H**2 * d_lo - x_error) / SIGN_VAR,
             (KAPPA * H**2 * d_hi + x_error) / SIGN_VAR)
    x_three = (KAPPA * H**3 * DECAY * g_even_integral + x_error) / SIGN_VAR
    z_error = (KAPPA * H * K1 * M_NORM * (g_odd_norm + ETA * WRITE_NORM)
               + ETA * KAPPA**2 * DECAY * g_even_integral + ETA * KAPPA * cross_two)
    z_one = (-(ETA * H * d_hi + z_error) / SIGN_VAR,
             -(ETA * H * d_lo - z_error) / SIGN_VAR)

    j_norm = (KAPPA * M_SUP * V_NORM + ETA * WRITE_NORM) / (1 - KAPPA * DECAY)
    g_norm = M_SUP * V_NORM + DECAY * j_norm
    c_norm = KAPPA * V_NORM
    signed_u = H * (1 + ETA * V_NORM)
    signed_v = H * (g_norm + ETA * WRITE_NORM)
    signed_p = SIGN_VAR * WRITE_NORM + ETA * KAPPA * g_norm
    z_bounds = []
    for _ in range(3):
        write = M_SUP * c_norm + DECAY * signed_u
        signed_p = KAPPA * (M_SUP * signed_v + DECAY * signed_p) + ETA * write
        signed_u, signed_v = H * signed_v, H * write
        z_bounds.append(signed_p / SIGN_VAR)
    assert x_two[0] > F("0.32827") and x_two[1] < F("0.33051")
    assert z_one[0] > F("-0.03298") and z_one[1] < F("-0.03193")
    return (x_one, x_two, x_three), (z_one, z_bounds[1], z_bounds[2])


def separated_bounds(lag):
    candidates = [[], []]
    for gap in range(1, lag + 1):
        spectral_r = SPECTRAL_X / (50**((gap - 1) // 2) * 4**((gap - 1) % 2))
        gaussian_cov = spectral_r / (3 * EIGEN_LOWER)
        updates = lag - gap
        e_u = DECAY**(1 + updates // 2)
        e_v = DECAY**(1 + (updates + 1) // 2)
        for rows, disagreement in zip(candidates, (e_v, e_v + DECAY * e_u)):
            bound = min(F(1), (gaussian_cov + EARLY_RATE * disagreement) / EARLY_VAR)
            rows.append((bound, gap))
    return tuple(min(rows) for rows in candidates)


def compare_conditional_variances(x_cap, z_cap, far_z):
    outer_slopes = (
        (1 - EARLY_RATE) * (1 / PROPENSITY_OLD[0] - 1 / PROPENSITY_UNIFORM),
        EARLY_RATE * (1 / PROPENSITY_OLD[1] - 1 / PROPENSITY_UNIFORM),
    )
    assert outer_slopes == (F(59, 160), -F(23, 80))
    improvements = []
    for delta, mean_error in ((x_cap, EARLY_RATE - F(1, 2)), (z_cap, Z_MEAN_ERROR)):
        min_residual = F(1, 4) - (mean_error + EARLY_RATE * delta)**2
        max_residual_gap = delta * (2 * mean_error + ETA * delta)
        lower = sum(outer_slopes) * min_residual + outer_slopes[1] * max_residual_gap
        assert lower > F("0.0025")
        improvements.append(lower)

    far_s = F(1, 4) - (Z_MEAN_ERROR + EARLY_RATE * far_z)**2
    old_variance = far_s * ((1 - EARLY_RATE) / PROPENSITY_OLD[0] + EARLY_RATE / PROPENSITY_OLD[1])
    average_retention = (1 - EARLY_RATE) * PROPENSITY_OLD[0] + EARLY_RATE * PROPENSITY_OLD[1]
    assert old_variance > F("0.82028") and PROPENSITY_UNIFORM < average_retention
    residual_gap = far_z * (2 * Z_MEAN_ERROR + ETA * far_z)
    best_tilt = EARLY_VAR * residual_gap**2 / (4 * far_s * average_retention)
    assert best_tilt < F(4, 10**17)
    return {
        "uniform_oracle_variance_improvement_lower_by_mark": [outward(x) for x in improvements],
        "last_z_old_policy_oracle_variance_lower": outward(old_variance),
        "last_z_uniform_fixed_center_variance_upper": "0.8",
        "last_z_best_possible_tilt_saving_upper_at_old_mean_retention": "4e-17",
    }


def transitions(u, v, m, d):
    flip = F(1, 16)
    theta = F(5, 8) + F(v, 4)
    both = flip * (1 + v * theta) / 2
    flags = ((1, 1, 1 - 2 * flip + both), (-1, 1, flip - both),
             (1, -1, flip - both), (-1, -1, both))
    for s, (h, k, mass) in product((-1, 1), flags):
        yield h * v, k * s, v * h * k, mass * (1 + s * (m + d * u)) / 2


def moments(law):
    return (
        sum(law.values()),
        sum(u * mass for (u, v), mass in law.items()),
        sum(v * mass for (u, v), mass in law.items()),
        sum(u * v * mass for (u, v), mass in law.items()),
    )


def check_signed_recursions():
    states = tuple(product((-1, 1), repeat=2))
    checks = 0
    for weights in ((1, 1, 1, 1), (1, 2, 4, 3), (7, 3, 1, 6)):
        start = {state: F(count, sum(weights)) for state, count in zip(states, weights)}
        _, M_u, M_v, J = moments(start)
        for m, d in product((F(-1, 3), F(0), F(2, 7)), (F(1, 4), F(2, 5), DECAY)):
            tagged = {state: F(0) for state in states}
            for (u, v), mass in start.items():
                for new_u, new_v, q, prob in transitions(u, v, m, d):
                    tagged[new_u, new_v] += mass * prob * (q - ETA)
            W, G = m + d * M_u, m * M_v + d * J
            assert moments(tagged) == (KAPPA * M_v, H * (1 - ETA * M_v),
                                       H * (G - ETA * W), SIGN_VAR * W - ETA * KAPPA * G)
            checks += 1
            for later_m, later_d in ((-m, d), (F(1, 9), DECAY)):
                current = {state: F(0) for state in states}
                mean_q = F(0)
                for (u, v), mass in tagged.items():
                    for new_u, new_v, q, prob in transitions(u, v, later_m, later_d):
                        current[new_u, new_v] += mass * prob
                        mean_q += mass * prob * q
                mass, u, v, p = moments(tagged)
                write = later_m * mass + later_d * u
                assert moments(current) == (mass, H * v, H * write,
                                            KAPPA * (later_m * v + later_d * p) + ETA * write)
                assert mean_q == KAPPA * v + ETA * mass
                checks += 1
    return checks


def confirm_budget_reference(path):
    past = json.loads(path.read_text(encoding="utf-8"))["nominal_budgets"]
    assert past["nominal_retention_fraction"] == "325/1024"
    assert past["plans"][0]["conditional_expected_fresh_preparations_upper"] == 1_060_000
    assert past["plans"][0]["nominal_expected_additional_writes_upper"] == 87_790_625


def uniform_top_up():
    kept = OLD_BATHS * PROPENSITY_UNIFORM
    core_min = kept - 2_400
    assert kept.denominator == 1
    assert 1 / exp_bounds(2 * (kept - core_min)**2 / OLD_BATHS)[0] < OLD_CAP_FAIL
    rows = []
    for samples, miss in PLANS:
        fresh = samples - kept
        conditional = 1 - miss / SHORT_POWER - OLD_CAP_FAIL
        joint = SHORT_POWER - miss - OLD_CAP_FAIL
        rows.append({
            "required_suffix_sample_count": samples,
            "expected_new_baths_upper": int(fresh),
            "hard_cap_new_baths": int(samples - core_min),
            "total_expected_additional_writes_upper": int(48 * kept + 65 * fresh),
            "nominal_conditional_power_lower": outward(conditional),
            "nominal_joint_power_lower": outward(joint),
        })
    assert rows[0]["total_expected_additional_writes_upper"] == 82_462_500
    return rows


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--reference", type=Path, help="Pinned PR #217 budget archive")
    options = parser.parse_args()
    if options.reference:
        confirm_budget_reference(options.reference)
    near_x, near_z = near_window_bounds()
    x_cap, z_cap = F("0.34"), F("0.6")
    assert max(near_x[0], near_x[1][1], near_x[2]) < x_cap
    assert max(abs(near_z[0][0]), near_z[1], near_z[2]) < z_cap
    distances = []
    for lag in range(4, 49):
        (x, x_gap), (z, z_gap) = separated_bounds(lag)
        assert x < x_cap and z < z_cap
        distances.append({"lag": lag, "x_gap_upper": outward(x, up=True), "x_split_gap": x_gap,
                          "z_gap_upper": outward(z, up=True), "z_split_gap": z_gap})
    far_x, far_z = (bound[0] for bound in separated_bounds(48))
    assert far_x < F("0.00000072") and far_z < F("0.00000124")
    output = {
        "source": "PR217@c75cfaa8bcea09a696c6f276931dbdc4403dd78c",
        "evidence": "analytic bounds, exact rational inequalities and finite signed recursions",
        "x_lag_2_conditional_success_difference_interval": interval(*near_x[1]),
        "z_lag_1_conditional_success_difference_interval": interval(*near_z[0]),
        "x_lag_1_abs_upper": outward(near_x[0], up=True),
        "x_lag_3_abs_upper": outward(near_x[2], up=True),
        "z_lag_2_abs_upper": outward(near_z[1], up=True),
        "z_lag_3_abs_upper": outward(near_z[2], up=True),
        "separated_window_upper_bounds": distances,
        "variance_comparison": compare_conditional_variances(x_cap, z_cap, far_z),
        "uniform_retention_plans": uniform_top_up(),
        "exact_signed_recurrence_comparisons": check_signed_recursions(),
    }
    out = Path(__file__).with_name("u1-early-mark-residuals-check-20261204.json")
    out.write_text(json.dumps(output, indent=2) + "\n", encoding="utf-8")
    print(f"X lag two: {output['x_lag_2_conditional_success_difference_interval']}")
    print(f"Z lag one: {output['z_lag_1_conditional_success_difference_interval']}")
    print(f"Lag 48: {distances[-1]}")
    print(output["variance_comparison"])
    print(output["uniform_retention_plans"])
    print(f"Exactly checked {output['exact_signed_recurrence_comparisons']} signed recurrence cases")


if __name__ == "__main__":
    main()
