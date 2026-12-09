"""Retrospective exact checks for actual-source Abel reduction.

NS identities are checked symbolically; scalar endpoint tables check the
summation algebra only, not existence of NS histories or gate counterexamples.
The continuum estimates and all unproved budget interfaces are in README.md.
"""
from fractions import Fraction as Q
from pathlib import Path
import json
import sympy as s

checks = []


def record(name, condition):
    passed = bool(condition)
    checks.append({"name": name, "passed": passed})
    if not passed:
        raise AssertionError(name)


def same(name, lhs, rhs=0):
    record(name, s.simplify(lhs-rhs) == 0)


r, z = s.symbols("r z", positive=True)
br, bz = s.Function("br")(r, z), s.Function("bz")(r, z)
F, pressure = s.Function("F")(r, z), s.Function("p")(r, z)
D3 = lambda h: s.diff(h, r, 2)+s.diff(h, r)/r+s.diff(h, z, 2)
D5 = lambda h: s.diff(h, r, 2)+3*s.diff(h, r)/r+s.diff(h, z, 2)
Omega = (s.diff(br, z)-s.diff(bz, r))/r
br_t = D3(br)-br/r**2-br*s.diff(br, r)-bz*s.diff(br, z)-s.diff(pressure, r)+r*F**2
bz_t = D3(bz)-br*s.diff(bz, r)-bz*s.diff(bz, z)-s.diff(pressure, z)
Omega_t = (s.diff(br_t, z)-s.diff(bz_t, r))/r
residual = Omega_t+br*s.diff(Omega, r)+bz*s.diff(Omega, z)-D5(Omega)-s.diff(F**2, z)
same("full meridional momentum implies D_b Omega=G0",
     residual+Omega*(s.diff(br, r)+br/r+s.diff(bz, z)))

# A noncommuting finite evolution checks the Duhamel/endpoint sign.
v, t = s.symbols("v t", real=True)
P = lambda x: s.Matrix([[1, x], [x, 1+x*x]])
L = s.diff(P(v), v)*P(v).inv()
o = s.Matrix([1+v*v, v-v**3])
g = s.diff(o, v)-L*o
prop = P(t)*P(v).inv()
terminal = s.Matrix([s.Rational(2, 3), -s.Rational(1, 4)])
readout = -(o.T*prop.T*terminal)[0]
same("actual-source endpoint derivative has original minus sign",
     s.diff(readout, v), -(g.T*prop.T*terminal)[0])
record("finite generator is not constant commuting evolution",
       L.subs(v, 0)*L.subs(v, 1) != L.subs(v, 1)*L.subs(v, 0))

x, c = s.symbols("x c", positive=True)
gg = s.symbols("g", positive=True, integer=True)
k_expr = lambda n: (1-c**n)/n
delta_expr = k_expr(gg)-k_expr(gg+1)
same("tail record jump is an extra (1-x) moment",
     delta_expr, s.integrate((1-x)*x**(gg-1), (x, c, 1)))
same("full jump coefficient", delta_expr.subs(c, 0), 1/(gg*(gg+1)))
same("unmasked tail trace integral", s.integrate(1/(1+x), (x, c, 1)), s.log(2/(1+c)))
same("unmasked full trace", s.integrate(1/(1+x), (x, 0, 1)), s.log(2))
same("hard gap mask is not necessarily positive",
     s.Matrix([[0, s.Rational(1, 6)], [s.Rational(1, 6), s.Rational(1, 12)]]).det(),
     -s.Rational(1, 36))


def k(n, cc):
    assert n >= 1
    return (1-cc**n)/n


def jump(n, cc):
    return k(n, cc)-k(n+1, cc)


row_cases = 0
for J in (1, 2, 4, 8):
    for i in range(9):
        for cc in (Q(0), Q(1, 4), Q(1, 2), Q(9, 10), Q(1)):
            first = max(J, i+1)
            last = first+17
            row_sum = sum((jump(n, cc) for n in range(first, last+1)), Q(0))
            assert row_sum == k(first, cc)-k(last+1, cc)
            assert 0 <= row_sum <= k(J, cc) <= 1-cc
            row_cases += 1
record("exact row telescoping and tail Schur bound", row_cases == 180)

gate_jump_cases = 0
for left in (0, 1):
    for right in (0, 1):
        for n in (1, 2, 5):
            for cc in (Q(0), Q(1, 2), Q(9, 10)):
                common = left*right
                exact = right*k(n, cc)-left*k(n+1, cc)
                resolved = (common*jump(n, cc)+(right-common)*k(n, cc)
                            -(left-common)*k(n+1, cc))
                assert exact == resolved
                gate_jump_cases += 1
record("gate starts and stops keep active-side coefficient", gate_jump_cases == 36)


def floor_q(q):
    return q.numerator//q.denominator


def ceil_q(q):
    return -((-q.numerator)//q.denominator)


def merge_intervals(intervals):
    result = []
    for left, right in sorted(intervals):
        if result and left <= result[-1][1]:
            result[-1] = (result[-1][0], max(right, result[-1][1]))
        else:
            result.append((left, right))
    return result


def observable(q):
    return 3*q**3-2*q+1


def split_at_records(intervals, lower_cut=Q(0), upper_cut=Q(5)):
    pieces = []
    for left, right in intervals:
        for j in range(5):
            ll = max(left, lower_cut, Q(j))
            rr = min(right, upper_cut, Q(j+1))
            if ll < rr:
                pieces.append((ll, rr))
    return pieces


patterns = [
    [],
    [(j+Q(0), j+Q(1)) for j in range(5)],
    [(Q(1, 4), Q(1)), (Q(1), Q(7, 4)), (Q(5, 2), Q(3)), (Q(3), Q(5))],
    [(Q(0), Q(3, 4)), (Q(1), Q(2)), (Q(2), Q(5, 2)), (Q(4), Q(5))],
    [(Q(0), Q(1)), (Q(2), Q(3)), (Q(4), Q(5))],
    [(Q(1, 3), Q(2, 3)), (Q(4, 3), Q(5, 3)), (Q(7, 3), Q(8, 3))],
    [(Q(0), Q(1)), (Q(1), Q(2)), (Q(3), Q(4)), (Q(4), Q(5))],
]
endpoint_cases = 0
omission_witness = None
wrong_sign_seen = False
right_trace_witness = None
for lower_cut in (Q(0), Q(1, 4), Q(1)):
    for pattern_id, pattern in enumerate(patterns):
        pieces = split_at_records(pattern, lower_cut)
        components = merge_intervals(pieces)
        for recv_band in (7, 8, 11):
            for cc in (Q(0), Q(1, 4), Q(1, 2), Q(9, 10), Q(1)):
                direct = sum((k(recv_band-floor_q((left+right)/2), cc)*
                              (observable(right)-observable(left))
                              for left, right in pieces), Q(0))
                edges = sum((k(recv_band-(ceil_q(right)-1), cc)*observable(right)
                             -k(recv_band-floor_q(left), cc)*observable(left)
                             for left, right in components), Q(0))
                shared = [j for j in range(1, 5)
                          if any(left < j < right for left, right in components)]
                interior = -sum((jump(recv_band-j, cc)*observable(Q(j))
                                 for j in shared), Q(0))
                assert direct == edges+interior
                if direct != interior and omission_witness is None:
                    omission_witness = {"lower_cut": str(lower_cut), "pattern": pattern_id,
                                        "n": recv_band, "c": str(cc),
                                        "original": str(direct),
                                        "edges": str(edges), "interior": str(interior)}
                wrong_sign_seen |= direct != edges-interior
                if any(right == 5 for left, right in components) and cc < 1:
                    wrong_right = edges+(k(recv_band-5, cc)-k(recv_band-4, cc))*observable(Q(5))
                    if wrong_right+interior != direct and right_trace_witness is None:
                        right_trace_witness = {"correct_birth_gap_at_cut": recv_band-4,
                                               "wrong_gap": recv_band-5}
                endpoint_cases += 1
record("weighted Abel decomposition with holes and merged records", endpoint_cases == 315)
record("gate boundary omission changes the original signed readout", omission_witness is not None)
record("interior coefficient sign cannot be reversed", wrong_sign_seen)
record("record cut uses the left birth-band trace", right_trace_witness is not None)

# A full finite received sum checks that no terminal-dependent gate was frozen.
for cc in (Q(0), Q(1, 2), Q(9, 10)):
    total_before = Q(0)
    total_after = Q(0)
    for recv_band, pattern in zip((7, 8, 11), patterns[2:5]):
        pieces = split_at_records(pattern)
        components = merge_intervals(pieces)
        raw = sum((k(recv_band-floor_q((left+right)/2), cc)*
                   (observable(right)-observable(left)) for left, right in pieces), Q(0))
        edges = sum((k(recv_band-(ceil_q(right)-1), cc)*observable(right)
                     -k(recv_band-floor_q(left), cc)*observable(left)
                     for left, right in components), Q(0))
        interior = -sum((jump(recv_band-j, cc)*observable(Q(j))
                         for j in range(1, 5)
                         if any(left < j < right for left, right in components)), Q(0))
        total_before += raw
        total_after += edges+interior
    assert total_before == total_after
record("received sum preserves changing gate and signed total", True)

# The compact interior is genuinely small; endpoints retain the old moment.
for n in (1, 2, 10, 100):
    for cc in (Q(0), Q(1, 2), Q(9, 10)):
        assert jump(n, cc) >= 0
        assert k(n, cc) >= jump(n, cc)
record("edge weight remains distinct from compact interior weight", True)

same("Omega endpoint norm physical scale", 2*(3-s.Rational(5, 2)), 1)
same("physical record trace weight scale", -2+1, -1)
same("physical dissipation time scale", 1-2, -1)
same("cut endpoint-source norm scale", 3-s.Rational(5, 2), s.Rational(1, 2))
same("integrated cut receiver norm scale", 4-s.Rational(5, 2)-2, -s.Rational(1, 2))
same("interior source-receiver product scale", s.Rational(1, 2)-s.Rational(1, 2), 0)
same("actual endpoint readout scale", 3+4-5, 2)
same("received endpoint work scale", 2-2, 0)

result = {
    "task": "xi-dynamic-abel-gate-edges-20261209",
    "classification": "retrospective exact auxiliary checks; continuum NS proof in README.md",
    "passed": all(item["passed"] for item in checks),
    "named_check_count": len(checks),
    "checks": checks,
    "cases": {"row_telescope": row_cases, "gate_jump": gate_jump_cases,
              "endpoint_decomposition": endpoint_cases},
    "finite_algebra_diagnostics": {
        "boundary_omission": omission_witness,
        "wrong_cut_trace": right_trace_witness,
        "these_are_NS_histories": False,
    },
    "analytic_estimates": {
        "shared_record_kernel_full": "1/(g*(g+1))",
        "shared_tail_kernel": "integral_c^1 (1-x)*x^(g-1) dx",
        "tail_Schur_upper": "(1-c^J)/J <= 1-c",
        "unmasked_tail_trace": "log(2/(1+c))",
        "weighted_actual_endpoint_trace": "sum M_j^-2*||Omega(tau_j)||_5^2 <= C*integral D",
    },
    "scope": {
        "main_consumer": "original full time group theta=1",
        "arbitrary_measurable_theta_boundary_control_proved": False,
        "actual_NS_numerical_simulation": False,
        "moving_gate_edges_paid": False,
        "propagated_endpoint_norm_product_uniformly_paid": False,
        "original_Pc_target_settled": False,
        "new_Lean_receipt": False, "independent_peer_review": False,
        "novelty_confirmed": False,
    },
}
Path(__file__).with_name("check.json").write_text(json.dumps(result, ensure_ascii=False, indent=2)+"\n", encoding="utf-8")
print(json.dumps({"passed": result["passed"], "named_check_count": len(checks),
                  "cases": result["cases"], "diagnostics": result["finite_algebra_diagnostics"]},
                 ensure_ascii=False))
