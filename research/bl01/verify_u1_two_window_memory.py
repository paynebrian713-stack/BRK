#!/usr/bin/env python3
"""Illustrative numerical and algebraic checks, not a formal proof.

Run with Python, NumPy, SciPy and SymPy.  The companion Markdown contains
the analytic sign proof, resource assumptions and rigorous finite-N bound.
No random sampling or externally obtained experimental data are used.
"""

import itertools
import json
import math
import platform

import numpy as np
import scipy
from scipy.integrate import simpson
from numpy.polynomial.legendre import leggauss
from numpy.polynomial.hermite import hermgauss
import sympy as sp


def bump_nodes(order):
    x, w = leggauss(order)
    x, w = x / 2.0, w / 2.0
    f = np.exp(-1.0 / (1.0 - 4.0 * x * x))
    return x, w * f


def covariance_values(order, pmax):
    beta = 2.0 * np.pi
    x, wf = bump_nodes(order)
    p = np.linspace(0.0, pmax, int(pmax * 32) + 1)
    fhat = np.empty_like(p)
    for start in range(0, len(p), 512):
        stop = min(start + 512, len(p))
        fhat[start:stop] = np.cos(np.outer(p[start:stop], x)) @ wf
    fhat /= np.sqrt(2.0 * np.pi)
    multiplier = np.empty_like(p)
    multiplier[0] = 2.0 / beta
    multiplier[1:] = p[1:] / np.tanh(beta * p[1:] / 2.0)
    spectrum = multiplier * fhat * fhat
    variance = float(simpson(spectrum, x=p))
    spectral = [float(simpson(spectrum * np.cos(d * p), x=p))
                for d in (2.0, 4.0)]
    off_diagonal = []
    for d in (2.0, 4.0):
        distance = d + x[None, :] - x[:, None]
        kernel = -np.pi / (2.0 * beta**2) / np.sinh(np.pi * distance / beta)**2
        off_diagonal.append(float(wf @ kernel @ wf))
    return {
        "bump_integral": float(wf.sum()),
        "variance": variance,
        "covariance_spectral": spectral,
        "covariance_off_diagonal": off_diagonal,
    }


def symbolic_risks():
    r, q = sp.symbols("r q", real=True)
    risks = [sp.Integer(0) for _ in range(4)]
    for m, y, z in itertools.product((-1, 1), repeat=3):
        prob = (1 + r*m*y + q*m*z + r*y*z) / 8
        forecasts = [0, r*m, r*y, (q*m+r*y)/(1+r*m*y)]
        targets = [y, y, z, z]
        for i in range(4):
            risks[i] += prob * (targets[i]-forecasts[i])**2
    expected = [1, 1-r*r, 1-r*r,
                1-r*r-(q-r*r)**2/(1-r*r)]
    residuals = [sp.simplify(a-b) for a, b in zip(risks, expected)]
    if any(residuals):
        raise AssertionError(residuals)
    return [str(item) for item in residuals]


def quadrature_output_law(normalized_covariance, nu=0.5, order=16):
    nodes, weights = hermgauss(order)
    weights = weights / np.sqrt(np.pi)
    points = np.array(list(itertools.product(np.sqrt(2)*nodes, repeat=3)))
    mass = np.prod(np.array(list(itertools.product(weights, repeat=3))), axis=1)
    current = points @ np.linalg.cholesky(normalized_covariance).T
    response = nu * np.sin(current)
    probabilities = {}
    for outcomes in itertools.product((-1, 1), repeat=3):
        effects = (1.0 + response * np.array(outcomes)) / 2.0
        probabilities[outcomes] = float(mass @ np.prod(effects, axis=1))
    return probabilities


def main():
    coarse = covariance_values(384, 256.0)
    fine = covariance_values(640, 512.0)
    v = fine["variance"]
    c1, c2 = fine["covariance_off_diagonal"]
    nu = 0.5
    lam = 1.0 / math.sqrt(v)
    r = nu**2 * math.exp(-1.0) * math.sinh(c1/v)
    q = nu**2 * math.exp(-1.0) * math.sinh(c2/v)
    g1 = r*r
    g2 = (q-r*r)**2/(1-r*r)
    normalized_cov = np.array([[v,c1,c2],[c1,v,c1],[c2,c1,v]]) / v
    gh = quadrature_output_law(normalized_cov)
    exact = {o: (1+r*o[0]*o[1]+q*o[0]*o[2]+r*o[1]*o[2])/8 for o in gh}
    error_gh = max(abs(gh[o]-exact[o]) for o in gh)
    error_kernel = max(abs(a-b) for a,b in zip(
        fine["covariance_spectral"], fine["covariance_off_diagonal"]))
    error_grid = abs(coarse["variance"]-v)
    if not (c1 < c2 < 0 and 0 < g1 and 0 < g2):
        raise AssertionError("Required analytic signs contradicted numerically")
    if max(error_gh, error_kernel, error_grid) > 1e-9:
        raise AssertionError("Quadrature mismatch; inspect truncation/resolution")
    n = 24
    delta = nu**(2*n+3)/(2*(1-nu**2))
    rigorous_common_lower_bound = 1.0/(4096*3**18)
    if not 24*delta < rigorous_common_lower_bound/4:
        raise AssertionError("The finite-control analytic certificate failed")
    result = {
        "evidence": "illustrative deterministic numerical/algebraic check; not a formal certificate",
        "environment": {"python":platform.python_version(), "numpy":np.__version__,
                        "scipy":scipy.__version__, "sympy":sp.__version__},
        "parameters": {"beta":2*math.pi, "spacing":2.0, "nu":nu,
                       "lambda":lam, "bump":"unnormalized smooth bump on [-1/2,1/2]"},
        "fine_quadrature": fine,
        "coefficients": {"r":r, "q":q},
        "exact_formula_risks": {"first_baseline":1.0, "first_memory":1-g1,
                               "second_baseline":1-r*r, "second_memory":1-r*r-g2},
        "strict_gains": {"first":g1, "second":g2},
        "posterior_fiber_minimax_absolute_errors_without_M": {
            "first":abs(r), "second":abs(q-r*r)/(1-r*r)},
        "checks": {"symbolic_risk_residuals":symbolic_risks(),
                   "variance_resolution_difference":error_grid,
                   "fourier_vs_real_kernel_difference":error_kernel,
                   "gaussian_quadrature_vs_closed_law_difference":error_gh,
                   "minimum_output_probability":min(exact.values()),
                   "normalized_covariance_minimum_eigenvalue":float(np.linalg.eigvalsh(normalized_cov)[0])},
        "finite_control": {"N":n, "polynomial_degree":2*n+1,
                           "per_pulse_norm_error_bound":delta,
                           "risk_gap_loss_bound":24*delta,
                           "analytic_common_gain_lower_bound":rigorous_common_lower_bound,
                           "combined_prep_radius_bound":rigorous_common_lower_bound/(16*nu*abs(lam))},
        "limitations": ["Numerical integration is not interval arithmetic.",
                        "Analytic inequalities in the companion note prove positivity.",
                        "Risk gain is an absolute squared-loss reduction, not a success rate."]
    }
    print(json.dumps(result, ensure_ascii=False, indent=2, allow_nan=False))


if __name__ == "__main__":
    main()
