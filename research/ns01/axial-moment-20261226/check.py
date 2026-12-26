"""Retrospective finite checks, not a solver for a singular NS history."""
from fractions import Fraction as Q
from math import exp, pi, log, sqrt
from cmath import exp as cexp
from random import Random
import sympy as s

rng = Random(26122661)


def exact():
    x, z, y, sig = s.symbols("x z y sig", positive=True)

    def integ(p):
        return sum(c*sig**(i+1)*z**j/(i+1)
                   for (i, j), c in s.Poly(s.cancel(p), x, z).terms())

    for n in (1, 2, 3):
        psi = x**2*(1-x*x)**n*z**2*(1-z)**2
        v = s.expand(-psi.diff(z)/x)
        b = s.expand(psi.diff(x)/x)
        F = x**2*(1-x*x)**2*(z+z**2)**2
        omega = v.diff(z)-b.diff(x)
        assert s.expand(v.diff(x)+v/x+b.diff(z)) == 0
        # Instantaneous derivative from the angular vorticity equation.
        wt = (omega.diff(x, 2)+omega.diff(x)/x+omega.diff(z, 2)-omega/x**2
              -v*omega.diff(x)-b*omega.diff(z)+v*omega/x+F.diff(z)/x)
        M = integ(x*x*omega)
        N = integ(x*x*b*omega)
        S = integ(x*F)
        B = (x*x*(omega.diff(x)-v*omega)-x*omega).subs(x, sig)
        J = 2*integ(x*v*omega)
        assert s.expand(integ(x*x*wt)-M.diff(z, 2)-B-J+N.diff(z)-S.diff(z)) == 0
        assert s.expand(J-integ(x*(v*v-b*b)).diff(z)+2*sig*(v*b).subs(x, sig)) == 0
        assert s.expand(((x**3*v).diff(x)+x**3*b.diff(z))/x**3-2*v/x) == 0
        antideriv = s.integrate((v.diff(x)+v/x).subs(z, y), y)
        assert s.expand(b-b.subs(z, y)+antideriv.subs(y, z)-antideriv) == 0
        assert B != 0 and J != 0
    assert s.integrate(x**3, (x, 0, sig)) == sig**4/4
    assert s.integrate(x**(-11), (x, sig, s.oo)) == sig**(-10)/10
    assert s.integrate(sig**4*x**(-s.Rational(3, 2)), (x, sig**2, s.oo)) == 2*sig**3
    print("3 exact moment, internal stress, radial divergence and shear tests.", s.__version__)


def duality():
    # Scalar Fourier modes with time-varying translations. The conjugate
    # propagator must be used, and the axial derivative has the opposite sign.
    for _ in range(450):
        xi = rng.uniform(-4, 4)
        n = rng.randint(6, 20)
        def vec():
            return complex(rng.uniform(-1, 1), rng.uniform(-1, 1))
        source, internal, flux, axial = ([vec() for j in range(n)] for k in range(4))
        prop = [cexp(.04*(-xi**2-1j*xi*rng.uniform(-8, 8))) for j in range(n)]
        data = [vec() for j in range(n+1)]
        init = vec()
        m = [init]
        for j in range(n):
            m.append(prop[j]*m[-1]+flux[j]+internal[j]+1j*xi*(source[j]-axial[j]))
        def dot(a, b):
            return (a*b.conjugate()).real
        direct = sum(dot(a, b) for a, b in zip(m, data))
        test = data[n]
        total = 0.
        for j in reversed(range(n)):
            total += dot(flux[j]+internal[j], test)+dot(axial[j]-source[j], 1j*xi*test)
            test = data[j]+prop[j].conjugate()*test
        total += dot(init, test)
        assert abs(direct-total) < 2e-10

        # Each row is a nonnegative heat step plus a shear phase.
        g = [vec() for _ in range(11)]
        control = list(map(abs, g))
        def heat(arr):
            return [(arr[(i-1) % 11]+2*arr[i]+arr[(i+1) % 11])/4 for i in range(11)]
        for k in range(12):
            phases = [cexp(1j*rng.uniform(-50, 50)) for _ in g]
            g = [z*a for z, a in zip(heat(g), phases)]
            control = heat(control)
            assert all(abs(z) <= c+1e-12 for z, c in zip(g, control))
    print("450 forward/adjoint checks and 5400 discrete heat/shear comparisons.")


def clocks():
    for _ in range(500):
        h = 10**rng.uniform(-8, -1)
        sig = 10**rng.uniform(-8, -1)
        d = sig*rng.uniform(2, 200)
        l = (sig**4/d)**(4/7)
        assert abs(sig**4/d*l**(-7/4)-1) < 1e-11
        tau = rng.uniform(0, 2.5*l)
        avg = max(0., 2*l-max(l, tau))/l
        hat = 1 if tau <= l else max(0., 2-tau/l)
        assert abs(avg-hat) < 1e-13
        eps = rng.uniform(.01, 1)
        R = 2*sig+16*sqrt(h*log(exp(1)/h))
        t = h*eps
        assert (R/2-sig)**2/(4*t) >= 15.99*log(exp(1)/h)
        assert -3*log(t)-(R-sig)**2/(16*t) < log(h)
        # A derivative estimate on the transition annulus.
        assert -2.75*log(t)-(R/2-sig)**2/(4*t) < log(h)
        # One-sided decreasing convolution, including a nonzero early source.
        f = [rng.random()*4 for _ in range(35)]
        step = rng.uniform(.01, 3)
        k = [step if i == 0 else step*min(1., (step*i)**(-1.5)) for i in range(len(f))]
        assert sum(k) <= step+3
        assert sum(a*b for a, b in zip(k, f)) <= sum(k)*max(
            sum(f[:i])/i for i in range(1, len(f)+1))+1e-10
    a = Q(8, 5)
    assert 2+a/4 == 4-a == Q(12, 5)
    assert 2*(2+a/4) == Q(24, 5)
    print("500 averaged clocks, Gaussian tails and past averages. Powers 8/5 and 24/5.")


def overlap():
    total = early = shifted = 0
    for _ in range(320):
        vals = [1]+[rng.randint(1, 2**rng.randint(2, 11)) for i in range(80)]
        en = [rng.random()*10 for _ in vals]
        X = sum(v*v for v in vals)
        Y = sum(v*e for v, e in zip(vals, en))
        past = [max(sum(map(sqrt, vals[j:i+1]))/(i+1-j) for j in range(i+1))
                for i in range(len(vals))]
        weights = [0]*len(vals)
        ew = weights[:]
        sw = weights[:]
        theta = rng.uniform(.03, .8)
        square = heap = qsum = short = old = 0.
        for j in range(12):
            lam = 2**j
            start = None
            for end, v in enumerate(vals+[0]):
                if v > lam:
                    if start is None:
                        start = end
                    continue
                if start is None:
                    continue
                J = range(start, end)
                start = None
                band = [i for i in J if 2*lam < vals[i] <= 4*lam]
                if not band:
                    continue
                total += 1
                ell = len(band)
                Z = sum(vals[i]**2 for i in band)
                stop = rng.choice(band)+1
                h = int(theta*ell)
                q = sum(vals[i] for i in J)/(lam*ell)
                qsum += Z*q
                for i in J:
                    weights[i] += lam
                for i in range(J.start, stop):
                    heap += Z/lam/ell*sqrt(vals[i])*past[i]
                    if i < J.start+h:
                        early += 1
                        ew[i] += lam
                        square += lam*lam
                        short += lam*sqrt(vals[i]*en[i])
                    else:
                        if h:
                            shifted += 1
                        assert i-h in J
                        sw[i-h] += lam
                        old += lam*sqrt(vals[i]*en[i-h])
        assert all(max(w, e, u) <= 2*v for w, e, u, v in zip(weights, ew, sw, vals))
        assert sum(a*a for a in ew) <= 4*square <= theta*X+1e-9
        assert qsum <= 32*X
        assert heap <= 32*sum(v**1.5*m for v, m in zip(vals, past))+1e-8
        assert short <= theta**.25*sqrt(2*X*Y)
        assert old <= 2*sqrt(X*Y)
    assert min(early, shifted) > 0
    print("320 synthetic histories. Components, early cells, shifted late cells:", total, early, shifted)


def energy_windows():
    long_count = short_count = 0
    for _ in range(800):
        eta = 10**rng.uniform(-6, -1)
        k = eta**(-rng.uniform(0., .4))
        theta = k*eta**2
        ell = 10**rng.uniform(-5, 1)
        h = theta*ell
        assert k*theta**.25 <= 1+1e-13
        assert abs(eta**4/h*ell/(eta**2/k)-1) < 1e-12
        ratio = 10**rng.uniform(-1, 3)
        u = ratio*h
        end = min(u, max(h, u-h))
        assert min(u, h) <= end and max(0., u-h) <= end
        if u >= 2*h:
            long_count += 1
            assert end == u-h
        else:
            short_count += 1
        # Test the single-period inequality with constants scaled to one.
        delta = rng.uniform(.01, 1)
        gamma = rng.uniform(.02, 2)
        q = rng.uniform(2., 128/delta)
        qe = min(q, rng.random()*128*sqrt(theta)/delta)
        e = (gamma/4/(eta**2*(sqrt(qe)+sqrt(q)/k)))**2
        floor = gamma**2*delta*k**2*eta**(-4)/8192
        assert e >= floor*(1-1e-12)
        # Accumulated K' <= V-Y, allowing extra dissipation and input after end.
        tail = rng.random()*q
        y0, y1 = e+rng.random(), rng.random()
        extra = rng.random()
        drop0 = y0-(q-tail)+extra
        drop1 = drop0+y1-tail
        assert min(drop0, drop1) >= e-q-1e-10*max(1., e)
    assert long_count and short_count
    print("800 energy windows. Long and short:", long_count, short_count)


if __name__ == "__main__":
    exact()
    duality()
    clocks()
    overlap()
    energy_windows()
