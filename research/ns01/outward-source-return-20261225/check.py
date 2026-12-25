"""Retrospective algebra and finite model checks. No PDE or singularity simulation."""
from fractions import Fraction as F
from itertools import product
import sympy as sp
import mpmath as mp


def identities():
    r, z, h, k, Q, p, v, w = sp.symbols("r z h k Q p v w", positive=True)
    I, ell, L, y, q = sp.symbols("I ell L y q", real=True)
    b = sp.Function("b")(r, z)
    c = sp.Function("c")(r, z)
    f = sp.Function("f")(r, z)
    g = sp.Function("g")(r, z)
    dr = lambda u: sp.diff(u, r)
    dz = lambda u: sp.diff(u, z)
    lap = lambda u, n: dr(dr(u)) + n*dr(u)/r + dz(dz(u))
    adv = lambda u: b*dr(u) + c*dz(u)
    adj = lambda u: lap(u, -1) + adv(u)
    # Physical radial flux and five-dimensional lift.
    assert sp.simplify(r*(g*lap(f, 3)-f*lap(g,-1)) -
        dr(r*(g*dr(f)-f*dr(g))+2*f*g) - dz(r*(g*dz(f)-f*dz(g)))) == 0
    assert sp.simplify(adj(r*r*f) - r*r*(lap(f,3)+adv(f)+2*b*f/r)) == 0
    assert sp.simplify(adj(r*f)/r-lap(f,1)-adv(f)-(b/r-1/r**2)*f) == 0
    assert sp.simplify(lap(sp.log(r),1)) == 0
    assert sp.simplify(dr(r*(-2*q/r))) == 0
    # Actual signed source on the active side of the cap.
    assert sp.simplify(dz(f*f/r**2-L)-sp.sqrt(v)/r**2*dz(f*f/sp.sqrt(v))) == 0
    assert sp.simplify(sp.integrate(r**-7,(r,h,sp.oo))-h**-6/6) == 0
    # Exponential tilt, completing the square and the last speed threshold.
    tilt = q*(I-ell)-q*q*Q
    D = I-ell-2*Q
    assert sp.expand(tilt.subs(q,1)+ell-I+Q) == 0
    assert sp.simplify(ell-D**2/(4*(1+Q))
                     -(I-Q+1-(I-ell+2)**2/(4*(1+Q)))) == 0
    assert sp.expand(tilt.subs(q,1+y)-y*y - (I-ell-Q + D*y-(1+Q)*y*y)) == 0
    assert sp.simplify(sp.integrate(h*sp.exp(-(1+Q)*h),(h,0,sp.oo))-(1+Q)**-2) == 0
    assert sp.simplify(w/(4*p)-(sp.sqrt(Q*w)-p*Q)
               -(sp.sqrt(w)-2*p*sp.sqrt(Q))**2/(4*p)) == 0
    # The age cutoff D=L^3, eta=kappa^(1/3) L, and normalized terminal factor.
    assert sp.simplify(k*(k**F(1,3)*h)**(-3)*h**F(3,2)-h**(-F(3,2))) == 0
    assert sp.simplify(k**2*h**2*(1/h**3)/k**2-1/h) == 0
    assert sp.simplify(sp.sqrt(k)*sp.exp(sp.log(1/k)/2-2*sp.log(h))*h-1/h) == 0


def clocks():
    mp.mp.dps = 52
    count = 0
    margins = []
    for energy, ell, Q, lv in product((-12,0,4,30,120),(1,7,19),
                                  (mp.mpf("0.02"),1,5,56,180),(-7,0,10)):
        Q = mp.mpf(Q)
        d = energy-ell-2*Q
        log_m = energy-ell-Q+d*d/(4*(1+Q))-mp.log1p(Q)/2
        a = energy-Q+2*mp.log1p(Q)+lv
        b = ell+mp.mpf("2.5")*mp.log1p(Q)-d*d/(4*(1+Q))+lv
        assert mp.almosteq(a-2*mp.log1p(Q), energy-Q+lv, abs_eps=mp.mpf("1e-45"))
        assert mp.almosteq(b+log_m-2*mp.log1p(Q), energy-Q+lv, abs_eps=mp.mpf("1e-45"))
        # Direct Gaussian integration in a shifted and rescaled variable.
        def shifted(z):
            q = 1+d/(2*(1+Q))+z/mp.sqrt(1+Q)
            return mp.exp(q*(energy-ell)-q*q*Q-(q-1)**2-log_m)/mp.sqrt(mp.pi*(1+Q))
        if count % 15 == 0:
            err = abs(mp.quad(shifted,[-14,0,14])-1)
            margins.append(err)
        count += 1
    assert max(margins) < mp.mpf("1e-38")
    return count, len(margins), mp.nstr(max(margins),5)

def boundary():
    for a in range(-100,101):
        ap = max(a,0)
        assert F(ap**2,4)-a+1 == F((ap-2)**2,4)+max(-a,0)
    count = 0
    for L in (32,64,128,256,512,1024,2048):
        kappa = mp.exp(-L)
        logL = mp.log(1+L)
        I = ell = L
        Q = mp.mpf(L)/2
        assert I-(1-1/(1+mp.mpf(L)))*Q > L/2-2*logL
        assert I-Q+2*mp.log1p(Q) > L/2-logL
        assert ell+mp.mpf("2.5")*mp.log1p(Q)-(I-ell-2*Q)**2/(4*(1+Q)) > L/2-logL
        assert ell-2*mp.log1p(ell) > L/2
        assert 2*kappa < (1-kappa**2)/4 < 3*(1+L)**3
        assert kappa < kappa**(mp.mpf(1)/3)*(1+L)
        count += 1
    return count


def masks_and_reuse():
    # A finite time model with signed source impulses, clipping before the
    # common entrance and propagation factors obeying exact composition.
    n = 7
    E = (1, 3, 4)
    psi = [F(sum(w < v for w in E),len(E)) for v in range(n)]
    cuts = 0
    for seq in product((-1,0,1), repeat=n):
        for cap in range(n):
            g = [0]
            for v in range(n):
                g.append(F(g[-1],2)+(seq[v] if v>=cap else 0))
            old = sum(F(g[w+1],2**(n-w-1)) for w in E)/len(E)
            born = sum(psi[v]*F(seq[v],2**(n-v-1)) for v in range(cap,n))
            assert old+born == g[n]
            cuts += 1
    # Explicit reuse of three births by three different reception times.
    count = dropped = 0
    for a in product((-1,0,1),repeat=6):
        rows = [(a[0],0,0),(a[1],a[2],0),a[3:]]
        both = [sum(row[i] for row in rows) for i in range(3)]
        joint = sum(x*x for x in both)
        separate = sum(x*x for row in rows for x in row)
        dropped += int(joint > separate)
        for b in product((-1,0,1),repeat=3):
            work = [sum(x*y for x,y in zip(row,b)) for row in rows]
            assert sum(work)==sum(x*y for x,y in zip(both,b))
            assert sum(work)**2 <= joint*sum(y*y for y in b)
            # Recompute the positive part after a change of path set.
            assert abs(max(0,sum(work))-max(0,sum(work[1:])))<=abs(work[0])
            count += 1
    assert dropped > 0
    return cuts,count,dropped


def radius_bins():
    checks = 0
    for k, a, t in product(range(8),range(1,129),range(24)):
        x = F(a,256)
        hit = [i for i in range(12) if F(1,2**(i+k+1)) < x <= F(1,2**(i+k))]
        assert len(hit)<=1
        active = [j for j in range(9) if 3*(j-1)<=t<3*(j+1)]
        assert len(active)<=2
        for u in range(t, t+4):
            assert (u//3 in active)
        checks += 1
    return checks


if __name__ == "__main__":
    if not __debug__:
        raise RuntimeError("Run without -O")
    identities()
    print("SymPy",sp.__version__,"mpmath",mp.__version__,"adjoint, radial and threshold identities OK")
    print("Clock cases, quadratures, largest error", clocks())
    print("Threshold profiles",boundary())
    print("Entrance, combined readings, strict undercounts without cross terms", masks_and_reuse())
    print("Radius and time overlaps",radius_bins())
