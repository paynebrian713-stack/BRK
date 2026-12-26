"""Retrospective checks only. Requires Python 3 and SymPy, without -O."""
from math import exp, log, sqrt, isclose
from random import Random
import sympy as sp

if not __debug__:
    raise RuntimeError("Use Python without -O")

rng = Random(261229)


def close(a, b):
    return isclose(a, b, rel_tol=2e-9, abs_tol=5e-11)


def exact():
    r, z = sp.symbols("r z", positive=True)
    p, g = sp.Function("p")(r), sp.Function("g")(z)
    v, b = -r*p*g.diff(z), (2*p+r*p.diff(r))*g
    q = p.diff(r, 2)+3*p.diff(r)/r
    om = v.diff(z)-b.diff(r)
    U = v/r
    assert sp.simplify((r*v).diff(r)/r+b.diff(z)) == 0
    assert sp.simplify(om+r*(p*g.diff(z, 2)+q*g)) == 0
    assert sp.simplify(U.diff(r, 2)+3*U.diff(r)/r+U.diff(z, 2)-(om/r).diff(z)) == 0
    assert sp.simplify((r**3*p*p*p.diff(r)).diff(r)-r**3*p*p*q-2*r**3*p*p.diff(r)**2) == 0
    assert sp.simplify((g*g.diff(z)**2).diff(z)-g.diff(z)**3-2*g*g.diff(z)*g.diff(z, 2)) == 0
    # Separate polynomial test profiles on (1,2) and (0,1), with zero extensions.
    t = sp.symbols("t")
    h = t**6*(1-t)**6
    prim = sp.integrate(h, t)
    P = h.subs(t, r-1)
    Q = P.diff(r, 2)+3*P.diff(r)/r

    def integral(f, x, lo, hi):
        terms = sp.Poly(sp.expand(f), x).terms()
        return sum(c*sp.Rational(hi**(k+1)-lo**(k+1), k+1) for (k,), c in terms)

    radial = [integral(r**3*P*f, r, 1, 2) for f in (P**2, P*Q, Q**2)]
    A = radial[0]
    B = integral(r**3*P*P.diff(r)**2, r, 1, 2)
    assert radial[1] == -2*B
    i1 = integral(h*h.diff(t)**2, t, 0, 1)
    i2 = integral(h**3, t, 0, 1)
    M = prim.subs(t, 1)
    for width in [sp.Integer(1), sp.Rational(10001, 10000), sp.Rational(11, 10), sp.Rational(3, 2)]:
        # Direct integrations on each of the two disjoint axial supports.
        axial = [0, 0, 0]
        for H, Hp, G, jac in [(h, h.diff(t), prim, 1),
                              (-width*h, -width**2*h.diff(t), M-prim, 1/width)]:
            for j, term in enumerate([H*Hp**2, H*Hp*G, H*G**2]):
                axial[j] += integral(term*jac, t, 0, 1)
        direct = -radial[0]*axial[0]-2*radial[1]*axial[1]-radial[2]*axial[2]
        formula = A*(width**4-1)*i1+2*B*(width**2-1)*i2
        assert direct == formula and bool(direct > 0) == bool(width > 1)
    print("Axis identities and 4 exact polynomial stretch tests.", sp.__version__)


def probs(n):
    x = [rng.random()**2 for _ in range(n)]
    return [a/sum(x) for a in x]


def dot(x, y):
    return sum(i*j for i, j in zip(x, y))


def overlap():
    simultaneous = 0
    for _ in range(750):
        P, Q = probs(16), probs(16)
        U = [rng.uniform(-8, 8) for _ in P]
        diff = [a-b for a, b in zip(P, Q)]
        A, B = dot(P, U), dot(Q, U)
        simultaneous += A > 0 and B < 0
        assert close(A-B, dot(U, diff))
        assert close(A-B, sum(max(0, u*d)-max(0, -u*d) for u, d in zip(U, diff)))
        assert close(sum((sqrt(a)-sqrt(b))**2 for a, b in zip(P, Q)),
                     2-2*sum(sqrt(a*b) for a, b in zip(P, Q)))
        k = rng.uniform(1, 20)
        high = [a > k*b for a, b in zip(P, Q)]
        paid = sum(a*u for a, u, j in zip(P, U, high) if j)
        assert paid >= A-k*dot(Q, [max(0, u) for u in U])-1e-11
        assert sum(q for j, q in zip(high, Q) if j) <= 1/k
        assert (A-B)**2 <= dot(U, U)*dot(diff, diff)+1e-10
        x = rng.random()*10
        a = rng.random()
        assert a*x**.75 <= x/4+27*a**4/4+1e-12
    assert simultaneous > 0
    print("750 overlap, signs and large-density-set tests. Joint signs:", simultaneous)


def temporal():
    # Scalar weak-form algebra with zero endpoints. No assertion of an NS trajectory.
    t = sp.symbols("t")
    v = 2*t**3-3*t+1
    X = t*(1-t)*(3*t-2)
    F = 5*t**2-1
    lap = -3
    nonlinear = v.diff(t)-lap*v
    err = v*F-(v*(F-X.diff(t)-lap*X)-nonlinear*X)
    assert sp.integrate(sp.expand(err), (t, 0, 1)) == 0
    assert sp.simplify(err - (v*X).diff(t)) == 0
    for _ in range(650):
        E, R, M = [rng.uniform(.02, 12) for j in range(3)]
        L = rng.random()*(R*sqrt(E)+M*E)
        cost = (2*L/(R+sqrt(R*R+4*M*L)))**2
        assert close(R*sqrt(cost)+M*cost, L) and cost <= E+1e-12
        values = [rng.uniform(-4, 4) for j in range(36)]
        for step in (2, 4, 6, 9):
            for i in range(0, 36, step):
                row = values[i:i+step]
                mean = sum(row)/step
                X = [sum(a-mean for a in row[:j]) for j in range(step+1)]
                assert abs(X[-1]) < 1e-12
                assert max(map(abs, X)) <= 2*sum(map(abs, row))+1e-12
                assert dot(X, X) <= 4*step**2*dot(row, row)+1e-12
    print("Weak signs and 650 cost and primitive checks.")

def amplitude():
    for _ in range(600):
        n = 15
        f = [rng.random()*4 for j in range(n)]
        V = dot(f, f)
        U = [rng.random()*4 for j in f]
        k = rng.uniform(.1, 5)
        trunc = [x*x-max(0, x-k)**2 for x in f]
        assert all(close(y, x*x if x <= k else 2*k*x-k*k) for x, y in zip(f, trunc))
        gain = sum(4*min(x, k)*x*u for x, u in zip(f, U))
        assert gain <= 4*k*sqrt(V*dot(U, U))+1e-11
        k = .4*sqrt(V/n)
        assert sum(trunc*trunc for trunc in f if trunc <= k) <= .16*V+1e-11
        Q = [x*x/V for x in f]
        assert dot(Q, Q) >= k*k/(4*V)
        E, T = rng.uniform(.3, 3), rng.uniform(.3, 6)
        K = V/(16*sqrt(E*T))
        assert close(V/2+4*K*sqrt(E*T), .75*V)
        assert close(K*K/(4*V), V/(1024*E*T))
    for n in range(1, 121):
        R, L = exp(-9*n/4), exp(-(1+log(4))*n)
        assert R > L
        assert close(.5*log(R/L), .5*(log(4)-1.25)*n)
        assert close(log(sqrt(R))+2*n/3, -11*n/24)
        Ymin = n**(2/3)/sqrt(R)
        assert close(.5*(log(Ymin)-n), n/16+log(n)/3)
        assert close((1+2/3)/2, 5/6)
    print("600 clipping and mass-budget checks. 120 pre-pulse exponent cases.")


def recovery():
    assert close(2/3+4/48, 3/4)
    assert close((1-3/4)/4, 1/16)
    assert (1+2/3+log(4))/2 > 1.5 and exp(2/3) > 1.5
    for n in range(12, 101):
        low, mid, high = exp(9*n/8), exp(5*n/4), exp(3*n/2)
        assert close(low/mid, exp(-n/8))
        assert low < mid < high
    # Finite signed complementary weights. No freedom to count a level twice.
    for _ in range(500):
        k = 10**rng.uniform(-2, 2)
        f = [10**rng.uniform(-2, 2) for i in range(25)]
        mu = probs(25)
        u = [rng.uniform(-2, 3) for i in f]
        mask = [min(1, k/a) for a in f]
        left = sum(-v*m*x for v, m, x in zip(u, mask, mu))
        right = sum(v*(1-m)*x for v, m, x in zip(u, mask, mu))
        assert close(left-right, -dot(u, mu))
        assert all(m == 1 or a > k for a, m in zip(f, mask))
        cutoff = k*rng.uniform(1, 3)
        gross = sum(max(-v, 0)*x for v, x in zip(u, mu))
        part = sum(max(-v, 0)*x for v, x, a in zip(u, mu, f) if a <= cutoff)
        assert left <= part+(k/cutoff)*gross+1e-12
        # Build a two-site balance with inward and outward work equal.
        m = .1*rng.random()
        work = (1/16)/(1-m)
        assert close(work-work*m, 1/16) and close(work*(1-m), 1/16)
    print("500 post-growth complementary weights and 89 threshold scales.")


if __name__ == "__main__":
    exact()
    overlap()
    temporal()
    amplitude()
    recovery()
