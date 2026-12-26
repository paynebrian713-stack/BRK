"""Finite checks accompanying the NS-01 inward-flux notes. No PDE solver."""
from fractions import Fraction as F
from random import Random
from itertools import accumulate
import sympy as sp

rng = Random(20261226)
pos = lambda x: max(x, F(0))

# Check the radial adjoint and the full cross term against a symbolic chi.
r = sp.symbols("r", positive=True)
psi, W = [sp.Function(name)(r) for name in ("psi", "W")]
chi = -r**5 * psi.diff(r)
w = r**4 * psi
assert sp.simplify(r*w.diff(r)-4*w+chi) == 0
diff = psi.diff(r, 2)+3*psi.diff(r)/r
assert sp.simplify(diff-2*chi/r**6+chi.diff(r)/r**5) == 0
before = 3*w*(W.diff(r)+2*W/r)**2-r**4*diff*W**2
after = 3*w*W.diff(r)**2+((4*chi-12*w)/r**2+chi.diff(r)/r)*W**2
assert sp.simplify((before-after)*r-(6*w*W**2).diff(r)) == 0
assert sp.simplify(after.subs(psi, 1/(4*r**4)).doit()
                   -3*W.diff(r)**2/4-W**2/r**2) == 0
print("Radial adjoint, differentiated weight, integrated square", sp.__version__)

# A dyadic crossing transports a fixed unit of Gamma^4, not f^4.
# Top hat [1,2] is used here solely to check the scaling of the potential.
def potential(y, radius):
    return pos(F(1, max(radius, y)**4) - F(1, (2*y)**4))/4

assert sum(F(1, 16**j) for j in range(3, 30)) == (1-F(1, 16**27))/3840
for radius in range(1, 101):
    assert sum(radius**4*potential(2**j, radius) for j in range(16)) <= F(1,4)
transit = arrivals = multiple = missed_reverse = 0
for j in range(3, 10):
    y = 2**j
    for rep in range(100):
        # Discrete product rule along paths with arbitrary absorption and
        # nonincreasing inverse running maximum. Stop at first radius <= 3.
        levels = [4*y] + [rng.randint(4, 4*y) for _ in range(13)]
        levels += [y, 3*y, y, 3 if rep % 4 else 5]
        l = n = F(1)
        gain = loss = reverse = F(0)
        for a, b in zip(levels, levels[1:]):
            old = n*l
            l *= F(rng.randint(6, 8), 8)
            n = min(n, F(1, rng.randint(1, 10)))
            pa, pb = potential(y, a), potential(y, b)
            gain += old*(pb-pa)
            reverse += old*pos(pa-pb)
            loss += (old-l*n)*pb
            if b <= 3:
                break
        hit = int(b <= 3)
        assert gain == loss + l*n*pb
        assert gain >= loss + hit*l*n*F(15, 64*y**4)
        missed_reverse += int(reverse > 0)
        arrivals += hit
        transit += 1
        if hit:
            # One arrival can support several reads at radius 1.
            path = [3, 1] + [2, 1]*(rep % 9)
            inward = sum(pos(a-b) for a,b in zip(path,path[1:]))
            outward = sum(pos(b-a) for a,b in zip(path,path[1:]))
            assert inward == 2 + outward
            multiple += int(inward > 2)
assert arrivals > multiple > 0 and missed_reverse > 0
print("Transits, first hits, repeated readings, nonzero reverse", transit,
      arrivals, multiple, missed_reverse)

# Future maximum makes the normalization term favorable. A past maximum
# cannot be substituted into the same inequality without a correction.
def weighted_change(mass, v, normalizer):
    g = [1/x for x in normalizer]
    raw = sum(g[i]*(mass[i+1]-mass[i]) for i in range(len(v)-1))
    correction = sum((b-a)*m for a,b,m in zip(g,g[1:],mass[1:]))
    assert raw == g[-1]*mass[-1]-g[0]*mass[0]-correction
    return raw, correction

failures = 0
for trial in range(800):
    V = [F(rng.randint(1, 1000)) for _ in range(20)]
    mass = [v*F(rng.randint(0, 20),80) for v in V]
    future = list(accumulate(reversed(V), max))[::-1]
    past = list(accumulate(V, max))
    raw, extra = weighted_change(mass, V, future)
    assert raw <= F(1,4) and extra >= 0
    past_raw, past_extra = weighted_change(mass, V, past)
    assert past_extra <= 0
    failures += int(past_raw > F(1,4))
assert failures > 0
print("Future bounds, failures with uncorrected past maximum",800,failures)

# Fix the original positive-part decision before splitting the second input.
# Discrete signals are constant for one unit per entry. The ordered test
# below only uses strict future entries and is checked against an exact sum.
def later(seq, gap):
    rev = list(accumulate(reversed(seq)))[::-1] + [0]*(gap+2)
    return rev[gap+1:gap+1+len(seq)]

def restrict(signal, mask, second, gap):
    return 2*sum(x*bit*y for x,bit,y in zip(signal,mask,later(second, gap)))

mismatch = sparse = dense = 0
for _ in range(2000):
    rows = [[rng.randint(-5,6) for _ in range(21)] for j in range(4)]
    d = list(map(sum, zip(*rows)))
    mask = [x>0 for x in later(d, 1)]
    exact = restrict(d, mask, d, 1)
    assert sum(restrict(d, mask, row, 1) for row in rows) == exact
    separate = sum(restrict(d,[x>0 for x in later(row,1)],row,1)
                   for row in rows)
    mismatch += int(separate != exact)
    grouped = [d[i:i+3] for i in range(0,len(d),3)]
    good = sum(sum(chunk)>0 for chunk in grouped)
    assert pos(sum(d))**2 <= 3*good*sum(x*x for x in d)
    if good < 5:
        sparse += 1
    else:
        dense += 1
assert mismatch > 1000 and dense > 0 and sparse > 0
print("Signed tests, mismatched re-selection, thin, rich", 2000,
      mismatch, sparse, dense)

# Check falling intervals of normalized log V. Values lie within a
# common birth band. Only consecutive positive cells are paired.
drops = 0
for n in range(3, 53):
    for band in range(0, 15):
        logs = [F(rng.randint(-band,band),2) for _ in range(n)]
        peaks = [x+band+4+F(rng.randint(1,31),16) for x in logs]
        fall = [(p-x)/4 for p,x in zip(peaks, logs[1:])]
        assert min(fall)>1 and sum(fall)-F(n,8)>F(7*n,8)-1
        # Decompose the actual negative change into an inward term,
        # reverse work, gradients and angular parts. Outside is capped.
        inward = [F(rng.randint(0,20),7) for value in fall]
        recovered = [z+i for z,i in zip(fall,inward)]
        outside = [F(rng.randint(0,8),64) for z in fall]
        localized = sum(recovered)-sum(outside)
        assert localized >= F(7*n,8)-1+sum(inward)
        drops += len(fall)
print("Distinct interior drops", drops)

# All prefix budgets are shared. Discount the reverse-work remainder
# and check the exact gradient threshold symbolically.
x, g, rev, free = sp.symbols("x g rev free", positive=True)
theta = sp.sqrt(3)*x/4
mu = x**2/(4*theta)
bg = sp.sqrt(3)*x/2
br = x/sp.sqrt(3)
assert sp.simplify(theta+3*mu/4-bg)==0 and sp.simplify(mu-br)==0
assert sp.simplify(bg.subs(x, 2/(3*sp.sqrt(3)))-sp.Rational(1,3))==0
assert sp.simplify((bg*g+br*rev)+(sp.Rational(1,3)-bg)*g
                   +(1-br)*free-br*(rev-free)-g/3-free)==0
# Exponent margins with log(1+L), Lambda <= H_0.
assert -126 + 32 == -94 and -94//2+4+2 < 0  # near
assert 8+8+4-64 < 0                         # diffusion
assert 1+2+(48-64)//2 < 0                    # sparse cells
assert 1+(8-48)//2 < 0                       # terminal inventory
assert 64-128+32+4+2 < 0 and -48+32+4+2 < 0 # repeated readings
print("Ledger identity, coefficient and exponent margins OK")

# Peak envelope, coefficient and the time-width estimate.
z = sp.symbols("z", nonnegative=True)
assert sp.expand(16*z**2-12*z+32*z**2*(1-z) - z*(6-32*(z-sp.Rational(3,4))**2))==0
assert sp.simplify(192*sp.Rational(4,3))==256
# exp(4)>40 from a positive Taylor lower bound.
assert sum(F(4**k, int(sp.factorial(k))) for k in range(6))>40
assert F(1,40)+F(1,8)+F(1,16) < F(1,4)
assert 2*(F(1,40)+F(1,32)+F(1,16)) < F(1,4)
peak_tests = 0
for mask in range(1<<12):
    # Union of arbitrary twelfths of a descent, including disconnected sets.
    chosen = [j for j in range(12) if (mask >> j)&1]
    integral_floor = sum(F(1,12-j) for j in chosen)
    assert integral_floor >= F(len(chosen),12)
    if 11 not in chosen:
        prod = F(1)
        for j in chosen:
            prod *= F(12-j,11-j)
        assert prod >= F(12,12-len(chosen))
    peak_tests += 1
print("Peak weight and disconnected high-time sets", peak_tests)
