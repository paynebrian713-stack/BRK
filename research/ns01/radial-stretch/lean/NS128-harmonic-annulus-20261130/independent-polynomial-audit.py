"""Exact polynomial differentiation of exp(s^2-z^2)(P cos(2sz)+Q sin(2sz)).
Auxiliary arithmetic only; never executes Lean and is not formal acceptance.
"""
from fractions import Fraction as F
from pathlib import Path
import json
def add(*ps):
    out={}
    for p in ps:
        for k,v in p.items():out[k]=out.get(k,F(0))+v
    return {k:v for k,v in out.items() if v}
def scale(p,c):return {k:c*v for k,v in p.items() if c*v}
def shift(p,i):return {tuple(x+(1 if j==i else 0) for j,x in enumerate(k)):v for k,v in p.items()}
def diff(p,i):return {tuple(x-(1 if j==i else 0) for j,x in enumerate(k)):v*k[i] for k,v in p.items() if k[i]}
def ds(pair):
    p,q=pair
    return add(diff(p,0),scale(shift(p,0),2),scale(shift(q,1),2)),add(diff(q,0),scale(shift(q,0),2),scale(shift(p,1),-2))
def dz(pair):
    p,q=pair
    return add(diff(p,1),scale(shift(p,1),-2),scale(shift(q,0),2)),add(diff(q,1),scale(shift(q,1),-2),scale(shift(p,0),-2))
def fmt(pair):return [{f's^{s} z^{z}':str(v) for (s,z),v in sorted(p.items())} for p in pair]
q=({(0,0):F(1)},{})
qs,qz=ds(q),dz(q)
qss,qzz=ds(qs),dz(qz)
assert add(qss[0],qzz[0])=={} and add(qss[1],qzz[1])=={}
assert qs[0]=={(1,0):F(2)} and qs[1]=={(0,1):F(-2)}
angular_moment=F(1,4)
yr_lower_coefficient=2*angular_moment
omega_lower_multiplier=2*yr_lower_coefficient
assert yr_lower_coefficient==F(1,2) and omega_lower_multiplier==1
result=dict(evidence_type='independent exact polynomial/rational calculation; not a certificate',representation='exp(s^2-z^2)*(P(s,z)*cos(2sz)+Q(s,z)*sin(2sz)); arrays list P then Q',q_s=fmt(qs),q_z=fmt(qz),q_ss=fmt(qss),q_zz=fmt(qzz),q_ss_plus_q_zz='identically zero',weighted_cos_squared_moment=str(angular_moment),Yr_lower_in_units_of_r=str(yr_lower_coefficient),Omega_lower_in_units_of_minus_r_rho_prime=str(omega_lower_multiplier),angular_integration_by_parts='d_theta[sin(theta)^3*q_s(r*cos(theta),z)] = 3*sin(theta)^2*cos(theta)*q_s - r*sin(theta)^4*q_ss; endpoints vanish')
(Path(__file__).parent/'independent-polynomial-audit.json').write_text(json.dumps(result,ensure_ascii=False,indent=2)+'\n',encoding='utf-8')
print(json.dumps(result,ensure_ascii=False))
