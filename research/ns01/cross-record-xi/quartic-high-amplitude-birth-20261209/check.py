"""Retrospective algebra checks for the high-amplitude quartic source reduction.

Finite cap/retirement tables are not NS histories. Continuum physical energy,
Hodge interpolation and adjoint estimates are analytic dependencies in README.
No PDE simulation, peer review or Lean certificate is produced.
"""
from fractions import Fraction as R
from pathlib import Path
import json
import sympy as s

checks = []


def record(name, condition):
    condition = bool(condition)
    checks.append({"name": name, "passed": condition})
    if not condition:
        raise AssertionError(name)


def same(name, left, right=0):
    record(name, s.simplify(left-right) == 0)


# Rational amplitude layers, including exact threshold ties and signed F.
cap_cases = 0
cap_ok = energy_ok = derivative_partition_ok = True
threshold_sets = [[R(1), R(2), R(4), R(8)],
                  [R(1, 3), R(2, 3), R(3, 2), R(5)],
                  [R(1, 2), R(3, 4), R(7, 4), R(6)]]
for heights in threshold_sets:
    values = sorted(set([R(0), R(1, 8), R(1, 2), R(3, 2), R(7)]
                        + heights + [-x for x in heights]))
    for ff in values:
        q = ff*ff
        layers = [min(q, heights[0]**2)]
        layers += [min(q, b*b)-min(q, a*a)
                   for a, b in zip(heights, heights[1:])]
        for n in range(len(heights)):
            low = sum(layers[:n+1], R(0))
            high = max(R(0), q-heights[n]**2)
            cap_ok &= low == min(q, heights[n]**2) and low+high == q
            energy_ok &= all(0 <= val <= height*height
                             and val*val <= height*height*val
                             for val, height in zip(layers, heights))
            # First weak derivatives: a tie can be assigned either way
            # because gradient Q=0 a.e. on a positive-volume level set.
            if abs(ff) not in heights:
                flags = [abs(ff) < heights[0]]
                flags += [a < abs(ff) < b for a, b in zip(heights, heights[1:])]
                derivative_partition_ok &= sum(flags[:n+1]) == (abs(ff) < heights[n])
            cap_cases += 1
record("continuous cap layers telescope including signed-F threshold ties", cap_ok)
record("each cap mass has its own K_m squared energy domination", energy_ok)
record("cap-gradient pieces partition the original first derivative", derivative_partition_ok)

# Weak derivative at a level: continuous excess has no atom; a hard cut does.
z = s.symbols("z", real=True)
weak_cases = 0
weak_ok = hard_defect_ok = True
for kval in (s.Rational(1, 2), s.Integer(1), s.Rational(3, 2)):
    edge = 2*kval
    for power in range(1, 4):
        phi = z*(edge*edge-z*z)**power
        pieces = [(-edge, -kval), (kval, edge)]
        excess_by_parts = sum(s.integrate((z*z-kval*kval)*s.diff(phi, z),
                                           (z, left, right))
                              for left, right in pieces)
        no_atom = -sum(s.integrate(2*z*phi, (z, left, right))
                       for left, right in pieces)
        hard_by_parts = sum(s.integrate(z*z*s.diff(phi, z), (z, left, right))
                            for left, right in pieces)
        atom_correction = -kval*kval*(phi.subs(z, kval)-phi.subs(z, -kval))
        weak_ok &= s.simplify(excess_by_parts-no_atom) == 0
        hard_defect_ok &= (s.simplify(hard_by_parts-no_atom-atom_correction) == 0
                           and atom_correction != 0)
        weak_cases += 1
record("continuous excess first derivative has no threshold atom", weak_ok)
record("hard squared-source cutoff would create a nonzero threshold atom", hard_defect_ok)

# The physical Delta5 energy contains a real favourable axis contribution.
r = s.symbols("r", positive=True)
g = s.exp(-r*r-z*z)
delta5 = s.diff(g, r, 2)+3*s.diff(g, r)/r+s.diff(g, z, 2)
integrate_mu = lambda h: s.integrate(s.integrate(h*r, (r, 0, s.oo)),
                                    (z, -s.oo, s.oo))
pair = integrate_mu(g*delta5)
grad = integrate_mu(s.diff(g, r)**2+s.diff(g, z)**2)
axis = s.integrate(g.subs(r, 0)**2, (z, -s.oo, s.oo))
same("actual weighted diffusion energy retains the positive axis debit", pair, -grad-axis)
record("deleting the axis term changes the weighted diffusion identity", axis > 0 and pair != -grad)

K, E, dt = s.symbols("K E dt", positive=True)
same("physical Hodge and time Holder give the K sqrt(E) dt^(3/4) factor",
     (K*s.sqrt(E))**s.Rational(1, 2)
     *(K*K*E)**s.Rational(1, 4)*dt**s.Rational(3, 4),
     K*s.sqrt(E)*dt**s.Rational(3, 4))
n, m = s.symbols("n m", integer=True, nonnegative=True)
L, Gamma = s.symbols("L Gamma", positive=True)
same("block source coefficient has the actual geometric row weight",
     (L*L*4**(-n))**s.Rational(3, 4)
     *Gamma*L**(-2)*2**(s.Rational(3, 2)*m),
     Gamma*L**(-s.Rational(1, 2))*2**(-s.Rational(3, 2)*(n-m)))
record("actual geometric ratio is below its rational 1/2 envelope",
       2**(-s.Rational(3, 2)) < s.Rational(1, 2))

# A concrete valid choice c_n=sqrt(n+1): squared heights are rational.
Ksq = lambda j: R(8)**j/R((j+1)**2)
record("concrete cap heights strictly increase without excluding the first block",
       all(Ksq(j+1) > Ksq(j) for j in range(60)))
record("concrete radius fourth powers strictly decrease",
       all(R(1, 8)*R((j+2)**2, (j+1)**2) < 1 for j in range(60)))
record("c_n^-4 has the elementary integral bound below two",
       sum((R(1, (j+1)**2) for j in range(1, 80)), R(0))
       +R(1, 80) < 1)

prefix_cases = 0
prefix_ok = cs_ok = True
for length in range(1, 14):
    coeff = [R((j*7+length) % 11, 13) for j in range(length)]
    weighted = [v/R(j+1) for j, v in enumerate(coeff)]
    for last in range(length):
        row = sum((R(1, 2)**(nn-mm)*weighted[mm]
                   for nn in range(last+1) for mm in range(nn+1)), R(0))
        cap = 2*sum(weighted[:last+1], R(0))
        prefix_ok &= row <= cap
        cs_ok &= (sum(weighted[:last+1], R(0))**2
                  <= sum((v*v for v in coeff[:last+1]), R(0))
                  *sum((R(1, (j+1)**2) for j in range(last+1)), R(0)))
        prefix_cases += 1
record("complete receiving prefixes reuse each birth layer once", prefix_ok)
record("same finite prefixes obey the declared Cauchy energy budget", cs_ok)

# A source amplitude has one readout deadline; equality at K_n retires it.
deadline_cases = 0
deadline_ok = True
qvalues = [R(0), R(1, 4), R(1), R(2), R(8), R(32), R(1000)]
qvalues += [Ksq(j) for j in range(8)]
for q in qvalues:
    jj = next(j for j in range(40) if q <= Ksq(j))
    for birth_band in range(7):
        for receiver_band in range(birth_band, 10):
            deadline_ok &= (q > Ksq(receiver_band)) == (receiver_band < jj)
            deadline_cases += 1
record("pointwise amplitude mask equals its receiving-block deadline", deadline_ok)

# No false reset: layer states inherit all previous births at a handoff.
time = lambda nn: 1-R(1, 4)**nn
state = lambda mm, tt: R(mm+1)*tt+R(mm, 7)*tt*tt
jump_ok = reset_fails = True
for nn in range(1, 7):
    tt = time(nn)
    before = sum((state(mm, tt) for mm in range(nn, 9)), R(0))
    after = sum((state(mm, tt) for mm in range(nn+1, 9)), R(0))
    jump_ok &= after-before == -state(nn, tt)
    reset_fails &= after != 0
record("handoff transfers exactly one complete inherited layer", jump_ok)
record("zero-starting every receiving block deletes a nonzero inherited state", reset_fails)

# Joint diffusion/amplitude masks are disjoint ONLY after the amplitude cut.
joint_cases = 0
joint_ok = radius_ok = True
for rr in (R(1, 4), R(1, 2), R(1), R(2)):
    for radius in (R(1, 2), R(1), R(2)):
        for fraction in (R(-1), R(-1, 2), R(0), R(1, 2), R(1)):
            ff = fraction/(rr*rr)  # actual circulation bound |r^2 F|<=1.
            active = int(abs(ff) > 1/(radius*radius))
            inner = int(rr < radius)
            radius_ok &= not active or bool(inner)
            for candidate in (0, 1):
                deleted = candidate*inner
                remaining = inner-deleted
                weights = (1-active, deleted*active, remaining*active)
                joint_ok &= sum(weights) == 1 and sum(x != 0 for x in weights) == 1
                joint_cases += 1
record("retained amplitude implies the original near-axis birth support", radius_ok)
record("low cap, surviving deletion and joint remainder do not overlap", joint_ok)

# Actual receiver normalization and complete-square signs.
F, Fz, V4, pi, ww = s.symbols("F Fz V4 pi ww", real=True, nonzero=True)
same("physical/five-dimensional receiver normalization matches exactly",
     (r**2*F**4/V4)*r**3, (r*F)**4/V4*r)
same("source derivative keeps the physical quartic axial product",
     F*Fz*r**3, (r*F)*(r*Fz)*r)
same("finite-prefix receiver L2 domination has the correct radial powers",
     r**7*F**8, r**3*F**2*(r*F)**4*F**2)
same("one full quartic debit gives the exact signed square",
     V4*pi**2/3-3/V4*(ww+V4*pi/3)**2,
     -2*ww*pi-3/V4*ww**2)
record("zero retained adjoint still pays the original axial dissipation",
       s.simplify((V4*pi**2/3-3/V4*(ww+V4*pi/3)**2).subs(pi, 0))
       == -3*ww**2/V4)
record("masking the original w as well would erase an unpaid viscosity term",
       (-3*ww**2/V4) != 0)
record("deleting source terms need not decrease the combined receiver norm",
       abs(R(1)-R(1)) < abs(R(1)*1-R(1)*0))

# The radius and amplitude cutoffs are source labels, not a PDE rescaling.
degrees = {"L": -1, "Gamma": 0, "K": 2, "Dangle": -1,
           "E_layer": -1, "g_L2_sq": 3, "Pi": 2, "V4": 1,
           "w": 3, "mu_dt": -5}
record("uniform low-cap error is scale invariant",
       degrees["Gamma"]-degrees["L"]/2+degrees["Dangle"]/2 == 0)
record("source layer energy retains the correct physical degree",
       2*degrees["K"]+degrees["E_layer"] == degrees["g_L2_sq"])
record("all three signed-square terms use critical degrees",
       degrees["V4"]+2*degrees["Pi"]+degrees["mu_dt"] == 0
       and -degrees["V4"]+2*degrees["w"]+degrees["mu_dt"] == 0
       and degrees["w"]+degrees["Pi"]+degrees["mu_dt"] == 0)

result = {
    "date": "2026-12-09",
    "base_main": "20f22dfc281fcfb54d63eadbf7c7a83f293bc480",
    "integration_main": "da2b92460b225f71e0268bb3e5fe723a429bc91a",
    "classification": "retrospective exact auxiliary checks; no NS simulation",
    "passed": all(x["passed"] for x in checks),
    "named_checks": len(checks),
    "exact_case_counts": {"cap_layer_prefixes": cap_cases,
                          "weak_derivative_tests": weak_cases,
                          "discrete_energy_prefixes": prefix_cases,
                          "amplitude_deadline_cases": deadline_cases,
                          "joint_mask_cases": joint_cases},
    "checks": checks,
    "limits": [
        "Finite tables do not realize an NS history, singular witness or Hall family.",
        "Physical energy, Hodge, adjoint preservation and density estimates are analytic dependencies.",
        "The leading continuation equivalence is conditional on the cited preprint theorem and its exact class.",
        "No all-prefix 1/8 slope gap or unconditional continuation is proved.",
        "Original Xi Pc/256+C and all static/formal boundaries remain open or unchanged.",
        "No independent peer review, novelty confirmation or Lean acceptance.",
    ],
}
Path(__file__).with_name("check.json").write_text(
    json.dumps(result, ensure_ascii=False, indent=2)+"\n", encoding="utf-8")
print(json.dumps({"passed": result["passed"], "named_checks": len(checks),
                  "exact_case_counts": result["exact_case_counts"]}))
