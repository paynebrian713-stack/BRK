"""Retrospective exact checks; the continuum NS arguments are in README.md.

Finite record tables and rational vectors check allocation algebra only.
They are not samples of NS solutions or counterexamples to the original gate.
"""
from fractions import Fraction as Q
from pathlib import Path
import json
import sympy as s

checks = []


def record(name, condition):
    ok = bool(condition)
    checks.append({"name": name, "passed": ok})
    if not ok:
        raise AssertionError(name)


def same(name, lhs, rhs=0):
    record(name, s.simplify(lhs-rhs) == 0)


A, B, M = s.symbols("A B M", positive=True)
delta = 1/(64*A*A)
cstar = 1/(512*A*A*B)
same("near-end mild contribution", 2*A*M*M*s.sqrt(delta/(M*M)), M/4)
same("far-end nonlinear contribution remaining", M-M/2-M/4, M/4)
same("physical dissipation per doubling", delta/(4*B*M), 1/(256*A*A*B*M))
same("critical weighted cost per doubling", M/2*delta/(4*B*M), cstar)
same("derivative heat kernel L1 exponent", -s.Rational(4, 2)+s.Rational(3, 2), -s.Rational(1, 2))
same("derivative heat kernel L3/2 exponent", -2+3/(2*s.Rational(3, 2)), -1)
same("third derivative heat kernel L1 exponent", -3+s.Rational(3, 2), -s.Rational(3, 2))
same("third derivative heat kernel L3/2 exponent", -3+3/(2*s.Rational(3, 2)), -2)

# Recheck the exponents used by the upstream v0.50 record-count estimate.
same("CFZ d=0 q=9 p=3", 2/s.Integer(3)+3/s.Integer(9), 1)
same("CFZ nonlinear exponent", 2/(1-3/s.Integer(9)), 3)
same("g radial energy cross-term", s.Rational(1, 4)-s.Rational(1, 2), -s.Rational(1, 4))
same("g energy relative to Dc", s.Rational(1, 2)+s.Rational(1, 4), s.Rational(3, 4))
same("b L3 interpolation", s.Rational(1, 2)/2+s.Rational(1, 2)/6, s.Rational(1, 3))
same("b L4 interpolation", s.Rational(1, 4)/2+s.Rational(3, 4)/6, s.Rational(1, 4))
same("f squared L12/5 interpolation", s.Rational(3, 10)+s.Rational(7, 10)/6, s.Rational(5, 12))
same("swirl Young conjugacy", s.Rational(7, 10)+s.Rational(3, 10), 1)
same("swirl Young energy exponent", s.Rational(6, 5)*s.Rational(10, 3), 4)
same("swirl Gronwall power", s.Rational(10, 3)/2, s.Rational(5, 3))

# A genuine Cartesian axisymmetric meridional initial field: no swirl,
# positive physical dissipation. This only excludes a zero-additive
# pointwise domination m*D <= C*Dc; it is not an active-gate witness.
x, y, z = s.symbols("x y z", real=True)
r = s.symbols("r", positive=True)
phi = s.exp(-x*x-y*y-z*z)
b_cart = (2*x*z*phi, 2*y*z*phi, 2*(1-x*x-y*y)*phi)
same("meridional Cartesian divergence", sum(s.diff(u, v) for u, v in zip(b_cart, (x, y, z))))
same("meridional swirl component", x*b_cart[1]-y*b_cart[0], 0)
br = 2*r*z*s.exp(-r*r-z*z)
bz = 2*(1-r*r)*s.exp(-r*r-z*z)
grad_square = s.diff(br, r)**2+s.diff(br, z)**2+(br/r)**2+s.diff(bz, r)**2+s.diff(bz, z)**2
D_initial = s.integrate(s.integrate(s.expand(grad_square)*r, (r, 0, s.oo)), (z, -s.oo, s.oo))
record("meridional physical dissipation strictly positive", D_initial > 0)

# Exact floor-log and first record attainment, including plateaus and endpoints.
peaks = list(map(Q, [1, 1, Q(3, 2), 2, 2, 3, 4, 4, 8, 8, 12, 16, 16, 24, 32]))


def level(v):
    n, threshold = 0, Q(2)
    while threshold <= v:
        n += 1
        threshold *= 2
    return n


levels = list(map(level, peaks))
times = {n: next(i for i, value in enumerate(peaks) if value >= 2**n)
         for n in range(1, max(levels)+1)}
pair_cases = 0
partition_cases = 0
duplicate_example = None
for i in range(len(peaks)):
    for j in range(i+1, len(peaks)):
        n = levels[j]-levels[i]
        crossed = [h for h, t in times.items() if i < t <= j]
        assert len(crossed) == n
        for J in range(1, 6):
            if peaks[j] >= 2**J*peaks[i]:
                assert n >= J
                pair_cases += 1
                shares = {h: Q(1, n) for h in crossed}
                assert sum(shares.values(), Q(0)) == 1
                assert all(value <= Q(1, J) for value in shares.values())
                partition_cases += 1
                if n > 1 and duplicate_example is None:
                    duplicate_example = {"s_index": i, "t_index": j,
                                         "unweighted_cut_multiplicity": n,
                                         "normalized_total": "1"}
record("rational record count and J-gap cases", pair_cases > 0)
record("record partition including plateaus and endpoints", partition_cases == pair_cases)
record("unweighted record cuts duplicate a pair", duplicate_example["unweighted_cut_multiplicity"] > 1)
record("flat running peak has no active amplitude gate",
       all(not (Q(1) <= Q(1, 2**J)) for J in range(1, 6)))

# Nonsymmetric energy form, with a fixed nonzero antisymmetric part.
def dot(v, w):
    return sum((a*b for a, b in zip(v, w)), Q(0))


def add(v, w):
    return tuple(a+b for a, b in zip(v, w))


def sub(v, w):
    return tuple(a-b for a, b in zip(v, w))


def mult(c, v):
    return tuple(c*x for x in v)


def energy_form(v, w):
    return dot(v, w)+Q(2, 5)*(v[0]*w[1]-v[1]*w[0])


record("finite antisymmetric example within sector bound", Q(4, 25) < Q(1, 3))
record("finite form is not symmetric", energy_form((Q(1), Q(0)), (Q(0), Q(1))) !=
       energy_form((Q(0), Q(1)), (Q(1), Q(0))))

source_vectors = {i: (Q((i % 5)-2, 3), Q(3-(i % 7), 4)) for i in range(len(peaks))}
bilinear_cases = 0
prefix_cases = 0
lambda_cases = 0
variance_cases = 0
strict_variance_seen = False
prefix_total = Q(0)
prefix_atoms = {}
for j in range(1, len(peaks)):
    q = (Q((j % 4)+1, 3), Q((j % 3)-1, 2))
    zcut = (Q(1, 7), Q(-2, 9))
    q0 = add(q, zcut)
    for J in (1, 2):
        # Some zero and fractional weights are intentional.
        weights = {i: Q((i+2*j) % 4, 5) for i in range(j)
                   if peaks[j] >= 2**J*peaks[i]}
        a_total = sum(weights.values(), Q(0))
        atom_weights = {}
        for i, w in weights.items():
            n = levels[j]-levels[i]
            for h, t in times.items():
                if i < t <= j:
                    atom_weights.setdefault(h, {})[i] = w/n
        assert sum((sum(ws.values(), Q(0)) for ws in atom_weights.values()), Q(0)) == a_total
        raw = -sum((w*energy_form(source_vectors[i], q) for i, w in weights.items()), Q(0))
        pieces = Q(0)
        neg_self = Q(0)
        defects = []
        for h, ws in atom_weights.items():
            ah = sum(ws.values(), Q(0))
            if ah == 0:
                continue
            ph = mult(1/ah, tuple(sum((w*source_vectors[i][k] for i, w in ws.items()), Q(0))
                                 for k in (0, 1)))
            dh = sub(q0, ph)
            work = -ah*energy_form(ph, q)
            assert work == ah*(-dot(q, q)+energy_form(dh, q)-energy_form(zcut, q))
            pieces += work
            neg_self -= ah*dot(q, q)
            defects.append((ah, dh))
            prefix_atoms[(J, h)] = prefix_atoms.get((J, h), Q(0))+work
        assert pieces == raw
        assert neg_self == -a_total*dot(q, q)
        if a_total:
            p_total = mult(1/a_total, tuple(sum((w*source_vectors[i][k] for i, w in weights.items()), Q(0))
                                          for k in (0, 1)))
            d_total = sub(q0, p_total)
            second_moment = sum((ah*dot(dh, dh) for ah, dh in defects), Q(0))
            variance = sum((ah*dot(sub(dh, d_total), sub(dh, d_total)) for ah, dh in defects), Q(0))
            assert second_moment == a_total*dot(d_total, d_total)+variance
            variance_cases += 1
            strict_variance_seen |= variance > 0
        for v in range(j+1):
            original_mass = sum((w for i, w in weights.items() if i <= v), Q(0))
            split_mass = sum((sum((w for i, w in ws.items() if i <= v), Q(0))
                              for ws in atom_weights.values()), Q(0))
            assert original_mass == split_mass
            lambda_cases += 1
        prefix_total += raw
        assert sum(prefix_atoms.values(), Q(0)) == prefix_total
        prefix_cases += 1
        bilinear_cases += 1
record("signed work allocation on non-symmetric form", bilinear_cases > 0)
record("negative receiver self energy paid once", bilinear_cases == prefix_cases)
record("all finite prefixes conserve signed work", prefix_cases > 0)
record("joint cumulative birth weights conserve mass", lambda_cases > 0)
record("weighted defect norm variance identity", variance_cases > 0)
record("split defect squares can introduce a strict extra cost", strict_variance_seen)

Ccount = s.symbols("Ccount", positive=True)
beta = s.Rational(1, 256)
eps = beta/4
kappa = beta/(4*Ccount)
same("tail criterion coefficient", eps+kappa*Ccount, beta/2)
record("tail criterion is strictly below original coefficient", beta/2 < beta)

# Physical parabolic scaling.
same("critical weighted physical dissipation scale", 1+1-2, 0)
same("physical total dissipation scale", 1-2, -1)
same("original Pc scale", -2+2*(2+1)-2-2, 0)
same("record-allocated signed work scale", -2+4-2, 0)
same("old-source absolute pair bound scale", 2+1+1, 4)

output = {
    "task": "xi-peak-renewal-signed-allocation-20261209",
    "classification": "retrospective exact auxiliary checks; analytic proofs in README.md",
    "passed": all(c["passed"] for c in checks),
    "named_check_count": len(checks),
    "checks": checks,
    "finite_algebra_cases": {
        "amplitude_gap_cases": pair_cases,
        "partition_cases": partition_cases,
        "signed_bilinear_cases": bilinear_cases,
        "prefix_cases": prefix_cases,
        "cumulative_weight_cases": lambda_cases,
        "weighted_variance_cases": variance_cases,
        "unnormalized_cut_duplication": duplicate_example,
    },
    "analytic_constants": {
        "near_cutoff_delta": "1/(64*A^2)",
        "critical_cost_c_star": "1/(512*A^2*B)",
        "root_beta": "1/256",
        "late_record_threshold_kappa": "beta/(4*C_count)",
        "meridional_initial_D_mu": str(D_initial),
    },
    "scope": {
        "finite_tables_are_NS_histories": False,
        "actual_NS_numerical_simulation": False,
        "late_record_net_action_bound_proved": False,
        "original_Pc_target_settled": False,
        "new_Lean_receipt": False,
        "independent_peer_review": False,
        "novelty_confirmed": False,
    },
}
Path(__file__).with_name("check.json").write_text(
    json.dumps(output, ensure_ascii=False, indent=2)+"\n", encoding="utf-8")
print(json.dumps({"passed": output["passed"], "named_check_count": len(checks),
                  "cases": output["finite_algebra_cases"], "D_initial": str(D_initial)}, ensure_ascii=False))
