"""Independent rational coefficient/weight audit. Auxiliary computation only, not Lean."""
from fractions import Fraction as F
from pathlib import Path
import json
z_budget_difference=[F(6)-5,F(6)-1]
mixed_budget_difference=[F(26)-26,F(26)-12]
assert z_budget_difference==[1,5] and mixed_budget_difference==[0,14]
angle_factor=F(2)
J=angle_factor*6;K=angle_factor*26
rho_first=3*J+2*K;rho_second=J
assert (J,K,rho_first,rho_second)==(12,52,140,12)
square_polynomial=[F(1),F(2),F(1)]
moments=[F(1),F(1,4),F(3,16)]
moment=sum(a*b for a,b in zip(square_polynomial,moments))
assert moment==F(27,16)
radial_exact=F(2**2-1**2,2)
radial_coarse=F(2)
assert radial_exact==F(3,2) and radial_exact<=radial_coarse
data=dict(evidence_type='independent rational audit; not a formal certificate',
    Z_majorant_slack_in_powers_1_z2=list(map(str,z_budget_difference)),
    Q_majorant_slack_in_powers_1_z2=list(map(str,mixed_budget_difference)),
    J_bound_coefficient=str(J),K_bound_coefficient=str(K),
    C_cutoff_first_derivative_coefficient=str(rho_first),C_cutoff_second_derivative_coefficient=str(rho_second),
    Gaussian_square_polynomial_coefficients=list(map(str,square_polynomial)),
    normalized_Gaussian_square_moment=str(moment),physical_radial_weight='r, not r^3; no angular 2*pi',
    exact_integral_r_on_1_2=str(radial_exact),coarse_radial_majorant=str(radial_coarse),
    original_81_over_32_budget_not_claimed_by_this_coarse_bound=True)
(Path(__file__).parent/'independent-l2-audit.json').write_bytes((json.dumps(data,ensure_ascii=False,indent=2)+'\n').encode('utf-8'))
print(json.dumps(data,ensure_ascii=False))
