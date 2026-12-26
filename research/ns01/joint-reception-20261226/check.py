"""Retrospective algebra and finite models. Requires Python 3 and SymPy."""
from math import asinh, exp, expm1, isclose, sinh, sqrt
from random import Random

import sympy as sp

if not __debug__:
    raise RuntimeError("Run without -O")
rng = Random(261227)


def near(x, y):
    return isclose(x, y, rel_tol=1e-9, abs_tol=2e-10)


def geometry():
    inside = outside = 0
    for _ in range(560):
        k, y = rng.uniform(.1, 3), rng.uniform(-2, 2)
        K = 2**(1/3)*k
        b = K*rng.random()
        m = [rng.uniform(-5, 5) for _ in range(12)]
        w = [rng.random() for _ in m]
        gaps = [max(0., abs(p-y)-k) for p in m]
        marks = sorted({0., K} | {x for x in gaps if 0 < x < K})
        tail = lambda t: sum(a for a, x in zip(w, gaps) if x > t)
        by_tail = 2*sum((r-l)*tail((r+l)/2) for l, r in zip(marks, marks[1:]))
        by_pair = 2*sum(a*min(g, K) for a, g in zip(w, gaps))
        assert near(by_pair, by_tail)
        assert by_tail <= 2*(b*sum(w)+(K-b)*tail(b))+1e-12
        for g in gaps:
            inside += g == 0
            outside += g > 0
        data = [[rng.randint(-8, 8) for _ in range(6)] for _ in m]
        for v in zip(*data):
            pos, neg = sum(max(p, 0) for p in v), sum(max(-p, 0) for p in v)
            assert abs(sum(v)) == sum(map(abs, v))-2*min(pos, neg)
    print("560 center distributions, gaps, cancellation. Inside/outside:", inside, outside)


def dot(x, y):
    return sum(a*b for a, b in zip(x, y))


def add(*xs):
    return tuple(map(sum, zip(*xs))) if xs else (0, 0, 0)


def apply(mat, x):
    return tuple(dot(row, x) for row in mat)


def histories():
    # Q[i+1] = H Q[i] + A[i] Q[i] + source[i].
    # Integer transposition test, time-dependent skew matrices, no commuting.
    H = ((1, 0, 1), (0, 2, 1), (1, 1, 0))
    HT = tuple(zip(*H))
    vec = lambda: tuple(rng.randrange(-3, 4) for _ in range(3))
    missed = wrong_abs = 0
    for _ in range(160):
        N = rng.randint(9, 19)
        n = [i//3 for i in range(N+1)]
        C = n[-1]+1
        A = []
        for i in range(N):
            a, b, c = vec()
            A.append(((0, a, b), (-a, 0, c), (-b, -c, 0)))
        source = [vec() for _ in range(N)]
        read = [vec() for _ in range(N+1)]
        q = [[add() for _ in range(C)]]
        full = [vec()]
        for i in range(N):
            def step(x, b):
                return add(apply(H, x), apply(A[i], x), b)
            full.append(step(full[-1], source[i]))
            q.append([step(x, source[i] if j == n[i] else add())
                      for j, x in enumerate(q[-1])])
        old = entire = heat_entry = 0
        tests = [[add(), add(), add()] for _ in range(N)]
        for t in range(1, N+1):
            old += dot(read[t], add(*q[t][:max(n[t]-1, 0)]))
            entire += dot(read[t], full[t])
            psi = read[t]
            for i in reversed(range(t)):
                g = min(2, n[t]-n[i])
                tests[i][g] = add(tests[i][g], psi)
                psi = apply(HT, psi)
            heat_entry += dot(psi, full[0])
        total = heat_entry
        old_source = old_drift = separate = 0
        for i in range(N):
            total += dot(add(*tests[i]), add(apply(A[i], full[i]), source[i]))
            old_source += dot(tests[i][2], source[i])
            for g in range(3):
                Q = add(*q[i][:max(n[i]+g-1, 0)])
                term = dot(tests[i][g], apply(A[i], Q))
                old_drift += term
                separate += abs(term)
        assert entire == total and old == old_source+old_drift
        missed += old != old_source
        wrong_abs += separate > abs(old_drift)
    assert missed and wrong_abs
    print("160 time-varying Duhamel tests. Drift needed, strict signed savings:", missed, wrong_abs)


def identities():
    r, z, l = sp.symbols("r z l", positive=True)
    f = sp.Function("psi")(r, z)
    v, b = [sp.Function(i)(r, z) for i in ("v", "b")]
    x, w = -f.diff(z)/r, f.diff(r)/r
    assert sp.simplify((r*x).diff(r)/r+w.diff(z)) == 0
    om = v.diff(z)-b.diff(r)
    F = om*(v*w-b*x)
    strain = v*v*x.diff(r)+v*b*(x.diff(z)+w.diff(r))+b*b*w.diff(z)
    q = (v*v+b*b)/2
    V = v*x+b*w
    div = lambda a, c: (r*a).diff(r)/r+c.diff(z)
    # F - strain = div(q X - (X.B)B) + (X.B)div B for div X = 0.
    assert sp.simplify(F-strain-div(q*x-V*v, q*w-V*b)-V*div(v, b)) == 0
    heat = sp.exp(-z*z/(4*l))/l**sp.Rational(5, 2)
    assert sp.simplify(heat.diff(z, 2)-heat*(z*z-2*l)/(4*l*l)) == 0
    print("Stream test, strain flux, heat sign OK. SymPy", sp.__version__)

def phi(z):
    if z <= 0:
        return 0.
    return 2*z*asinh(1/sqrt(z))+2*z/(sqrt(1+z)+1)


def cumulative(z, s):
    # Integral of K_z on [0,s] using its switch at exp(s)-1=1/z.
    if s <= 0 or z == 0:
        return 0.
    y = expm1(s)
    if z*y <= 1:
        return 2*z*asinh(sqrt(y))
    return phi(z)-2/(y*(sqrt(1+1/y)+1))


def log_clock():
    for _ in range(900):
        z = 10**rng.uniform(-4, 4)
        alpha = 10**rng.uniform(-2, 0)
        beta = alpha*rng.uniform(.25, 6)
        critical = 1/sinh(beta/(2*alpha))**2
        fee = 4*alpha/expm1(beta/alpha)
        assert near(alpha*phi(critical)-beta*critical, fee)
        assert alpha*phi(z)-beta*z <= fee+1e-12
        assert phi(z) <= 4*sqrt(z)+1e-13
        s = rng.uniform(.0001, 6)
        a = exp(-s)
        K = min(a/(1-a)**1.5, z/sqrt(1-a))
        assert near(K, min(expm1(s)**(-1.5), z/sqrt(expm1(s)))*exp(s/2))
        assert near(cumulative(z, 32), phi(z))
    assert 1/(4*expm1(4)) < 1/128
    assert near(1/8-1/128, 15/128)
    assert near(8**2/2, 32) and near(15/128/32, 15/4096)
    for _ in range(180):
        h, N = rng.uniform(.01, .21), rng.randrange(8, 45)
        Z = [10**rng.uniform(-3, 3) for _ in range(N)]
        P = [max(0., rng.uniform(-.4, 2)) for _ in range(N)]
        pairing = norm = 0
        for i, z in enumerate(Z):
            weights = [cumulative(z, (j+1)*h)-cumulative(z, j*h) for j in range(i+1)]
            assert min(weights) > -1e-12
            assert all(a >= b-1e-12 for a, b in zip(weights, weights[1:]))
            p = P[:i+1][::-1]
            M = max(sum(p[:j])/j for j in range(1, i+2))
            assert dot(p, weights) <= M*phi(z)+1e-11
            pairing += h*dot(p, weights)
            norm += h*M*M
        assert norm <= 4*h*dot(P, P)+1e-11
        assert pairing <= 8*h*sqrt(dot(P, P)*sum(Z))+1e-11
        assert pairing-.5*h*sum(Z) <= 32*h*dot(P, P)+1e-11
    print("900 lag and cost tests. 180 discrete maximal-average and prefix tests.")


def spikes():
    mass = duration = squares = 0.
    for n in range(1, 41):
        delta = 4.**(-n)
        g = 2/sqrt(delta)
        mass += g*exp(-n/2)*delta
        duration += delta
        squares += g*g*delta
        z = 1/delta
        exact = .5*delta*g*cumulative(z, .5*delta)
        assert exact >= sqrt(2)-1e-12
    assert near(duration, 1/3) and near(squares, 160)
    assert mass < 1.
    print("40 pulse scales. Active length, upper payment times C, squared mass:", duration, mass, squares)


if __name__ == "__main__":
    geometry()
    histories()
    identities()
    log_clock()
    spikes()
