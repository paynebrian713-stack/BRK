"""Exact auxiliary checks for the actual-cut/Hilbert-tail audit.

The continuum proofs are in README.md. Matrix examples check identities and
sharpness of a stated relaxation; they are not NS histories or original-gate
counterexamples. No PDE solver or infinite-matrix eigenvalue routine is used.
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


r, z = s.symbols("r z", positive=True)
f = s.Function("f")(r, z)
br, bz = s.Function("br")(r, z), s.Function("bz")(r, z)
L5 = lambda h: s.diff(h, r, 2)+3*s.diff(h, r)/r+s.diff(h, z, 2)
Lm = lambda h: s.diff(h, r, 2)-s.diff(h, r)/r+s.diff(h, z, 2)
same("radial conjugacy r^-2 Lminus r^2", Lm(r*r*f)/(r*r), L5(f))
same("actual drift conjugacy includes 2U",
     (br*s.diff(r*r*f, r)+bz*s.diff(r*r*f, z))/(r*r),
     br*s.diff(f, r)+bz*s.diff(f, z)+2*br*f/r)
same("physical divergence versus five-dimensional divergence",
     (s.diff(br, r)+3*br/r+s.diff(bz, z))-
     (s.diff(br, r)+br/r+s.diff(bz, z)), 2*br/r)

# A non-symmetric finite propagation with the two different reference measures.
W3 = s.diag(1, 2, 3)
R2 = s.diag(1, 4, 9)
W5 = W3*R2
S1 = s.Matrix([[1, s.Rational(1, 3), 0], [0, 1, s.Rational(1, 4)], [s.Rational(1, 5), 0, 1]])
S2 = s.Matrix([[1, 0, s.Rational(1, 7)], [s.Rational(1, 6), 1, 0], [0, s.Rational(1, 8), 1]])
T2 = W3.inv()*S2.T*W3
adj5 = W5.inv()*S2.T*W5
record("two-measure adjoint conjugacy", adj5 == R2.inv()*T2*R2)
g = s.Matrix([1, -2, s.Rational(3, 2)])
psi = s.Matrix([-s.Rational(1, 3), 2, -1])
Z, Y = S1*g, adj5*psi
physical_pair = (g.T*W3*(W3.inv()*S1.T*W3)*T2*R2*psi)[0]
cut_pair = (Z.T*W5*Y)[0]
same("actual cut factorization with both measures", physical_pair, cut_pair)
record("ordinary transpose is not the physical adjoint",
       (Z.T*W3*S2.T*R2*psi)[0] != cut_pair)

x, y = s.symbols("x y", positive=True)
kernel = 1/((x+y)*s.sqrt(y))
convex_num = (3*x*x+10*x*y+15*y*y)
same("Schur convexity polynomial", s.diff(kernel, y, 2),
     convex_num/(4*y**s.Rational(5, 2)*(x+y)**3))
record("Schur convexity polynomial positive", convex_num.is_positive)
same("Schur continuous integral", s.integrate(kernel, (y, 0, s.oo)), s.pi/s.sqrt(x))
d = s.symbols("d", real=True)
same("logarithmic Carleman kernel",
     s.exp(d/2)/(1+s.exp(d)), (1/(2*s.cosh(d/2))).rewrite(s.exp))
same("Carleman full mass", s.integrate(2/(1+x*x), (x, 0, s.oo)), s.pi)
same("logarithmic edge loss upper constant",
     2*s.integrate(x*s.exp(-x/2), (x, 0, s.oo)), 8)
c = s.symbols("c", positive=True)
same("unmasked compact core trace derivative",
     s.diff(s.log((1+c)/(1-c))/2, c), 1/(1-c*c))
same("hard gap mask can destroy positivity",
     s.Matrix([[0, s.Rational(1, 2)], [s.Rational(1, 2), s.Rational(1, 3)]]).det(),
     -s.Rational(1, 4))

# Integer moment identities and signed coupled time weights.
moment_cases = 0
for i in range(7):
    for h in range(7):
        n = i+h+1
        for cc in (Q(0), Q(1, 4), Q(1, 2), Q(9, 10)):
            core = cc**n/n
            tail = (1-cc**n)/n
            assert core+tail == Q(1, n)
            assert 0 <= core <= Q(1, n)
            assert 0 <= tail <= Q(1, n)
            moment_cases += 1
record("moment core and tail preserve each original share", moment_cases == 196)

def dot(v, w):
    return sum((a*b for a, b in zip(v, w)), Q(0))


nu, J = 6, 2
sources = {j: (Q(j-2, 3), Q(4-j, 5)) for j in range(nu)}
receivers = {n: (Q((n % 4)-1, 2), Q((n % 5)-2, 3)) for n in range(nu, nu+7)}
weights = {(j, n): Q((2*j+3*n+1) % 7, 7)
           for j in sources for n in receivers if n-j >= J}
raw = -sum((w*dot(sources[j], receivers[n])/Q(n-j)
            for (j, n), w in weights.items()), Q(0))
signed_cases = 0
for cc in (Q(0), Q(1, 4), Q(1, 2), Q(9, 10)):
    vc = -sum((w*cc**(n-j)*dot(sources[j], receivers[n])/Q(n-j)
               for (j, n), w in weights.items()), Q(0))
    vt = -sum((w*(1-cc**(n-j))*dot(sources[j], receivers[n])/Q(n-j)
               for (j, n), w in weights.items()), Q(0))
    assert vc+vt == raw
    # Exact integration of the generating-function representation.
    generated = -sum((w*dot(sources[j], receivers[n])/
                      Q((nu-1-j)+(n-nu)+1)
                      for (j, n), w in weights.items()), Q(0))
    assert generated == raw
    signed_cases += 1
record("signed coupled-gate moment representation", signed_cases == 4)
frozen = -sum((weights.get((j, nu), Q(0))*dot(sources[j], receivers[n])/Q(n-j)
              for (j, n) in weights), Q(0))
record("freezing the receiver-dependent birth gate changes the answer", frozen != raw)
record("finite coupled kernel contains both signs",
       any(dot(sources[j], receivers[n]) > 0 for j, n in weights) and
       any(dot(sources[j], receivers[n]) < 0 for j, n in weights))

# Exact rational finite blocks exhibit nondecay, independently of any
# infinite-dimensional norm computation. Uniform vector on [R,2R) has
# squared norm R and Rayleigh quotient sum(H_ih)/R > 1/4.
blocks = []
for gap in (1, 2, 4, 16, 64, 256, 1024):
    R = gap
    total = sum((Q(R-abs(n-3*R), n) for n in range(2*R+1, 4*R)), Q(0))
    quotient = total/R
    assert 2*R+1 >= gap
    assert quotient >= Q(R, 4*R-1) > Q(1, 4)
    blocks.append({"J": gap, "R": R, "dimension": R,
                   "exact_lower_bound": f"{R}/{4*R-1}",
                   "Rayleigh_display_only": float(quotient)})
record("finite blocks stay above 1/4 for growing gap", len(blocks) == 7)

tail_blocks = []
for gap in (1, 4, 16, 64):
    for cc in (Q(1, 2), Q(3, 4), Q(9, 10), Q(99, 100)):
        R = gap
        while cc**(2*R+1) > Q(1, 2):
            R *= 2
        assert (1-cc**(2*R+1))*Q(R, 4*R-1) > Q(1, 8)
        tail_blocks.append({"J": gap, "c": str(cc), "R": R,
                            "tail_Rayleigh_strict_lower": "1/8"})
record("finite boundary-tail blocks stay above 1/8", len(tail_blocks) == 16)

# The core loses c^J entrywise; the omitted tail has at least 1-c^J
# of each eligible pair's share. This is not a signed-integral comparison.
for gap in (1, 2, 8):
    for n in range(gap, gap+20):
        for cc in (Q(0), Q(1, 2), Q(9, 10)):
            assert cc**n <= cc**gap
            assert 1-cc**n >= 1-cc**gap
record("core smallness does not make the discarded share small", True)

# Receiver negative self energy and threshold terms split once.
def form(v, w):
    return dot(v, w)+Q(2, 5)*(v[0]*w[1]-v[1]*w[0])


q = (Q(2, 3), Q(-1, 4))
zcut = (Q(1, 9), Q(1, 7))
q0 = tuple(a+b for a, b in zip(q, zcut))
decomp_cases = 0
for cc in (Q(1, 4), Q(1, 2), Q(9, 10)):
    n_fixed = nu+3
    ws = {j: weights[(j, n_fixed)]/Q(n_fixed-j) for j in sources
          if (j, n_fixed) in weights}
    a_all = sum(ws.values(), Q(0))
    wc = {j: w*cc**(n_fixed-j) for j, w in ws.items()}
    wt = {j: ws[j]-wc[j] for j in ws}
    a_core = sum(wc.values(), Q(0))
    a_tail = a_all-a_core
    work = Q(0)
    for selected in (wc, wt):
        aa = sum(selected.values(), Q(0))
        pp = tuple(sum((w*sources[j][k] for j, w in selected.items()), Q(0))/aa
                   for k in (0, 1))
        dd = tuple(a-b for a, b in zip(q0, pp))
        piece = -aa*form(pp, q)
        assert piece == aa*(-dot(q, q)+form(dd, q)-form(zcut, q))
        work += piece
    assert work == -sum((w*form(sources[j], q) for j, w in ws.items()), Q(0))
    assert -(a_core+a_tail)*dot(q, q) == -a_all*dot(q, q)
    assert -(a_core+a_tail)*form(zcut, q) == -a_all*form(zcut, q)
    decomp_cases += 1
record("negative self energy and fixed threshold paid once", decomp_cases == 3)

same("five-dimensional birth norm scaling", 5-s.Rational(5, 2), s.Rational(5, 2))
same("five-dimensional receiver potential scaling", 5+1-2, 4)
same("integrated birth norm scaling", s.Rational(5, 2)-2, s.Rational(1, 2))
same("integrated receiver norm scaling", 4-s.Rational(5, 2)-2, -s.Rational(1, 2))
same("cut norm product scale", s.Rational(1, 2)-s.Rational(1, 2), 0)
same("full signed pair scaling", 5+4-5, 4)
same("full two-time work scaling", 4-2-2, 0)

output = {
    "task": "xi-renewal-cut-hilbert-tail-20261209",
    "classification": "retrospective exact auxiliary checks; analytic operator/PDE proofs in README.md",
    "passed": all(t["passed"] for t in checks),
    "named_check_count": len(checks),
    "checks": checks,
    "cases": {"moment": moment_cases, "signed_coupled_gate": signed_cases,
              "negative_energy_splitting": decomp_cases},
    "exact_rational_full_blocks": blocks,
    "exact_rational_tail_blocks": tail_blocks,
    "analytic_operator_results": {
        "gap_Hilbert_norm": "pi for every fixed J>=1",
        "core_norm_upper": "pi*c^J",
        "boundary_tail_norm": "pi for every fixed J>=1 and 0<=c<1",
        "unmasked_core_trace": "0.5*log((1+c)/(1-c))",
        "constant_vector_block_lower": ">1/4",
        "boundary_block_lower": ">1/8",
    },
    "scope": {
        "finite_vectors_are_NS_histories": False,
        "original_gate_counterexample": False,
        "actual_NS_numerical_simulation": False,
        "actual_cut_norms_uniformly_paid_by_Pc": False,
        "late_record_action_below_kappa_proved": False,
        "new_Lean_receipt": False,
        "independent_peer_review": False,
        "novelty_confirmed": False,
    },
}
Path(__file__).with_name("check.json").write_text(json.dumps(output, ensure_ascii=False, indent=2)+"\n", encoding="utf-8")
print(json.dumps({"passed": output["passed"], "named_check_count": len(checks),
                  "cases": output["cases"], "full_blocks": len(blocks), "tail_blocks": len(tail_blocks)}, ensure_ascii=False))
