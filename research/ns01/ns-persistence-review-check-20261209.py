"""Exact auxiliary checks for the NS persistence literature retrospective.

These checks do not verify a continuous NS theorem or literature theorem.
Run with a Python environment containing sympy; optional first arg is JSON output.
"""
import json
from pathlib import Path
import sys
import sympy as s

checks = {}
def check(name, expr):
    result = bool(expr)
    checks[name] = result
    if not result:
        raise AssertionError(name)

# Physical Cartesian field from a compactly supported Stokes stream function.
x, y, z, B = s.symbols('x y z B', real=True)
chi = s.Function('chi')
h = x*x + y*y + z*z
c1 = s.diff(chi(h), x)/(2*x)
u = [-B*x*z*c1, -B*y*z*c1, B*chi(h)+B*(x*x+y*y)*c1]
check('physical_stream_field_divergence', s.simplify(sum(s.diff(u[i], v) for i,v in enumerate([x,y,z]))) == 0)
check('constant_core_reflection_difference', s.simplify(B-(-B)) == 2*B)

# The moving-frame difference is beta - reflected beta.
bz, bz_ref, cdot = s.symbols('bz bz_ref cdot')
check('moving_reflection_axial_sign', s.expand((bz-cdot)-(-(bz_ref-cdot))) == bz+bz_ref-2*cdot)
t, dur = s.symbols('t dur', positive=True)
a, bb, displacement, kk = s.symbols('a bb displacement kk', real=True)
m = a+bb*t
delta = displacement-s.integrate(m,(t,0,dur))
cprime = m+delta/dur+kk*(2*t-dur)
check('endpoint_displacement', s.simplify(s.integrate(cprime,(t,0,dur))-displacement) == 0)
check('endpoint_cost_decomposition', s.simplify(s.integrate((cprime-m)**2,(t,0,dur))-delta**2/dur-kk**2*dur**3/3) == 0)

# Exact threshold factor: the d^-2 is the cost of this linearization.
rho, ell, eps, astar, aw = s.symbols('rho ell eps astar aw', positive=True)
q = (eps*ell/(astar*aw))**3
check('linear_fee_power', s.simplify(rho/(ell*q)-astar**3*aw**3*rho/(eps**3*ell**4)) == 0)

# Independent quartic-log differentiation.
V, old, new, diss, nu = s.symbols('V old new diss nu', positive=True)
Vprime = 4*V*(old+new-nu*diss/V)
Nprime = new-nu*diss/V
check('quartic_log_factor_four', s.simplify(Vprime/(4*V)-Nprime-old) == 0)
check('quartic_exponential_factor_eight', s.simplify(2*Vprime/V-8*Nprime-8*old) == 0)

# Latest same-birth-pair squared identity, preserving the full Pc budget.
px, py, ptotal, beta, c0 = s.symbols('px py ptotal beta c0', positive=True)
ip = s.symbols('ip', real=True)
rhs = py/beta-beta*(px-2*ip/beta+py/beta**2)-beta*(ptotal-px)
check('full_pair_squared_identity', s.simplify(rhs-(2*ip-beta*ptotal)) == 0)
check('sufficient_norm_bound_algebra', s.simplify((beta*ptotal+2*c0/beta)**2-4*ptotal*(beta**2*ptotal/4+c0)-4*c0**2/beta**2) == 0)

# Homogeneity under u_lambda=lambda*u(lambda*x,lambda^2*t).
scaling = {
    'kinetic_energy': 2-3,
    'physical_dissipation_spacetime': 4-3-2,
    'Pc_radial_gradient': 6-2-2-2,
    'Pc_F_square': 4-2-2,
    'quartic_critical_time_integral': 2*(4-3)-2,
    'path_drift_square_cost': 2-2,
    'midplane_endpoint_cost': -2-(-2),
}
check('physical_energy_scales_as_length', scaling['kinetic_energy'] == -1 and scaling['physical_dissipation_spacetime'] == -1)
check('critical_quantities_are_invariant', all(v == 0 for k,v in scaling.items() if k not in ['kinetic_energy','physical_dissipation_spacetime']))

# Finite tails of the geometric measure model; the infinite-tail ratio is 2.
for n in range(1,33):
    for k in range(1,n+1):
        ratio = 2**k*sum((s.Rational(1,2)**j for j in range(k,n+1)),s.Integer(0))
        check(f'geometric_tail_{n}_{k}', ratio == 2*(1-s.Rational(1,2)**(n-k+1)))

# Local scalar diagnostic, not a counterexample to the support-disjoint lemma.
Vax = x*x+y*y
grad = [s.diff(Vax,v) for v in [x,y,z]]
drift = [2*x/Vax,2*y/Vax,0]
check('axis_scalar_equation', s.simplify(-sum(s.diff(Vax,v,2) for v in [x,y,z])+sum(drift[i]*grad[i] for i in range(3))) == 0)
check('axis_drift_divergence_off_axis', s.simplify(sum(s.diff(drift[i],v) for i,v in enumerate([x,y,z]))) == 0)
check('axis_drift_morrey_scaling', (3-s.Rational(5,3))/s.Rational(5,3) == s.Rational(4,5))
r, R = s.symbols('r R', positive=True)
fraction = s.integrate(4*s.pi*r*s.sqrt(R*R-r*r),(r,R/2,R))/(4*s.pi*R**3/3)
check('bottom_lid_positive_mass', s.simplify(fraction-(s.Rational(3,4))**s.Rational(3,2)) == 0)

result = {'passed':all(checks.values()),'exact_checks':len(checks),
          'checks':checks,'scaling_exponents':scaling,
          'scope':'Auxiliary exact algebra and finite measure checks only; no PDE or formal-kernel acceptance.'}
out = Path(sys.argv[1]) if len(sys.argv)>1 else Path(__file__).with_suffix('.json')
out.write_text(json.dumps(result,ensure_ascii=False,indent=2)+'\n',encoding='utf-8')
print(json.dumps({'passed':result['passed'],'exact_checks':len(checks),'output':str(out)},ensure_ascii=False))
