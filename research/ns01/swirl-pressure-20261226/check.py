"""Algebra and finite witnesses only. This is not an NS solver or a proof of convergence."""
from fractions import Fraction as R
import sympy as s

Q = s.Rational
r, z, t = s.symbols("r z t", positive=True)


def zero(f):
    value = s.factor(s.cancel(f))
    assert value == 0, value


def dr(f):
    return s.diff(f, r)


def dz(f):
    return s.diff(f, z)


def integral(f):
    return sum(a / (j + 1) for (j,), a in s.Poly(s.cancel(f), r).terms())


# Equations (2)-(6), real polynomial data with vanishing boundary terms.
p = s.Function("p")(r, z)
F = s.Function("F")(r, z)
Z = F - r * dr(p)
lap = lambda f: dr(dr(f)) + dz(dz(f))
zero(-lap(Z) + dr(Z)/r + dz(dz(F)) - r*dr(lap(p) + dr(p)/r - dr(F)/r))
for freq in [1, 2, 5]:
    for order in [3, 4]:
        Zp = r**2 * (1-r)**order
        Fp = Zp + (-dr(dr(Zp)) + dr(Zp)/r)/freq**2
        Gp = r**2 * (1-r)**2
        Rp = Fp - 2*Zp
        defect = integral(Fp*Zp - Zp**2)
        zero(freq**2*defect - integral(dr(Zp)**2 + (Zp/r)**2/2))
        assert integral(Fp**2 - Rp**2) == 4*defect > 0
        for sigma in [Q(1, 2), 1]:
            loss = integral((2*sigma*Gp-Rp)**2 + Fp**2-Rp**2)/(8*sigma)
            zero(integral(-Gp*Zp-sigma*Gp**2/2-Fp**2/(8*sigma)+Gp*Fp/2)+loss)
            assert loss > 0
print("Pressure PDE, 6 frequency profiles, 12 signed square budgets OK")

# The actual fourth-power PDE transformed to plane density, (7), (29), (35).
v, b, x, m, eta, beta, sigma, Z0 = s.symbols("v b x m eta beta sigma Z0")
F = s.Function("F")(t, r, z)
W = F**2
H = r**2 * W
M = r**2 * F
q = r*dr(M) - Q(3, 2)*M
# div(v,b) = -v/r, and (D_t-Delta3)W from the original swirl equation.
DtW = lap(W)+dr(W)/r-3*(dr(F)**2+dz(F)**2)-4*(v/r+1/r**2)*W
base = r**2*DtW + r*v*W - lap(H)
zero(base + dr(3*H/r) - 3*((-r*v-1)*W - r**2*(dr(F)**2+dz(F)**2)))
zero(base + dr(3*H/(2*r)) -
     3*((-r*v-1-Q(1, 4))*W - (q**2+(r*dz(M))**2)/r**4))
Alo = m**3/10
Ahi = Alo.subs(m, Q(5, 4)) + Q(3, 16)*(m**2-Q(25, 16))
zero((Alo-Ahi).subs(m, Q(5, 4)))
zero(s.diff(Alo-Ahi, m).subs(m, Q(5, 4)))
for A0, J0 in [(Alo, 9*m**4/100-3*m**3/10), (Ahi, 9*m**2/64-Q(75, 128))]:
    a0 = s.diff(A0, m)
    zero(a0**2+6*A0-3*m*a0-J0)
    af = a0.subs(m, M)
    Af = A0.subs(m, M)
    jf = J0.subs(m, M)
    zero(base+dr((Q(3, 2)-6*Af/M**2)*H/r)
         - 3*((-r*v-1-Q(1, 4))*W+(jf-(q+af)**2-(r*dz(M))**2)/r**4))
print("Local density, radial flux, both parts of truncated gradient square OK")

# Source and pressure coefficients, (9)-(14), (27), (30)-(32).
def phi(x, m, beta, sigma, eta):
    return (beta*x+1/(8*sigma)-beta/4)*m**2-x**2*m/2-eta*x**3


bst = Z0+3*eta*Z0**2
sst = 1/(Z0+2*eta*Z0**2)
K = Z0**2/2 + 2*eta*Z0**3
zero(phi(Z0*m, m, bst, sst, eta)-K*m**2*(m-1/(4*Z0)))
zero(phi(Q(1, 4), 1/(4*Z0), beta, sst, eta))
zero(x**4/8 + 54 - x**3 - (x-6)**2*(x**2+4*x+12)/8)
zero(Q(1, 6)+16*x**3/3-x-(4*x-1)**2*(2*x+1)/6)
raw = phi(x, m, Q(5, 4), s.Integer(1), 1)
zero(raw.subs(x, m/2) + Q(5, 4)*(9*m**4/100-3*m**3/10)
     - m**2*(-Q(3, 16)+9*m**2/80))
zero(raw + Q(5, 4)*(9*m**2/64-Q(75, 128))
     - ((5*x/4-Q(3, 256))*m**2-x**2*m/2-x**3-Q(375, 512)))
hits = total = 0
for i in range(161):
    xx = R(i, 32)
    for j in range(193):
        mm = R(j, 32)
        J = 9*mm**4/100-3*mm**3/10 if mm <= R(5, 4) else 9*mm**2/64-R(75, 128)
        val = phi(xx, mm, R(5, 4), R(1), R(1))
        psi = val + 5*J/4
        assert val <= R(3, 8)*mm**2*(mm-R(1, 2))
        if val > 0:
            assert mm > R(1, 2) and R(3, 20) < xx < 5*mm/2
        if psi > 0:
            hits += 1
            assert mm > R(5, 4) and R(3, 320) < xx < 5*mm/2
            assert psi <= R(5, 4)*R(320, 3)**2*mm**2*xx**3
        total += 1
assert 0 < hits < total
print("Both thresholds, grid, positive Psi count", total, hits)

# The smooth partition in (21) must include a boundary correction.
rho, a, c = s.symbols("rho a c", positive=True)
d2 = r**2+rho**2-2*r*rho*c+a**2
mixed = dr(s.diff(d2**(-Q(1, 2)), rho))
zero(mixed - c/d2**Q(3, 2) - 3*(r-rho*c)*(rho-r*c)/d2**Q(5, 2))
test = r**2*(1-r)**2
omega = (1-r)**2
kernel = 1+r**2
original = -integral(kernel*dr(test))
near = -integral(omega*kernel*dr(test))
middle = integral((1-omega)*dr(kernel)*test)
correction = -integral(dr(omega)*kernel*test)
assert correction != 0 and original == near + middle + correction
# Powers in weighted Schur row and column integrals after axial or angular integration.
L, delta = s.symbols("L delta", positive=True)
def power_tail(power, start):
    assert power < -1
    return -start**(power+1)/(power+1)


def power_head(power, end):
    assert power > -1
    return end**(power+1)/(power+1)


zero(r**2 * power_tail(-Q(7, 2), L*r) - Q(2, 5)*r**(-Q(1, 2))*L**(-Q(5, 2)))
zero(power_head(Q(3, 2), a/L)/a**4 - Q(2, 5)*a**(-Q(3, 2))*L**(-Q(5, 2)))
zero(power_head(Q(1, 2), delta*r)/r**2 - Q(2, 3)*delta**Q(3, 2)/s.sqrt(r))
zero(rho*power_tail(-Q(5, 2), rho/delta) - Q(2, 3)*delta**Q(3, 2)/s.sqrt(rho))
print("Angular derivative, nonzero boundary correction and four Schur powers OK")

# Perspective contraction for the share, (36)-(41).
h, u, dh, du, th, chi, J, n = s.symbols("h u dh du th chi J n")
P = (h-u)**2/h
Ph, Pu = s.diff(P, h), s.diff(P, u)
zero(h*Ph+u*Pu-P)
zero(Ph+Pu+(1-u/h)**2)
zero(s.diff(Ph, h)*dh**2+2*s.diff(Ph, u)*dh*du+s.diff(Pu, u)*du**2
     - 2*h*(du/h-u*dh/h**2)**2)
psi = raw + Q(5, 4)*J
plus = s.symbols("plus")
income = Q(5, 4)*((x-n-Q(1, 4))*m**2+J)-plus
zero(income - (psi-plus-m**2/8+x**2*m/2+x**3-Q(5, 4)*n*m**2))
zero(chi*th**2*income+th**2*m**2/8-th*x**2*m/2-x**3
     - (chi*th**2*(psi-plus-Q(5, 4)*n*m**2)
        +(chi*th**2-th)*x**2*m/2+(chi*th**2-1)*x**3+(1-chi)*th**2*m**2/8))

# Finite, positive transport example. A single past injection remains visible.
old = [R(3), R(0), R(0), R(1)]
tag = [R(0)]*4
later = 0
for step in range(80):
    def move(field, j):
        return (3*field[j]+field[(j-1) % 4]+field[(j+1) % 4])/6
    injection = [R(int(step == 4 and j == 1)) for j in range(4)]
    full = [o+w for o, w in zip(old, tag)]
    before = [o**2/v if v else R(0) for o, v in zip(old, full)]
    old = [move(old, j) for j in range(4)]
    tag = [move(tag, j)+injection[j] for j in range(4)]
    for j, (o, w) in enumerate(zip(old, tag)):
        assert o >= 0 and w >= 0
        assert o**2/(o+w) <= move(before, j)
        later += int(step > 4 and j != 1 and w > 0)
        if step == 5 and j == 3:
            assert w == 0  # opposite site is two moves from the injection
        if step >= 6:
            assert w > 0
assert later == 2 + (80-6)*3
print("Homogeneity, dissipation, residual pressure and 80 finite transport steps OK")

# Masked-source bound in the convex step and the subset minimum (43).
from random import Random
zero(Ph + th*Pu - ((1-th)*Ph-th*(1-u/h)**2))
rng = Random(176181)
negative = blocked = 0
for trial in range(240):
    count = 1 + trial % 8
    supply = [rng.randrange(0, 700) for _ in range(count)]
    net = [rng.randrange(-90, 990) for _ in range(count)]
    best = min(sum(net[i] if subset & (1 << i) else supply[i] for i in range(count))
               for subset in range(1 << count))
    assert best == sum(min(j, p) for j, p in zip(supply, net))
    negative += int(min(net) < 0)
    blocked += int(best < min(sum(net), sum(supply)))
assert negative > 0 and blocked > 0
assert sum(min(j, p) for j, p in zip([100, 0], [0, 100])) == 0
print("Weighted-source term, subset minima, negative and mismatched groups", 240, negative, blocked)
