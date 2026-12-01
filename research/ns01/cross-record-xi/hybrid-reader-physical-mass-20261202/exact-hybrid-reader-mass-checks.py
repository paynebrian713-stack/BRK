"""Internal exact diagnostics: hybrid duality, receiver mass and band summation.

Finite matrices and scalar budgets do not realize an NS history, certify
Nash/axis limits, or prove the unpaid signed remainder.
"""
import argparse
from fractions import Fraction as F
import itertools
import json
from pathlib import Path
import sys

import sympy as S

checks = []


def zero(name, lhs, rhs=0):
    residual = S.simplify(lhs-rhs)
    assert residual == 0, (name, residual)
    checks.append({"name": name, "passed": True, "residual": str(residual)})


def fact(name, condition, detail):
    assert condition, name
    checks.append({"name": name, "passed": True, "detail": detail})


r, z = S.symbols("r z", positive=True)
ff = S.Function("f")(r, z)
Omega = S.Function("Omega")(r, z)
zero("physical radial adjoint Lminus to L5",
     (S.diff(r*ff, r, 2)+S.diff(ff, r))/r,
     S.diff(ff, r, 2)+3*S.diff(ff, r)/r)
omega = r*Omega
zero("angular heat/radius conjugacy",
     (S.diff(omega, r, 2)+S.diff(omega, r)/r+S.diff(omega, z, 2)-omega/r**2)/r,
     S.diff(Omega, r, 2)+3*S.diff(Omega, r)/r+S.diff(Omega, z, 2))
Ffield, p = S.Function("F")(r, z), S.Function("p")(r, z)
zero("source integration-by-parts sign",
     S.diff(Ffield**2*p, z)-S.diff(Ffield**2, z)*p,
     Ffield**2*S.diff(p, z))

aa, bb = S.symbols("sqrt_A sqrt_B", nonnegative=True)
zero("source Young slack with full radial gradient",
     S.sqrt(2)*(aa**2+bb**2)-2*S.sqrt(2)*aa*bb, S.sqrt(2)*(aa-bb)**2)
c, d, mass, alpha, N = S.symbols("c d mass alpha N", positive=True)
energy = (S.Rational(3, 2)/(c*d))**S.Rational(3, 2)*mass**2
zero("Nash ODE energy decay exponent", S.diff(energy, d), -c*energy**S.Rational(5, 3)/mass**S.Rational(4, 3))
zero("dual two-half kernel exponent", -S.Rational(3, 4)-S.Rational(3, 4), -S.Rational(3, 2))
tail_coefficient = c*d**(-S.Rational(3, 2))*N**S.Rational(3, 2)
threshold = c**S.Rational(2, 3)*N/d
zero("distribution threshold balance", tail_coefficient*threshold**(-S.Rational(3, 2)), 1)
zero("distribution tail primitive", S.diff(-2*tail_coefficient/S.sqrt(alpha), alpha),
     tail_coefficient*alpha**(-S.Rational(3, 2)))
zero("distribution tail integral", 2*tail_coefficient/S.sqrt(threshold), 2*threshold)
zero("weak-L3/2 first moment layer cake", threshold+2*tail_coefficient/S.sqrt(threshold), 3*c**S.Rational(2, 3)*N/d)

Bmass, Q, q0, dens, x = S.symbols("B Q q0 density x", positive=True)
primitive = 2*S.sqrt(Q/Bmass)
zero("Hardy square-root mass primitive", S.diff(primitive, Q), 1/S.sqrt(Bmass*Q))
zero("Hardy primitive zero-mass limit", S.limit(primitive, Q, 0, dir="+"))
zero("Hardy full-block constant", primitive.subs(Q, Bmass), 2)
zero("Hardy time primitive for actual constant density",
     S.diff(2*S.sqrt((q0+dens*x)/Bmass), x), dens/S.sqrt(Bmass*(q0+dens*x)))
fact("negative control: replacing V by Q diverges", S.limit(S.log(Q), Q, 0, dir="+") == -S.oo,
     "The primitive of 1/Q diverges at the first positive mass; square-root normalization is material.")
J, gg = S.symbols("J g", integer=True, positive=True)
zero("future-band geometric reading weight", S.summation(2**(-gg), (gg, J, S.oo)), 2**(1-J))
zero("Hardy times future-band coefficient", 2*2**(1-J), 4*2**(-J))
Arec, Cstar = S.symbols("A_rec Cstar", positive=True)
zero("reserve Pc/192 parameter", (4*Cstar*2**(-J)/Arec).subs(Arec, 768*Cstar*2**(-J)), S.Rational(1, 192))
zero("remaining reader fractions", S.Rational(1, 192)+S.Rational(1, 192), S.Rational(1, 96))
zero("whole original fraction bookkeeping", S.Rational(1, 48)+S.Rational(1, 96)+2*S.Rational(1, 192), S.Rational(1, 24))
cb, Mn = S.symbols("c_birth M_n", positive=True)
Mj = Mn/2**gg
zero("individual source-band birth gap", cb/Mj**2, cb*4**gg/Mn**2)
zero("remainder mass threshold ratio", (cb*4**gg/Mn**2)/(Arec*2**gg*Bmass),
     cb*2**gg/(Arec*Mn**2*Bmass))
zero("whole-band sufficient mass threshold",
     (cb*4**gg/Mn**2)/(Arec*2**gg*(cb*2**J/(Arec*Mn**2))), 2**(gg-J))
# N is an integral of r*phi: r has exponent -1, phi +4, dx -3.
zero("N physical scaling exponent", -1+4-3)
zero("block mass scaling exponent", 0-2, -2)
zero("sqrt block times prefix scaling exponent", S.Rational(1, 2)*(-2-2), -2)
zero("peak-unit block mass scaling exponent", 2-2)
zero("pair reading integrated scaling exponent", 2+0+2-2-2)

# Scalar audit of a nonempty remainder under finite receiver mass only.
Bn = 1/(2*Mn)
Qmid = 1/(4*Mn)
Vmid = S.sqrt(Bn*Qmid)
lag = S.Rational(3, 4)*(2**gg-1)/Mn
zero("scalar block square-root mass", Vmid, 1/(2*S.sqrt(2)*Mn))
zero("scalar midpoint lag ratio", lag/(2**gg*Vmid), 3*S.sqrt(2)*(1-2**(-gg))/2)
zero("scalar normalized receiver mass", Mn**2*Bn, Mn/2)
zero("scalar long-lag positive coefficient", S.diff((Mn/2**gg)**2*lag, Mn),
     S.Rational(3, 4)*(2**(-gg)-4**(-gg)))
fact("scalar fixed-gap long-lag checks",
     all(S.limit(((Mn/2**gg)**2*lag).subs(gg, value), Mn, S.oo) == S.oo for value in range(1, 17)),
     "Sixteen fixed positive gap limits; the general positive coefficient is audited analytically in the note.")
zero("scalar peak ratio", ((S.Rational(4, 3)*Mn/2**gg)/(S.Rational(4, 3)*Mn)), 2**(-gg))
zero("scalar total receiver mass from a=1/2", S.summation(2**(-gg-2), (gg, 0, S.oo)), S.Rational(1, 2))
fact("scalar remainder strict slack for A>=4", S.Rational(3, 2)*S.sqrt(2) < 4,
     "These scalar conditions alone leave pairs unpaid; no actual NS realization claimed.")


def add(a, b):
    return tuple(a[i]+b[i] for i in range(2))


def scale(k, a):
    return tuple(k*x for x in a)


def mv(A, v):
    return tuple(sum(A[i][j]*v[j] for j in range(2)) for i in range(2))


def mtv(A, v):
    return tuple(sum(A[j][i]*v[j] for j in range(2)) for i in range(2))


def dot(a, b):
    return sum(a[i]*b[i] for i in range(2))


Z = (F(0), F(0))
D = ((F(1, 2), F(0)), (F(0), F(2, 3)))


def heat(v, count):
    return (D[0][0]**count*v[0], D[1][1]**count*v[1])


hybrid_gates = source_terms = wrong_order_failures = full_drift_failures = split_checks = 0
for steps in range(3, 11):
    Sprop = [((F(2, 3), F(1, n+4)), (F(1, n+5), F(3, 4))) for n in range(steps)]
    G = [(F(1, n+1), -F(n+1, n+3)) for n in range(steps)]
    terminal = (F(3, 5), -F(2, 7))
    for cut in range(1, steps):
        qcut = heat(terminal, steps-cut)
        for gate in itertools.product((0, 1), repeat=cut):
            hybrid_gates += 1
            label = Z
            for n in range(cut):
                label = add(mv(Sprop[n], label), scale(gate[n], G[n]))
            read = dot(heat(label, steps-cut), terminal)
            terms = []
            for n in range(cut):
                # The discrete force enters at the end of its step, so its
                # pairing uses propagation from n+1, excluding Sprop[n].
                kernel_after = qcut
                for v in range(cut-1, n, -1):
                    kernel_after = mtv(Sprop[v], kernel_after)
                terms.append(gate[n]*dot(G[n], kernel_after))
                source_terms += 1
            assert sum(terms) == read
            even = sum(t for n, t in enumerate(terms) if n % 2 == 0)
            odd = sum(t for n, t in enumerate(terms) if n % 2 == 1)
            assert even+odd == read
            split_checks += 1
            wrong_label = heat(Z, steps-cut)
            # Deliberate error: free heat before actual formation instead of after.
            for n in range(cut):
                wrong_label = add(mv(Sprop[n], wrong_label), scale(gate[n], heat(G[n], steps-cut)))
            if dot(wrong_label, terminal) != read:
                wrong_order_failures += 1
            actual_final = label
            for n in range(cut, steps):
                actual_final = mv(Sprop[n], actual_final)
            if dot(actual_final, terminal) != read:
                full_drift_failures += 1

fact("finite hybrid source/terminal duality", hybrid_gates == 2024,
     str(hybrid_gates)+" terminal-specific hybrid/cut/gate cases checked with exact noncommuting rational matrices.")
fact("finite exact source split", split_checks == hybrid_gates,
     "Paid/remainder analogues sum to the same source reader, without reusing an endpoint fee.")
fact("negative control: reversed formation/heat order", wrong_order_failures > 1800,
     str(wrong_order_failures)+" finite cases detect the error.")
fact("negative control: extending actual drift past cut", full_drift_failures > 1800,
     str(full_drift_failures)+" finite cases detect that this is a different query.")

# Independent rational endpoint evaluation of actual piecewise-constant mass
# profiles, including zero-density plateaus and truncated prefixes.
hardy_profiles = hardy_prefixes = weighted_budget_cases = 0
for length in range(2, 9):
    for increments in itertools.product((0, 1, 2), repeat=length):
        roots = [F(0)]
        for inc in increments:
            roots.append(roots[-1]+F(inc, length+3))
        if roots[-1] == 0:
            continue
        hardy_profiles += 1
        total_root = roots[-1]
        paid = F(0)
        for i in range(length):
            if roots[i+1] != roots[i]:
                paid += 2*(roots[i+1]-roots[i])/total_root
            assert paid == 2*roots[i+1]/total_root and paid <= 2
            hardy_prefixes += 1

for bands in range(3, 19):
    source = [F((j+1)**2, j+2) for j in range(bands)]
    for gap in range(1, min(5, bands)):
        # H_n models a truncated block integral N/V; values include 0 and 2.
        H = [F((n % 5), 2) for n in range(bands)]
        actual_weighted = sum(source[j]*sum(F(1, 2**(n-j))*H[n]
                             for n in range(j+gap, bands)) for j in range(bands))
        bound = F(4, 2**gap)*sum(source)
        assert actual_weighted <= bound
        weighted_budget_cases += 1
unweighted = sum(F(2) for _ in range(16))
fact("finite zero-platform Hardy profiles", hardy_profiles > 9000,
     str(hardy_profiles)+" exact mass profiles checked; "+str(hardy_prefixes)+" prefixes.")
fact("finite once-only source budgets", weighted_budget_cases > 50,
     str(weighted_budget_cases)+" cross-band positive budgets checked against 4*2^-J.")
fact("negative control: no gap weight accumulates", unweighted > F(4, 2),
     "For one source, 16 full future blocks cost 32; no geometric weight gives no uniform tail sum.")

report = {"kind": "Internal symbolic and finite diagnostic checks", "checks_passed": len(checks), "checks": checks,
          "finite_diagnostics": {"hybrid_gates": hybrid_gates, "source_pairings": source_terms,
                                 "source_split_checks": split_checks, "wrong_order_negative_controls": wrong_order_failures,
                                 "full_drift_negative_controls": full_drift_failures,
                                 "hardy_profiles": hardy_profiles, "hardy_prefixes": hardy_prefixes,
                                 "weighted_budget_cases": weighted_budget_cases},
          "scope": ["Does not certify PDE existence, the Nash estimate, axis limits, or original-selector realization",
                    "Scalar finite-mass example is not a true NS counterexample",
                    "Paid component Pc/192 only; signed remainder Pc/192+C stays open"],
          "versions": {"python": sys.version.split()[0], "sympy": S.__version__}}
parser = argparse.ArgumentParser()
parser.add_argument("--output", default=str(Path(__file__).with_suffix(".json")))
args = parser.parse_args()
Path(args.output).write_text(json.dumps(report, ensure_ascii=False, indent=2)+"\n", encoding="utf-8")
print(json.dumps({"checks_passed": len(checks), "finite_diagnostics": report["finite_diagnostics"]}))
