"""Retrospective checks of identities and finite analogues, not NS data."""
from fractions import Fraction as Q
from itertools import product
from random import Random
from math import exp, log, cosh, sinh, sqrt
import sympy as sy

rng = Random(26122703)


def identities():
    s, w, x, l, z, k, b, h = sy.symbols('s w x l z k b h', positive=True)
    d = -sy.log(s)
    assert sy.simplify(s**2*(d.diff(s, 2)+(3-w)/s*d.diff(s))-(w-2)) == 0
    assert sy.simplify(s**2*d.diff(s)**2-1) == 0
    # Translation and shear for frozen Brownian signals.
    f, g = sy.Function('f'), sy.Function('g')
    y = z+k*sy.exp(-x)
    v1 = f(x+b, y, l)-2
    v2 = -sy.exp(-2*(x+b))*g(x+b, y, l)
    jac = sy.Matrix([x+b, y, l]).jacobian((x, z, l))
    assert jac.det() == 1
    transformed = v1.diff(x)+(v2+k*sy.exp(-x)*v1).diff(z)
    # b changes the first original argument only. z changes the second only.
    expected = v1.diff(b)+v2.diff(z)
    assert sy.simplify(transformed-expected) == 0
    a = sy.sqrt(1+l)
    for f, drift in [(sy.exp(x)*(sy.cosh(a*x)-sy.sinh(a*x)/a), 2),
                     (sy.cosh(x*sy.sqrt(l)), 0)]:
        assert f.subs(x, 0) == 1 and f.diff(x).subs(x, 0) == 0
        assert sy.simplify(f.diff(x, 2)-drift*f.diff(x)-l*f) == 0
    mode = sy.sin(sy.pi*x/l)
    assert sy.simplify(mode.diff(x, 2)+sy.pi**2/l**2*mode) == 0
    xi = sy.symbols('xi', real=True)
    norm = sy.sqrt(h/sy.pi)*sy.exp(-h*xi**2+x*xi-l*xi**2)
    assert sy.simplify(sy.integrate(norm, (xi, -sy.oo, sy.oo))
                       -sy.sqrt(h/(h+l))*sy.exp(x*x/(4*(l+h)))) == 0
    print('Clock, shear Jacobian and divergence, reflected tests, mode and mixture:', sy.__version__)


def hours():
    # Rational test of the three physical integrals and the change of measure.
    for _ in range(400):
        d, sig = Q(rng.randint(10, 70), 13), Q(1, rng.randint(2, 60))
        s = Q(rng.randint(1, 30), 101)
        v = Q(rng.randint(1, 40), 11)
        rho, dt = s*sig, Q(rng.randint(1, 30), 7)
        dq, W = dt/rho**2, rho*v
        assert dt == rho*rho*dq and W*dq == dt*v/rho and W**2*dq == v**2*dt
        omega, p = Q(rng.randint(-45, 95), 13), Q(rng.randint(2, 50), 19)
        om = sig**4*omega/(d*rho)
        assert s*s*abs(om)/W == sig**2*abs(omega)/(d*v)
        assert p*W*abs(om) == (s*s*p*abs(om)/W)*(W*W/s**2)
        assert (s*s*abs(om))*(W/s)/s == abs(W*om)
    print('400 rational physical and projected weights.')


def accounting():
    # Finite permutations stand for common volume-preserving maps.
    # Z includes the current input. Conditional sums are computed independently.
    size, steps = 4, 6
    hits = losses = paths = 0
    for _ in range(12):
        maps = [[rng.sample(range(size), size) for j in range(2)] for t in range(steps)]
        amplitude = [[Q(rng.randrange(0, 8), 5) for i in range(size)] for t in range(steps)]
        stay = [[Q(rng.randrange(2, 6), 6) for i in range(size)] for t in range(steps)]
        w = [[Q(rng.randint(-4, 5), 3) for i in range(size)] for t in range(steps)]
        charge = [[Q(rng.randrange(1, 5), 7) for i in range(size)] for t in range(steps)]
        source = [[(1-stay[t][i])*amplitude[t][i] for i in range(size)] for t in range(steps)]
        initial = [Q(rng.randrange(1, 6), 9) for i in range(size)]
        z = [[Q(0)]*size for t in range(steps+1)]
        for t in reversed(range(steps)):
            for i in range(size):
                z[t][i] = source[t][i]+stay[t][i]*sum(z[t+1][m[i]] for m in maps[t])/2
        density = initial[:]
        projected = Q(0)
        for t in range(steps):
            nxt = [Q(0)]*size
            for i in range(size):
                projected += density[i]*z[t][i]*charge[t][i]
                for m in maps[t]:
                    nxt[m[i]] += density[i]*stay[t][i]/2
            density = nxt
        direct = recovered = occupied = total = Q(0)
        for bits in product(range(2), repeat=steps):
            for start in range(size):
                i, alive, cum, past = start, initial[start]/2**steps, Q(0), Q(0)
                factor, active = Q(1), False
                paths += 1
                for t, j in enumerate(bits):
                    if not active and cum >= 1:
                        active = True
                        hits += 1
                    value = alive*source[t][i]
                    total += value
                    past += charge[t][i]
                    occupied += value*past
                    if active:
                        # Discrete version of (12), allocating the loss before
                        # the current input and pairing it with the full Z.
                        keep = 1/(1+abs(w[t][i]))
                        direct += value
                        recovered += alive*factor*(1-keep)*z[t][i]
                        factor *= keep
                        recovered += value*factor
                        if w[t][i] < 0:
                            losses += 1
                    cum += w[t][i]
                    alive *= stay[t][i]
                    i = maps[t][j][i]
        assert total == sum(initial[i]*z[0][i] for i in range(size))
        assert direct == recovered and projected == occupied
    assert hits and losses
    print('Exact recovery and occupation, paths / crossings / negative later steps:',
          paths, hits, losses)

def counting():
    # Piecewise linear records, reflected restarts, and arbitrary unions
    # checked against the maximum achievable gain for each segment count.
    checks = 0
    for _ in range(420):
        steps = [rng.randint(-16, 16) for i in range(27)]
        r = rng.randint(2, 19)
        count = pos = 0
        best = [0]*10
        for a in steps:
            pos = max(0, pos+a)
            q, pos = divmod(pos, r)
            count += q
        # best[k] is the maximum sum of k or fewer nonoverlapping rises.
        for k in range(1, 10):
            old = [0]*(len(steps)+1) if k == 1 else vals
            vals, active = [0], -10**6
            for j, a in enumerate(steps):
                active = max(active, old[j])+a
                vals.append(max(vals[-1], active))
            best[k] = vals[-1]
            assert best[k] <= r*(count+k)
            checks += 1
        # Stable logarithm, even for very small lambda.
        l = 10**rng.uniform(-9, 0)
        m = sqrt(1+l)
        r = rng.uniform(.1, 60)
        g = r+m*r+log((l/(m*(1+m))+(1+1/m)*exp(-2*m*r))/2)
        assert g >= 2*r-log(8/l)-1e-12
        if l > 1e-3:
            assert abs(g-r-log(cosh(m*r)-sinh(m*r)/m)) < 1e-10
    print('Disjoint rise checks against exact dynamic program:', checks)


def action():
    for _ in range(720):
        L = rng.randint(5, 80)
        q = 10**rng.uniform(-15, 7)
        u = rng.uniform(-3., 30.)
        h = L**(-12)
        e = 4*L**(-3)
        value = max(abs(u+2*q)-e, 0)**2/(4*(q+h))
        assert 2*max(u, 0) <= value+2*(e+2*h)+1e-10
        theta = rng.uniform(.001, .999)
        a = (1-theta)/(2*(2-theta))
        assert abs((1-a)-1/(2-theta)-a) < 1e-13
        assert (1-a)+(2-theta)*q-2*sqrt(q) >= a-1e-12
        assert 1+2*q-2*sqrt(q) >= .5-1e-12
        assert (1+2*q-2*sqrt(q))**2/q >= (2*sqrt(2)-2)**2-1e-12
        # Check the completion used by (9) and (12), including sign reversals.
        j = rng.randint(-10, 10)
        w = [rng.uniform(-2, 2) for i in range(7)]
        net = j+rng.random()
        prev, paid = 1., 0.
        for v in w:
            after = prev*exp(-abs(v))
            net += v
            paid += prev-after
            assert exp(net)*after <= exp(j+1)*(1+1e-14)
            prev = after
        assert abs(paid+prev-1) < 1e-12
    print('720 action minima, threshold, sign reversal and loss checks.')


if __name__ == '__main__':
    identities()
    hours()
    accounting()
    counting()
    action()
