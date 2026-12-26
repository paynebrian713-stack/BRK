"""Finite retrospective checks. No singular solution or PDE certificate."""
from fractions import Fraction as Q
from functools import lru_cache
from math import sqrt, log, exp
from random import Random

import sympy as s

rng = Random(26122649)
y, z = s.symbols("y z", positive=True)


def line(p):
    """Integrate z on [0,1]; y=r^2 is left free."""
    return sum(c*y**i/(j+1) for (i, j), c in s.Poly(p, y, z).terms())


def exact_fields():
    # Analytic slices in y,z. Take the instantaneous derivative from f's equation.
    # F=f^2, P=F^2, f=sqrt(y)*g. The column has zero flux at y=1,z=0,1.
    for j in (1, 2):
        psi = (1+j)*y*(1-y)**2*z**2*(1-z)**(j+2)
        U, b = -psi.diff(z)/y, 2*psi.diff(y)
        assert s.expand((y*U).diff(y)*2+b.diff(z)) == 0
        g = (1-y)*z*(1-z)*(1+j*y*z)
        F, P = y*g**2, y**2*g**4
        f_grad2 = (g+2*y*g.diff(y))**2+y*g.diff(z)**2
        Fr = F.diff(y)
        Fz = F.diff(z)
        Ft = (4*(y*Fr).diff(y)+Fz.diff(z)-2*y*U*Fr-b*Fz
              -2*U*F-2*f_grad2-2*g**2)
        Pdot = 2*F*Ft
        G = 4*y*Fr**2+Fz**2
        assert s.expand(Pdot+2*y*U*P.diff(y)+b*P.diff(z)
                        -4*(y*P.diff(y)).diff(y)-P.diff(z, 2)
                        +4*(U*P+P/y)+3*G) == 0

        @lru_cache(None)
        def primitive(p):
            return sum(c*y**(i+1)/(2*(i+1))
                       for (i,), c in s.Poly(line(p), y).terms())

        for h in (s.Rational(1, 5), s.Rational(2, 3), s.Rational(5, 6)):
            # h=R^2. Inner/outer integrals include dy/2.
            def a(p):
                return primitive(p).subs(y, h)

            def o(p):
                return primitive(p).subs(y, 1)-a(p)

            c = (y/h)**2
            w = 1-c
            phi = line(2*y*P.diff(y)-y*U*P).subs(y, h)
            tr = line(P).subs(y, h)
            C1, C2 = -a(U*P), -o(U*P)
            A1, A2 = a(P/y), o(P/y)
            assert a(Pdot)/4 == C1-A1-3*a(G)/4+phi/4
            assert o(Pdot)/4 == C2-A2-3*o(G)/4-phi/4
            assert phi != 0 and tr > 0
            Ndot = a(c*Pdot)+o(Pdot)
            J = a(y*P)
            assert Ndot/4 == C2-A2-3*(a(c*G)+o(G))/4+3*J/h**2-tr
            assert a(w*Pdot)/4 == C1-A1-3*a(w*G)/4-3*J/h**2+tr

            def square(t):
                return (2*y*Fr+t*F)**2/y

            L = (3*(a(c*square(2))+o(square(1))+a(c*Fz**2)+o(Fz**2))
                 +A2+tr)/4
            assert Ndot/4+L == C2
            assert 0 <= A2+3*o(G)/4 <= 10*L
            B0 = a(c*P/y)
            H0 = 3*a(c*(square(2)+Fz**2))/4-tr/2
            assert C2-A2-3*o(G)/4 == Ndot/4+H0
            assert H0 == 3*a(c*(square(s.Rational(2, 3))+Fz**2))/4+tr/2-4*B0/3
            primitive_y = primitive(y*P)
            assert (2*y*(primitive_y/y**2).diff(y)).subs(y, h) == tr-4*B0
            assert H0 >= (tr-4*B0+4*B0/3)/2
            # Exact weighted radial square (24).
            lhs = a(w*4*y*Fr**2)/4+3*J/h**2-a(w*P)/h
            rhs = (a(w*y*(Fr+F/h)**2)
                   +a((2-2*y/h+(y/h)**2)*y*P)/h**2)
            assert lhs == rhs and lhs > 0
    print("6 exact cylindrical slices x radius, including independent flux signs.", s.__version__)


def recurrence():
    # The root m(t,k) is only required to be a differentiable decreasing mass.
    k, t, b = s.symbols("k t b", positive=True)
    m = s.Function("m")(t, k)
    D = 1-3*k*m.diff(k)/(2*m)
    beta = k*b/m**s.Rational(3, 2)
    assert s.simplify(k*beta.diff(k)/beta-D) == 0
    rate = -beta.diff(t)/beta.diff(k)
    assert s.simplify((m.diff(t)+rate*m.diff(k))*D-m.diff(t)) == 0
    for _ in range(600):
        # P(r)=scale*r^4 on [0,1]. Check the implicit root and variation.
        t0 = rng.uniform(.4, 1.8)
        coeff = rng.uniform(1.1, 1.95)

        def moment(t1, c):
            def mass(k1):
                if k1 >= 1:
                    return t1/(15*k1**3)
                return t1*(1/6-k1*k1/10)
            lo, hi = 0., 30.
            for _ in range(58):
                mid = (lo+hi)/2
                if mid < 100*c*mass(mid)**1.5:
                    lo = mid
                else:
                    hi = mid
            x = (lo+hi)/2
            return x, mass(x)

        x, m0 = moment(t0, coeff)
        D0 = 1+3*(t0*min(1., 1/x)**3/6-m0)/m0
        eps = 1e-5
        dm = (moment(t0+eps, coeff)[1]-moment(t0-eps, coeff)[1])/(2*eps)
        dk = (moment(t0, coeff+eps)[0]-moment(t0, coeff-eps)[0])/(2*eps)
        assert abs(dm*D0-m0/t0) < 1e-7
        assert abs(D0*dk*coeff/x-1) < 2e-7
        V = t0/6
        assert V**2-m0**2/D0 <= 5*V*(V-m0)+1e-10
    print("Two implicit identities and 600 moving-boundary cases.")


def constants():
    for _ in range(1200):
        lam = Q(rng.randint(1, 400), rng.randint(1, 8))
        a = Q(rng.randint(1, 4000), rng.randint(1, 80))
        ell = Q(1, rng.randint(1, 1200))
        hi2 = ell/(4*a)
        assert hi2*lam*a == lam*ell/4
        assert Q(3, 64)*lam*32*a == Q(3, 2)*a*lam > a*lam
        assert Q(3, 16)*lam-lam/32-lam/32 == lam/8
        logspan = .75*log(1+32*float(a))
        assert abs(exp(logspan*4/3)/(1+32*float(a))-1) < 1e-10
        h0 = rng.uniform(.01, 5)
        r0 = rng.uniform(.1, .95)
        rin, rout = h0*r0**.25, h0*r0**.125
        assert abs(log(rout/rin)-log(1/r0)/8) < 1e-12
    print("1200 annulus and collar checks.")


def visits():
    # Finite algebra only. Inputs chosen to satisfy the displayed discrete balance.
    for _ in range(800):
        rows = []
        for i in range(25):
            u, v = (Q(rng.randint(-18, 18), 3) for _ in range(2))
            a, g = Q(rng.randint(0, 8)), Q(rng.randint(0, 8))
            f = Q(rng.randint(-12, 12), 5)
            vi, vo = 4*(u-a)+f, 4*(v-g)-f
            rows.append((vi, vo, abs(v), abs(f), u-a))
        e = sum(r[2] for r in rows)
        boundary = sum(r[3] for r in rows)
        assert sum(max(0, r[1]) for r in rows) <= 4*e+boundary
        assert sum(max(0, r[0]+r[1]) for r in rows)/4 <= e+sum(max(0, r[4]) for r in rows)
    print("800 signed revisit and single-budget tests.")


def overlap():
    c = 1/(1-2**(-.5))
    count = 0
    for _ in range(300):
        v = [1]+[rng.randint(1, 2**rng.randint(2, 13)) for _ in range(80)]
        wt = [0.]*len(v)
        K = sum(u*u for u in v)
        inward = [rng.uniform(0, 3) for u in v]
        hsum = esum = 0.
        for j in range(14):
            lam = 2**j
            start = None
            for i, u in enumerate(v+[0]):
                if u > lam:
                    if start is None:
                        start = i
                    continue
                if start is None:
                    continue
                times = range(start, i)
                start = None
                band = [l for l in times if 2*lam < v[l] <= 4*lam]
                if not band:
                    continue
                count += 1
                Z = sum(v[l]**2 for l in band)
                r2 = sqrt(lam)*len(band)/sqrt(K)
                assert Z/r2/lam <= 16*sqrt(lam*K)*(1+1e-12)
                H = E = W = 0.
                for l in times:
                    rho = sqrt(lam/v[l])
                    wt[l] += rho
                    phase = rng.random()
                    H += rho*phase*v[l]**2
                    E += rho*inward[l]
                    W += sqrt(phase*v[l]*inward[l])
                assert lam*W**2 <= H*E*(1+1e-11)
                hsum += H
                esum += E
        assert max(wt) <= c and hsum <= c*K and esum <= c*sum(inward)
    print("300 overlapping arrays,", count, "active components, weighted charges.")


if __name__ == "__main__":
    exact_fields()
    recurrence()
    constants()
    visits()
    overlap()
