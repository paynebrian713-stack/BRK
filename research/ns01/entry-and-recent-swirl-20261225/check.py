"""Finite algebra, scale and counting checks only. Run with Python 3 and SymPy."""
from fractions import Fraction as F
from itertools import product
import sympy as sp


def differential_checks():
    r, z, a, c, m, k, d, T = sp.symbols("r z a c m k d T", positive=True)
    psi = sp.Function("psi")(r, z)
    u = sp.diff(psi, z)/r
    w = -sp.diff(psi, r)/r
    assert sp.simplify(sp.diff(r*u, r) + sp.diff(r*w, z)) == 0
    curl = lambda v1, v2: (sp.diff(v1, z) - sp.diff(v2, r))/r
    assert sp.simplify(curl(u-a, w-c)-curl(u, w)) == 0
    dr = lambda h: sp.diff(h, r)
    dz = lambda h: sp.diff(h, z)
    lap = lambda h: dr(dr(h))+dr(h)/r+dz(dz(h))
    assert sp.simplify(curl(lap(u)-u/r**2, lap(w))
                       -lap(curl(u, w))-2*dr(curl(u, w))/r) == 0
    f = sp.Function("f")(r, z)
    assert sp.simplify(curl(f**2/r, 0)-dz((f/r)**2)) == 0
    # The axis term in the p power identity comes from 2 d_r(h^p).
    p = sp.symbols("p", positive=True)
    h = sp.Function("h", positive=True)(r)
    bulk = p*r*h**(p-1)*(dr(dr(h)) + 3*dr(h)/r)
    flux = dr(p*r*h**(p-1)*dr(h) + 2*h**p)
    assert sp.simplify(bulk-flux+4*(p-1)/p*r*dr(h**(p/2))**2) == 0
    # Outside either moving tail, the worst axial speed cancels m.
    for sign in (-1, 1):
        tail = sp.exp(sign*z+(m+k)*T)
        assert sp.simplify((sp.diff(tail, T) - sign*m*dz(tail)
                            -dz(dz(tail)))/tail-k+1) == 0
        weight = 1/tail
        assert sp.simplify((sp.diff(weight, T) - sign*m*dz(weight))/weight+k) == 0
    # Symmetric five-dimensional Gaussian. Minimize the supersolution
    # residual at fixed speed m over all nonnegative radii r.
    gaussian = T**(-sp.Rational(5, 2))*sp.exp(-r**2/(8*T)+k*T)
    residual = (sp.diff(gaussian,T)-dr(dr(gaussian))-4*dr(gaussian)/r
                +m*dr(gaussian))/gaussian
    assert sp.simplify(residual-(k-5/(4*T)-m**2/4+(r/(4*T)-m/2)**2)) == 0
    assert sp.integrate(r**(-7), (r, d, sp.oo)) == 1/(6*d**6)


def powers():
    # Exponents of kappa and log(e/kappa) at fixed R.
    mr, length, h0 = (-1, 0), (1, 0), (F(1, 2), -1)
    def add(*pairs):
        return tuple(map(sum, zip(*pairs)))
    def scale(pair, c):
        return tuple(x*c for x in pair)
    e = add(mr, h0)
    assert e == (F(-1,2), -1)
    assert add(scale(add(length, e), F(1,2)), scale(h0,-2), scale(mr,-1)) == (F(1,4), F(3,2))
    assert 8-6 == 2
    recent = add((F(1,2), F(1,2)), scale(mr,-1))
    assert recent == (F(3,2), F(1,2))
    assert add(recent, scale(mr,-1)) == (F(5,2), F(1,2))
    assert add((F(-3,4), F(1,2)), scale(mr,-1)) == (F(1,4), F(1,2))
    yr = add(scale(mr,2), (0,-1))
    assert yr == (-2,-1)
    assert add(yr, scale(length,F(3,2))) == (F(-1,2),-1)
    assert scale(yr, F(-2,3)) == (F(4,3), F(2,3))
    for alpha in (F(1,12), F(1,10), F(1,8), F(1,2)):
        power = (2-6*alpha)/2-F(3,4)
        assert power == F(1,4)-3*alpha
        assert (power < 0) == (alpha > F(1,12))
    assert F(1,2)-3*F(1,8) == F(1,8)
    # Exponents of lambda in the short-time example.
    R = 2
    M, H = -1-R, R+F(1,8)
    t = H-M+F(1,4)
    assert (t-2*R, M+t-R, 2*M+t, 2*R+M-H) == (F(11,8), F(3,8), F(-5,8), F(-9,8))
    assert -2*H-M+R == F(3,4)

def finite_checks():
    cases = 0
    for u0, ug, n0, old, new in product(range(-4, 5), repeat=5):
        n2 = n0-old-new
        loss = -u0-min(-u0, -ug+n2)
        assert loss == max(0,ug-u0-n0+old+new)
        assert abs(loss-max(0,old)) <= abs(ug-u0)+abs(n0)+abs(new)
        cases += 1
    for j in range(1, 65):
        kappa = F(1, 2**j)
        y = kappa**(-6)
        for _ in range(8):
            y = kappa*(1+y)
        assert y == kappa**2+kappa*(1-kappa**8)/(1-kappa)
        assert y <= 3*kappa
        for t in (F(1,4), F(1,2), F(3,4), F(1)):
            # Age cutoff for eta=kappa^1/8, alpha=1/8, including equality.
            threshold = t**8/kappa-1
            for age in (0, 1, 2**j, max(threshold,0), max(threshold+1,0)):
                assert (t**8 < kappa*(1+age)) == (age > threshold)
    # One look-back segment per marked bin, measured in quarters.
    grids = 0
    for offsets in product(range(8), repeat=5):
        covered = [0]*30
        for i, off in enumerate(offsets):
            end = 4*i+off+4
            for a in range(end-4,end):
                covered[a] += 1
        assert max(covered) <= 4
        grids += 1
    return cases, grids


if __name__ == "__main__":
    if not __debug__:
        raise RuntimeError("This script uses assertions. Run without -O.")
    differential_checks()
    print("SymPy",sp.__version__,"PDE, axis flux, weights, Gaussian and radial integral OK")
    powers()
    print("Window, entrance, record, age exponents and short-time scales OK")
    print("Signed cases and grid placements",finite_checks())
