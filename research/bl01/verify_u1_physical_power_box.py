"""Transport physical U(1) preparation and control tolerances to audit power."""

import argparse
import json
from dataclasses import dataclass, fields, replace
from fractions import Fraction
from pathlib import Path

from verify_u1_joint_window_budget import X_GAP_TWO_CORR_LOWER
from verify_u1_power_sensitivity import (
    Box, RAW_Z_SIGN_COV_LOWER, RESERVE_TARGET, describe, expectation, make_box_look,
    passes, power, prepared_groups,
)


HERE = Path(__file__).resolve().parent
A0, H0 = Fraction(1, 2), Fraction(7, 8)
KAPPA0, ETA0 = Fraction(29, 32), Fraction(5, 64)
M0_TWO, M0_INF = Fraction(1, 4), Fraction(3, 8)
W0_TWO, V0_TWO = Fraction(32, 79), Fraction(28, 79)
W0_INF = M0_INF / (1 - A0 * H0**2)
J0_TWO = KAPPA0 * M0_INF * V0_TWO / (1 - KAPPA0 * A0)
ED0_LOWER = Fraction("0.426530048076923") / KAPPA0
ABS_PRODUCT0 = Fraction("0.0012823")
K1 = Fraction("0.0184")


@dataclass(frozen=True)
class Physical:
    beta: Fraction = Fraction("0.000025")
    lambda_relative: Fraction = Fraction("0.0000001")
    nu_decrease: Fraction = Fraction("0.0000001")
    a_increase: Fraction = Fraction("0.0000001")
    flip_rate: Fraction = Fraction("0.0000001")
    flip_constant: Fraction = Fraction("0.0000005")
    flip_direction: Fraction = Fraction("0.0000001")


def field_bounds(beta):
    """Relative Gaussian coupling plus the derivative and geometric kernel bounds."""
    assert 0 <= beta <= Fraction("0.00005")
    assert Fraction("6.28") - beta >= 6
    assert beta <= Fraction("6.28") / 100  # beta_actual <= 2.01 pi.
    relative = beta / 6
    standard_coupling = relative / 2
    variance_lower = Fraction("0.09") / (1 + relative)
    # exp(11 beta/21) <= 1/(1-11 beta/21), from the separation kernel derivative.
    covariance_upper = Fraction("0.001562766") / (1 - Fraction(11, 21) * beta)
    x = covariance_upper / variance_lower
    t = Fraction(400, 201)
    assert 1 + t + t**2 / 2 + t**3 / 6 > 4
    assert x**2 <= K1**2 * Fraction(15, 16) * (1 - Fraction(8, 3) * x)
    return standard_coupling, variance_lower, covariance_upper


def transport(physical):
    f = physical
    assert min(f.__dict__.values()) >= 0
    spectrum, variance_lower, covariance_upper = field_bounds(f.beta)
    # Relative scale plus the field perturbation, in nominal standardized units.
    argument = spectrum + f.lambda_relative * (1 + spectrum)
    u = f.nu_decrease + argument / 2
    e_sin, e_cos = Fraction(7, 6) * u, Fraction(7, 12) * u
    a_hi = A0 + f.a_increase
    delta_m = (a_hi + A0) * f.a_increase / 2 + Fraction(3, 4) * e_sin
    delta_d = f.a_increase + A0 * e_cos

    eps_hi = Fraction(1, 16) + f.flip_rate
    e_h = 2 * f.flip_rate
    h_lo, h_hi = H0 - e_h, H0 + e_h
    e_kappa = Fraction(3, 2) * f.flip_rate + 2 * eps_hi * f.flip_direction
    e_eta = Fraction(5, 4) * f.flip_rate + 2 * eps_hi * f.flip_constant
    kappa_lo, kappa_hi, eta_hi = KAPPA0 - e_kappa, KAPPA0 + e_kappa, ETA0 + e_eta
    assert eps_hi < Fraction(1, 4) and Fraction(7, 8) + f.flip_direction + f.flip_constant < 1

    e_dhh = h_hi**2 * delta_d + A0 * (h_hi + H0) * e_h
    delta_w = (delta_m + e_dhh * W0_INF) / (1 - a_hi * h_hi**2)
    delta_v = h_hi * delta_w + e_h * W0_TWO
    e_source = delta_m * (V0_TWO + delta_v) + M0_TWO * delta_v
    e_transport = (kappa_hi * delta_d + A0 * e_kappa) * J0_TWO
    delta_j = (kappa_hi * e_source + e_kappa * M0_TWO * V0_TWO + e_transport) / (1 - kappa_hi * a_hi)

    ed_lo = ED0_LOWER - delta_d
    current_source_bound = K1 * (M0_TWO + delta_m)
    x_lag_two = kappa_lo * h_lo * (h_lo * ed_lo - current_source_bound)
    z_neighbor = (kappa_lo * ed_lo - (kappa_hi * h_hi + eta_hi) * current_source_bound
                  - (ABS_PRODUCT0 + delta_j)**2)
    assert x_lag_two > 0 and z_neighbor > 0
    statistical = Box(e_eta / 2, delta_j / 2, max(0, X_GAP_TWO_CORR_LOWER - x_lag_two),
                      max(0, RAW_Z_SIGN_COV_LOWER - z_neighbor))
    details = {
        "nominally_scaled_gaussian_coupling_l2": spectrum,
        "variance_lower": variance_lower,
        "lag_one_covariance_abs_upper": covariance_upper,
        "write_source_l2_deviation": delta_m,
        "write_carry_l2_deviation": delta_d,
        "conditional_even_product_l1_deviation": delta_j,
        "deep_X_lag_two_Pearson_lower": x_lag_two,
        "deep_Z_sign_neighbor_covariance_lower": z_neighbor,
    }
    return statistical, details


def expected_budget(plan, looks, bounds):
    initial, groups, counts = prepared_groups(plan, looks)
    cert = power(make_box_look(groups, counts, initial, bounds))
    assert passes(cert)
    return {"power": describe(cert), "expectation": expectation(plan, looks, bounds)}


def rational_record(record):
    return {k: str(v) for k, v in record.__dict__.items()}


def one_axis_transfers(physical, zero):
    blank = Physical(**{f.name: zero for f in fields(physical)})
    return {f.name: rational_record(transport(replace(blank, **{f.name: getattr(physical, f.name)}))[0])
            for f in fields(physical)}


def risk_calibration_checks(f):
    # The phase-box below preserves the original local pulse and reset resources.
    assert Fraction(7, 6)**2 * Fraction(3, 4) >= 1
    assert 1 + Fraction(7, 10) + Fraction(7, 10)**2 / 2 + Fraction(7, 10)**3 / 6 > 2
    gamma_time_each = Fraction("0.0000001")
    exponent = 2 * gamma_time_each * Fraction(7, 10)
    reset = Fraction(1, 2) / (1 - exponent)
    assert reset < A0 + f.a_increase
    relative = f.beta / 6
    ell_lower_squared = (1 - f.lambda_relative)**2 / (1 + relative)
    ell_upper_squared = (1 + f.lambda_relative)**2 * (1 + relative)
    assert Fraction("0.999")**2 < ell_lower_squared <= ell_upper_squared < Fraction("1.001")**2
    return {"reset_rate_and_time_relative_decrease_each": str(gamma_time_each),
            "reset_residual_upper_from_rate_and_time": str(reset),
            "dimensionless_frequency_squared_range": [str(ell_lower_squared), str(ell_upper_squared)],
            "pulse_angle_integrated_norm_upper": "pi/12"}


def main():
    parser = argparse.ArgumentParser()
    parser.add_argument("--quadratic", type=Path, default=HERE / "u1-quadratic-quota-budget-check-20261205.json")
    parser.add_argument("--sensitivity", type=Path, default=HERE / "u1-power-sensitivity-check-20261205.json")
    args = parser.parse_args()
    quad = json.loads(args.quadratic.read_text(encoding="utf-8"))
    robust = json.loads(args.sensitivity.read_text(encoding="utf-8"))
    plan = quad["selected_lower_preparation_plan"]["plan"]
    looks = (0, *robust["retiming_at_original_caps"]["selected_looks"])
    physical = Physical()
    statistical, proof = transport(physical)
    assert all(getattr(statistical, key) <= getattr(RESERVE_TARGET, key) for key in ("dx", "dz", "rx", "rz"))
    cert = expected_budget(plan, looks, statistical)
    # A larger one-axis temperature tolerance is also paid into the same statistical box.
    zero = Fraction(0)
    thermal = Physical(beta=Fraction("0.000039"), lambda_relative=zero, nu_decrease=zero,
                       a_increase=zero, flip_rate=zero, flip_constant=zero, flip_direction=zero)
    one_axis, _ = transport(thermal)
    assert all(getattr(one_axis, key) <= getattr(RESERVE_TARGET, key) for key in ("dx", "dz", "rx", "rz"))
    result = {
        "source": "PR235@4a30498d3b01ecf6095cfe6c06abe72d3d8e717d",
        "beta_nominal": "2*pi", "lambda_nominal": "v_nominal**(-1/2)",
        "physical_box": rational_record(physical),
        "audited_statistical_box": rational_record(statistical),
        "one_axis_transfers_at_joint_radii": one_axis_transfers(physical, zero),
        "transport_bounds": {k: str(v) for k, v in proof.items()},
        "resource_checks": risk_calibration_checks(physical),
        "temperature_only_beta_radius": str(thermal.beta),
        "temperature_only_statistical_box": rational_record(one_axis),
        "preparation_cap": plan["initial_baths"], "write_cap": plan["max_total_writes"],
        "planned_reviews": looks[1:], **cert,
    }
    print(json.dumps(result, indent=2))


if __name__ == "__main__":
    main()
