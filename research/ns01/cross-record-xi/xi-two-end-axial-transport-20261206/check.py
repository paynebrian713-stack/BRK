from fractions import Fraction as F
from itertools import product


weights = 0
for u, v, Fs, Ft, Ws, Wt in product(
    (F(1, 2), F(1), F(3)), (F(1, 2), F(1), F(2)),
    (-3, -1, 0, 2), (-2, 0, 1, 3), (-2, 1), (-1, 2),
):
    r, rho = u*u, v*v
    Gamma_s, Gamma_t = r*r*Fs, rho*rho*Ft
    Gs, Gt = 2*Fs*Ws/r, 2*Ft*Wt/rho
    zs, zt = F(Ws, 1)/u**5, F(Wt, 1)/v**5
    assert Gs*Gt == 4*Gamma_s*Gamma_t*zs*zt/(u*v)
    m_a = F(9, 4)
    assert Gs*Gt == (4*Gamma_s*Gamma_t/(m_a*u*v))*(m_a*zs*zt)
    weights += 1

distribution = 0
for a, m in product((F(1, 5), F(1), F(3)), range(1, 91)):
    gamma = F(1, m**3)
    transition = a*m
    integral = gamma*transition + a**3/(2*transition**2)
    assert integral == F(3, 2)*a/F(m*m)
    if m > 1:
        assert integral > F(3, 2)*a*gamma
    distribution += 1

splits = 0
for H, L, gamma_root, droot, displacement in product(
    (F(0), F(1, 10), F(1, 2), F(1), F(2), F(10), F(600)),
    (F(1, 4), F(1), F(5)), (F(0), F(1, 10), F(1, 2), F(1)),
    (F(1, 10), F(1), F(10)), (F(0), F(1, 100), F(1), F(10), F(10**5)),
):
    reach = H*droot/L
    gamma = gamma_root**3
    low_kernel = H <= L
    far = not low_kernel and displacement > reach
    low_arrival = not low_kernel and not far and H*gamma_root**2 <= L
    remaining = not (low_kernel or far or low_arrival)
    assert sum((low_kernel, far, low_arrival, remaining)) == 1
    if far:
        assert H*droot/displacement < L
    if remaining:
        assert displacement <= reach and H > L
        assert gamma**2 * H**3 > L**3
    splits += 1

scales = 0
for j, g, lam in product(range(1, 15), range(1, 9), (F(1, 20), F(1), F(5))):
    ma = F(2)
    Mj = ma * 2**j
    Mn = Mj * 4**g
    root_d = 1 / Mj
    r, rho = 1/Mj, 1/Mn
    ratio = F(1, 2**g)
    Gamma_s, Gamma_t = ma/Mj, F(1)
    H = Gamma_s*Gamma_t*ratio/(ma*root_d)
    L = F(1, 3)
    assert ratio**2 == rho/r and H == ratio
    assert H*root_d/L == Gamma_s*Gamma_t*ratio/(L*ma)
    assert (rho/lam)/(r/lam) == ratio**2
    assert Gamma_s*Gamma_t*ratio/((ma*lam)*(root_d/lam)) == H
    scales += 1

assert F(1, 1536) + 2*F(1, 3072) == F(1, 768)
assert F(1, 768) + F(1, 256) == F(1, 192)
assert sum(F(1, denominator) for denominator in (48, 96, 192, 768, 256)) == F(1, 24)

for label, count in (
    ("two-end radial weights", weights),
    ("weak-L3 event integration", distribution),
    ("disjoint arrival cases", splits),
    ("original plateau scales", scales),
):
    print(f"{label}: {count}")
