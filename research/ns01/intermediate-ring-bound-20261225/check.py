"""Retrospective scalar, algebraic and kernel checks only. No PDE simulation."""
from fractions import Fraction as F
from itertools import product
from math import exp, log, pi, sqrt
from random import Random

import mpmath as mp
import sympy as sp


def pde_checks():
    x, z, r, eps, h = sp.symbols("x z r eps h", positive=True)
    b1, b2 = [sp.Function(k)(x, z) for k in ("ur", "uz")]
    # Enforce the derivative of incompressibility only in the curl identity.
    w = (sp.diff(b1, z) - sp.diff(b2, x)) / x
    lap5 = lambda v: sp.diff(v, x, 2) + 3*sp.diff(v, x)/x + sp.diff(v, z, 2)
    div = sp.diff(b1, x) + b1/x + sp.diff(b2, z)
    assert sp.simplify(lap5(b1/x) - sp.diff(w, z) - sp.diff(div, x)/x) == 0
    assert sp.simplify(lap5(w) - sp.diff(w, x, 2) - sp.diff(w, z, 2)
                       - 3*sp.diff(w, x)/x) == 0
    # (V8) by applying the backward generator to chi^2 w^2.
    chi, q1, q2, source = [sp.Function(k)(x, z) for k in ("c", "q1", "q2", "J")]
    w = sp.Function("w")(x, z)
    def dot(a, b):
        return sum(sp.diff(a, t)*sp.diff(b, t) for t in (x, z))
    def L(a):
        return eps*(sp.diff(a, x, 2) + sp.diff(a, z, 2)) - q1*sp.diff(a, x)-q2*sp.diff(a, z)
    wh = -L(w)-sp.diff(source, z)
    lhs = 2*chi**2*w*wh + L(chi**2*w**2)
    rhs = (2*eps*chi**2*dot(w, w)-2*chi**2*w*sp.diff(source, z)
           + w**2*L(chi**2) + 4*eps*w*dot(chi**2, w))
    assert sp.expand(lhs-rhs) == 0
    # Verify the tilted drift and the 2D cutoff kernel away from the pole.
    p = sp.Symbol("p")
    v = sp.Function("v")(x)
    a = sp.Function("a")(x)
    rho = sp.exp(-p*x)*v
    tilt = sp.exp(p*x)*(eps*sp.diff(rho, x, 2) + sp.diff(a*rho, x))
    target = eps*sp.diff(v, x, 2)+(a-2*eps*p)*sp.diff(v, x)+(sp.diff(a, x)-p*a+eps*p*p)*v
    assert sp.simplify(tilt-target) == 0
    c = sp.Function("chi")(r/h)
    assert sp.simplify(-sp.diff(r*(-c/(2*sp.pi*r)), r)/r-sp.diff(c, r)/(2*sp.pi*r)) == 0
    # Exact exponents of the short smooth example.
    R, M, H, T = F(2), F(-3), F(2)+F(1, 8), F(2)+F(1, 8)+3+F(1, 4)
    assert 2*M+R+2*H == F(1, 4)
    assert -2*H-(M-R) == F(3, 4)
    assert 2*M+T == F(-5, 8) and M-R+T == F(3, 8)
    return 9


def angular_checks():
    mp.mp.dps = 35
    worst = mp.mpf(0)
    cases = 0
    for n, sign, pair in product((6, 9, 14, 20), (-1, 1), ((3, 4), (0, 5), (-4, 3))):
        d = mp.mpf(2)**(-n)
        rp, s = 1+d*pair[0]/5, sign*d*pair[1]/5
        # Direct angular integral, with norms chosen so r=1.
        def integrand(theta):
            return mp.sin(theta)**2/(d*d+4*rp*mp.sin(theta/2)**2)**mp.mpf("2.5")
        points = [0, d, mp.sqrt(d), 1, mp.pi]
        direct = -3*s*rp**3/(2*mp.pi)*mp.quad(integrand, points)
        b = d/(2*mp.sqrt(rp))
        def J(v):
            return 3*v*v*mp.sqrt(max(0, 1-(b*v)**2))/(1+v*v)**mp.mpf("2.5")
        p = mp.quad(J, [0, 1, 1/mp.sqrt(b), 1/b])
        k2 = -s/(2*mp.pi*d*d)
        reduced = k2*rp**mp.mpf("1.5")*p
        worst = max(worst, abs(direct-reduced)/abs(direct))
        assert abs(direct-k2) < 1
        assert 0 < p <= 1 and (1-p) < 5*b*b*mp.log(mp.e/b)
        cases += 1
    assert worst < mp.mpf("1e-25")
    return cases, mp.nstr(worst, 5)


def cutoff_and_sign():
    # C^1 profile solely for the finite check of the log-width bound.
    def chi(y):
        t = min(1, max(0, y-1))
        return (1-t)**2*(1+2*t)
    count = 0
    for j in range(-15, 6):
        ell = 2.0**j
        # Logarithmic polar coordinate: integral of cutoff difference squared.
        width, steps = ell+log(2), 8192
        val = 0
        for i in range(steps):
            x = (i+0.5)*width/steps
            val += (chi(exp(x-ell))-chi(exp(x)))**2
        assert val*width/steps <= 20*ell
        count += 1
    positive = 0
    for u, ug, near, err in product(range(-5, 6), repeat=4):
        retained = min(-u, -ug+near)
        assert -u-retained == max(0, ug-near-u)
        avg = u-near+err
        assert abs(-u-retained-max(0, avg-u)) <= abs(ug-u)+abs(err)
        positive += 1
    return count, positive


def time_and_budget():
    rng = Random(206)
    count = 0
    for n in range(1, 65):
        m = [rng.randrange(60)**2 for j in range(n)]
        if n >= 3:
            m[n//2] += 10**6
        L = [max(sum(m[i:j+1])/(j-i+1) for i in range(j+1)) for j in range(n)]
        assert sum(x*x for x in L) <= 16*sum(x*x for x in m)
        for j, peak in enumerate(L):
            for i in range(j+1):
                assert sum(m[i:j+1]) <= peak*(j-i+1)+1e-7
                count += 1
    # Discrete version of the amortized cost: use the same time cell for all pairs.
    trials = 0
    for _ in range(600):
        X = Y = cost = 0
        for j in range(15):
            dt, energy = rng.random(), rng.random()
            radii = [rng.uniform(.01, 2) for i in range(12)]
            weights = [rng.random() for r in radii]
            total = sum(weights)
            for r, p in zip(radii, weights):
                w = dt*p/total
                cost += w*sqrt(energy)/r
                Y += w/r**2
            X += dt*energy
        assert cost*cost <= X*Y*(1+1e-12)
        trials += 1
    return count, trials


if __name__ == "__main__":
    print("SymPy", sp.__version__, "mpmath", mp.__version__)
    print("PDE signs and scale checks", pde_checks())
    print("angular kernels and worst observed relative difference", angular_checks())
    print("log-width cases and sign cases", cutoff_and_sign())
    print("past averages and repeated weights", time_and_budget())
