"""Retrospective algebra and finite checks. No simulated NS trajectory."""
import math
from fractions import Fraction as Q
from random import Random
from itertools import product
import sympy as sy

rng = Random(26122702)


def curl():
    r, z, t = sy.symbols('r z t', positive=True)
    v, b, f, p = (sy.Function(name)(r, z, t) for name in ('v', 'b', 'f', 'p'))

    def adv(q):
        return q.diff(t)+v*q.diff(r)+b*q.diff(z)

    def lap(q):
        return q.diff(r, 2)+q.diff(r)/r+q.diff(z, 2)

    radial = adv(v)-lap(v)+v/r**2+p.diff(r)-f**2/r
    axial = adv(b)-lap(b)+p.diff(z)
    w = v.diff(z)-b.diff(r)
    h = w/r
    target = adv(h)-lap(h)-2*h.diff(r)/r-(f**2/r**2).diff(z)
    diff = (radial.diff(z)-axial.diff(r))/r-target
    assert sy.expand(diff-(v.diff(r)+v/r+b.diff(z))*h) == 0
    a, x, c, l = sy.symbols('a x c l', positive=True)
    ans = (r**a).diff(r, 2)-(r**a).diff(r)/r+x*(r**a).diff(r)/r
    assert sy.simplify(ans-a*(x-(2-a))*r**(a-2)) == 0
    trial = r**(-a)+t*l**(-a-2)
    value = trial.diff(t)+x*trial.diff(r)/r-trial.diff(r, 2)-3*trial.diff(r)/r
    assert sy.simplify(value-l**(-a-2)-a*(2-a-x)*r**(-a-2)) == 0
    entropy = (c+x)*sy.log(1+x/c)-x
    psi = 2*(sy.sqrt(c+x)-sy.sqrt(c))
    assert sy.simplify(entropy.diff(x, 2)-psi.diff(x)**2) == 0
    assert sy.simplify(psi**2/4+sy.sqrt(c)*psi-x) == 0
    print('Symbolic curl, radial adjoint, hitting barrier, entropy identities:', sy.__version__)


def scales():
    for _ in range(400):
        d = Q(rng.randrange(1, 101), 19)
        eta = Q(1, rng.randrange(2, 40))
        sig = d*eta
        lam = Q(rng.randrange(1, 120), 5)
        ell = Q(rng.randrange(1, 30), 17)*d*d
        P = ell/sig**2
        N = lam*d
        jac = 1/(sig**4*d*N*P)
        om, j = sig**4/d, sig**2/d
        assert om**2/sig**2*jac == eta**4/(lam*ell)
        assert sig**4*jac == eta**2/(lam*ell)
        assert j**4*jac == eta**6/(lam*ell)
        assert j**4*sig**2*jac == eta**8*d*d/(lam*ell)
        assert om/sig**2/d == j**2/sig**2
        assert d**2*d**(-4)*sig**3*d*(sig/om) == 1
        assert Q(1, 1)*om**2*jac == sig**6/(d**3*N*ell)
    print('400 exact original-measure, forcing and Hodge scalings.')


def powers():
    for _ in range(1600):
        L = rng.uniform(4, 48)
        B = math.exp(L)
        delta = math.exp(-rng.uniform(.01, L))
        p = 2-1/L
        s = math.exp(rng.uniform(math.log(delta), 1.4*L))
        W = rng.uniform(-1., 5.)*math.exp(rng.uniform(-3, 6))
        diff = delta**p*(p*(W+p-2)/s**(p+2)-B**(-p-2))
        assert max(0., diff) <= 10*L*delta**2*W**2/s**4
        # Single point read over the family of radial tests.
        p = rng.uniform(1., 2.)
        b = rng.uniform(.00001, .3)
        s = rng.uniform(.000001, 1.)
        weight = s**(p-2)*(max(s, b)**(-p)-1)/p
        assert weight <= 1/(p*s*s)
        assert abs(s*max(0., 1/max(b, s)-1)) <= 1
    print('1600 comparison and radial overlap tests.')

def returns():
    # Four radial states in a finite backward chain, no NS dynamics.
    # The only positive input is at state zero. Start in state 3.
    horizon, levels = 9, (2, 1)
    counts = [0, 0, 0, 0]
    tests = 0
    for trial in range(20):
        signal = [[rng.randint(-4, 9) for s in range(4)] for t in range(horizon)]
        for t in range(horizon):
            signal[t][0] = rng.choice((0, 4, 8, 17))
        signal[3][0] = 15
        signal[1][2] = 6 if trial % 2 else -2
        signal[2][1] = 9 if trial % 3 else 1
        prob = [Q(rng.randint(1, 3), 4) for t in range(horizon)]
        # Reverse recursion, implicit penalty. First compute Z, then the rate.
        for n in (7, 1300):
            z = [[Q(0) for s in range(4)] for t in range(horizon+1)]
            gamma = {}
            for t in reversed(range(horizon)):
                for s in range(4):
                    val = signal[t][s]
                    cap = max(val, 0)
                    c = int(s == 0 and val > 0)
                    mean = prob[t]*z[t+1][max(0, s-1)]+(1-prob[t])*z[t+1][min(3, s+1)]
                    raw = (mean+c*val)/(1+c)
                    out = raw if raw <= cap else (mean+c*val+n*cap)/(1+c+n)
                    z[t][s] = out
                    assert 0 <= out <= 17
                    assert max(out-cap, 0) <= Q(17, n)
                    extra = n*max(out-cap, 0)/out if out else 0
                    gamma[t, s] = Q(1)/(1+c+extra)
                    assert gamma[t, s]*(mean+c*val) == out
                    if val-out > 0:
                        assert extra == 0
            total = kept = Q(0)
            failing = {i: Q(0) for i in levels}
            at_hit = {i: Q(0) for i in levels}
            hit_prob = {i: Q(0) for i in levels}
            for steps in product((-1, 1), repeat=horizon):
                counts[0] += 1
                s, wt, pr, mass, value = 3, Q(1), Q(1), Q(0), Q(0)
                hit, visits = {}, 0
                for t, step in enumerate(steps):
                    if s in levels and s not in hit:
                        hit[s] = (signal[t][s], wt*z[t][s])
                    visits += int(s == 2)
                    wt *= gamma[t, s]
                    if s == 0 and signal[t][s] > 0:
                        value += wt*signal[t][s]
                        mass += wt
                    s = max(0, min(3, s+step))
                    pr *= prob[t] if step == -1 else 1-prob[t]
                assert mass <= 1
                counts[1] += int(visits > 1)
                if value > 0:
                    assert list(hit) == list(levels)
                    counts[2] += 1
                total += pr*value
                if all(i in hit and hit[i][0] > 2 for i in levels):
                    kept += pr*value
                    counts[3] += int(value > 0)
                for i, (x, continuation) in hit.items():
                    hit_prob[i] += pr
                    if x <= 2:
                        at_hit[i] += pr*continuation
                        failing[i] += pr*value
            assert total == z[0][3]
            assert 0 <= total-kept <= sum(failing.values())
            for i in levels:
                assert at_hit[i] == failing[i] <= (2+Q(17, n))*hit_prob[i]
            tests += 1
    assert 0 < counts[3] < counts[2] < counts[0] and counts[1]
    print('Exact finite first-hit and cap tests:', tests)
    print('Paths, revisits, positive signals, positive after both gates:', counts)


if __name__ == '__main__':
    curl()
    scales()
    powers()
    returns()
