"""Exact symbolic identities and finite illustrative checks, not a PDE verifier."""
from fractions import Fraction as R
from random import Random
import sympy as s

def zero(p):
    p = s.cancel(s.expand(p))
    assert p == 0, p

def integral(p):
    return sum(a / (j+1) for (j,), a in s.Poly(s.cancel(p), r).terms())

r, z, t = s.symbols("r z t", positive=True)
psi = s.Function("psi")(r,z)
dr = lambda x: s.diff(x, r)
dz = lambda x: s.diff(x, z)
v, b = -dz(psi)/r, dr(psi)/r
w, om = -v, dz(v)-dr(b)
lap = lambda p: dr(dr(p))+dr(p)/r+dz(dz(p))
L1 = lambda p: -lap(p)+p/r**2
zero(dr(v)+v/r+dz(b))
zero(L1(w)-dz(om))
zero(L1(1/r))
u = s.Function("u")(r,z)
zero(L1(r*u)+r*(lap(u)+2*dr(u)/r))
zero(2*(dr(v*b)+v*b/r)+dz(b**2-v**2)+2*v*om)
# (2), (3). Express the derivative cross terms as radial divergences.
g, pi = s.Function("g")(r,z), s.Function("pi")(r,z)
Z = 2*dr(g)+g/r
zero(g*Z*r-dr(r*g**2))
zero(r*g*Z**2-4*r*g*dr(g)**2-g**3/r-4*dr(g**3)/3)
zero(-g*pi*Z-(g*pi**2-g*(pi+Z)**2+g*Z**2)/2)
zero(r*g**2*(L1(g)-dz(om)) -
     (2*r*g*(dr(g)**2+dz(g)**2)+g**3/r+2*r*g*dz(g)*om
      -dr(r*g**2*dr(g))-dz(r*g**2*(dz(g)+om))))
print("Meridional pressure, curl, signed interval square and Hodge relation OK")

# (8), radial integration by parts and outward displacement.
R0, a, V = s.symbols("R0 a V", real=True)
m = (r+R0)**2
zero(-a*s.diff(m,R0)+V*dr(m)+dr(dr(m))-dr(m)/r -
     (2*(r+R0)*(V-a)-2*R0/r))
flux = r*m*u*dr(u)+(m-r*dr(m)/2)*u**2
zero(r*m*u*(dr(dr(u))+3*dr(u)/r) -
     (dr(flux)-r*m*dr(u)**2+(r*dr(dr(m))-dr(m))*u**2/2))
zero(r*(dr(r*u)**2+u**2)-r**3*dr(u)**2-dr(r**2*u**2))
# (12). Manufacture pressure frequency modes with compact endpoint data.
for j in [3,4,5]:
    p = r*(1-r)**j
    aa, bb = integral(r**2*dr(p)**2), integral(p**2)
    zero(integral((r*dr(p)+2*p)**2)-aa-2*bb)
    assert aa >= bb/4
    q = -r*dr(p)
    zero(integral(r**2*p*q) - 3*integral(r**2*p**2)/2)
    for k in [1,2,5,11]:
        rhs = -dr(dr(p))-dr(p)/r+p/r**2+k*k*p
        src = s.integrate(s.cancel(rhs/k),r)
        src = src-src.subs(r,1)
        zero(integral(r**2*rhs*p)-aa-bb/2-k*k*integral(r**2*p**2))
        zero(integral(r**2*rhs*p)+k*integral(r*src*(r*dr(p)+2*p)))
        assert integral(r**2*p**2) <= 3*integral(r**2*src**2)/4
print("Weighted balance, 12 manufactured radial frequency modes OK")

# (9), (11). Discrete nonincreasing tail weights with prefix energy constraints.
rng = Random(262617)
for trial in range(450):
    count = rng.randint(2,35)
    ns = [rng.randint(0,13) for _ in range(count)]
    wt = sorted([rng.randint(0,20) for _ in range(count)], reverse=True)+[0]
    E = 0
    left = right = mixed = 0
    for j in range(count):
        E += ns[j]
        diss = rng.randint(0, E)
        E -= diss
        left += wt[j]*diss
        right += wt[j]*ns[j]
        if wt[j]:
            mixed += R((wt[j]**2-wt[j+1]**2)*E, wt[j])
    assert left <= right and mixed <= 2*right
# (17) and (21).
for i in range(3000):
    I = R(rng.randrange(1,500),20)
    G4 = R(rng.randrange(1,900),100)
    Qb = I/2+R(rng.randrange(1,500),5)
    Yupper = 4*Qb+(64*G4-8)*I
    assert 2*I+Yupper/2 <= (6+64*G4)*Qb
    P = rng.randrange(1,80)
    d = R(rng.randrange(1,80),10)**3
    rad = R(rng.randrange(1,80),10)**3
    # Rational upper bound for r >= P*d and r^3 >= P^3*d*rad^2.
    rr = max(P*d, R(P)*(1+d*rad**2))
    assert rr >= P*d and rr**3 >= P**3*d*rad**2
    assert d*(rr+rad)**2/rr**3 <= R(4,P)
print("450 energy prefixes and 3000 branch coefficient / radius cases OK")

# (22), signed split after allocating a single source measure.
for trial in range(250):
    n = rng.randint(3,20)
    costs = [R(rng.randint(1,80),9) for i in range(n)]
    gains = [R(rng.randint(-8,40),9) for i in range(n)]
    norm2 = sum(x*x/y for x,y in zip(gains,costs))
    gamma = R(rng.randint(1,100),8)
    clipped = sum(min(x,gamma*y) for x,y in zip(gains,costs))
    assert clipped >= sum(gains)-norm2/(4*gamma)
# (24)-(29), constants, angles, geometric sums including partial last time.
for n in range(1,65):
    zero(sum(R(1,2**j) for j in range(1,n+1)) - (1-R(1,2**n)))
    zero(sum(R(j,2**j) for j in range(1,n+1)) - (2-R(n+2,2**n)))
    assert sum(4*2**j for j in range(n-1)) <= 2*2**n
for CH in [R(1,16),R(1),R(127,45),R(7),R(100)]:
    crit = min(R(1,16), 1/(16*CH))
    delta = crit/4
    assert R(3,4)-12*delta >= R(9,16)
    assert R(1,8)-2*CH*delta >= R(3,32)
rho, c, h = s.symbols("rho c h")
zero(r**2+rho**2-2*r*rho*c+h**2-rho**2*(1-c**2)-((r-rho*c)**2+h**2))
# (30)-(31). Illustrative periodic discrete convolution, conservative finite difference.
def derivative(arr):
    return [arr[(i+1) % len(arr)]-x for i,x in enumerate(arr)]

def mass(arr):
    return sum(abs(x) for x in arr)

for trial in range(256):
    size, width = 37, rng.randint(1,14)
    J = [R(rng.randrange(60),7) for i in range(size)]
    filt = [R(int(i<width),width) for i in range(size)]
    avg = [sum(J[(i-k) % size] for k in range(width))/width for i in range(size)]
    rem = [x-y for x,y in zip(J,avg)]
    assert not sum(rem)
    assert mass(derivative(avg)) <= mass(derivative(filt))*mass(J)
    assert mass(derivative(J)) <= mass(derivative(rem))+mass(derivative(avg))
print("250 signed group cases, time sums, angular inequality, thresholds and 256 axial filters OK")
