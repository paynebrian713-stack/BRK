"""Finite checks for NS-01. These checks do not prove the continuous estimates."""
from fractions import Fraction as F
from itertools import product
import cmath
import math
import sympy as sp


def exact_identities():
    a, b, x, y, c = sp.symbols('a b x y c', positive=True)
    u, v = sp.symbols('u v', real=True)
    # The reverse radial SDE has diffusion sqrt(2).
    reverse = (-u - 1/x) * sp.diff(sp.log(x), x) + sp.diff(sp.log(x), x, 2)
    assert sp.simplify(reverse + u/x + 2/x**2) == 0
    assert sp.simplify((a + b*x)**2/x - 4*a*b - (a - b*x)**2/x) == 0
    assert sp.simplify((u-2/x)**2 - (u*u - 4*(u/x-1/x**2))) == 0
    # Edge difference and the exact unused part, before taking a positive part.
    diff = u**2/x + v**2/y - (u-v)**2/(x+y)
    unused = (y*u+x*v)**2/(x*y*(x+y))
    assert sp.simplify(diff-unused) == 0
    for sign in (1, -1):
        dp, dn = (a, 0) if sign == 1 else (0, a)
        bound = dp**2/(4*c*x) - c*(sp.sqrt(x)-dp/(2*c*sp.sqrt(x)))**2 - dn
        assert sp.simplify(bound - (sign*a-c*x)) == 0
    # We allow signs in the amplitudes.
    assert sp.expand((u+v)**4) == u**4 + 4*u**3*v + 6*u**2*v**2 + 4*u*v**3 + v**4
    assert (1-1)**4 != 1**4 + (-1)**4
    assert (2+1)**4 > 2**4 + 1**4
    assert F(2, 1) - F(3, 2) == 4*F(1, 8)
    print('SymPy', sp.__version__, 'log drift, cost, sign, mixed powers and squares OK')


def visits():
    count = protected = exceptional = 0
    # quarter ticks. A visit preceded by a low instant in the last unit
    # must be assigned a deterministic low input at most two units earlier.
    for low_bits in product((0, 1), repeat=10):
        low = [0] + [i+1 for i, bit in enumerate(low_bits) if bit]
        for hit in range(11):
            count += 1
            block = hit//4
            # Restart at an admissible birth. A prior witness can be
            # replaced by the birth itself, with a shorter clock gap.
            for birth in low:
                if birth <= hit:
                    now = any(birth <= i <= hit and hit-i <= 4 for i in low)
                    assert now == any(0 <= hit-i <= 4 for i in low)
            if any(0 <= hit-i <= 4 for i in low):
                first = min(i for i in low if 4*block-4 <= i <= 4*block+4)
                assert 0 <= hit-first <= 8
                protected += 1
            else:
                assert hit > 4 and all(i not in low for i in range(hit-4, hit+1))
                exceptional += 1
    assert protected and exceptional
    # Cumulative bills on the same interval may not be added.
    assert max(8, 2) < 8 + 2
    print('Visit cases, removed and high-only', count, protected, exceptional)

def signed_kernel():
    n = 29
    # A single radius, even angular factor and even radial cut.
    def kernel(j):
        u = (j + n//2) % n - n//2
        if u == 0 or abs(u) > 7:
            return 0.0
        d = u/1000
        angles = [math.pi*(i+0.5)/240 for i in range(240)]
        value = sum(math.sin(th)**2/(d*d+2*(1-math.cos(th)))**2.5
                    for th in angles)
        return d * value / 240

    k = [kernel(i) for i in range(n)]
    assert k[1] > 0 and k[-1] < 0
    assert max(abs(k[i]+k[-i]) for i in range(n)) < 1e-13
    def dft(s, l):
        return sum(t*cmath.exp(-2j*math.pi*i*l/n) for i,t in enumerate(s))
    assert abs(dft(k, 0)) < 1e-10
    worst = 0.0
    for trial in range(13):
        m = [((3*z+trial)**2 % 13) * (z%5 != trial%5) for z in range(n)]
        g = [sum(k[(y-z)%n]*m[z] for z in range(n)) for y in range(n)]
        for y in range(n):
            twin = sum(abs(k[i])*(m[(y-i)%n]-m[(y+i)%n]) for i in range(1, n//2+1))
            assert abs(g[y]-twin) < 1e-9
        for l in range(n):
            z1, z2 = dft(g, l), dft(k, l)*dft(m, l)
            worst = max(worst, abs(z1-z2)/max(1, abs(z1), abs(z2)))
    assert worst < 1e-8
    print('Signed reflection and DFT on 13 grids, largest scaled error', worst)


def levels():
    # Piecewise linear W, constant responses on open edges and two
    # radius-dependent caps. Integer levels allow exact integration.
    cases = pairs = pos = neg = common = 0
    D = F(0)
    for interior in product(range(4), repeat=4):
        w = (0,) + interior + (0,)
        grad = [b-a for a,b in zip(w, w[1:])]
        for caps in ((0,1), (1,2), (0,0), (2,0)):
            for p in (-1, 0, 1):
                cases += 1
                vals = [(p+i%3, 1-i%4) for i in range(len(grad))]
                raw = sum(t*(max(0, w[i+1]-cap)-max(0,w[i]-cap))
                          for i, row in enumerate(vals) for cap,t in zip(caps,row))
                budget = sum(g*g for g in grad)
                P = G = envelope = 0
                D = F(0)
                for level in range(max(w)):
                    active = [i for i,g in enumerate(grad)
                              if min(w[i], w[i+1]) <= level < max(w[i], w[i+1])]
                    assert len(active)%2 == 0
                    for i, j in zip(active[::2], active[1::2]):
                        pairs += 1
                        assert grad[i] > 0 > grad[j]
                        x, y = grad[i], -grad[j]
                        u,v = [sum(t for cap,t in zip(caps,vals[h]) if cap<=level)
                               for h in (i,j)]
                        P += u-v
                        pos += u>v
                        neg += u<v
                        common += u==v!=0
                        G += x+y
                        D += F(max(0,u-v)**2, x+y)
                        envelope += F(u*u, x) + F(v*v, y)
                assert P == raw and G == budget and D <= envelope
                assert max(0,P)**2 <= budget*D
    assert min(pos,neg,common) > 0
    print('Level cases, pairs, positive, negative, equal nonzero', cases, pairs, pos, neg, common)


if __name__ == '__main__':
    exact_identities()
    visits()
    signed_kernel()
    levels()
