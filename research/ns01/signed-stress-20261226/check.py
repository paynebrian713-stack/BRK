"""Retrospective finite checks for NS-01. No singular-history simulation."""
from math import exp, sqrt, log, fsum
from random import Random
from fractions import Fraction as Q
import sympy as sp

rng = Random(26122679)


def exact():
    r, z, t, s = sp.symbols("r z t s", positive=True)
    x = (r, z)
    v, b, p, f, psi = [sp.Function(n)(r, z, t) for n in "vbpfh"]
    n = 2*psi+r*psi.diff(r)
    m = r*psi.diff(z)
    om = v.diff(z)-b.diff(r)
    ar = v*v.diff(r)+b*v.diff(z)
    az = v*b.diff(r)+b*b.diff(z)
    k = (v*v+b*b)/2

    def lap(g, dim):
        return g.diff(r, 2)+(dim-1)*g.diff(r)/r

    assert sp.expand(n.diff(z)-(r*m).diff(r)/r) == 0
    assert sp.expand(r*(om*(v*n+b*m)+az*n-ar*m)
                     -(r*k*n).diff(z)+(r*k*m).diff(r)) == 0
    assert sp.expand(lap(n, 2)-2*lap(psi, 4)-r*lap(psi, 4).diff(r)) == 0
    div = v.diff(r)+v/r+b.diff(z)
    g = sum(a.diff(i)**2 for i in x for a in (v, b))+v**2/r**2
    vt = lap(v, 2)+v.diff(z, 2)-v/r**2+f**2/r-ar-p.diff(r)
    bt = lap(b, 2)+b.diff(z, 2)-az-p.diff(z)
    balance = v*vt+b*bt+(r*(k+p)*v).diff(r)/r+((k+p)*b).diff(z)
    balance -= lap(k, 2)+k.diff(z, 2)+v*f**2/r-g+(k+p)*div
    assert sp.expand(balance) == 0
    assert sp.expand((r*v*b).diff(r)/r+(b*b).diff(z)-az-b*div) == 0

    g1, g2 = s*s/4-r*r/8, s**4/(8*r*r)
    for k0 in [0, 1]:
        assert sp.simplify((g1-g2).diff(r, k0).subs(r, s)) == 0
    assert lap(g1, 4) == -1 and sp.simplify(lap(g2, 4)) == 0
    assert sp.expand(2*g1+r*g1.diff(r)-(s*s-r*r)/2) == 0
    assert sp.expand(2*g2+r*g2.diff(r)) == 0
    j = r*(1-r*r/4)
    b0 = sp.expand(j.diff(r)+j/r)
    assert b0 == 2-r**2
    a0 = sp.expand(b0**2-j*b0.diff(r))
    assert a0 == 4-2*r**2+r**4/2

    def avg(poly):
        return sp.integrate(poly, (r, 0, 1))

    assert avg(r*r*b0.diff(r)) == -sp.Rational(1, 2)
    assert avg(r*r*j) == sp.Rational(5, 24)
    assert avg(r*(1-r*r)*a0)/4 == sp.Rational(41, 192)
    assert avg((-r*r*j*b0+r*(1-r*r)*b0**2)/2) == sp.Rational(41, 192)
    print("Stress, pressure-work balance, heat operators, radial potential and slice coefficients.", sp.__version__)


def heat(t, y):
    # Gaussian radial integral expanded in Poisson weights.
    # The radial Gamma CDF of integer shape n is the Poisson tail from n.
    b, u = 1/(4*t), y*y/(4*t)
    probs = [exp(-b)]
    for i in range(1, 155):
        probs.append(probs[-1]*b/i)
    tail = [0.]*(len(probs)+1)
    for i in reversed(range(len(probs))):
        tail[i] = tail[i+1]+probs[i]
    pu, H, dH, W = exp(-u), 0., 0., 0.
    for k0 in range(149):
        H += pu*tail[k0+2]
        dH -= pu*probs[k0+2]
        W += pu*(tail[k0+1]-(k0+1)*tail[k0+2]/b)/2
        pu *= u/(k0+1)
    return 2*(H+u*dH), W


def delays():
    worst = 0.
    for _ in range(360):
        t = 10**rng.uniform(-1.6, .65)
        y = rng.uniform(0, 2.1)
        dt = t*1e-5
        n, w = heat(t, y)
        wn = (heat(t+dt, y)[1]-heat(t-dt, y)[1])/(2*dt)
        dy = 2e-5
        # Independent numerical radial derivative of the 2D heat profile.
        wp, wm = heat(t, y+dy)[1], heat(t, y-dy)[1]
        lap = (wp+wm-2*w)/dy**2+(wp-wm)/(2*dy*y)
        assert -1e-14 < w < .5000001 and abs(n+lap) < 3e-5
        worst = max(worst, abs(n+wn))
    assert worst < 1e-7
    # For a linear a(t-tau), test both signs at the finite-time boundary.
    for y in (.2, .65, 1.15, 1.8):
        left, right = .025, .95
        a, slope = .8, 1.3
        h = (right-left)/800
        val = 0.
        for i in range(801):
            t = left+i*h
            n, w = heat(t, y)
            val += (1 if i in (0, 800) else (4 if i % 2 else 2))*(-(a-slope*t)*n-slope*w)
        boundary = (a-slope*right)*heat(right, y)[1]-(a-slope*left)*heat(left, y)[1]
        assert abs(val*h/3-boundary) < 3e-7
    assert Q(3, 4)*2 == Q(3, 2)
    print("360 radial heat tests, maximum time-derivative error %.2g. Four signed lag integrals." % worst)


def thresholds():
    for _ in range(640):
        sig = 10**rng.uniform(-4, -.3)
        e = 10**rng.uniform(-2, 9)
        z = e*rng.uniform(.001, 1.)
        a, b = sig**4*e, sig**2*z
        if z <= sig**2*e:
            assert sig*sqrt(z) <= (a*b)**.25+1e-12
        else:
            assert sqrt(a) <= (a*b)**.25+1e-12
        eps = rng.uniform(.001, 1.)
        chi = rng.uniform(0, 20)
        demand = eps**.75*sqrt(a*b)+eps*sqrt(a*(a+chi))
        assert (b >= demand**2/(4*a*eps**1.5)-1e-10
                or a+chi >= demand**2/(4*a*eps**2)-1e-10)
        assert abs(sig**3*sqrt(z*e)-sqrt(a*b)) < 1e-7
        assert abs(sig**4*z-sig**2*b) < 1e-7
        # Spatial and temporal powers for a thin jump layer.
        assert abs(sig**4*sqrt(e*(e+chi/sig**4))-sqrt(a*(a+chi))) < 1e-7
    print("640 radius, trace and short-lag power tests.")

def overlap():
    components = 0
    for _ in range(270):
        vals = [1]+[10**rng.uniform(.05, 3) for i in range(72)]
        x = sum(a*a for a in vals)
        cutoff = rng.uniform(5, 80)
        heap = full = 0.
        for j in range(11):
            lam = 2**j
            arr = []
            for v in vals+[0]:
                if v > lam:
                    arr.append(v)
                    continue
                z = sum(w*w for w in arr if 2*lam < w <= 4*lam)
                ell = sum(2*lam < w <= 4*lam for w in arr)
                if ell:
                    components += 1
                    heap += z*sum(w for w in arr if w > cutoff*lam)/(lam*ell)
                    full += z
                arr = []
        assert heap <= 32*x/cutoff+1e-7
        assert full <= x+1e-7
    print("270 weighted level histories and", components, "active components.")


def radial_flux():
    for _ in range(320):
        # Piecewise linear profiles in x=log(r/sigma). Each row is one time.
        data = [[rng.uniform(-2, 2) for i in range(3)] for t in range(5)]
        g0 = sum(v*v for row in data for v in row)
        steps = 80
        absflux = deriv = shift = 0.
        badlog = 0.
        limit = rng.uniform(.3, 6)
        for i in range(steps):
            vals = [(v, rng.uniform(-.45, .45)) for row in data for v in row]
            # x in [i,i+1]. Bound integral |u*u'| by triangle inequality.
            deriv += sum(d*d for v, d in vals)
            if i:
                pay = sum(abs(v*d)+d*d/2 for v, d in vals)
                absflux += pay/i
                if pay > limit:
                    badlog += log((i+1)/i)
            data = [[v+d for v, d in vals[j:j+3]] for j in range(0, len(vals), 3)]
            shift = sum(v*v for row in data for v in row)
            assert sqrt(shift) <= sqrt(g0)+sqrt(deriv*(i+1))+1e-9
        assert badlog*limit <= absflux+1e-9
        # 1/i <= 2/x and integral u^2/x^2 <= 2g0 + 8 integral u'^2.
        assert absflux <= 2*sqrt(deriv*(2*g0+8*deriv))+deriv+1e-8
        xmax = rng.uniform(5, 95)
        n = rng.randint(35, 120)
        dx = (xmax-1)/n
        good = [rng.random() > .3 for i in range(n)]
        lost = sum(log((1+(i+1)*dx)/(1+i*dx)) for i in range(n) if not good[i])
        assert sum(good)*dx >= exp(-lost)*xmax-1-1e-8
        # Local signed pressure plus kinetic flux, with unit cost threshold.
        speed = [rng.uniform(.1, 3) for j in range(n)]
        head = [rng.uniform(1, 2)/s if keep else -1. for s, keep in zip(speed, good)]
        work = dx*sum(u*p for u, p, ok in zip(speed, head, good) if ok)
        assert work >= dx*sum(good)-1e-10
        assert work**2 <= dx**2*sum(v*v for v in speed)*sum(h*h for h in head)+1e-8
    print("320 radial trace, log-measure and signed spatial flux comparisons.")


def partitions():
    total = kept = rejected = 0
    for _ in range(420):
        n, step = rng.randint(180, 480), rng.randint(4, 17)
        K = [rng.random()*.04 for j in range(n+1)]
        D = [rng.random()**2+.012 for j in range(n)]
        vis = [rng.uniform(-.005, .005) for j in range(n)]
        rot = [rng.uniform(-.006, .006) for j in range(n)]
        pressure = [rng.uniform(-.004, .004) for j in range(n)]
        vis[rng.randrange(n)] = rng.choice((-3., 3.))
        parts = [sum(K[i::step]) for i in range(step)]
        offset = min(range(step), key=parts.__getitem__)
        assert parts[offset] <= fsum(K)/step+1e-12
        endpoint = err = bad = 0.
        end = offset
        for i in range(offset, n-step+1, step):
            j = i+step
            assert i == end
            end = j
            d = sum(D[i:j])
            extra = (vis[i:j]+rot[i:j]+pressure[i:j])
            e = K[i]+K[j]+sum(map(abs, extra))
            inward = K[j]-K[i]+d-sum(extra)
            assert abs(inward-d) <= e+1e-12
            endpoint += K[i]+K[j]
            err += e
            total += 1
            if e <= d/2:
                assert d/2 <= inward <= 1.5*d
                kept += 1
            else:
                rejected += 1
                bad += d
        assert offset+n-end <= 2*step
        assert endpoint <= 2*parts[offset]+1e-12
        assert bad <= 2*err
    assert kept and rejected
    print("420 discrete grid shifts. Total, passing, excess-error windows:", total, kept, rejected)


if __name__ == "__main__":
    exact()
    delays()
    thresholds()
    overlap()
    radial_flux()
    partitions()
