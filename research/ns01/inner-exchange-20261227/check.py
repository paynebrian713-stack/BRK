"""Finite checks only. No NS trajectories, compactness or Liouville proof by computation."""
from fractions import Fraction as Q
from random import Random
from math import cos, sin, pi, sqrt, isclose

import sympy as sy

rng = Random(26122701)


def disk():
    r, z = sy.symbols('r z', positive=True)

    def mean(f):
        return sum(2*c*r**i*z**j/(i+2)
                   for (i, j), c in sy.Poly(sy.cancel(f), r, z).terms())

    def int_z(f):
        return sum(c*r**i/(j+1) for (i, j), c in sy.Poly(sy.cancel(f), r, z).terms())

    def lap(f):
        return f.diff(r, 2)+f.diff(r)/r+f.diff(z, 2)

    def grad2(f):
        return f.diff(r)**2+f.diff(z)**2

    nonzero = 0
    for i in (1, 2, 3):
        m = (1+r*r)**i*z**3*(1-z)**3*(1+z)+r**2*z**4*(1-z)**3
        v, h = -r*m.diff(z)/2, r*m.diff(r)/2
        b = m+h
        f = r*(1-r*r)**2*z*(1-z)
        p = (1+2*r**2+r**4)*(z-z**2+2*z**3)
        drop = p-mean(p)
        assert sy.expand(mean(b)-m) == 0
        assert sy.expand(r*r*mean(r*(v.diff(z)-b.diff(r)))/2
                         +r*r*h-r*r*mean(r*v.diff(z))/2) == 0
        q = r*r*mean(h.diff(z)*drop)/2
        assert sy.expand(q-r*r*mean(b.diff(z)*p)/2-r*v*mean(p)) == 0
        vt = lap(v)-v/r**2-v*v.diff(r)-b*v.diff(z)-p.diff(r)+f*f/r
        bt = lap(b)-v*b.diff(r)-b*b.diff(z)-p.diff(z)
        ht = bt-mean(bt)
        left_v = r*r*mean(v*vt+grad2(v)+v**2/r**2-v*f**2/r)/2
        right_v = r*(-v*(v**2/2+drop)+v*v.diff(r))-q
        left_h = r*r*mean(h*ht+grad2(h)+4*h**2/r**2)/2
        right_h = r*(-v*(h*h/2-mean(h*h))+h*h.diff(r))+q
        assert sy.expand(int_z(left_v-right_v)) == 0
        assert sy.expand(int_z(left_h-right_h)) == 0
        assert sy.expand(int_z(v*(h*h/2-mean(h*h)))) != 0
        nonzero += int(sy.expand(int_z(q)) != 0)
    assert nonzero == 3
    print('3 polynomial families, 6 disk balances. Nonzero exchange and transport.')


def powers():
    for _ in range(320):
        d = Q(rng.randrange(1, 125), 17)
        e = Q(1, rng.randrange(2, 60))
        s = d*e
        factor = s*s/d
        jac = s**4*d
        assert (s*factor)**2/jac == e*e/d
        assert (d*factor)**2/jac == s**4/jac == 1/d
        assert factor**4/jac == e**4/d
        assert d**(-2)*s**3*d/(s*factor) == 1
        assert d**(-2)*s**3*d/(s*d) == e**2
        # Original wave vector times s equals the anisotropic one.
        k = [Q(rng.randint(1, 50)) for i in range(3)]
        w = [k[0]/s, k[1]/s, k[2]/d]
        u = [k[0], k[1], k[2]*e]
        for i in range(3):
            for j in range(3):
                assert w[i]*w[j]/sum(a*a for a in w) == u[i]*u[j]/sum(a*a for a in u)
    print('320 exact changes of scale and full pressure symbols.')


def kernels():
    a, x = sy.symbols('a x', positive=True)
    p = sy.Rational(3, 2)
    tail = sy.integrate(x*(a/x)**p, (x, 1, 1/a))+sy.integrate(x**(-2), (x, 1/a, sy.oo))
    assert sy.simplify(tail-3*a+2*a**p) == 0
    assert sy.simplify(sy.integrate(x**(p-8), (x, a, sy.oo))-2*a**(-sy.Rational(11, 2))/11) == 0
    assert sy.integrate(x**(-9), (x, a, sy.oo)) == a**(-8)/8
    n = 60
    w = [(cos(i*pi/(n+1)), 2*sin(i*pi/(n+1))**2/(n+1)) for i in range(1, n+1)]
    assert abs(sum(t for c, t in w)-1) < 1e-14
    assert abs(sum(c*t for c, t in w)) < 1e-14

    def hodge(r, rho, z):
        return .75*z*sum(t/(r*r+rho*rho+z*z-2*r*rho*c)**2.5 for c, t in w)

    for _ in range(600):
        r, rho = 10**rng.uniform(0, 2), rng.uniform(.001, .5)
        z = rng.uniform(-3, 3)*r
        d = 10**rng.uniform(-4, 3)
        val = hodge(r, rho, z)
        assert isclose(val, -hodge(d*r, d*rho, -d*z)*d**4, rel_tol=1e-11)
        ref = .75*z/(r*r+z*z)**2.5
        assert abs(val-ref) < 50*rho**2*abs(z)/(r*r+z*z)**3.5+1e-16
        # Check the power of the time fraction in (12).
        b, ds = 10**rng.uniform(-7, -1), 10**rng.uniform(-6, 6)
        g = b**3*ds/r
        part = rng.random()
        flux = (ds*(1+g))**.75*(b*b*ds)**.75*(r*r*part)**.25/r
        assert isclose(flux/ds, sqrt(g)*(1+g)**.75*part**.25, rel_tol=1e-12)
    print('3 exact radial/tail integrals. 600 angular quadratures and time powers.')


def entropy():
    x, y, t = sy.symbols('x y t')
    g = (x**2+1)*y*t+y**2
    v = -sy.integrate(g.diff(y), x)
    assert sy.expand(v.diff(x)+g.diff(y)) == 0
    f = sy.Function('f')
    def adv(q):
        return q.diff(t)+(v*q).diff(x)+(g*q).diff(y)-q.diff(x, 2)
    assert sy.expand(adv(f(g))-sy.diff(f(y), y).subs(y, g)* adv(g)
                     +sy.diff(f(y), y, 2).subs(y, g)*g.diff(x)**2) == 0
    for _ in range(320):
        k = rng.uniform(.1, 4)
        u = rng.uniform(-15, 15)*k
        assert max(abs(u)-4*k, 0)**2 <= max(abs(u)-2*k, 0)**6/k**4
        m, w, c = rng.random(), rng.random(), rng.random()
        assert w*c*m**(5/6) <= w*c**(1/6)*(c*m)**(5/6)+1e-13
    print('Renormalized chain identity and 320 cutoff checks.')

def selection():
    count = 0
    for _ in range(280):
        v = [rng.randint(2, 32)*2**rng.randint(0, 6) for j in range(110)]
        v[rng.randrange(len(v))] *= 2**9
        x = sum(a*a for a in v)
        n = rng.randrange(3, 25)
        z = cost = high = 0
        for k in range(max(v).bit_length()):
            level = 2**k
            segment = []
            for a in v+[0]:
                if a > level:
                    segment.append(a)
                    continue
                band = [b for b in segment if 2*level < b <= 4*level]
                if band:
                    count += 1
                    zj = sum(b*b for b in band)
                    z += zj
                    scale = zj/(level*len(band))
                    cost += sum(segment)*scale
                    high += sum(b for b in segment if b > n*level)*scale
                segment = []
        assert z <= x and cost <= 32*x and high <= 32*x/n
        # A discrete one-sided maximal check at all endpoints in each strip.
        m = rng.randint(2, 15)
        total = bad = 0
        for i in range(12):
            values = [rng.randrange(8) for j in range(65)]
            values[rng.randrange(len(values))] += 85
            total += sum(values)
            running = lowest = 0
            for h in values:
                running += h-m
                bad += int(running > lowest)
                lowest = min(running, lowest)
        assert m*bad <= total
        # Mass in strips after removing very small readings and thinning.
        masses = [rng.randint(0, 40) for i in range(200)]
        s = sum(masses)
        keep = [j for j, p in enumerate(masses) if 2*p*len(masses) >= s]
        assert 2*sum(masses[i] for i in keep) >= s
        assert 2*40*len(keep) >= s
        gap = rng.randint(2, 10)
        groups = [sorted(j for j in keep if j % gap == i) for i in range(gap)]
        pick = max(groups, key=len)
        assert len(pick)*gap >= len(keep)
        assert all(b-a >= gap for a, b in zip(pick, pick[1:]))
    print('280 dyadic, backward maximal and separation checks. Counted segments:', count)


if __name__ == '__main__':
    print('SymPy', sy.__version__)
    disk()
    powers()
    kernels()
    entropy()
    selection()
