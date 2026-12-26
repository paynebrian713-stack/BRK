"""Symbolic algebra and finite examples only. No continuum PDE is verified."""
from fractions import Fraction as Q
import math
import random
import sympy as sp


def zero(expr):
    reduced = sp.simplify(expr)
    assert reduced == 0, reduced


# (4)-(5). Pull back the scalar transport and both diffusion operators.
t, r, z = sp.symbols("t r z", positive=True)
A, Z, P, T = [sp.Function(k)(t) for k in ["A", "Z", "P", "T"]]
a = A.diff(t)/A
x = r/A
y = A**2*(z-Z)
v = a*r
b = Z.diff(t)-2*a*(z-Z)
X, Y, H, K = sp.symbols("X Y H K")
zero(v.diff(r)+v/r+b.diff(z))
zero(sp.det(sp.Matrix([x, y]).jacobian([r, z]))*x-r)
def material(g):
    return g.diff(t)+v*g.diff(r)+b*g.diff(z)


def lap5(g, r0, z0):
    return g.diff(r0, 2)+3*g.diff(r0)/r0+g.diff(z0, 2)


def pull(g):
    return g.subs({X:x, Y:y, H:P, K:T})


for expr in [X*Y, X**2*K + Y**3*H, X**4*Y**3*H*K]:
    g = pull(expr)
    lhs = (material(g)-lap5(g, r, z)).subs({P.diff(t):A**(-2), T.diff(t):A**4})
    rhs = (pull(expr.diff(H)-expr.diff(X,2)-3*expr.diff(X)/X)/A**2
           + A**4*pull(expr.diff(K)-expr.diff(Y,2)))
    zero(lhs-rhs)
# The sign in (5) can also be checked for non-commuting constant matrices.
L = sp.Matrix([[0,1],[-1,-2]])
L0 = sp.Matrix([[0,2],[0,-1]])
assert L*L0 != L0*L
for n in range(1,10):
    assert L**n-L0**n == sum((L**(n-1-k)*(L-L0)*L0**k for k in range(n)),sp.zeros(2))
# (6), radial mass from the Gaussian-Laplace integral.
p, rho, q = sp.symbols("p rho q", positive=True)
sub = q/(1+4*p*q)
zero(sub.diff(q)-(1+4*p*q)**(-2))
zero(rho**2*sp.integrate(sp.exp(-rho**2*q),(q,0,1/(4*p)))-(1-sp.exp(-rho**2/(4*p))))
print("Pullback, Jacobian, Duhamel order and radial heat mass OK")

rng = random.Random(260826)
for trial in range(1500):
    values = [Q(rng.randrange(1,91),rng.randrange(1,49)) for _ in range(7)]
    lengths = [Q(rng.randrange(1,77),1000) for _ in values]
    tau = sum(lengths)
    P0 = sum(d/u**2 for d,u in zip(lengths,values))
    Q0 = sum(d*u**4 for d,u in zip(lengths,values))
    assert P0**2 * Q0 >= tau**3
    R = Q(rng.randrange(1,50),20)
    # Normalized short checkpoint, (17).
    D = Q(rng.randrange(1,100),10)**2
    assert min(1,R*R*D)**2*D <= (R*D)**2
    # Time average domination for decreasing weights.
    arr = [rng.randrange(0,700) for _ in range(12)]
    weights = sorted([rng.randrange(0,500) for _ in arr],reverse=True)
    average = max(Q(sum(arr[:k]),k) for k in range(1,len(arr)+1))
    assert sum(i*j for i,j in zip(arr,weights)) <= average*sum(weights)
print("1500 anisotropic histories, short cutoffs and decreasing weights OK")

# (19)-(22). Integrate over a discrete cylindrical measure with two masks.
for trial in range(900):
    hroot = Q(rng.randrange(1,61),20)
    h = hroot**2
    drift = Q(rng.randrange(1,161),20)
    b0 = drift+hroot
    radii = [hroot*Q(i,4) for i in range(1,10)]
    steps = [[Q(rng.randrange(1,80),16) for _ in radii] for _ in range(4)]
    V = [sum(f*f for f in row) for row in steps]
    dt = h/(2*len(steps))
    en = dt*sum(f/r0**2 for row in steps for r0,f in zip(radii,row))
    fee = dt*sum(f*f/(r0**2*M) for row,M in zip(steps,V) for r0,f in zip(radii,row))
    lam = b0 * V[trial % len(V)]*Q(rng.randrange(6,16),10)
    for kind in [0,1]:
        Zi = Zo = Zs = 0
        for row,M in zip(steps,V):
            for r0,f in zip(radii,row):
                if not ((kind == 0 and b0*M <= lam) or
                        (kind == 1 and b0*M > lam and b0*en*f <= lam)):
                    continue
                if r0 <= hroot:
                    Zi += dt*f*f
                    Zs += dt*f*f/r0**2
                else:
                    Zo += dt*f*f/r0**4
        assert Zi <= h*lam/b0 and Zo <= lam/(h*b0)
        assert Zs <= (fee if kind==0 else 1)*lam/b0
for j in range(90):
    h = Q(1,2**j)
    c = 1-3*h/8
    start = 1-h/4
    assert start-c == h/8 and (1-c)/(start-c)==3
    assert c-(1-h)==5*h/8 and c-(1-h/2)==h/8
assert Q(3,32)-Q(1,64)==Q(5,64)
assert 1-Q(1,64)==Q(63,64)
print("900 two-gate budgets, 90 time blocks, retained net coefficients OK")

# (24). One Fourier mode, *before* the final inverse Laplacian. Use an even
# two-point probability as a discrete filter. A plateau approximation to the
# smooth early transition has exactly the same two asymptotic heat parameters.
def response(length, compressed):
    tau = 5/8
    if compressed:
        # A=exp(a*s) in the transition, then sqrt(length).
        duration = length**3
        rate = math.log(length)/(2*duration)
        p = -math.expm1(-2*rate*duration)/(2*rate)+(tau-duration)/length
        q = math.expm1(4*rate*duration)/(4*rate)+(tau-duration)*length**2
        stretch = math.sqrt(length)
    else:
        p = q = tau
        stretch = 1.
    radial = -math.expm1(-length**2/(16*p))
    xi = 1/stretch**2
    return length*radial*xi*math.exp(-q*xi**2)*2*math.sin(length*xi/2)**2


for compressed, exponent in [(False,5),(True,3)]:
    seq = [response(2.**(-k),compressed) for k in range(4,19)]
    power = math.log2(seq[-2]/seq[-1])
    assert abs(power-exponent)<0.0001, power
    print("Compressed",compressed,"last dyadic power",round(power,6))

# Check both limiting Hodge profiles with a compact smooth even filter.
# Drop only positive constants. The inverse heat time u=1/(tau+d+v)
# leaves an axial heat density sqrt(u) after the radial Jacobian cancels.
def hodge_limits(z0, grid, radius=1.):
    dx=1./grid
    a=[(i+0.5)*dx for i in range(grid)]
    weights=[math.exp(-1/(1-y*y)) for y in a]
    scale=sum(weights)
    out5=out3=0.
    n=grid*20
    for i in range(n):
        u=(i+.5)*4/(3*n)
        window=min(.125,1/u-.75)
        weight=math.sqrt(u)*math.exp(-radius**2*u/4)*window*4/(3*n)
        def second(y):
            return math.exp(-y*y*u/4)*(y*y*u*u/4-u/2)
        d4=math.exp(-z0*z0*u/4)*(3*u*u/4-3*z0*z0*u**3/4+z0**4*u**4/16)
        smoothed=sum(w*(second(z0+y)+second(z0-y)) for w,y in zip(weights,a))/(2*scale)
        out5-=weight*d4
        out3+=weight*(second(z0)-smoothed)
    return out5,out3


for pos in [0.,2.5]:
    lo=hodge_limits(pos,48)
    hi=hodge_limits(pos,96)
    print("Delayed limiting Hodge signs at r=1, z=",pos,tuple(round(v,8) for v in hi))
    assert all(abs(a-b)<abs(b)*1.e-3 for a,b in zip(lo,hi))
    assert all((y<0 if pos==0 else y>0) for y in hi)
