"""Exact diagnostics for source duality and short-source-clock payment.

Finite operators/clocks are not NS realizations or certificates of the
analytic gradient bound, regularity theorem, or unpaid signed remainder.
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


r = S.symbols("r", positive=True)
z, time = S.symbols("z time", real=True)
q = S.Function("q")(r, z)


def lap5(f):
    return S.diff(f, r, 2)+3*S.diff(f, r)/r+S.diff(f, z, 2)


def lapminus(f):
    return S.diff(f, r, 2)-S.diff(f, r)/r+S.diff(f, z, 2)


zero("forward radial derivative axis sign", S.diff(lap5(q), r)-lap5(S.diff(q, r)), -3*S.diff(q, r)/r**2)
zero("forward axial diffusion commutation", S.diff(lap5(q), z)-lap5(S.diff(q, z)))
zero("backward radial derivative has different sign", S.diff(lapminus(q), r)-lapminus(S.diff(q, r)), S.diff(q, r)/r**2)
grad2 = S.diff(q, r)**2+S.diff(q, z)**2
bochner = lap5(grad2)-2*S.diff(q, r)*S.diff(lap5(q), r)-2*S.diff(q, z)*S.diff(lap5(q), z)
zero("full favorable radial Hessian contribution", bochner,
     2*(S.diff(q, r, 2)**2+2*S.diff(q, r, z)**2+S.diff(q, z, 2)**2)+6*S.diff(q, r)**2/r**2)

# An independent Cartesian five-dimensional differentiation at a radial pole.
x2, x3, x4 = S.symbols("x2 x3 x4", real=True)
rad = S.sqrt(r*r+x2*x2+x3*x3+x4*x4)
lift = S.Function("q")(rad, z)
variables = (r, x2, x3, x4, z)
pole = {x2: 0, x3: 0, x4: 0}
cart_lap = sum(S.diff(lift, x, 2) for x in variables).subs(pole).doit()
zero("Cartesian lift recovers L5", cart_lap, lap5(q))
cart_hess = S.hessian(lift, variables).subs(pole).doit()
zero("Cartesian lift recovers radial Hessian multiplicity",
     sum(cart_hess[i, j]**2 for i in range(5) for j in range(5)),
     S.diff(q, r, 2)**2+2*S.diff(q, r, z)**2+S.diff(q, z, 2)**2+3*S.diff(q, r)**2/r**2)

br, bz = S.Function("br")(r, z, time), S.Function("bz")(r, z, time)
zero("five-dimensional versus physical divergence",
     (S.diff(br, r)+3*br/r+S.diff(bz, z))-(S.diff(br, r)+br/r+S.diff(bz, z)), 2*br/r)
ff = S.Function("F")(r, z, time)
QQ = ff**2


def material(f):
    return S.diff(f, time)+br*S.diff(f, r)+bz*S.diff(f, z)-lap5(f)


zero("square-source diffusion product rule", material(QQ),
     2*ff*material(ff)-2*(S.diff(ff, r)**2+S.diff(ff, z)**2))
zero("forward axial drift commutator", material(S.diff(QQ, z))-S.diff(material(QQ), z),
     -S.diff(br, z)*S.diff(QQ, r)-S.diff(bz, z)*S.diff(QQ, z))
EE = S.Function("E")(time)
zero("primitive product rule", material(EE*QQ), S.diff(EE, time)*QQ+EE*material(QQ))
Ufield = S.Function("U")(r, z, time)
gradF2 = S.diff(ff, r)**2+S.diff(ff, z)**2
zero("expanded actual source repair derivative", S.diff(4*Ufield*QQ+2*gradF2, z),
     4*Ufield*S.diff(QQ, z)+4*S.diff(Ufield, z)*QQ+2*S.diff(gradF2, z))
pf = S.Function("p")(r, z)
source = S.Function("source")(r, z)
cr, cz = S.diff(br, z), S.diff(bz, z)
divc = S.diff(r*cr, r)/r+S.diff(cz, z)
divprod = S.diff(r*cr*source*pf, r)/r+S.diff(cz*source*pf, z)
zero("physical divergence transfers strain sign", divprod,
     pf*(cr*S.diff(source, r)+cz*S.diff(source, z))
     +source*(cr*S.diff(pf, r)+cz*S.diff(pf, z))+divc*source*pf)
zero("axial derivative preserves physical divergence", divc,
     S.diff(S.diff(r*br, r)/r+S.diff(bz, z), z))

aa, bb = S.symbols("sqrt_A sqrt_B", nonnegative=True)
zero("source gradient Young slack", S.sqrt(2)*(aa**2+bb**2)-2*S.sqrt(2)*aa*bb,
     S.sqrt(2)*(aa-bb)**2)
rate, theta, clock = S.symbols("rate theta clock", positive=True)
primitive = (S.exp(rate*clock)-1)/rate
zero("normalized source clock exponential primitive", S.diff(primitive, clock), S.exp(rate*clock))
zero("exponential integral linear bound derivative",
     S.diff(clock*S.exp(rate*clock)-primitive, clock), rate*clock*S.exp(rate*clock))
zero("exponential integral bound zero endpoint", (clock*S.exp(rate*clock)-primitive).subs(clock, 0))
J, gg = S.symbols("J g", integer=True, positive=True)
lag, A, V, extra = S.symbols("lag A V extra", positive=True)
theta_rate = lag/(A*2**gg*V)
zero("source cap rate when unsaturated", theta_rate/lag, 2**(-gg)/(A*V))
zero("source cap rate when saturated",
     2**(-gg)/(A*V)-1/(A*2**gg*V*(1+extra)), extra/(A*2**gg*V*(1+extra)))
zero("midpoint remaining-time lower bound", lag-lag/2, lag/2)
zero("future receiver geometric sum", S.summation(2**(-gg), (gg, J, S.oo)), 2**(1-J))
zero("Hardy times geometric coefficient", 2*2**(1-J), 4*2**(-J))
Cb = S.symbols("C_b", positive=True)
zero("source strain Pc/768 reservation", (4*Cb/A*2**(-J)).subs(A, 3072*Cb*2**(-J)), S.Rational(1, 768))
zero("previous residual Pc/384 split", 2*S.Rational(1, 768), S.Rational(1, 384))
zero("original complete fraction ledger", S.Rational(1, 48)+S.Rational(1, 96)+S.Rational(1, 192)
     +S.Rational(1, 384)+2*S.Rational(1, 768), S.Rational(1, 24))
zero("source gradient physical scaling", 4+1-3, 2)
zero("normalized source clock scaling", 2-2)
zero("adaptive clock cap scaling", -2-(-2))
zero("triple signed strain scaling", 2+5+2-3-2-2-2)
zero("actual source repair scaling", 2+4, 6)
zero("occupation repair scaling", -2+6-2, 2)

# Explicit source-history repair with a constant scalar generator -1.
tt, ss = S.symbols("t s", nonnegative=True)
actual_Q = 2+tt+tt**2
repair = -actual_Q-S.diff(actual_Q, tt)
Zexact = S.integrate(S.exp(-(tt-ss))*actual_Q.subs(tt, ss), (ss, 0, tt))
Yexact = S.integrate(S.exp(-(tt-ss))*ss*repair.subs(tt, ss), (ss, 0, tt))
zero("actual-field occupation repair", Zexact-tt*actual_Q, Yexact)
fact("nonempty gate leaves a nonzero upper primitive endpoint", (tt*actual_Q).subs(tt, 1) > 0,
     "An eta=1 primitive starting at zero cannot also vanish at the upper endpoint.")
fact("discarding source repair changes an exact scalar history", (Zexact-tt*actual_Q).subs(tt, 1) != 0,
     "This is a scalar identity diagnostic, not an actual NS counterexample.")


def add(a, b):
    return tuple(a[i]+b[i] for i in range(2))


def scale(k, a):
    return tuple(k*x for x in a)


def mv(B, v):
    return tuple(sum(B[i][j]*v[j] for j in range(2)) for i in range(2))


def mtv(B, v):
    return tuple(sum(B[j][i]*v[j] for j in range(2)) for i in range(2))


def dot(a, b):
    return sum(a[i]*b[i] for i in range(2))


Z = (F(0), F(0))
D = ((F(0), F(1)), (-F(1), F(0)))
terminal = (F(2, 3), -F(1, 5))
source_gates = source_histories = dual_strain_checks = early_splits = 0
wrong_current_field = missing_late_strain = 0
for count in range(3, 11):
    matrices = [((F(2, 3), F(1, n+4)), (F(1, n+5), F(3, 4))) for n in range(count)]
    comm = []
    for B in matrices:
        columns = [tuple(F(1) if i == j else F(0) for i in range(2)) for j in range(2)]
        cols = [add(mv(D, mv(B, e)), scale(-1, mv(B, mv(D, e)))) for e in columns]
        comm.append(tuple(tuple(cols[j][i] for j in range(2)) for i in range(2)))
    steps = [F(1, n+2) for n in range(count)]
    repairs = [(F(1, 100*(n+2)), F(1, 100*(n+3))) for n in range(count)]
    actual = [(F(2), F(1))]
    for n in range(count):
        actual.append(add(mv(matrices[n], actual[-1]), scale(-steps[n], repairs[n])))
        assert all(x > 0 for x in actual[-1])

    def forward(start, end, value):
        for n in range(start, end):
            value = mv(matrices[n], value)
        return value

    pnodes = [Z]*(count+1)
    pnodes[count] = terminal
    for n in range(count-1, -1, -1):
        pnodes[n] = mtv(matrices[n], pnodes[n+1])
    P, strain, early, late, wrong = [], [], [], [], []
    for source_index in range(count):
        label_end = forward(source_index, count, actual[source_index])
        pass_read = dot(mv(D, label_end), terminal)
        true_read = dot(forward(source_index, count, mv(D, actual[source_index])), terminal)
        split = source_index+max(1, (count-source_index)//2)
        strain_sum = early_sum = late_sum = wrong_sum = F(0)
        for v in range(source_index, count):
            label = forward(source_index, v, actual[source_index])
            history_repair = Z
            for w in range(source_index, v):
                history_repair = add(history_repair, forward(w+1, v, scale(steps[w], repairs[w])))
            assert label == add(actual[v], history_repair)
            source_histories += 1
            term = -dot(mv(comm[v], label), pnodes[v+1])
            strain_sum += term
            if v < split:
                early_sum += term
            else:
                late_sum += term
            wrong_sum -= dot(mv(comm[v], actual[v]), pnodes[v+1])
        assert true_read == pass_read+strain_sum
        P.append(pass_read)
        strain.append(strain_sum)
        early.append(early_sum)
        late.append(late_sum)
        wrong.append(wrong_sum)
    for bits in itertools.product((0, 1), repeat=count):
        source_gates += 1
        direct = sum(bits[s]*steps[s]*dot(mv(D, actual[s]), pnodes[s]) for s in range(count))
        passive = sum(bits[s]*steps[s]*P[s] for s in range(count))
        strain_total = sum(bits[s]*steps[s]*strain[s] for s in range(count))
        near = sum(bits[s]*steps[s]*early[s] for s in range(count))
        remaining = sum(bits[s]*steps[s]*late[s] for s in range(count))
        assert direct == passive+strain_total
        assert direct == passive+near+remaining
        dual_strain_checks += 1
        early_splits += 1
        if direct != passive+sum(bits[s]*steps[s]*wrong[s] for s in range(count)):
            wrong_current_field += 1
        if direct != passive+near:
            missing_late_strain += 1

fact("finite source/adjoint strain duality", source_gates == 2040 and dual_strain_checks == source_gates,
     "2040 source-mask tests with exact noncommuting time-dependent matrices.")
fact("finite propagated-source history repairs", source_histories == sum(n*(n+1)//2 for n in range(3, 11)),
     str(source_histories)+" exact source-to-intermediate-time repair identities.")
fact("finite source-age splitting preserves the whole strain", early_splits == source_gates,
     "Each mask retains both early and late internal source ages.")
fact("negative control: substitute current field for propagated source", wrong_current_field > 1800,
     str(wrong_current_field)+" source masks detect the history mismatch.")
fact("negative control: omit late internal source ages", missing_late_strain > 1800,
     str(missing_late_strain)+" masks detect the unpaid omission.")


def clock_integral(nodes, rates, start, end):
    result = F(0)
    for i, rate in enumerate(rates):
        left, right = max(start, nodes[i]), min(end, nodes[i+1])
        if right > left:
            result += rate*(right-left)
    return result


def capped_clock_cut(nodes, rates, start, midpoint, cap):
    remaining = cap
    for i, rate in enumerate(rates):
        left, right = max(start, nodes[i]), min(midpoint, nodes[i+1])
        if right <= left:
            continue
        cost = rate*(right-left)
        if cost >= remaining:
            return left+remaining/rate
        remaining -= cost
    return midpoint


clock_cases = 0
for bands in range(3, 19):
    nodes = [F(0)]
    for n in range(bands):
        nodes.append(nodes[-1]+F(1, 2**(n+1)))
    rates = [F(4**n) for n in range(bands)]
    last = bands-1
    terminal_time = nodes[last]+(nodes[last+1]-nodes[last])/4
    block_mass = nodes[last+1]-nodes[last]
    Vvalue = block_mass/2
    for source_index in range(last):
        start = nodes[source_index]
        dvalue = terminal_time-start
        gap = last-source_index
        midpoint = (start+terminal_time)/2
        for Avalue in (F(1), F(4), F(64), F(1024)):
            cap = min(F(1), dvalue/(Avalue*2**gap*Vvalue))
            cut = capped_clock_cut(nodes, rates, start, midpoint, cap)
            actual_clock = clock_integral(nodes, rates, start, cut)
            assert start < cut <= midpoint
            assert terminal_time-cut >= dvalue/2
            assert actual_clock <= cap <= 1
            assert cap/dvalue <= F(1, 2**gap)/(Avalue*Vvalue)
            clock_cases += 1
fact("finite actual-clock cuts", clock_cases == 608,
     "608 piecewise-constant monotone peak-clock/source/terminal cases; no NS realization claimed.")

budget_cases = 0
for bands in range(3, 19):
    weights = [F((j+1)**2, j+2) for j in range(bands)]
    for gap in range(1, min(5, bands)):
        for Avalue in (F(1), F(4), F(16)):
            total = F(0)
            for j in range(bands):
                for n in range(j+gap, bands):
                    dvalue = F(2*(n-j)+1, 2)
                    root_prefix = F(n % 4+1, 4)
                    Vvalue, Hvalue = root_prefix, 2*root_prefix
                    cap = min(F(1), dvalue/(Avalue*2**(n-j)*Vvalue))
                    total += weights[j]*Hvalue*cap*Vvalue/dvalue
            assert total <= F(4, 2**gap)/Avalue*sum(weights)
            budget_cases += 1
fact("finite once-only short-source budgets", budget_cases == 183,
     "183 exact source-weighted future-band budgets, including saturated and unsaturated clock caps.")

report = {"kind": "Internal exact source-duality and short-source diagnostics", "checks_passed": len(checks),
          "checks": checks,
          "finite_diagnostics": {"source_gates": source_gates, "source_history_repairs": source_histories,
                                 "dual_strain_checks": dual_strain_checks, "early_late_splits": early_splits,
                                 "current_field_negative_controls": wrong_current_field,
                                 "missing_late_strain_negative_controls": missing_late_strain,
                                 "clock_cases": clock_cases, "budget_cases": budget_cases},
          "limits": ["Finite matrices and piecewise peak clocks are not NS histories",
                     "Actual Kato/physical-L1 argument and local NS source-repair example are analytic in the note",
                     "Only the early internal source-age strain component is paid; signed remainder remains open"],
          "versions": {"python": sys.version.split()[0], "sympy": S.__version__}}
parser = argparse.ArgumentParser()
parser.add_argument("--output", default=str(Path(__file__).with_suffix(".json")))
args = parser.parse_args()
Path(args.output).write_text(json.dumps(report, ensure_ascii=False, indent=2)+"\n", encoding="utf-8")
print(json.dumps({"checks_passed": len(checks), "finite_diagnostics": report["finite_diagnostics"]}))
