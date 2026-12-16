"""Finite rational checks for proof.md. No PDE discretization or Lean proof."""
from fractions import Fraction as Q
from itertools import product
import json


def checks():
    counts = {}

    def verify(name, ok):
        if not ok:
            raise AssertionError(name)
        counts[name] = counts.get(name, 0) + 1

    c4 = Q(7**7, 4**8)  # coefficient of K_0^8
    k8 = Q(4, 7)**4 * Q(3, 7)**3  # kappa^8
    grid = [Q(0), Q(1, 7), Q(1, 2), Q(1), Q(4, 3), Q(3), Q(18)]
    for p, d in product(grid, [1, 2]):
        # max_{z>=0} 2 p z^(7/8) - d z ; write z=w^8
        root = 7*p/(4*d)
        best = (c4 if d == 1 else c4/128) * p**8
        verify("young_optimizer", 2*p*root**7 - d*root**8 == best)
        for w in grid:
            verify("young_bound", 2*p*w**7 - d*w**8 <= best)

    for x in grid:
        verify("logistic_cut", 2*x**3 >= (x**2-1)*(x+1))
        verify("fixed_weight_balance", 16*x <= (x+4)**2)
    for r, j, g, zj, zg in product(grid[1:], grid, grid, grid, grid):
        y, z = r*j + g/r, r*zj + zg/r
        verify("J_product_power8", zj**4*g*zg**3 <= k8*y*z**7)
        verify("G_product_power16", 2**16*j*g*(zj*zg)**7 <= y**2*z**14)

    # Finite weighted histories. p is exp(int g_lambda), u is exp(lambda).
    # Interleave a true upper comparison for Y and the second inequality's
    # largest allowed increment of integrated dissipation at that comparison.
    levels = [Q(1, 5), Q(1), Q(3)]
    for weights in product(levels, repeat=3):
        for growth in product([Q(1), Q(5, 4), Q(3)], repeat=3):
            factor = Q(1)
            total_diss = Q(0)
            y = Q(1)
            old = weights[0]
            for u, p in zip(weights, growth):
                jump = max(u/old, old/u)
                factor *= jump
                y *= jump
                total_diss += 127*y*(p-1)
                y *= p
                factor *= p
                verify("jump_telescope", y + total_diss <= 128*factor)
                old = u

    for u, v in product(grid[1:], repeat=2):
        # a=u^16, b=v^16, so exp(lambda)=v/u
        verify("block_optimum", ((v/u)*u**2 + (u/v)*v**2)**8 / 128
               == 2*(u*v)**8)
    for i, j, eps in product(range(8), range(8), [Q(1), Q(1, 127), Q(1, 10**6)]):
        a, b = Q(i, 7), Q(j, 7)
        verify("zero_safe_block", (a+eps)*(b+eps) - a*b <= 3*eps)
        verify("weight_clip", max((a+eps)/(b+eps), (b+eps)/(a+eps))
               <= (1+eps)/eps)

    # Fourfold record: W=1. y is Y_G(s)/W and t is sqrt(y).
    for i in range(101):
        t = Q(i, 100)
        y = t*t
        verify("new_field_reverse_triangle", 3+y >= (1+t)**2)
        verify("record_energy", 4-(1-y) == 3+y)
    for w, e in product(grid[1:], repeat=2):
        cap = w/(8*e)
        verify("low_cap_work_square", 4*cap*e*(2*w) == w*w)
        verify("low_field_norm_square", 2*cap*e == w/4)
        verify("high_pairing_square", w**2/(2*w) == w/2)
        verify("fourfold_signed_increment", (4*w-w-w)/2 == w)

    # h_n=4^-n, ell_0=1. Set epsilon=x^2, tail <= x^4.
    for n, x, f in product(range(12), grid[1:4], [Q(1, 2), Q(3, 4), Q(1)]):
        h = Q(1, 4)**n
        b = x*x*8**n
        layer = 8**n/x
        next_b = f*x*x*8**(n+1)
        verify("disjoint_record_windows", next_b >= 4*b)
        verify("energy_layer", layer*x**4 == x*b)
        verify("receiver_hodge", h**3*b**2 == x**4)
        verify("record_error", 8*b*layer*x**4 == 8*x*b**2)
    for n in range(75):
        verify("preliminary_levels", Q(8**(n+1), n+2) >= 4*Q(8**n, n+1))

    # Scalar simultaneous production, not an NS field.
    z, prod = Q(21, 4), Q(6)
    verify("scalar_paired_energy", Q(3, 4)+z == prod)
    verify("scalar_high_water", 1+4*z/3 == 8)
    verify("scalar_Y_growth", c4*prod**8/(128*z**7) == Q(3, 2))
    verify("scalar_mix", 192*k8 * Q(3, 4) > Q(3, 4)**2)
    for u in grid[1:]:
        f = u + 1/u
        verify("scalar_weight_invariance",
               c4*(f*prod)**8/(128*f*(f*z)**7) == Q(3, 2))
    # Scale u -> L u(Lx,L^2t); use powers for space-time statements.
    Y, Z, I, V, h, F_norm = 3, 5, 5, 1, -2, Q(1, 2)
    verify("quartic_homogeneity", 2*V + h == 0)
    verify("normalized_y", Q(3, 2)*h + Y == 0)
    verify("J_interaction", Q(1, 4)*V + Q(7, 8)*Z + Q(1, 8)*Y == I)
    verify("G_axial_interpolation", F_norm/2 + Q(3, 4)*Y + Q(1, 2)*Z == I)
    verify("U_hodge", Q(1, 4)*(Y+Z) == 2)
    verify("signed_integral", I+h == Y)
    return {"scope": "finite rational algebra only", "checks": counts,
            "total": sum(counts.values())}


if __name__ == "__main__":
    print(json.dumps(checks(), indent=2, sort_keys=True))
