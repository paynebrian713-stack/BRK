"""Retrospective finite checks for critical-swirl-transport. Not a PDE verifier."""
from fractions import Fraction as F
from itertools import product
from math import comb
import sympy as sp


def operators():
    r, z, t, j, k, ell, D, V, m = sp.symbols("r z t j k ell D V m", positive=True)
    f = sp.Function("f")(r, z, t)
    b = sp.Function("b")(r, z, t)
    c = sp.Function("c")(r, z, t)
    dr = lambda g: sp.diff(g, r)
    dz = lambda g: sp.diff(g, z)
    lap = lambda g, n: dr(dr(g)) + n*dr(g)/r + dz(dz(g))
    adv = lambda g: sp.diff(g, t)+b*dr(g)+c*dz(g)
    assert sp.simplify(adv(r*f)-lap(r*f,-1)
                       -r*(adv(f)-lap(f,1)+(b/r+1/r**2)*f)) == 0
    assert sp.simplify(adv(r*f)-lap(r*f,1)-(b/r-1/r**2)*r*f
                       -r*(adv(f)-lap(f,3))) == 0
    # The backward radial Ito correction is negative after drift -2/r.
    assert sp.simplify(lap(r,1)-2*dr(r)/r + 1/r) == 0
    assert sp.simplify(r*f**3*lap(f,-1)+3*r*f**2*(dr(f)**2+dz(f)**2)
                       -dr(r*f**3*dr(f)-f**4/2)-dz(r*f**3*dz(f))) == 0
    H = ell**4*(1+j)*2**(j/2)*sp.sqrt(V)
    assert sp.simplify(2**(2*j)*V**2/H**4 - ell**-16*(1+j)**-4) == 0
    assert sp.simplify((D**3*ell/ell**16).subs(D,ell**3) - ell**-6) == 0
    assert sp.simplify((r**2)*(D*r**2)**2/r**6-D**2) == 0
    assert sp.simplify(k**4*(k**-2+1/(k*m)) - k**2-k**3/m) == 0


def powers():
    # Track the exponents in kappa for fixed outgoing clock I/L=1, Q/L=1/2.
    I,Q = F(1), F(1,2)
    assert (-I-Q,Q-I,I-Q)==(F(-3,2),F(-1,2),F(1,2))
    for a, b in [(F(1,3),F(1,12)),(F(1),F(3,4))]:
        B7 = -1-1+4*a+1  # propagation squared, axial width, input, active time
        assert B7/4 == b
        assert (4*a-1)/4 == a-F(1,4)
    for a,gamma,power in [(F(1),F(0),F(1,4)),(F(1),F(1,2),F(1,8)),
                          (F(2,3),F(0),F(0)),(F(1,3),F(0),F(-1,4))]:
        p = 4*a+min(-2*a,-1-a)-gamma
        assert (p-1)/4==power
    for g in (F(0),F(1,4),F(1,2),F(3,4)):
        assert (1-g)/2-g/2 == F(1,2)-g


def quartic():
    count = missed = 0
    for ft, inner in product(range(-20,21), repeat=2):
        delta = ft**4-(ft-inner)**4
        terms = [comb(4,i)*ft**(4-i)*inner**i for i in range(1,5)]
        assert delta == sum((-1)**i*v for i,v in enumerate(terms))
        assert abs(delta) <= sum(abs(x) for x in terms)
        missed += (abs(delta)>inner**4)
        count += 1
    return count,missed

def visits():
    # Two spatial cells. Killed paths are zero. Matrices act on columns,
    # so the probability row starts at the receiving time and looks back.
    ops = [((3,1),(1,3)),((2,1),(2,1)),((1,2),(1,2)),((0,3),(3,0))]
    mask = (1,0)
    def apply(a,x):
        return tuple(sum(a[i][j]*x[j] for j in range(2)) for i in range(2))
    words = paths = repeat = 0
    for chain in product(ops,repeat=4):
        # Four transfer steps use a common denominator of 4**4.
        assert all(max(map(sum,A))<=4 and max(map(sum,zip(*A)))<=4 for A in chain)
        initial = (3,-2)
        total = [initial]
        keep = initial
        for A in chain:
            keep = apply(A,(0,keep[1]))
            total.append(apply(A,total[-1]))
        direct = tuple(total[-1][i]-keep[i] for i in range(2))
        by_last = [0,0]
        for s in range(4):
            y = (total[s][0],0)
            for k in range(s,4):
                y = apply(chain[k],y if k==s else (0,y[1]))
            for i in range(2):
                by_last[i] += y[i]
        assert direct == tuple(by_last)
        assert sum(x**4 for x in direct) <= sum((total[s][0]*4**(4-s))**4 for s in range(4))
        honest,duplicate = [0,0],[0,0]
        for p in product(range(2),repeat=5):
            weight=initial[p[0]]
            for k,A in enumerate(chain):
                weight*=A[p[k+1]][p[k]]
            hits=sum(mask[i] for i in p[:4])
            honest[p[-1]]+=weight*(hits>0)
            duplicate[p[-1]]+=weight*hits
            paths+=1
        assert direct==tuple(honest)
        repeat += (honest!=duplicate)
        words+=1
    assert repeat>0
    return words,paths,repeat


def shells():
    # Fixed j gives disjoint birth shells for distinct R.
    cases = 0
    for j, y in product(range(1,18), range(1,129)):
        x = F(y,2**(j+8))
        hits = sum(F(1,2**(i+j+1))<x<=F(1,2**(i+j)) for i in range(12))
        assert hits<=1
        cases+=1
    return cases


if __name__ == "__main__":
    if not __debug__:
        raise RuntimeError("Assertions are required. Run without -O.")
    operators()
    powers()
    print("SymPy",sp.__version__,"identities, clock signs, and exponents passed")
    print("Quartic cases and missed mixed costs",quartic())
    print("Chains, paths, and incorrect repeated sums",visits())
    print("Disjoint shell checks",shells())
