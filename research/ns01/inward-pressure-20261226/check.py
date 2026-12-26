"""Algebra and finite integrals only. Does not simulate or verify NS histories."""
from fractions import Fraction as F
from itertools import product
from math import cos, pi, isclose, sqrt
from random import Random
import sympy as sp


def pressure_identity():
    r,z = sp.symbols('r z', positive=True)
    V,T,B,C = [sp.Function(s)(r,z) for s in ('v2','f2','axial2','mixed')]
    dr = lambda f: sp.diff(f,r)
    dz = lambda f: sp.diff(f,z)
    divr = lambda f: dr(f)+f/r
    rhs = divr(dr(V)+(V-T)/r+dz(C))+dz(divr(C)+dz(B))
    rr = -divr(-dr(V)-(V-T)/r)
    assert sp.simplify(rhs-rr-2*divr(dz(C))-dz(dz(B))) == 0
    # Crossover between the true pressure and the pressure with p_R removed.
    g,x,dg,q,dt,L = sp.symbols('g x dg q dt L')
    w = g+x
    for m in (2,3):
        primitive = 2*g**(m+1)/(m+1)+2*x*g**m/m
        derivative = sp.diff(primitive,g)*dg + sp.diff(primitive,x)*q
        # Integrate the negative radial derivative against r dr.
        actual = g**(m-1)*(-2*w*(dg+q)-w*w/r) + derivative + primitive/r
        debit = g**(m-1)*(L-w*q)-actual
        psi = x/r+q
        wanted = (F(m-1,m+1)*g**(m+1)/r +
                  (x/r+F(m-2,m)*psi)*g**m+(L+x*psi)*g**(m-1))
        assert sp.simplify(debit-wanted) == 0
    k,lam,lp = sp.symbols('k lam lp')
    charge2 = g**3/(3*r)+k*g**2/r+(dt+k/r**2+k*k/r)*g
    assert sp.simplify(charge2-(((g+k)**3-k**3)/(3*r)+(dt+k/r**2)*g)) == 0
    phi = 1/r+lam*r
    psi = dr(phi)+phi/r
    L0 = lp*r-dr(dr(phi))-dr(phi)/r+phi/r**2
    assert sp.simplify(psi-2*lam) == 0
    assert sp.simplify(L0-lp*r) == 0
    true = L0-(g+phi)*dr(phi)
    assert sp.simplify(true-(g/r**2-lam*g+1/r**3+(lp-lam**2)*r)) == 0
    assert sp.simplify((phi/r+psi/3)-(1/r**2+F(5,3)*lam)) == 0
    assert sp.simplify(sp.diff(2*g**3/3,g)*dg-2*g**2*dg) == 0


def centered_work():
    r = sp.Symbol('r', positive=True)
    def I(f):
        return sp.integrate(sp.expand(f*r), (r,1,2))
    g = (r-1)*(2-r)
    for pressure in (r, -r, r**2-3*r+11, 7-5*r**3):
        for m in (2,3):
            rate = (m-1)*sp.diff(g,r)+g/r
            measure = g**(m-2)
            offset = I(pressure*measure)/I(measure)
            P = pressure-offset
            direct = I(g**(m-1)*sp.diff(pressure,r))
            assert sp.simplify(direct+I(measure*P*rate)) == 0
            assert I(rate*measure) == 0
            if m == 3:
                q = I(g*P**2)
                error = I(g*(P+rate)**2)
                radial = I(g*sp.diff(g,r)**2)
                D = I(g**3/r**2)
                assert sp.simplify(q+4*radial+D-error-2*direct) == 0


def window_checks():
    rng = Random(261226)
    for _ in range(500):
        # log-time units, E_a=G_0=c=1. A probability m at r/R=x.
        # y is inward velocity in units R/h. w0^2 = sqrt(h)*V.
        k = F(rng.randrange(1,12),9)
        X1 = X2 = J = charge = F(0)
        for _ in range(8):
            w0 = F(rng.randrange(1,12),6)
            x = F(rng.randrange(3,9),3)
            y = F(rng.randrange(1,25),6)
            m = F(rng.randrange(1,9),8)
            F0 = m*y/x
            X1 += min(1,w0)*F0
            X2 += min(1,w0*w0)*F0
            # equality in density bound Pi <= 1/(r^4 V)
            J += m*y**3*x**3*w0**2
            charge += F(7,12)*k*m*max(0,y-k)*x**4*w0**2
        assert X1**3 <= 8**2*J
        assert charge >= F(7,12)*k*max(0,X2-8*k)
    assert -F(7,12)*F(4,3) == -F(7,9)
    assert F(7,12)*F(1,2)*F(1,2) == F(7,48)


def constants_and_remote():
    # (14) maximize ax^2 - b x^3 for x = G^(1/3)
    a,b,x = sp.symbols('a b x', positive=True)
    expr = a*x**2-b*x**3
    opt = 2*a/(3*b)
    assert sp.simplify(sp.diff(expr,x).subs(x,opt)) == 0
    assert sp.simplify(expr.subs(x,opt)-4*a**3/(27*b**2)) == 0
    assert F(4*2,27)/F(3,4)**2 == F(128,243)
    r,y,c = sp.symbols('r y c')
    term = r*r+y*y-2*r*y*c
    avg2 = sp.expand(term**2).subs(c**2,sp.Rational(1,2)).subs(c,0)
    assert sp.diff(F(3,8)*avg2,r,y) == 6*r*y
    checks = 0
    for R,Y,d in product((.5,1.,2.,3.),(1.,1.5,2.),(32.,64.,128.)):
        n = 512
        val = 0.
        for i in range(n):
            C = cos(2*pi*i/n)
            u = d*d+R*R+Y*Y-2*R*Y*C
            val += C/u**1.5+3*(R-Y*C)*(Y-R*C)/u**2.5
        ratio = val*d**5/(6*R*Y*n)
        assert ratio > 0 and isclose(ratio,1.,rel_tol=.06)
        checks += 1
    return checks


if __name__ == '__main__':
    pressure_identity()
    print('Radial pressure split, m=2,3 and moving barriers passed')
    centered_work()
    print('Signed interval moments and square identities: 8')
    window_checks()
    print('Clock and threshold inequalities: 500 finite windows')
    print('Growth coefficient 128/243, remote pressure mixed derivatives:',
          constants_and_remote())
