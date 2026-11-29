from fractions import Fraction as F
from pathlib import Path
import json
# Independent even angular moments: w=(2/pi)sin^2(theta).
moment0=F(1)
moment2=F(1,4)
quadratic_taylor_coefficient=moment2/F(2)
second_radial_derivative=F(2)*quadratic_taylor_coefficient
assert quadratic_taylor_coefficient==F(1,8)
assert second_radial_derivative==F(1,4)
axis_coefficient=-1+(1+3)*second_radial_derivative
h_at_zero=F(2)
naive_axis_value=-h_at_zero+h_at_zero*second_radial_derivative
assert axis_coefficient==0 and naive_axis_value==F(-3,2)
tail_integral_coefficient=F(3,2)*(F(1)+2*F(1,4)+F(3,16))
assert tail_integral_coefficient==F(81,32)
record=dict(evidence_type='independent rational coefficient check; not a certificate',weight_mass=str(moment0),weighted_cos_squared_moment=str(moment2),Y_r_squared_coefficient_in_units_of_H=str(quadratic_taylor_coefficient),Y_rr_at_axis_in_units_of_H=str(second_radial_derivative),Y_r_over_r_axis_limit_in_units_of_H=str(second_radial_derivative),L5_axis_coefficient_in_units_of_H=str(axis_coefficient),naive_division_by_zero_L5_at_z0=str(naive_axis_value),Omega_z_analytic_squared_tail_bound_coefficient=str(tail_integral_coefficient),interpretation='Use the actual limit for 3*Y_r/r; Lean division by zero at r=0 is not the radial smooth extension. Omega_z full bound is analytic only, not certified by these rational calculations.')
(Path(__file__).parent/'axis-coefficient-check.json').write_text(json.dumps(record,ensure_ascii=False,indent=2)+'\n',encoding='utf-8')
print(json.dumps(record,ensure_ascii=False))
