"""Internal exact diagnostics for the axial derivative/strain decomposition.

These symbolic identities and finite matrices do not certify NS existence,
the actual sign-witness limit, the kernel estimates, or the unpaid remainder.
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
pfield = S.Function("p")(r, z)
br, bz = S.Function("br")(r, z), S.Function("bz")(r, z)


def op(f):
    return S.diff(f, r, 2)-S.diff(f, r)/r+S.diff(f, z, 2)+br*S.diff(f, r)+bz*S.diff(f, z)


zero("axial generator commutator sign", S.diff(op(pfield), z)-op(S.diff(pfield, z)),
     S.diff(br, z)*S.diff(pfield, r)+S.diff(bz, z)*S.diff(pfield, z))
zero("source integration-by-parts sign", S.diff(S.Function("F")(r, z)**2*pfield, z),
     S.diff(S.Function("F")(r, z)**2, z)*pfield+S.Function("F")(r, z)**2*S.diff(pfield, z))
vr, vz, br_z, bz_z, ZZ = S.symbols("V_r V_z br_z bz_z Z", real=True)
zero("gradient-to-velocity stress sign", -ZZ*(br_z*r*vz+bz_z*(-r*vr)),
     r*ZZ*(bz_z*vr-br_z*vz))
Lam = S.symbols("Lambda", real=True)
affine_comm = (S.diff(op(pfield), z)-op(S.diff(pfield, z))).subs({br: -Lam*r, bz: 2*Lam*z}).doit()
zero("affine axial commutator", affine_comm, 2*Lam*S.diff(pfield, z))
zero("axis-regular polynomial commutator", affine_comm.subs(pfield, r**2*z).doit(), 2*Lam*r**2)

q = S.symbols("log_ratio", nonnegative=True)
pp = 1+1/(2+q)
zero("near-one exponent", pp, (q+3)/(q+2))
zero("near-one upper endpoint slack", S.Rational(3, 2)-pp, q/(2*(q+2)))
zero("near-one conjugate fraction", 1-1/pp, 1/(q+3))
zero("log-ratio exponential slack", S.Rational(3, 2)-S.Rational(3, 2)*q*(1-1/pp),
     S.Rational(9, 2)/(q+3))
zero("near-one constant exponent slack", 1-1/pp, 1/(q+3))
d, h, ratio, exponent = S.symbols("d h ratio exponent", positive=True)
zero("two heat time exponents", -S.Rational(3, 2)/pp-S.Rational(3, 2)*(1-1/pp), -S.Rational(3, 2))
zero("time ratio separation", d**(-S.Rational(3, 2)/pp)*h**(-S.Rational(3, 2)*(1-1/pp)),
     d**(-S.Rational(3, 2))*(d/h)**(S.Rational(3, 2)*(1-1/pp)))
zero("birth gap leaves at least half formation time", (d-h).subs(h, d/(2+q))-d/2,
     d*q/(2*(q+2)))

Dc, AF, E0, RF, N, VV, LL, Aax, Cz = S.symbols("Dc AF E0 RF N V logfactor A_ax C_z", positive=True)
zero("source effective-length identity", Dc*(AF/Dc), AF)
zero("Holder radial weight", S.Rational(2, 3)*0+S.Rational(1, 3)*3, 1)
zero("Holder source exponents", S.Rational(2, 3)+S.Rational(1, 3), 1)
zero("source energy constant", 2**S.Rational(2, 3)*2**S.Rational(1, 3), 2)
zero("source-length Holder scaling", S.Rational(2, 3)*2+S.Rational(1, 3)*(-1), 1)
J, gg = S.symbols("J g", integer=True, positive=True)
gate_boundary = Aax*2**gg*RF*VV*LL
zero("new-gate boundary cancellation", Cz*Dc*RF*N*LL/gate_boundary,
     Cz/Aax*2**(-gg)*Dc*N/VV)
zero("Hardy normalization derivative", S.diff(2*S.sqrt(q+1), q), 1/S.sqrt(q+1))
zero("future-band geometric total", S.summation(2**(-gg), (gg, J, S.oo)), 2**(1-J))
zero("once-only Hardy plus geometric factor", 2*2**(1-J), 4*2**(-J))
zero("Pc/384 reservation", (4*Cz/Aax*2**(-J)).subs(Aax, 1536*Cz*2**(-J)), S.Rational(1, 384))
zero("old residual Pc/192 split", 2*S.Rational(1, 384), S.Rational(1, 192))
zero("complete original fraction ledger", S.Rational(1, 48)+S.Rational(1, 96)+S.Rational(1, 192)+2*S.Rational(1, 384), S.Rational(1, 24))
zero("effective length scaling exponent", 1-2, -1)
zero("new gate left scaling exponent", -2*S.Rational(3, 2), -3)
zero("new gate right scaling exponent", -1-2+0, -3)
zero("commuting source-pair integrated scaling", 1+3-2-2)
zero("occupation-source scaling", 4-2, 2)
zero("strain-pair integrated scaling", -1+2+2+4-3-2-2)

# Exact compact C1 profile; a norm diagnostic, not the actual sign witness.
profile = (r-1)**2*(2-r)**2*(1-z**2)**2
profile_AF = S.integrate(S.integrate(r*profile**2, (r, 1, 2)), (z, -1, 1))
profile_Dc = S.integrate(S.integrate(r**2*(S.diff(profile, r)**2+S.diff(profile, z)**2)+profile**2/2,
                                   (r, 1, 2)), (z, -1, 1))
profile_energy = S.integrate(S.integrate(r**3*profile**2/2, (r, 1, 2)), (z, -1, 1))
fact("compact source effective radius positive", profile_AF > 0 and profile_Dc > 0,
     "Exact positive rational source/critical norms on r in [1,2], z in [-1,1].")
fact("compact source radius bound", profile_AF/profile_Dc <= 4,
     "RF <= 2R for a profile supported in r<=R, here R=2.")
fact("compact source Holder-energy inequality", profile_AF**3 <= 8*profile_Dc**2*profile_energy,
     "Cube of RF <= 8 E0/Dc checked exactly for this finite profile.")

kappa, freq, compress = S.symbols("kappa axial_freq compression", positive=True)
zero("Leray high-axial horizontal loss", S.limit(kappa**2/(kappa**2+(compress*freq)**2), compress, S.oo))
amp, KL, kb2, Babs = S.symbols("amplitude K_L k_square B_abs", positive=True)
chosen_amp = 1+kb2*Babs/KL
zero("threshold-pair positive quadratic margin", (amp**2*KL-amp*kb2*Babs).subs(amp, chosen_amp), chosen_amp*KL)
fact("opposite strain signs give opposite witness slopes",
     (-2*Lam*KL).subs(Lam, 1) < 0 and (-2*Lam*KL).subs(Lam, -1) > 0,
     "Algebraic sign only; actual admissible NS construction and continuity are in the note.")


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
Dmat = ((F(1), F(0)), (F(0), -F(2)))
terminal = (F(3, 5), -F(2, 7))
commutator_gates = source_checks = occupation_checks = dropping_failures = reversing_failures = restricted_strain_failures = 0
for steps in range(3, 11):
    U = [((F(2, 3), F(1, n+4)), (F(1, n+5), F(3, 4))) for n in range(steps)]
    # [D,U] is the exact discrete counterpart of the retained derivative commutator.
    K = [((F(0), 3*U[n][0][1]), (-3*U[n][1][0], F(0))) for n in range(steps)]
    source = [(F(n+1, n+2), F(1, n+4)) for n in range(steps)]
    for cut in range(1, steps):
        free_trace = (F(1, 2)**(steps-cut)*terminal[0], F(2, 3)**(steps-cut)*terminal[1])
        pnodes = [Z]*(cut+1)
        pnodes[cut] = free_trace
        for v in range(cut-1, -1, -1):
            pnodes[v] = mv(U[v], pnodes[v+1])

        def propagate(start, end, value):
            for v in range(end-1, start-1, -1):
                value = mv(U[v], value)
            return value

        passive = []
        local_strain = []
        for n in range(cut):
            trans_deriv = propagate(n, cut, mv(Dmat, free_trace))
            comm_deriv = Z
            for v in range(n, cut):
                comm_deriv = add(comm_deriv, propagate(n, v, mv(K[v], pnodes[v+1])))
            assert mv(Dmat, pnodes[n]) == add(trans_deriv, comm_deriv)
            source_checks += 1
            passive.append(-dot(source[n], trans_deriv))
            local_strain.append(-dot(source[n], comm_deriv))

        for gate in itertools.product((0, 1), repeat=cut):
            commutator_gates += 1
            original = sum(-gate[n]*dot(source[n], mv(Dmat, pnodes[n])) for n in range(cut))
            P = sum(gate[n]*passive[n] for n in range(cut))
            strain = sum(gate[n]*local_strain[n] for n in range(cut))
            assert original == P+strain
            occupation = Z
            strain_occupation = F(0)
            for v in range(cut):
                if v:
                    occupation = mtv(U[v-1], occupation)
                occupation = add(occupation, scale(gate[v], source[v]))
                strain_occupation -= dot(occupation, mv(K[v], pnodes[v+1]))
            assert strain_occupation == strain
            occupation_checks += 1
            good = [n % 2 == 0 for n in range(cut)]
            Pgood = sum(gate[n]*passive[n] for n in range(cut) if good[n])
            Pbad = sum(gate[n]*passive[n] for n in range(cut) if not good[n])
            assert original == Pgood+Pbad+strain
            if original != P:
                dropping_failures += 1
            if original != P-strain:
                reversing_failures += 1
            # Deliberate error: discard the strain attached to the paid passive component.
            restricted_strain = sum(gate[n]*local_strain[n] for n in range(cut) if not good[n])
            if original != Pgood+Pbad+restricted_strain:
                restricted_strain_failures += 1

fact("finite exact commutator gates", commutator_gates == 2024,
     "2024 independent terminal/cut/source-mask cases; actual commutator and physical NS limit not inferred.")
fact("finite source derivative identities", source_checks == 164,
     str(source_checks)+" noncommuting source-time derivative identities.")
fact("finite whole-occupation strain identities", occupation_checks == commutator_gates,
     "Source-first and strain-time-first sums agree for every mask.")
fact("negative control: dropping strain", dropping_failures > 1800,
     str(dropping_failures)+" source masks detect the error.")
fact("negative control: reversing strain", reversing_failures > 1800,
     str(reversing_failures)+" source masks detect the error.")
fact("negative control: retaining strain only on unpaid passive subset", restricted_strain_failures > 1800,
     str(restricted_strain_failures)+" cases reject the erroneous smaller strain query.")

# Independent finite reading-weight checks: the additional source length/log
# filter can select an arbitrary subset per source/band; the remaining N/V
# integral is at most 2. No interval-count assumption is used.
weighted_cases = 0
for bands in range(3, 19):
    weights = [F((j+1)**2, j+2) for j in range(bands)]
    for gap in range(1, min(5, bands)):
        total = F(0)
        for j in range(bands):
            for n in range(j+gap, bands):
                normalized_ratio = F((j+2*n) % 7 + 1, 3)
                block_H = F(n % 5, 2)
                if normalized_ratio >= 1:
                    total += weights[j]*F(1, 2**(n-j))*block_H/normalized_ratio
        assert total <= F(4, 2**gap)*sum(weights)
        weighted_cases += 1
fact("finite source-length-filtered future reading budgets", weighted_cases == 61,
     "61 finite positive budgets remain within the same geometric once-only capacity.")

report = {"kind": "Internal symbolic/finite commutator and payment diagnostics", "checks_passed": len(checks),
          "checks": checks,
          "finite_diagnostics": {"commutator_gates": commutator_gates, "source_derivative_checks": source_checks,
                                 "occupation_checks": occupation_checks, "dropping_strain_negative_controls": dropping_failures,
                                 "reversing_strain_negative_controls": reversing_failures,
                                 "restricted_strain_negative_controls": restricted_strain_failures,
                                 "weighted_budget_cases": weighted_cases},
          "compact_profile_exact": {"A_F": str(profile_AF), "D_c": str(profile_Dc),
                                    "swirl_only_initial_energy": str(profile_energy)},
          "limits": ["No true NS simulation, kernel certification, or original selector realization",
                     "Actual opposite-sign NS witnesses are analytic in the note, outside the original far-birth selector",
                     "Only P_eta_good is paid; whole S_eta and P_eta_bad stay in the remainder"],
          "versions": {"python": sys.version.split()[0], "sympy": S.__version__}}
parser = argparse.ArgumentParser()
parser.add_argument("--output", default=str(Path(__file__).with_suffix(".json")))
args = parser.parse_args()
Path(args.output).write_text(json.dumps(report, ensure_ascii=False, indent=2)+"\n", encoding="utf-8")
print(json.dumps({"checks_passed": len(checks), "finite_diagnostics": report["finite_diagnostics"]}))
