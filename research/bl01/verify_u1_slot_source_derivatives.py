"""Transport a larger physical box using the two odd factors in each slot source."""

import argparse
import json
from fractions import Fraction as F
from pathlib import Path

from verify_u1_joint_window_budget import X_GAP_TWO_CORR_LOWER
from verify_u1_physical_power_box import (
    A0, H0, KAPPA0, ETA0, M0_TWO, M0_INF, ED0_LOWER, ABS_PRODUCT0,
    Physical, expected_budget, rational_record, risk_calibration_checks, transport,
)
from verify_u1_power_sensitivity import Box, RAW_Z_SIGN_COV_LOWER, RESERVE_TARGET


HERE = Path(__file__).resolve().parent
K1, K_TWO = F("0.0184"), F("0.0261")
C2_LOW, C2_UP = F("0.001532988531"), F("0.001562766")
C4_LOW = F("0.000154443205")
V0_LOW, V0_UP = F("0.09"), F("0.0906235")
KERNEL_SLOPE = F(11, 63)
LARGE = Physical(beta=F("0.00015"), lambda_relative=F("0.000003"), nu_decrease=F("0.000005"),
                 a_increase=F("0.000002"))
RESET_REL = F("0.000002")


def thermal(beta):
    """Physical scalar bounds and relative derivatives on the whole beta interval."""
    assert 0 <= beta <= F("0.00015")
    assert F("6.28") - beta >= 6 and beta <= F("6.28") / 100
    b = beta / 6
    a2, a4 = 3 * KERNEL_SLOPE * beta, 5 * KERNEL_SLOPE * beta
    v_low, v_up = V0_LOW / (1 + b), V0_UP * (1 + b)
    c2_low, c2_up = C2_LOW * (1 - a2), C2_UP / (1 - a2)
    c4_low = C4_LOW * (1 - a4)
    assert v_low >= F("0.08999") and v_up <= F("0.09101")
    assert c2_low >= F("0.0015328") and c2_up <= F("0.0015629") and c4_low >= F("0.00015439")
    # Retain exp(-2*pi*2/beta) < 1/4 and its two-window counterpart.
    for t, goal in ((F(400, 201), 4), (F(800, 201), 50)):
        term = partial = F(1)
        for k in range(1, 18):
            term *= t / k
            partial += term
        assert partial > goal
    x = c2_up / v_low
    past = 1 - F(8, 3) * x
    assert F(16, 15) * x*x <= K1*K1 * past
    assert F(32, 15) * x*x <= K_TWO*K_TWO * past
    return b, x, v_low, v_up, c2_low, c2_up, c4_low


def window_control(f, scale):
    argument = scale / 2 + f.lambda_relative * (1 + scale / 2)
    u = f.nu_decrease + argument / 2
    a_hi = A0 + f.a_increase
    e_m = (a_hi + A0)*f.a_increase/2 + F(3,4)*F(7,6)*u
    e_d = f.a_increase + A0*F(7,12)*u
    eps_hi = F(1,16) + f.flip_rate
    e_h = 2*f.flip_rate
    e_k = F(3,2)*f.flip_rate + 2*eps_hi*f.flip_direction
    e_eta = F(5,4)*f.flip_rate + 2*eps_hi*f.flip_constant
    return e_m, e_d, e_h, e_k, e_eta


def control_exchange(f, e_m, e_d, e_h, e_k):
    """Compare pulse/flag functions at a fixed standardized covariance."""
    D, h, k = A0 + f.a_increase, H0 + e_h, KAPPA0 + e_k
    x, y = D*k, D*h*h
    L, R = x/(1-x), y/(1-y)
    total = k*h/((1-x)*(1-y))
    m2 = M0_TWO + e_m
    m_inf = M0_INF  # nu <= 1/2 and a >= 1/2.
    pulse = K_TWO*total*(2*m2*e_m + (L+R)*m2*m_inf*e_d/D)
    flag = K_TWO*total*m2*m2*((L+1)*e_k/k + (2*R+1)*e_h/h)
    return pulse, flag


def covariance_derivative(x):
    """Bound the derivative of the nominal slot source on standardized fields."""
    xx, yy = A0*KAPPA0, A0*H0**2
    L, R = xx/(1-xx), yy/(1-yy)
    total = KAPPA0*H0/((1-xx)*(1-yy))
    m_rate, d_rate = F(7,6), F(7,24)
    r1 = 3*KERNEL_SLOPE + F(1,6)
    u = yy / 16
    odd_odd = (m_rate*m_rate*x * (r1/(1-u) + 4*KERNEL_SLOPE*u/(1-u)**2)
               * KAPPA0*H0/(1-xx))
    odd_even = total * (2*m_rate*d_rate*(L+R)*x*r1)
    even_even = total * d_rate*d_rate*(L*L+R*R+L*R)*x*r1
    return tuple(M0_INF**2 * t for t in (odd_odd, odd_even, even_even))


def transport_derivative(f):
    b, x, v_lo, v_hi, c2_lo, c2_hi, c4_lo = thermal(f.beta)
    e_m, e_d, e_h, e_k, e_eta = window_control(f,b)
    pulse, flag = control_exchange(f, e_m, e_d, e_h, e_k)
    heat = covariance_derivative(x)
    slot_displacement = pulse + flag + f.beta*sum(heat)
    dx, dz = e_eta/2, slot_displacement/2
    h_lo, h_hi = H0 - e_h, H0 + e_h
    k_lo, k_hi = KAPPA0 - e_k, KAPPA0 + e_k
    ed = ED0_LOWER - e_d
    residual = K1*(M0_TWO + e_m)
    x_two = k_lo*h_lo*(h_lo*ed-residual)
    z_one = k_lo*ed-(k_hi*h_hi+ETA0+e_eta)*residual-(ABS_PRODUCT0+slot_displacement)**2
    assert x_two > 0 and z_one > 0
    stats = Box(dx,dz,max(0,X_GAP_TWO_CORR_LOWER-x_two),max(0,RAW_Z_SIGN_COV_LOWER-z_one))
    return stats, {
        "variance_lower": v_lo, "variance_upper": v_hi, "covariance_abs_2_lower": c2_lo,
        "covariance_abs_2_upper": c2_hi, "covariance_abs_4_lower": c4_lo,
        "normalized_covariance_odd_odd_derivative": heat[0],
        "normalized_covariance_odd_even_derivative": heat[1],
        "normalized_covariance_even_even_derivative": heat[2],
        "normalized_covariance_total_derivative": sum(heat),
        "pulse_slot_source_displacement": pulse,
        "flip_slot_source_displacement": flag,
        "slot_displacement": slot_displacement,
        "deep_X_lag_two_lower": x_two, "deep_Z_sign_covariance_lower": z_one,
    }


def book(f):
    base = risk_calibration_checks(f)
    exponent = 2*RESET_REL*F(7,10)
    a_upper = F(1,2)/(1-exponent)
    assert a_upper <= A0+f.a_increase
    base["reset_rate_and_time_relative_decrease_each"] = str(RESET_REL)
    base["reset_residual_upper_from_rate_and_time"] = str(a_upper)
    assert f.nu_decrease <= F("0.001") and f.a_increase <= F("0.001") and f.flip_rate <= F("0.0001")
    return base


def kernel_check():
    # Check the weighted two-lag covariance derivative sum by a finite positive partial sum.
    y = A0 * H0**2 / 16
    c = 3*KERNEL_SLOPE + F(1,6)
    total = c/(1-y) + 4*KERNEL_SLOPE*y/(1-y)**2
    partial = sum(y**r*(c+4*KERNEL_SLOPE*r) for r in range(18))
    assert 0 < total - partial < F(1,10**25)
    return 18


def check_source_expansion():
    """Match the source expansion and a scalar covariance derivative on exact fixtures."""
    m = [F((-1)**j * (j+3), 40) for j in range(9)]
    d = [F(j+11, 40) for j in range(9)]
    k = [F(j+50, 80) for j in range(9)]
    h = [F(j+40, 60) for j in range(9)]
    carry, recursion = [], F(0)
    for j in range(9):
        carry.append(m[j] + (d[j]*h[j-1]*h[j-2]*carry[j-2] if j >= 2 else 0))
        recursion = k[j]*((m[j]*h[j-1]*carry[j-1] if j else 0) + d[j]*recursion)
        explicit = F(0)
        for v in range(1, j+1):
            later = k[v]*h[v-1]*m[v]
            for l in range(v+1, j+1):
                later *= k[l]*d[l]
            earlier = F(1)
            for l in range(v-1, -1, -2):
                explicit += later*earlier*m[l]
                if l >= 2:
                    earlier *= d[l]*h[l-1]*h[l-2]
        assert explicit == recursion
    a, b, c = F(1,9), F(-1,6), F(1,8)
    da, db, dc = F(1,30), F(1,23), F(-1,41)
    eps = F(1,100)
    wick = lambda t: a+t*da + 2*(b+t*db)*(c+t*dc)
    assert (wick(eps)-wick(-eps))/(2*eps) == da+2*db*c+2*dc*b
    return 9


def main():
    parser = argparse.ArgumentParser()
    parser.add_argument("--quadratic", type=Path, default=HERE / "u1-quadratic-quota-budget-check-20261205.json")
    parser.add_argument("--sensitivity", type=Path, default=HERE / "u1-power-sensitivity-check-20261205.json")
    args = parser.parse_args()
    quad = json.loads(args.quadratic.read_text(encoding="utf-8"))
    sens = json.loads(args.sensitivity.read_text(encoding="utf-8"))
    plan = quad["selected_lower_preparation_plan"]["plan"]
    looks = (0,*sens["retiming_at_original_caps"]["selected_looks"])
    statistical, math_bounds = transport_derivative(LARGE)
    previous, _ = transport(Physical())
    assert all(getattr(statistical,k) <= getattr(RESERVE_TARGET,k) for k in ("dx","dz","rx","rz"))
    cert = expected_budget(plan, looks, statistical)
    result = {"source": "PR237@6c653ff77a7e50341a063702433da09745dc2bd7",
              "physical_box": rational_record(LARGE), "audited_statistical_box": rational_record(statistical),
              "previous_certified_statistical_box": rational_record(previous),
              "derivative_and_covariance_bounds": {k:str(v) for k,v in math_bounds.items()},
              "resource_checks": book(LARGE), "preparation_cap": plan["initial_baths"],
              "write_cap": plan["max_total_writes"], "planned_reviews": looks[1:],
              "geometric_series_terms_checked": kernel_check(),
              "finite_slot_source_expansions_checked": check_source_expansion(), **cert}
    print(json.dumps(result,indent=2))


if __name__ == "__main__":
    main()
