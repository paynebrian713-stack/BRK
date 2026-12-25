"""Retrospective finite tests of arithmetic and estimates, not a PDE check."""
from fractions import Fraction as F
from itertools import product
import sympy as sp


def positive(x):
    return max(x, 0)


def keep(a, c):
    return positive(positive(a)-positive(c)) - positive(positive(-a)-positive(-c))


def identities():
    r, s, u, v, delta, z = sp.symbols('r s u v delta z', positive=True)
    assert sp.simplify(u**2/4 - (u/r-1/r**2) - (u-2/r)**2/4) == 0
    assert sp.simplify(-( -v/r-1/r**2 ) - (1/r**2+v/r)) == 0
    qv = 1/r**2+1/s**2-2*sp.cos(z)/(r*s)
    jr = (1/r-1/s)**2
    assert sp.simplify(qv - jr - 2*(1-sp.cos(z))/(r*s)) == 0
    second = sp.diff(sp.sqrt(delta**2+z**2), z, 2)
    assert sp.simplify(second - delta**2/(delta**2+z**2)**sp.Rational(3,2)) == 0
    # qv coefficients of d log(r) and d phi differ by a quarter turn.
    x, y = sp.symbols('x y', real=True)
    rho2 = x*x+y*y
    for f in (sp.log(rho2)/2, sp.atan(y/x)):
        assert sp.simplify(sp.diff(f,x,2)+sp.diff(f,y,2)) == 0
    print('SymPy', sp.__version__, 'deficit, angular and logarithmic identities passed')


def pairs():
    signed = strict = close = larger = 0
    for a,c in product(range(-12,13), repeat=2):
        p = keep(a,c)
        f = -keep(c,a)
        assert p+f == a-c
        assert abs(p) <= abs(a)
        assert p == min(positive(a),positive(a-c))-min(positive(-a),positive(c-a))
        assert positive(a) == positive(p)+min(positive(a), positive(c))
        assert positive(a-c) == positive(p)+positive(f)
        assert abs(keep(a+1,c)-p) <= 1 and abs(keep(a,c+1)-p) <= 1
        strict += int(a > 0 and p == 0)
        signed += 1
    for x,y in product(range(-4,5),repeat=2):
        for j in range(1,7):
            eta = F(1,2**j)
            for w in (1-eta, 1-eta/2, 1, 1+eta, 1+2*eta, 17, 100):
                a,c = F(x),w*y
                assert abs(keep(a,c)) <= abs(x-y)+eta*abs(x)
                if abs(1-w) <= 2*eta:
                    assert abs(a-c) <= 2*eta*abs(x)+w*abs(x-y)
                close += 1
                larger += int(w>1 and x==y!=0 and keep(a,c)==0 and a-c!=0)
    assert strict and larger
    print('Signed pairs, fully cancelled positives, weight cases, large excess',
          signed, strict, close, larger)

def clocks():
    # Nonnegative piecewise constant rates, grid of integer times.
    # The rate times in-band duration is integrated inside each step.
    cases = near = flat = 0
    for rates in product((0,1,3),repeat=6):
        q = [0]
        for step in rates:
            q.append(q[-1]+step)
        for K in range(2,8):
            for lo,hi in ((K-1,K),(K,K+1)):
                # Exact clipped change of the cumulative integral.
                flow = sum(max(0,min(hi,b)-max(lo,a)) for a,b in zip(q,q[1:]))
                assert flow <= hi-lo
                for span in (1,2,3):
                    ends = [j for j,v in enumerate(q)
                            if lo<=v<=hi and v-q[max(0,j-span)]>hi-lo]
                    starts = [i for i,w in enumerate(q)
                              if lo<=q[-1]-w<=hi and q[min(6,i+span)]-w>hi-lo]
                    assert len(ends) <= span and len(starts) <= span
                    cases += 1
                    near += bool(starts and ends)
                    flat += int(q[-1]==K and not rates[0] and not rates[-1])
    assert flat and near
    assert 4 <= 4 < 5 and not (4 <= 4 < 4)
    print('Interval tests, both ends active, exact cap with flat ends',
          cases, near, flat)


def radial():
    import math
    n = 0
    for a,b,c,d in product(range(1,7), repeat=4):
        rp,rf = (a,b),(c,d)
        ip = [F(1,x) for x in rp]
        ix = [F(1,x) for x in rf]
        qp = sum(x*x for x in ip)
        qf = sum(y*y for y in ix)
        jr = sum((x-y)**2 for x,y in zip(ip,ix))
        assert (qp-qf)**2 <= jr*sum((x+y)**2 for x,y in zip(ip,ix))
        for phi in (-2.5,-0.1,0.0,0.1,2.5):
            full = sum((float(x)-float(y)*math.cos(phi))**2+
                       (float(y)*math.sin(phi))**2 for x,y in zip(ip,ix))
            angular = sum(2*(1-math.cos(phi))*float(x*y) for x,y in zip(ip,ix))
            assert abs(full-float(jr)-angular) < 1e-12
            n += 1
    # Equal radii do not suffice to identify the radial Brownian increments.
    assert 2*(1-math.cos(1.0)) > 0
    # The same terminal radius need not mean the same intervening clock.
    assert [1,2,1][-1] == [1,1,1][-1] and (F(1,2)-1)**2 > 0
    print('Radial and transverse clock tests', n)


if __name__ == '__main__':
    identities()
    pairs()
    clocks()
    radial()
