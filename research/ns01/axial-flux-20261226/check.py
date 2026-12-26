"""Retrospective finite algebra, Fourier, dyadic and window checks. No NS simulation."""
import math
from fractions import Fraction as Q
from random import Random
import sympy as sy

rng = Random(26122680)


def exact():
    r, z = sy.symbols("r z", positive=True)

    def mean(f):
        return sum(2*val*r**i*z**j/(i+2)
                   for (i, j), val in sy.Poly(sy.cancel(f), r, z).terms())

    def integrate_z(f):
        return sum(val*r**i/(j+1)
                   for (i, j), val in sy.Poly(sy.cancel(f), r, z).terms())

    def radial_div(f):
        return f.diff(r)+f/r

    def lap(f):
        return radial_div(f.diff(r))+f.diff(z, 2)

    def norm_grad2(f):
        return f.diff(r)**2+f.diff(z)**2

    def double_div(v, b):
        # rr, rz, zr, zz tensor components in the cylindrical frame.
        return radial_div(radial_div(v*v))+2*radial_div(v*b).diff(z)+(b*b).diff(z, 2)

    m = sy.Function("m")(r, z)
    v, h = -r*m.diff(z)/2, r*m.diff(r)/2
    b = m+h
    assert sy.expand(radial_div(v)+b.diff(z)) == 0
    assert sy.expand(double_div(v, b)-double_div(v, h)) == 0
    assert sy.expand(norm_grad2(b)-norm_grad2(h)-4*h*h/r**2
                     -2*(v*v+h*h).diff(r)/r) == 0
    for i in [1, 2, 3]:
        m = (1+r*r)**i*z**3*(1-z)**3*(1+z)
        v = -r*m.diff(z)/2
        h = r*m.diff(r)/2
        b = m+h
        f = r*(1-r*r)**2*z*(1-z)
        p = (2+r*r+r**4)*(1+2*z-z*z)
        assert sy.expand(mean(b)-m) == 0
        assert sy.expand(mean(b*b)-m*m-mean(h*h)) == 0
        assert sy.expand(integrate_z(v*m*m)) == 0
        vt = lap(v)-v/r**2-v*v.diff(r)-b*v.diff(z)-p.diff(r)+f*f/r
        bt = lap(b)-v*b.diff(r)-b*b.diff(z)-p.diff(z)
        ht = bt-mean(bt)
        g = norm_grad2(v)+v*v/r**2+norm_grad2(h)+4*h*h/r**2
        flux = (v*v+h*h)/2-mean(h*h)+p-mean(p)
        left = r*r*mean(v*vt+h*ht+g-v*f*f/r)/2
        right = r*(-v*flux+v*v.diff(r)+h*h.diff(r))
        assert sy.expand(integrate_z(left-right)) == 0
        diff = r*r*mean(norm_grad2(b)-norm_grad2(h)-4*h*h/r**2)/2
        assert sy.expand(diff-2*(v*v+h*h)) == 0
        assert sy.expand(integrate_z(v*flux)) != 0
    print("General divergence and pressure identities, three full polynomial balances.", sy.__version__)


def fourier():
    x, k = sy.symbols("x k", positive=True)
    assert sy.simplify(2*sy.integrate(k**4/(k**2+x*x)**2, (x, 0, sy.oo))
                       -sy.pi*k/2) == 0
    # Horizontal disk integral of the Newton potential of an axial point.
    # Second axial derivative away from zero; the first-derivative jump is -1.
    disk = (sy.sqrt(k*k+x*x)-x)/2
    smooth = k*k/(2*(x*x+k*k)**sy.Rational(3, 2))
    assert sy.simplify(disk.diff(x, 2)-smooth) == 0
    assert 2*sy.limit(disk.diff(x), x, 0, dir="+") == -1
    assert sy.simplify(2*sy.integrate(smooth, (x, 0, sy.oo))-1) == 0
    for _ in range(480):
        k, xi = 10**rng.uniform(-5, 5), 10**rng.uniform(-5, 5)
        assert k*xi**2/(k*k+xi*xi) <= xi/2*(1+1e-13)
        # Compare the squared vertical and horizontal multiplier bounds.
        a = rng.uniform(.001, .999)
        assert (k*k/(k*k+xi*xi))**2 <= min(1., (k/xi)**4)*(1+1e-12)
        assert (xi*xi/(k*k+xi*xi))**2 <= min(1., (xi/k)**4)*(1+1e-12)
        # Relative size 2^{-j}, tested on both sides of the diagonal.
        j = rng.randint(-90, 90)
        assert min(2.**(-abs(j)), math.sqrt(a))*2.**(abs(j)/2) <= a**.25*(1+1e-13)
    print("Horizontal Fourier integral and disk point-mass checks, 480 multiplier cases.")


def dyadic():
    for _ in range(500):
        theta = 10**rng.uniform(-32, 0)
        target = rng.randint(0, 25)
        little, full, far = 0., 0., 0.
        cut = rng.randint(1, 17)
        for j in range(-160, 166):
            weight = 2**((abs(j)-target)/2)
            gap = abs(j-target)
            assert weight <= 2**(gap/2)*(1+1e-12)
            c = 2**(-gap)
            full += weight*c
            little += weight*min(c, math.sqrt(theta))
            if gap >= cut:
                far += weight*c
        assert full < 6.0
        # Inner/outer signs and both sides of the geometric crossover.
        # Upper constant 4/(1-1/sqrt(2)) < 14.
        assert little <= 14*theta**.25
        assert far <= 7*2**(-cut/2)
        # Solve U <= X + sqrt(U)*Y, then bound the maximal permitted U.
        X, Y = 10**rng.uniform(-9, 9), 10**rng.uniform(-9, 9)
        U = ((Y+math.sqrt(Y*Y+4*X))/2)**2
        assert U <= (2*X+Y**2)*(1+1e-12)
    print("500 two-sided dyadic sums, far tails and storage bounds.")

def temporal():
    # Discrete shifts use all point masses once on average. Coarse total (E, A,
    # P) and tests of both lengths are deterministic surrogate data only.
    total = kept = 0
    for _ in range(420):
        n = rng.randint(210, 460)
        t = rng.randint(3, 9)
        k = rng.randint(0, 3)
        step = t*(1+k)
        eta = 10**rng.uniform(-5, -1)
        b = eta*rng.uniform(.5, 3.)
        K = [rng.random()*.08 for i in range(n+1)]
        D = [rng.uniform(.2, 1.4) for i in range(n)]
        A = [b*b*x*rng.uniform(.3, 1.) for x in D]
        P = [eta**4*rng.uniform(.4, 1.3) for i in range(n)]
        W = [rng.uniform(-.5, 1.5) for i in range(n)]
        errors = [rng.uniform(-.02, .02) for i in range(n)]
        errors[rng.randrange(n)] = rng.choice([-2., 2.])
        starts = [sum(K[i::step]) for i in range(step)]
        i0 = min(range(step), key=starts.__getitem__)
        assert starts[i0] <= math.fsum(K)/step+1e-12
        last, fees, discarded, large, work = i0, 0., 0., 0, 0.
        for i in range(i0, n-step+1, step):
            total += 1
            assert i == last
            last = j = i+step
            d, a, p, w = [sum(q[i:j]) for q in (D, A, P, W)]
            e = K[i]+K[j]+sum(map(abs, errors[i:j]))
            f = d+K[j]-K[i]-sum(errors[i:j])
            fees += e
            if e > d/2 or d < .25*step:
                discarded += d
            elif d > 1.2*step or a > b*b*step or p > 1.12*step*eta**4:
                large += step
            elif w >= .05*step:
                kept += 1
                work += w
                assert d/2 <= f <= 1.5*d
        assert i0+n-last < 2*step
        assert fees <= 2*sum(K)/step+sum(map(abs, errors))+1e-10
        assert discarded <= 2*fees+.25*n
        assert large <= sum(D)/1.2+sum(A)/(b*b)+sum(P)/(1.12*eta**4)
        assert work <= sum(max(0, w) for w in W)+1e-10
    assert 0 < kept < total
    print("420 temporal partitions. Windows, passing the finite tests:", total, kept)


def exponents():
    assert Q(1, 2)*Q(1, 2) == Q(1, 4)
    for _ in range(600):
        eta = 10**rng.uniform(-12, -.5)
        d, beta = 10**rng.uniform(-9, -.5), rng.uniform(.2, 3)
        lam = 10**rng.uniform(-2, 2)/d
        r = d*eta*2**rng.randint(0, 4)
        b, K = eta*math.sqrt(beta), rng.uniform(1, 30)
        ds = lam*K*r*r/eta**4
        g = b**3*ds/r
        assert abs(g/(K*beta**1.5*lam*d*(r/(eta*d)))-1) < 1e-12
        # Unit constants in the storage, pressure and radial cubic estimates.
        U, A, E = ds*(1+g), b*b*ds, ds
        flux = math.sqrt(U/r)*A**.75*E**.25
        assert abs(flux/ds/math.sqrt(g*(1+g))-1) < 1e-12
        pressure = flux*(A/E)**.125
        assert abs(pressure/ds/(b**.25*math.sqrt(g*(1+g)))-1) < 1e-12
        ez = ds/(g*(1+g))**2
        assert abs(math.sqrt(U/r)*A**.75*ez**.25/ds-1) < 1e-12
        assert abs(math.sqrt(r*r*A/ez)/(r*b*g*(1+g))-1) < 1e-12
    print("600 pressure and axial-length power checks.")


def level_pairs():
    # Piecewise linear mean profiles. Use all intervals of regular levels and
    # exact rational lengths to compare the two signed representations.
    positive = 0
    for _ in range(380):
        levels = [0]+[rng.randint(-6, 6) for i in range(16)]+[0]
        length = [rng.randint(1, 6) for i in levels[:-1]]
        read = [rng.randint(-8, 8) for i in length]
        knots = sorted(set(levels))
        diff = [y-x for x, y in zip(levels, levels[1:])]
        s = sum(a*b for a, b in zip(diff, read))
        if s < 0:
            s, read = -s, [-a for a in read]
        positive += int(s > 0)
        energy = sum(Q(a*a, b) for a, b in zip(diff, length))
        total = signed = paid = Q(0)
        for lo, hi in zip(knots, knots[1:]):
            mid = Q(lo+hi, 2)
            crossings = [i for i, a in enumerate(diff)
                         if (levels[i]-mid)*(levels[i+1]-mid) < 0]
            assert len(crossings) % 2 == 0
            for i, j in zip(crossings[::2], crossings[1::2]):
                if diff[i] < 0:
                    i, j = j, i
                assert diff[i] > 0 > diff[j]
                w = Q(diff[i], length[i])-Q(diff[j], length[j])
                gap = read[i]-read[j]
                signed += gap*(hi-lo)
                total += w*(hi-lo)
                paid += max(0, gap)**2*(hi-lo)/w
        assert total == energy and signed == s
        assert paid*energy >= s*s
        assert paid <= sum(b*a*a for a, b in zip(read, length))
        # Single-valued polynomial relations integrate to zero by primitives.
        assert sum(x**3-y**3 for x, y in zip(levels[1:], levels)) == 0
    print("380 exact level pairings. Strict signed tests:", positive)


def order():
    # Two signed cumulative inputs, linearly interpolated within each cell.
    # Measure their first crossing and the loss in initial, gap and late work.
    counts = [0, 0, 0]
    for _ in range(360):
        n, length = 25, 72
        threshold = .18
        pre, gap, late, total, paid = 0., 0., 0., 0., 0.
        for i in range(n):
            ch = rng.randrange(3)
            # Two nonmonotone signals, including windows without a crossing.
            signals = [[rng.randint(-6, 6)/500 for j in range(length)] for q in range(2)]
            if ch < 2:
                signals[ch][rng.randrange(2, 24)] += .46
            spent = [rng.random() for j in range(length)]
            received = [rng.uniform(-1, 1)*math.sqrt(d) for d in spent]
            sums, at, which = [0., 0.], length, 2
            for j in range(length):
                u = [(threshold-sums[q])/signals[q][j]
                     if signals[q][j] > 0 else math.inf for q in range(2)]
                if min(u) <= 1:
                    which = u.index(min(u))
                    at = j+u[which]
                    sums = [sums[q]+u[which]*signals[q][j] for q in range(2)]
                    break
                sums = [sums[q]+signals[q][j] for q in range(2)]
            counts[which] += 1
            assert max(sums) <= threshold+1e-12
            if which < 2:
                assert abs(sums[which]-threshold) < 1e-12
            for j, item in enumerate(received):
                left = min(1., max(0., at-j))
                right = min(1., max(0., j+1-at-4))
                pre += left*item
                gap += (1-left-right)*item
                late += right*item
                paid += left*spent[j]
                total += item
        assert abs(pre+gap+late-total) < 1e-9
        assert pre**2 <= n*length*paid+1e-8
    assert all(counts)

    # Mixed-sign zero-mean axial derivative. The two choices flip cubic work.
    assert Q(1, 3)*2+Q(2, 3)*(-1) == 0
    assert Q(1, 3)*2**3+Q(2, 3)*(-1)**3 == 2
    for _ in range(220):
        eta = 10**rng.uniform(-9, -2)
        r = eta
        span = r*r
        mass = r*eta**(-3)
        spike_time = eta**2*span
        assert abs((mass*spike_time)/(r*r*eta**2*mass)-1) < 1e-12
        amp, width = eta**(-3), eta**2
        assert abs(amp**3*r*width*spike_time/mass-1) < 1e-12
        assert abs((amp/width)**2*r**2*width*spike_time/mass-1) < 1e-12
    print("9000 signed first-crossing windows (axial, radial, neither):", counts)
    print("220 radial scaling checks.")


if __name__ == "__main__":
    exact()
    fourier()
    dyadic()
    temporal()
    exponents()
    level_pairs()
    order()
