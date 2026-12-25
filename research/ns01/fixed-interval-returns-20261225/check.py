"""Finite, retrospective checks only. Python 3 and SymPy. No NS solver."""
from fractions import Fraction as F
from itertools import product
from random import Random
import sympy as sp


def verify_diffusion():
    a, b = sp.symbols("a b", real=True)
    x, y = sp.symbols("x y", positive=True)
    f = (x-y)**2/(x+y)
    assert sp.cancel(sp.diff(f, x)-(x-y)*(x+3*y)/(x+y)**2) == 0
    assert sp.cancel(sp.diff(f, x, x)-8*y*y/(x+y)**3) == 0
    H = f.subs({x: a**4, y: b**4})
    assert sp.cancel(H-(a*a-b*b)**2*(a*a+b*b)**2/(a**4+b**4)) == 0
    d1, d2 = sp.symbols("d1 d2")
    cross = -sp.diff(H, a, b)*d1*d2 + sp.diff(H, b, a)*d1*d2
    assert sp.cancel(cross) == 0
    assert sp.diff(H, a, b).subs({a: 1, b: 2}) != 0
    checks = 0
    for i, j in product(range(-8, 9), repeat=2):
        if i == j == 0:
            continue
        A, B = F(i, 4), F(j, 4)
        assert (A*A-B*B)**2 <= (A**4-B**4)**2/(A**4+B**4) <= 2*(A*A-B*B)**2
        u = {a: sp.Rational(i, 4), b: sp.Rational(j, 4)}
        assert (sp.diff(H, a)**2-144*a*a*H).subs(u) <= 0
        assert abs(sp.diff(H, a, a).subs(u)) <= 164*u[a]**2
        checks += 1
    return checks


def verify_grid():
    # A discrete analogue of the L2 maximal chain, including the terminal
    # point. Dyadic maxima are taken before the spatial norm.
    rng = Random(137)
    tests = 0
    for depth in range(1, 9):
        for trial in range(16):
            n = 2**depth
            data = [[rng.randrange(65) for _ in range(19)] for _ in range(n+1)]
            for x in range(19):
                row = [v[x] for v in data]
                cost = 0
                for j in range(depth+1):
                    h = n//(2**j)
                    cost += max(abs(row[t+h]-row[t]) for t in range(0, n, h))
                assert max(abs(v-row[0]) for v in row) <= cost
                assert max(row)-min(row) <= 2*cost
                tests += 1
    # Each time is close to uniform, but the common lower envelope vanishes.
    n = 100
    p = [[F(i != j, n-1) for j in range(n)] for i in range(n)]
    assert max(sum(abs(x-F(1, n)) for x in r) for r in p) == F(2, n)
    assert sum(min(r[i] for r in p) for i in range(n)) == 0
    return tests


def verify_endpoints():
    rng = Random(245)
    tests = families = 0
    for n in (12, 20, 32):
        for case in range(120):
            # One cell of length one, R=1. Each bin has constant density.
            actual = [rng.randrange(4, 13) for _ in range(n)]
            low = [rng.randrange(4) != 0 for _ in range(n)]
            rate = [rng.randrange(1, 5) if yes else 0 for yes in low]
            common = [p-rng.randrange(4) for p in actual]
            K, sigma = 4, F(1, 4)
            p0 = max(actual)
            receipt = sum(F(r*p, n) for r, p in zip(rate, actual))
            payment = receipt/4
            original = receipt-payment
            clipped = sum(F(r*p, n) for r, p in zip(rate, common))-payment
            assert original-clipped <= K*sum(F(p-w, n) for p, w in zip(actual, common))
            if original < sigma*p0 or clipped < original/2:
                continue
            a = sigma/(16*K)
            left, right = [], []
            for idx, target in [(range(n), left), (reversed(range(n)), right)]:
                need = a*p0
                for j in idx:
                    if not low[j]:
                        continue
                    h = min(F(1, n), need/common[j])
                    if h:
                        target.append((j, h))
                    need -= h*common[j]
                    if not need:
                        break
                assert need == 0 and sum(h for j, h in target) >= a
            families += 1
            for i, h in left:
                for j, k in right:
                    assert i < j
                    length = F(j-i+1, n)-h-k
                    mass = sum(F(common[m], n) for m in range(i, j+1))-h*common[i]-k*common[j]
                    kept = sum(F(rate[m]*common[m], n) for m in range(i, j+1))
                    kept -= h*rate[i]*common[i]+k*rate[j]*common[j]
                    assert length >= 6*a and 6*a*p0 <= mass <= p0
                    assert kept-payment >= 3*sigma*p0/8
                    tests += 1
    assert families > 200
    return families, tests

def verify_pairing():
    count = 0
    n = 14
    for mask in range(1 << n):
        visits = [i for i in range(n) if mask & (1 << i)]
        if len(visits) < 4:
            continue
        pairs = list(zip(visits[::2], visits[1::2]))
        assert sum(j-i for i, j in pairs) <= n
        bound = F(8*n, len(visits))
        kept = [(i, j) for i, j in pairs if j-i <= bound]
        assert len(kept) >= F(len(visits), 8)
        occupied = [t for i, j in kept for t in range(i, j+1)]
        assert len(occupied) == len(set(occupied))
        count += 1
    # An alternating family demonstrates why an immediate successor
    # cannot be asserted by incidence counting alone.
    for colors in (2, 4, 8, 16):
        seq = [i % colors for i in range(128)]
        assert all(a != b for a, b in zip(seq, seq[1:]))
        assert max(seq.count(c) for c in range(colors)) == 128//colors
    # For each integer length h, h intervals contain a given bin.
    # Their total 1/h^2 weight is 1/h. This is the discrete logarithm.
    for k in range(8):
        lengths = range(2**k, 2**(k+1))
        overlap = sum(F(1, h*h) for h in lengths for _ in range(h))
        assert F(1, 2) <= overlap <= 1
    return count


def verify_gap():
    counts = [0, 0, 0]
    # Use H=1. The two selected positive times have combined value >=3/2.
    # Here v is the signed contribution under the common density.
    for x, y, z, cost, err in product(range(-6, 3), range(-6, 3), range(-6, 3),
                                     range(6), (-1, 0, 1)):
        v = [F(3, 4), F(x, 4), F(y, 4), F(z, 4), F(3, 4)]
        T = sum(v)+F(err, 16)
        A = F(cost, 8)
        if T-A >= F(1, 4):
            counts[0] += 1
        elif A >= F(1, 4):
            counts[1] += 1
        else:
            assert T < F(1, 2)
            assert v[0] > 0 and min(v[1:-1]) < 0 and v[-1] > 0
            assert sum(max(0, -s) for s in v[1:-1]) >= F(15, 16)
            counts[2] += 1
    assert min(counts) > 0
    return counts


if __name__ == "__main__":
    if not __debug__:
        raise RuntimeError("Assertions must be enabled")
    print("SymPy", sp.__version__, "diffusion test points:", verify_diffusion())
    print("dyadic chains:", verify_grid())
    print("endpoint profiles and cuts:", verify_endpoints())
    print("return lists:", verify_pairing())
    print("gap classes:", verify_gap())
