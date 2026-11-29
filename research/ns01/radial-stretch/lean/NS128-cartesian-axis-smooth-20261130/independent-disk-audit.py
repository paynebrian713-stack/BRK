"""Exact normalization cross-check. No Lean execution and no certificate claim."""
from fractions import Fraction as Q
from math import factorial,comb
from pathlib import Path
import json

rows=[]
coefficient_checks=0
for k in range(13):
    # (2/pi) integral_0^pi sin(theta)^2 cos(theta)^(2k) dtheta
    original=Q(factorial(2*k),4**k*factorial(k)*factorial(k+1))
    # 2 integral_0^1 t^(2k+1) dt times the circular even moment
    circular=Q(factorial(2*k),4**k*factorial(k)**2)
    assert original==circular/Q(k+1)
    cross=[]
    for j in range(k+1):
        angular=Q(factorial(2*j)*factorial(2*(k-j)),
                  4**k*factorial(j)*factorial(k-j)*factorial(k))
        disk_coefficient=comb(2*k,2*j)*angular/Q(k+1)
        assert disk_coefficient==original*comb(k,j)
        coefficient_checks+=1
        cross.append(str(disk_coefficient))
    rows.append({'even_degree':2*k,'weighted_original':str(original),
                 'disk_radial':str(circular/Q(k+1)),
                 'rotated_even_coefficients':cross})
assert rows[0]['weighted_original']=='1'
assert rows[1]['weighted_original']=='1/4'
assert rows[2]['weighted_original']=='1/8'
result={'kind':'auxiliary-exact-coefficient-check-not-Lean',
        'radial_moment_checks':len(rows),'rotation_coefficient_checks':coefficient_checks,
        'all_exact_matches':True,'measure':'normalized unit disk; polar density (2/pi)*t dt dtheta on 0<=t<=1,0<=theta<=pi for even f',
        'scope':'Finite polynomial checks detect normalization and radial-Jacobian mistakes; they do not prove the general C1 identity, the actual q binding, or smoothness.',
        'rows':rows}
p=Path(__file__).resolve().parent/'independent-disk-audit.json'
p.write_text(json.dumps(result,ensure_ascii=False,indent=2)+'\n',encoding='utf-8')
print(json.dumps({k:v for k,v in result.items() if k!='rows'},ensure_ascii=False))
