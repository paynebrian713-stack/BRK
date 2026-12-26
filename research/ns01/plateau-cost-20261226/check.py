"""Retrospective finite algebra. No NS history, PDE validation or priority claim."""
import math
import random
from fractions import Fraction as Q
import sympy as s

rng = random.Random(26122647)


def exact():
    x, y, z = s.symbols("x y z", positive=True)
    eta = s.Symbol("eta", positive=True)
    F = s.Function("F")(x)
    k = eta/x
    # At F>k the derivative has a negative term from moving the cutoff.
    assert s.simplify(s.diff(2*k*F-k*k, x)
                      - (2*k*F.diff(x)-2*k**2*(F-k)/eta)) == 0
    # Energy in a time-dependent skew transport, strictly positive damping.
    C = s.Matrix([x+x**2, 2*x-3*x**3])
    A = s.diag(3, 4)
    skew = s.Matrix([[0, x-1], [1-x, 0]])
    H = C.diff(x)+(A+skew)*C
    w = x+eta
    lhs = (C.dot(C)/(2*w)).diff(x)+C.dot(A*C)/w+C.dot(C)/(2*w**2)
    assert s.simplify(lhs-H.dot(C)/w) == 0
    assert s.expand(H.dot(H)-H.dot(C)/w+C.dot(C)/(4*w*w)
                    - (H-C/(2*w)).dot(H-C/(2*w))).simplify() == 0
    # y=r^2, r dr=dy/2. Compact polynomial cells with zero normal boundary flux.
    def integral(p):
        return sum(coef/((j+1)*(l+1)*2)
                   for (j, l), coef in s.Poly(p, y, z).terms())

    for j in range(1, 5):
        psi = y*(1-y)**(j+1)*z**2*(1-z)**2
        U = -psi.diff(z)/y
        b = 2*psi.diff(y)
        assert s.simplify(2*(y*U).diff(y)+b.diff(z)) == 0
        g = y**j*(1-y)**2*z**(j+1)*(1-z)
        h = s.integrate(g/(2*y), (y, y, 1))
        assert s.simplify(2*y*h.diff(y)+g) == 0
        bbar = s.cancel(s.integrate(b, (y, 0, y))/y)
        work = integral(U*g)
        assert work == integral(b*h.diff(z)) == integral(bbar*g.diff(z)/2)
        assert 0 < integral(h*h) == integral(g*h) <= integral(g*g)
    print("Moving derivative, weighted energy and four exact axial projections.", s.__version__)


def paired():
    for _ in range(800):
        k = Q(rng.randint(1, 80), 3)
        K = k+Q(rng.randint(0, 110), 4)
        F = Q(rng.randint(0, 300), 4)
        eta = Q(rng.randint(1, 100), 100)
        x = eta/K
        def g(j):
            return F*min(F, j)
        assert F**2-max(F-K, 0)**2 >= F**2-max(F-k, 0)**2
        assert 0 <= K*K*max(F-K, 0) <= F**3
        for v in (-g(k), g(K)-g(k)):
            assert x*v*v <= eta*F**3
        p, q = [Q(rng.randint(-100, 100), 9) for _ in range(2)]
        assert p+q <= 2*min(max(p, 0), max(q, 0))+abs(p-q)
    print("800 exact clipped weights, moving losses and opposite signs.")


def dot(v, w):
    return sum(a*b for a, b in zip(v, w))


def average_and_switch():
    count = 0
    for _ in range(500):
        n = rng.randint(3, 10)
        A, B, D = ([[Q(rng.randint(-6, 6)) for _ in range(n)] for _ in range(3)])
        if count % 11 == 0:
            B = A[:]
        a, b, c = dot(A, A), dot(B, B), dot(A, B)
        den = a+b-2*c
        r = min(1, max(0, (b-c)/den)) if den else Q(0)
        def norm(t):
            return a*t*t+2*c*t*(1-t)+b*(1-t)**2
        assert norm(r) <= min(norm(Q(i, 8)) for i in range(9))
        mean = sum(A)/n
        diff = [u-mean for u in A]
        assert dot(A, D) == mean*sum(D)+dot(diff, D)
        assert dot(diff, D)**2 <= dot(diff, diff)*dot(D, D)
        assert (sum(D)/n)**2*n <= dot(D, D)
        count += 1
    for _ in range(200):
        left = 10**rng.uniform(-10, -1)
        H = 10**rng.uniform(-1, 10)
        gamma = H**(4/3)
        ell = min(left, gamma*left**(8/3))*rng.random()
        assert ell/left**2 <= gamma*left**(2/3)*(1+1e-12)
        assert ell**0.75/left**2 <= H*(1+1e-12)
    print("500 Gram and time mean cases including equality. 200 clock cases.")


def components(v, lam):
    start = None
    for i, u in enumerate(v+[0]):
        if u > lam:
            if start is None:
                start = i
        elif start is not None:
            yield range(start, i)
            start = None


def levels():
    # Synthetic arrays. Input costs below guarantee the discrete form of (28).
    # The tests check accounting after that input, not the Navier-Stokes estimate.
    cap = 1/(1-2**(-0.5))
    total = resets = edge = open_end = overlap = high_inf = 0
    cases = [[1, 2, 4, 8, 16, 32, 16, 4, 2, 1, 8, 16, 3, 64, 8],
             [1, 2, 5, 3, 7, 12, 6, 3, 2, 512, 1024, 1024]]
    for _ in range(348):
        vals = [1]+[rng.choice((2**rng.randint(1, 11), rng.randint(1, 2048)))
                    for _ in range(rng.randint(6, 56))]
        cases.append(vals)
    for v in cases:
        dt = [Q(1, rng.randint(1, 8)) for u in v]
        Y = [u*rng.randint(1, 4)**2 for u in v]
        axis = [Q(rng.randint(1, 16))/t for t in dt]
        visit = [0]*len(v)
        weights = [0.]*len(v)
        X = sum(x*x*t for x, t in zip(v, dt))
        e = sum(y*t for y, t in zip(Y, dt))
        Xh = sum(x*x*t for x, t in zip(v, dt) if x > 4)
        all_z = Q(0)
        all_h = all_e = need = l1 = 0.
        res = []
        for j in range(11):
            lam = 2**(j+1)
            pieces = list(components(v, lam))
            if len(pieces) > 1:
                resets += 1
            for J in pieces:
                assert v[J.start-1] <= lam
                if J.stop == len(v):
                    open_end += 1
                high = [i for i in J if v[i] > 2*lam]
                band = [i for i in high if v[i] <= 4*lam]
                if not band:
                    continue
                total += 1
                for i in band:
                    visit[i] += 1
                    if v[i] == 4*lam:
                        edge += 1
                ell = sum(dt[i] for i in band)
                Z = sum(dt[i]*v[i]**2 for i in band)
                m = min(axis[i] for i in high)
                if m < min(axis[i] for i in band):
                    high_inf += 1
                assert m*ell <= sum(dt[i]*axis[i] for i in band)
                assert 4*lam*lam*ell <= Z <= 16*lam*lam*ell
                R = math.sqrt(lam)*float(ell*m)
                assert R <= float(Z)**.25*float(ell)**.75*float(m)/math.sqrt(2)+1e-8
                H = E = W = 0.
                for i in J:
                    r = math.sqrt(lam/v[i])
                    weights[i] += r
                    H += r*float(dt[i])*v[i]**2
                    E += r*float(dt[i])*Y[i]
                    W += float(dt[i])*math.sqrt(v[i]*Y[i])
                assert lam <= float(m)*W
                assert float(Z)/R <= 16*math.sqrt(lam)*W*(1+1e-12)
                assert lam*W*W <= H*E*(1+1e-12)
                all_z += Z
                all_h += H
                all_e += E
                need += (float(Z)/R)**2/H
                l1 += float(Z)/R
                res.append((float(Z), R))
        assert visit == [int(u > 4) for u in v]
        assert all_z == Xh
        assert max(weights) <= cap
        assert all_h <= cap*float(X) and all_e <= cap*float(e)
        assert need <= 16**2*cap*float(e)
        if max(weights) > 1:
            overlap += 1
        for K in (0.125, 1., 8.):
            bad = sum(z for z, r in res if r <= K*math.sqrt(float(X)))
            assert bad <= K*math.sqrt(float(X))*l1+1e-7
    assert min(resets, edge, open_end, overlap, high_inf) > 0
    print("350 histories. Tested components, returns, exact edges, terminal pieces,",
          "overlapping histories, lower minima outside the band:")
    print(total, resets, edge, open_end, overlap, high_inf)


def tails():
    p, k, t, y = s.symbols('p k t y', positive=True)
    assert s.diff(p**s.Rational(3, 2), p)*4*k*s.sqrt(p*y) == 6*k*p*s.sqrt(y)
    for _ in range(480):
        # r2 is the squared radius. These arrays obey F <= 1 + 1/r2.
        r2 = [10**rng.uniform(-6, 1) for _ in range(12)]
        f = [rng.uniform(.08, .98)*(1+1/r) for r in r2]
        mu = [rng.random()+.02 for r in r2]
        mass = [v*v*m for v, m in zip(f, mu)]
        v4 = sum(mass)
        A = sum(m/r for m, r in zip(mass, r2))/v4
        q, sigma = rng.choice(((.25, 2), (.5, 3), (.75, 5), (.9, 12)))
        assert 1-q-1/sigma > 0
        def loss(u):
            return sum(m*max(z-u, 0)**2 for z, m in zip(f, mu))
        lo, hi = 0., max(f)
        for _ in range(56):
            mid = (lo+hi)/2
            if loss(mid) > q*v4:
                lo = mid
            else:
                hi = mid
        threshold = (lo+hi)/2
        assert abs(loss(threshold)/v4-q) < 1e-11
        assert threshold*q <= (1+A)*(1+1e-10)
        assert sum(m for m, z in zip(mass, f) if z > threshold) >= (q-1e-10)*v4
        if threshold > 2:
            radius2 = 2/threshold
            outside = sum(m for m, r in zip(mass, r2) if r >= radius2)
            assert outside <= (1-q+1e-10)*v4
        radius2 = 10**rng.uniform(-5, 1)
        outside = sum(m for m, r in zip(mass, r2) if r >= radius2)
        assert outside <= v4-loss(1+1/radius2)+1e-12*v4
    print("480 weighted tails, radial caps and the 3/2 power.")


def powers():
    p = Q(1, 3)
    assert p/3 == Q(1, 9) and p/2 == Q(1, 6)
    assert 1-Q(9, 10)-Q(1, 3)+Q(1, 6) < 0
    assert 1-Q(5, 6)-Q(1, 3)+Q(1, 6) == 0
    assert Q(1, 8)+2*Q(1, 10) < p
    assert Q(8, 3)-Q(2, 3)*Q(4, 3) == Q(16, 9)
    for n in range(1, 121):
        # Square and square-root contrast factors for (30) and (35).
        lam = 2**n
        v = lam*1.5
        assert sum(math.sqrt(2**j/v) for j in range(n+1)) < 1/(1-2**(-.5))
    print("Powers and 120 geometric sums.")


if __name__ == "__main__":
    exact()
    paired()
    average_and_switch()
    levels()
    powers()
    tails()
