"""Retrospective checks for the annular Hodge estimates, not a PDE simulation."""
from math import exp, sqrt, sin, cos, pi, log
from fractions import Fraction as Q
from random import Random
import sympy as s

rng = Random(26122653)


def exact():
    r, p, h, t, d = s.symbols("r p h t d", positive=True)
    u = s.symbols("u", real=True)
    kernel = 3*t*(r*r+t*t+p*p-2*r*p*u)**(-s.Rational(5, 2))/4
    base = 3*t*(r*r+t*t)**(-s.Rational(5, 2))/4
    assert s.simplify(kernel.subs(p, 0)-base) == 0
    assert s.diff(kernel, p).subs({p: 0, u: 0}) == 0
    second = s.expand(s.simplify(kernel.diff(p, 2).subs(p, 0)/(2*base)))
    averaged = second.subs(u**2, s.Rational(1, 4))
    target = (-s.Rational(5, 2)+35*r*r/(8*(r*r+t*t)))/(r*r+t*t)
    assert s.simplify(averaged-target) == 0
    assert s.integrate(2*t*(h*h+t*t)**(-s.Rational(5, 2)), (t, 0, s.oo)) == 2/(3*h**3)
    assert s.integrate(2*(h*h+t*t)**(-s.Rational(3, 2)), (t, 0, s.oo)) == 2/h**2
    assert s.integrate(4*r**(-5), (r, d, s.oo)) == d**(-4)
    assert s.integrate(r**(-7), (r, d, s.oo)) == 1/(6*d**6)
    assert s.integrate(r**3, (r, 0, d)) == d**4/4
    b = (1-r)**2*r**2
    assert s.integrate(-r*r*b.diff(r), (r, 0, d)) == (
        2*s.integrate(r*b, (r, 0, d))-d**2*b.subs(r, d)).expand()
    print("Exact first two kernel coefficients, integral constants and signed moment.", s.__version__)


angles = [(cos(j*pi/49), 2*sin(j*pi/49)**2/49) for j in range(1, 49)]


def kernel(r, p, tau):
    den = r*r+p*p+tau*tau
    return .75*tau*sum(w/(den-2*r*p*x)**2.5 for x, w in angles)


def signed_quadrature():
    assert abs(sum(w*x*x for x, w in angles)-.25) < 1e-13
    for _ in range(380):
        r = rng.uniform(.3, 4.)
        p = r*rng.uniform(.01, .5)
        tau = r*rng.uniform(.05, 4.)
        k = kernel(r, p, tau)
        assert k > 0 and abs(k+kernel(r, p, -tau)) < 1e-12*k
        v = kernel(r, p/32, tau)
        j = kernel(r, p/64, tau)
        base = .75*tau*(r*r+tau*tau)**(-2.5)
        assert abs((4*j-v)/3-base) <= 1e-6*base
        left, right = rng.random(), rng.random()
        assert abs(-kernel(r, p, -tau)*left-k*right-k*(left-right)) < 1e-11*k
    # Positive inner source above receiver; even reflection cancels.
    def sample(eta):
        return -eta**2*sum(x*x*kernel(r, eta*x, z-a)
                            for x in (.38, .5, .61) for r in (1.2, 1.5, 1.8)
                            for z in (-.75, -.2) for a in (2.16, 2.87))
    lead = -sum(x*x*kernel(r, 0., z-a)
                for x in (.38, .5, .61) for r in (1.2, 1.5, 1.8)
                for z in (-.75, -.2) for a in (2.16, 2.87))
    for n in range(1, 12):
        e = .5**n
        val = sample(e)
        assert val > 0 and abs(val-lead*e**2) < lead*e**4
        assert abs(sample(e/2)/val-.25) < .05*e*e
    print("380 angular cases. 11 signed inner-radius samples, leading coefficient", round(lead, 7))


def log_maps():
    # Exact interval masses of a one-sided exponential on a log grid.
    for p in (1, 2):
        for _ in range(120):
            step = rng.uniform(.01, .4)
            f = [rng.uniform(-2, 2) for _ in range(63)]
            for arr in (f, f[::-1]):
                z, out = 0., []
                for val in arr:
                    z = z*exp(-p*step)+val*(1-exp(-p*step))/p
                    out.append(z)
                assert sum(v*v for v in out) <= sum(v*v for v in arr)/p**2+1e-11
    for _ in range(500):
        h = 10**rng.uniform(-7, -1)
        r = h*rng.uniform(.002, 1)
        delta = h*rng.uniform(2., 10.)
        x, y = r*r/(2*h), 2*h*h/r
        assert x <= r/2 and min(delta, y) >= 2*r
        assert abs(4*x*x/r**4*h*h-1) < 1e-12
        assert abs(2*h*h/(r*y)-1) < 1e-12
    print("480 log convolution and 500 source window checks.")


def charges():
    total = early = repeated = 0
    for _ in range(330):
        v = [1]+[rng.randint(1, 2**rng.randint(3, 13)) for i in range(82)]
        Y = [rng.random()*5 for x in v]
        weights = [0.]*len(v)
        tag = [0]*len(v)
        K = sum(x*x for x in v)
        I = sum(x*sqrt(y) for x, y in zip(v, Y))
        VC = sum(x*y for x, y in zip(v, Y))
        ZQ = ER = WG = HY = Zinv = Zsum = 0.
        for j in range(14):
            lam = 2**j
            start = None
            for end, val in enumerate(v+[0]):
                if val > lam:
                    if start is None:
                        start = end
                    continue
                if start is None:
                    continue
                J = range(start, end)
                start = None
                band = [i for i in J if 2*lam < v[i] <= 4*lam]
                if not band:
                    continue
                total += 1
                if J.stop == len(v):
                    early += 1
                for i in band:
                    tag[i] += 1
                Z = sum(v[i]**2 for i in band)
                q = sum(v[i] for i in J)/(lam*len(band))
                assert q > 2 and Z <= 16*lam**2*len(band)
                ZQ += Z*q
                Zinv += Z/q
                Zsum += Z
                ER += Z*sqrt(q*(q+37))
                u = rng.choice(band)
                HY += lam*sum(Y[i] for i in range(J.start, u+1))
                for i in J:
                    weights[i] += lam/v[i]
                WG += Z*sum(sqrt(v[i]*Y[i]) for i in J)/(lam*sqrt(lam)*len(band))
        assert tag == [int(x > 2) for x in v]
        assert max(weights) <= 2
        if max(weights) > 1:
            repeated += 1
        assert ZQ <= 32*K and HY <= 2*VC
        assert ER <= 32*K+sqrt(37*32)*K
        assert Zsum**2 <= Zinv*ZQ*(1+1e-11)
        assert WG <= 16*I/(1-1/sqrt(2))
    assert min(repeated, early) > 0
    print("330 histories, active components, terminal components, overlaps:", total, early, repeated)


def energy():
    # Same skew transport for two linear responses. Backward Euler adds a nonnegative term.
    for _ in range(450):
        y = (rng.uniform(-4, 4), rng.uniform(-4, 4))
        old, new = y, (0., 0.)
        norm2 = lambda w: sum(x*x for x in w)
        initial = norm2(y)
        e, e1, forcing = 0., 0., 0.
        for i in range(25):
            dt = rng.uniform(.002, .4)
            a, b = 1+dt, dt*rng.uniform(-6, 6)
            f = (rng.uniform(-5, 5), rng.uniform(-5, 5))
            def advance(w, f):
                x, z = w[0]+dt*f[0], w[1]+dt*f[1]
                return ((a*x+b*z)/(a*a+b*b), (a*z-b*x)/(a*a+b*b))
            old, new, y = advance(old, (0., 0.)), advance(new, f), advance(y, f)
            assert max(abs(o+n-u) for o, n, u in zip(old, new, y)) < 1e-11
            e += dt*norm2(y)
            e1 += dt*norm2(new)
            forcing += dt*norm2(f)
            assert norm2(y)+e <= initial+forcing+1e-10
            assert norm2(new)+e1 <= forcing+1e-10
    assert Q(1, 6) == 1-Q(2, 3)-4*Q(1, 24)
    assert Q(1, 2) == Q(2, 3)+Q(5, 6)-1
    assert Q(1, 4) == 1-2*Q(3, 8)
    print("450 two-response checks and time exponents.")


if __name__ == "__main__":
    exact()
    signed_quadrature()
    log_maps()
    charges()
    energy()
