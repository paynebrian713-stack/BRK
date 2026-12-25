"""Retrospective finite checks. No continuum or NS claim is verified here."""
from fractions import Fraction as F
from itertools import product
import sympy as sp


def algebra():
    r, x, s, E, K, c, q = sp.symbols('r x s E K c q', positive=True)
    # s=1-d0. Potential on outward steps, and the closed cap E<=K.
    assert sp.simplify(x/r-s/r**2-x**2/(4*s)+(x-2*s/r)**2/(4*s)) == 0
    val = sp.exp(c*K)-sp.integrate(c*sp.exp(c*q), (q, E, K))
    assert sp.simplify(val-sp.exp(c*E)) == 0
    assert sp.simplify(val.subs(E, K)-sp.exp(c*K)) == 0
    # Powers in the two norm estimates: inf, L1, transition exponent.
    sup = -F(1,2) + 2
    l1 = -2 - F(1,2) + 1
    assert sup == -l1 == F(3,2)
    for n in range(41, 241):
        d = F(1,n)
        assert 2*(F(3,4)+d) - d + l1 == d
        assert sup - 2*(F(3,4)-d) == 2*d
        assert d + 2*(F(3,4)+d) - sup == 3*d
        assert (1-d) - 6*d == 1-7*d > 0
    print('SymPy', sp.__version__, 'potential, layer integral and 200 exponent choices passed')


def caps():
    # Each row and column is sub-Markov. At fixed remaining budget the
    # true profile is bounded by the step from the next full-budget layer.
    B = ((F(1,2), F(1,4)), (F(1,8), F(5,8)))
    count = strict = 0
    for costs in product(range(3), repeat=6):
        g = (F(3), F(2))
        layers = [g]*5
        losses = [F(0)]*5
        for i in range(3):
            new = []
            for k in range(5):
                propagated = [sum(w*y for w,y in zip(row, layers[k])) for row in B]
                truncated = [sum(w*y for w,y in zip(row, layers[k-costs[2*i+j]]))
                             if k >= costs[2*i+j] else F(0)
                             for j,row in enumerate(B)]
                assert all(0 <= a <= b for a,b in zip(truncated, propagated))
                loss = sum(y*y for y in layers[k])-sum(y*y for y in propagated)
                assert loss >= 0
                losses[k] += loss
                new.append(truncated)
                strict += int(truncated != propagated)
                count += 1
            layers = new
        for k in range(5):
            assert losses[k]+sum(y*y for y in layers[k]) <= sum(y*y for y in g)
    assert strict > 0
    print('Cap comparisons and strict drops', count, strict)

def intervals():
    profiles = pairs = wide = 0
    for mid in product(range(4), repeat=5):
        # Piecewise constant W on unit cells. Superlevels are unions
        # of integer intervals. Check multiplicity and layer area exactly.
        profiles += 1
        for length in (1, 2, 3, 4):
            selected = [set() for _ in mid]
            for level in range(3):
                starts = [i for i,y in enumerate(mid)
                          if y > level and (i == 0 or mid[i-1] <= level)]
                ends = [i+1 for i,y in enumerate(mid)
                        if y > level and (i+1 == len(mid) or mid[i+1] <= level)]
                assert len(starts) == len(ends)
                spans = [(a,b) for a,b in zip(starts,ends) if b-a >= length]
                pairs += len(starts)
                wide += len(spans)
                assert len({a//length for a,b in spans}) == len(spans)
                assert len({b//length for a,b in spans}) == len(spans)
                small = []
                for a,b in spans:
                    selected[a//length].add(level)
                    small.extend(((2*a,2*a+length), (2*b-length,2*b)))
                assert all(z[1] <= t[0] for z,t in zip(small,small[1:]))
            assert length*sum(len(y)**2 for y in selected) <= sum(y*y for y in mid)
    print('Profiles, level pairs and wide pairs', profiles, pairs, wide)


def common_weights():
    checked = mismatch = direction = 0
    # The weights here are in integer units. Both endpoints are tested
    # with the same observable. Never renormalize them separately.
    sites = (-1, 0, 1)
    for u,v in product(range(4), repeat=2):
        for a,b in product(sites, repeat=2):
            for values in product(sites, repeat=3):
                ga,gb = values[a+1],values[b+1]
                q = min(u,v)
                raw = u*ga - v*gb
                assert raw == q*(ga-gb)+(u-q)*ga-(v-q)*gb
                assert abs(raw) <= abs(u-v)+2*q*int(a != b)
                for m,n in product((0,1), repeat=2):
                    new = m*u*ga - n*v*gb
                    err = (1-m)*u*abs(ga)+(1-n)*v*abs(gb)
                    assert abs(new-raw) <= err
                    assert min(raw, new) >= new - err
                    mismatch += int(m != n and new != raw)
                    direction += int(new*raw < 0)
                    checked += 1
    # Exhaust all 2x2 joint tables and unmatched excess on just one side.
    plans = 0
    for a,b,c,d in product(range(3), repeat=4):
        for excess in (-2,-1,0,1,2):
            left = (a+b+max(excess,0), c+d)
            right = (a+c, b+d+max(-excess,0))
            assert min(sum(left),sum(right)) == a+b+c+d
            for x,y in product(sites, repeat=2):
                delta = (left[0]-right[0])*x+(left[1]-right[1])*y
                assert abs(delta) <= abs(excess) + 2*(b+c)
                plans += 1
    assert direction and mismatch
    print('Weight cases, changed by one-sided cut, sign reversals, plans',
          checked, mismatch, direction, plans)


if __name__ == '__main__':
    algebra()
    caps()
    intervals()
    common_weights()
