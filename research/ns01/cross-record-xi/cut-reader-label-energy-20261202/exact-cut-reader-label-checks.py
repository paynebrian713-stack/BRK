"""Exact algebra and finite linear diagnostics for the cut-reader audit.

The finite matrices check endpoint/cut bookkeeping, not NS evolution, the
analytic Fourier limit, local existence, or the original peak selector.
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


x, y, z, r = S.symbols("x y z r", real=True)
coords = (x, y, z)
b = S.Matrix([S.Function("b"+str(i))(*coords) for i in range(3)])
B = S.Matrix([S.Function("B"+str(i))(*coords) for i in range(3)])


def grad(q):
    return S.Matrix([S.diff(q, a) for a in coords])


def div(q):
    return sum(S.diff(q[i], coords[i]) for i in range(3))


def curl(q):
    return S.Matrix([S.diff(q[2], y)-S.diff(q[1], z),
                     S.diff(q[0], z)-S.diff(q[2], x),
                     S.diff(q[1], x)-S.diff(q[0], y)])


cotangent = B.jacobian(coords)*b+b.jacobian(coords).T*B
for i, residual in enumerate(cotangent-grad(b.dot(B))+b.cross(curl(B))):
    zero("cotangent vector identity component "+str(i), residual)
stress = sum(B[i]*B[j]*S.diff(b[i], coords[j]) for i in range(3) for j in range(3))
flux = B*b.dot(B)-b*B.dot(B)/2
zero("energy identity with both divergence corrections",
     B.dot(b.cross(curl(B))),
     div(flux)-div(B)*b.dot(B)+div(b)*B.dot(B)/2-stress)

FF = S.Function("F")(r, z)
Omega = S.Function("Omega")(r, z)
zero("actual centrifugal-force curl sign", S.diff(r*FF**2, z), r*S.diff(FF**2, z))
omega = r*Omega
zero("angular vector heat divided by radius",
     (S.diff(omega, r, 2)+S.diff(omega, r)/r+S.diff(omega, z, 2)-omega/r**2)/r,
     S.diff(Omega, r, 2)+3*S.diff(Omega, r)/r+S.diff(Omega, z, 2))
yy = S.Function("stream")(r, z)
br, bz = -r*S.diff(yy, z), 2*yy+r*S.diff(yy, r)
zero("axisymmetric stream divergence", S.diff(r*br, r)/r+S.diff(bz, z))
Lam, RR = S.symbols("Lambda R", positive=True)
inside = [br.subs(yy, Lam*z).doit(), bz.subs(yy, Lam*z).doit()]
zero("affine inner radial field", inside[0], -Lam*r)
zero("affine inner axial field", inside[1], 2*Lam*z)
P1, P2, P3 = S.symbols("Q1 Q2 Q3", real=True)
zero("affine stress horizontal-minus-two-vertical sign",
     -(S.Matrix([P1, P2, P3]).T*S.diag(-Lam, -Lam, 2*Lam)*S.Matrix([P1, P2, P3]))[0],
     Lam*(P1**2+P2**2-2*P3**2))

kappa, q, LL = S.symbols("kappa q L", positive=True)
xi = S.Matrix([kappa, 0, q])
proj = S.eye(3)-xi*xi.T/(kappa**2+q**2)
QA = proj*S.Matrix([1, 0, 0])
zero("Leray horizontal multiplier", QA[0], q**2/(kappa**2+q**2))
zero("Leray axial multiplier", QA[2], -kappa*q/(kappa**2+q**2))
zero("Leray projected divergence", xi.dot(QA))
zero("Leray idempotence on horizontal input", (proj*QA-QA).dot(proj*QA-QA))
zero("horizontal square multiplier", QA[0]**2, q**4/(kappa**2+q**2)**2)
zero("vertical square multiplier", QA[2]**2, kappa**2*q**2/(kappa**2+q**2)**2)
weight = q**2*(q**2-2*kappa**2)/(kappa**2+q**2)**2
zero("signed multiplier", QA[0]**2-2*QA[2]**2, weight)
zero("signed multiplier lower bound factorization", weight+S.Rational(1, 3),
     (kappa**2-2*q**2)**2/(3*(kappa**2+q**2)**2))
zero("signed multiplier upper bound factorization", 1-weight,
     kappa**2*(kappa**2+4*q**2)/(kappa**2+q**2)**2)
zero("axially compressed signed multiplier limit", S.limit(weight.subs(q, LL*q), LL, S.oo), 1)
zero("axially compressed vertical square limit", S.limit((QA[2]**2).subs(q, LL*q), LL, S.oo))
zero("axially compressed total square limit", S.limit((QA[0]**2+QA[2]**2).subs(q, LL*q), LL, S.oo), 1)
zero("axial Fourier Jacobian and amplitude", LL/LL**2, 1/LL)
g, hh = S.symbols("g h", real=True)
rp = S.symbols("radius", positive=True)
zero("smooth off-axis square-source realization", rp*(g*hh/S.sqrt(rp))**2, g**2*hh**2)
CG, kQ, tail = S.symbols("C_eta kappa_Q tail", positive=True)
zero("outer-tail strain lower bound slack",
     Lam*kQ-Lam*(CG+2)*kQ/(2*(CG+2)), Lam*kQ/2)
gradQ = S.symbols("gradQ_square", nonnegative=True)
zero("finite strain strength yielding strict margin",
     (2*gradQ/kQ+1)*kQ/2-gradQ, kQ/2)
hh1 = S.symbols("birth_duration", positive=True)
R1, R2, R3, error = S.symbols("R1 R2 R3 gradient_error", real=True)
short_label = hh1*S.Matrix([P1, P2, P3])+hh1**2*S.Matrix([R1, R2, R3])
short_growth = -(short_label.T*S.diag(-Lam, -Lam, 2*Lam)*short_label)[0]-hh1**2*gradQ-hh1**3*error
zero("zero-initial label growth leading order", S.limit(short_growth/hh1**2, hh1, 0),
     Lam*(P1**2+P2**2-2*P3**2)-gradQ)

source_force_scale, velocity_scale, space_scale, time_scale = 3, 1, -1, -2
zero("centrifugal force scaling exponent", space_scale+2*2, source_force_scale)
zero("velocity time derivative scaling exponent", velocity_scale-time_scale, source_force_scale)
zero("curl divided by radius scaling exponent", velocity_scale-space_scale-space_scale, 3)
zero("cut reader integrated scaling exponent", velocity_scale+4+3*space_scale+time_scale)
zero("label kinetic energy scaling exponent", 2*velocity_scale+3*space_scale, -1)
zero("label energy derivative scaling exponent", -1-time_scale, 1)
zero("strain energy scaling exponent", 2*velocity_scale+2+3*space_scale, 1)
zero("gradient energy scaling exponent", 2*(velocity_scale-space_scale)+3*space_scale, 1)
zero("two reserved ninety-sixths", S.Rational(1, 96)+S.Rational(1, 96), S.Rational(1, 48))
zero("original short-plus-long budget", S.Rational(1, 48)+S.Rational(1, 48), S.Rational(1, 24))
Htot, Rfar, Rmid, Rend, Ccut = S.symbols("H Rfar Rmid Rend Ccut")
zero("joint complement reader algebra", (Ccut-Rfar)+Rfar+Rend, Ccut+Rend)
zero("joint heat-plus-middle algebra", Htot+Rmid-(Ccut-Rfar),
     Htot+Rmid+Rfar-Ccut)

# Independent rational, noncommuting finite linear propagation.
# Parent b_{n+1}=U_n b_n+f_n; label B_{n+1}=U_n B_n+lambda_n f_n.
# Free heat D and U_n-D deliberately differ. No scalar contraction is assumed.
def add(a, b):
    return tuple(a[i]+b[i] for i in range(2))


def scale(c, a):
    return tuple(c*x for x in a)


def mv(A, v):
    return tuple(sum(A[i][j]*v[j] for j in range(2)) for i in range(2))


def dot(a, b):
    return sum(a[i]*b[i] for i in range(2))


Z = (F(0), F(0))
D = ((F(1, 2), F(0)), (F(0), F(2, 3)))


def heat(v, n):
    return (D[0][0]**n*v[0], D[1][1]**n*v[1])


gate_count = prefix_count = cut_count = removed_current_failures = flipped_sign_failures = 0
for N in range(3, 11):
    C = [((F(1, n+3), F((-1)**n, n+4)),
          (F(n+2, 7*(n+1)), -F(1, n+5))) for n in range(N)]
    U = [tuple(tuple(D[i][j]+C[n][i][j] for j in range(2)) for i in range(2)) for n in range(N)]
    force = [(F(n+1, 7), F((-1)**n, n+2)) for n in range(N)]
    parent = [(F(2, 3), -F(1, 5))]
    for n in range(N):
        parent.append(add(mv(U[n], parent[-1]), force[n]))

    def actual(v, start, end):
        for nn in range(start, end):
            v = mv(U[nn], v)
        return v

    for bits in itertools.product((0, 1), repeat=N-1):
        gate = bits+(0,)
        gate_count += 1
        label = [Z]
        for n in range(N):
            label.append(add(mv(U[n], label[-1]), scale(gate[n], force[n])))
        jumps = [(0, -gate[0])]+[(n, gate[n-1]-gate[n]) for n in range(1, N)]+[(N, gate[-1])]
        endpoints = []
        for n in range(N+1):
            total = Z
            for e, sign in jumps:
                if e <= n and sign:
                    total = add(total, scale(sign, actual(parent[e], e, n)))
            current = gate[n] if n < N else 0
            assert total == add(label[n], scale(-current, parent[n]))
            endpoints.append(total)
            prefix_count += 1
        heat_end = Z
        for e, sign in jumps:
            heat_end = add(heat_end, scale(sign, heat(parent[e], N-e)))
        terminal = (F(N+1), F(2*N+1))
        read = -dot(label[N], terminal)
        Hread = -dot(heat_end, terminal)
        transport = [-dot(heat(mv(C[n], endpoints[n]), N-n-1), terminal) for n in range(N)]
        assert Hread+sum(transport) == read
        wrong = [-dot(heat(mv(C[n], label[n]), N-n-1), terminal) for n in range(N)]
        if Hread+sum(wrong) != read:
            removed_current_failures += 1
        if Hread-sum(transport) != read:
            flipped_sign_failures += 1
        last = max((n for n in range(N) if gate[n]), default=-1)
        for cut in range(last+1, N+1):
            assert all(gate[n] == 0 for n in range(cut, N))
            Cread = -dot(heat(label[cut], N-cut), terminal)
            assert Hread+sum(transport[:cut]) == Cread
            assert Cread+sum(transport[cut:]) == read
            cut_count += 1

fact("finite endpoint identities", prefix_count > 9000,
     str(prefix_count)+" signed endpoint/current-subtraction prefixes checked exactly.")
fact("finite terminal-specific gates", gate_count == 1020,
     "All terminal masks with a nonempty final zero step, for lengths 3 through 10.")
fact("finite cut Duhamel identities", cut_count > 1900,
     str(cut_count)+" cuts checked without differentiating or requiring a common cut across terminals.")
fact("negative control: removing current subtraction fails", removed_current_failures > 900,
     str(removed_current_failures)+" gates detect the altered identity.")
fact("negative control: flipping transport sign fails", flipped_sign_failures > 900,
     str(flipped_sign_failures)+" gates detect the altered identity.")

report = {
    "kind": "Internal exact symbolic and finite linear diagnostics",
    "checks_passed": len(checks), "checks": checks,
    "finite_linear_diagnostics": {"gates": gate_count, "endpoint_prefixes": prefix_count,
                                  "admissible_cuts": cut_count,
                                  "removed_current_negative_controls": removed_current_failures,
                                  "flipped_sign_negative_controls": flipped_sign_failures},
    "limits": ["Does not certify the analytic dominated-convergence theorem or NS local existence",
               "Finite matrices do not realize a true NS solution or the original fixed-J selector",
               "Does not prove the cut-reader Pc/96 bound", "No new Lean or numerical NS simulation"],
    "versions": {"python": sys.version.split()[0], "sympy": S.__version__},
}
parser = argparse.ArgumentParser()
parser.add_argument("--output", default=str(Path(__file__).with_suffix(".json")))
args = parser.parse_args()
Path(args.output).write_text(json.dumps(report, ensure_ascii=False, indent=2)+"\n", encoding="utf-8")
print(json.dumps({"checks_passed": len(checks), "finite_linear_diagnostics": report["finite_linear_diagnostics"]}))
