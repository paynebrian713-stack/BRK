"""Retrospective finite checks. No Navier-Stokes solution or PDE proof is certified."""
from math import exp, expm1, fsum, isclose, log, log1p, pi, sqrt
from random import Random
import sympy as sp

if not __debug__:
    raise RuntimeError("Use Python without -O")
rng = Random(261228)


def near(a, b):
    return isclose(a, b, rel_tol=2e-9, abs_tol=5e-11)


def symbols():
    r, z, l = sp.symbols("r z l", positive=True)
    g, v, b = [sp.Function(i)(r, z) for i in ("g", "v", "b")]
    lap = lambda f, n: f.diff(r, 2)+n*f.diff(r)/r+f.diff(z, 2)
    assert sp.simplify(lap(r*g, 1)-g/r-r*lap(g, 3)) == 0
    div = v.diff(r)+v/r+b.diff(z)
    # curl(B x omega e_theta), omega = r*g.
    curl = (-b*r*g).diff(z)-(v*r*g).diff(r)
    assert sp.simplify(curl+r*(v*g.diff(r)+b*g.diff(z))+r*g*div) == 0
    k = (1-sp.exp(-r*r/(2*l)))/r**2
    assert sp.simplify(k.diff(l)-lap(k, 3)/2) == 0
    f = sp.exp(-z*z/(4*l))/l**sp.Rational(5, 2)
    assert sp.simplify(f.diff(z, 2)-f*(z*z-2*l)/(4*l*l)) == 0
    R, V, D, L = sp.symbols("R V D L", positive=True)
    H = sp.Rational(8, 3)*R*L**sp.Rational(3, 4)*sp.sqrt(V*D)
    ratio = 2*H*(V*D)/(V*D)
    assert sp.simplify(ratio-sp.Rational(16, 3)*R*(L*D)**sp.Rational(3, 4)
                       *sp.sqrt(V)/D**sp.Rational(1, 4)) == 0
    print("Axis heat, angular curl, radial average, negative band and normalization.", sp.__version__)


def pairings():
    pos = neg = changed = 0
    for _ in range(480):
        records = []
        for j in range(12):
            p = [rng.random() for i in range(7)]
            p = [a/sum(p) for a in p]
            f = [5*rng.random() for a in p]
            dz = [rng.uniform(-2, 2) for a in p]
            past = [rng.uniform(-3, 3) for a in p]
            mean = lambda a: sum(x*y for x, y in zip(a, p))
            rms = sqrt(mean([x*x for x in f]))
            dr = mean([x*y for x, y in zip(f, dz)])/rms
            assert dr**2 <= mean([x*x for x in dz])+1e-13
            assert (mean(dz)-dr)**2 <= 2*(1-mean(f)/rms)*mean([x*x for x in dz])+1e-13
            l = 10**rng.uniform(-2, 2)
            r = rng.uniform(.1, 4)
            k = -expm1(-r*r/(2*l))/(r*r)
            assert 1/(r*r+2*l) <= k <= 1/(2*l)
            trans = rng.uniform(-3, 3)*k
            X = k*dr
            errors = [k*(mean(dz)-dr), k*(mean(past)-mean(dz)), trans]
            q = k*mean(past)+trans
            assert near(X+sum(errors), q)
            weight = min(.6, l)*rms*rng.random()
            records.append((weight, X, sum(errors), q, errors))
        raw = -2*sum(w*x*q for w, x, e, q, es in records)
        square = sum(w*(e*e/2-2*(x+e/2)**2) for w, x, e, q, es in records)
        assert near(raw, square)
        assert raw <= .5*sum(w*e*e for w, x, e, q, es in records)+1e-10
        pos += raw > 0
        neg += raw < 0
        changed += not near(sum(w*e*e for w, x, e, q, es in records),
                            sum(w*sum(i*i for i in es) for w, x, e, q, es in records))
    assert pos and neg and changed
    print("480 paired projections. Positive, negative, nonzero cross effects:", pos, neg, changed)


def angles_and_time():
    for _ in range(1200):
        l = 10**rng.uniform(-6, 6)
        a = 10**rng.uniform(-5, 5)
        L = 10**rng.uniform(-4, 4)
        assert a*a*exp(-l*a*a) <= 1/(exp(1)*l)*(1+1e-14)
        assert near(L**.75/.75+4*L*L**(-.25), 16/3*L**.75)
        z = 10**rng.uniform(-7, 7)
        r = sqrt(1+z)
        cap_area = z*r*log1p(1/z)+2*z/(r+1)
        assert cap_area <= 3*sqrt(z)+1e-13
        assert 2*z/(r+1) <= z
        # (13)-(15), nonnegative deficit kept only once.
        A, loss = rng.random(), rng.random()
        D = rng.random()*4
        Q = D*rng.random()
        P, F = (rng.uniform(-2, 4) for _ in range(2))
        b, c = P-D/4, F-Q/4
        neg = max(-b, 0)+max(-c, 0)+(D-Q)/4
        net = P+F-A-.75*D
        assert near(net, max(b, 0)+max(c, 0)-neg-A-.25*D)
        assert 6*loss*sqrt(D)-D/4 <= 36*loss**2+1e-12
    assert near(4*pi*pi*2/(2*pi)**2.5, sqrt(2/pi))
    print("1200 heat factors, tail envelopes and prefix budgets.")

def pulses():
    # s = delta*x^2 removes the integrable singularity in the lag.
    # Bound the actual varying background above/below by its endpoint values.
    def main_term(n, steps, upper, short):
        delta = 4.**(-n)
        Z = 1/delta+exp(-(n+(0 if upper else delta))/2)
        end = sqrt(min(1., log1p(1/Z)/delta)) if short else 1.
        def term(x):
            s = delta*x*x
            h = -expm1(-s)
            K = min(exp(-s)/h**1.5, Z/sqrt(h))
            return 7/8*delta**1.5*(1-x*x)*2*x*K
        return end*fsum(term(end*(i+.5)/steps) for i in range(steps))/steps
    for n in [1, 3, 6, 10, 20, 40]:
        a, b = (main_term(n, 4096, up, False) for up in [False, True])
        d, e = (main_term(n, 4096, up, True) for up in [False, True])
        assert min(a, b, d, e) > 1.
        assert d <= a+1e-7 and e <= b+1e-7
        assert max(abs(x-7/6) for x in (a, b, d, e)) < 4.**(-n)+1e-7
        assert abs(a-main_term(n, 2048, False, False)) < 2e-6
        print("n, same pulse, short part:", n, round(a, 8), round(d, 8))
    assert sqrt(2)-1 > 3/8 and 1/8 < 1/6 < 3/8
    assert 4*(1/6) < 3/4 and 2/3*4*(1/6) < 1
    assert near(7/8*4/3-1, 1/6)


def prior():
    for _ in range(900):
        M = rng.random()*4
        D = 2*(1+M)**1.5
        lp = rng.uniform(-5, 30)
        H = rng.uniform(-5, 30)
        if lp >= D:
            H = min(H, D)
        assert (max(0., min(lp, H))/2)**(2/3) <= 1+M+1e-12
        # Exact lower comparison for y' = C y^3, integrated backwards.
        lag = 10**rng.uniform(-7, 0)
        gap = 10**rng.uniform(0, 5)*lag
        cb, ce = rng.uniform(.1, 2), rng.uniform(.1, 2)
        floor = 1/sqrt(lag/ce**2+2*cb*gap)
        b = 1/sqrt(ce**(-2)+2*cb)
        assert floor+1e-10 >= b/sqrt(gap)
        assert near(log(gap/lag), log(gap)-log(lag))
    for n in range(1, 121):
        w = exp(-(1+log(4))*n)
        assert w < exp(-2*n) < exp(-1.5*n) < exp(-4*n/3)
        for alpha in (1.5, 1.75, 2):
            R = exp(-alpha*n)
            assert .5*log(R/w) >= .5*(log(4)-1)*n-1e-12
            assert log(sqrt(R))+2*n/3 <= -n/12+1e-12
        assert near(n**(4/3)*n/2, n**(7/3)/2)
    print("900 backward comparisons, 120 precursor scales and exponents.")


if __name__ == "__main__":
    symbols()
    pairings()
    angles_and_time()
    pulses()
    prior()
