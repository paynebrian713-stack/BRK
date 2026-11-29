"""Exact mixed-derivative and rational-factor audit; not Lean execution or a certificate."""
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
mixed=dz(ds(q))
assert mixed==ds(dz(q))
assert mixed[0]=={(1,1):F(-8)}
assert mixed[1]=={(0,2):F(4),(2,0):F(-4),(0,0):F(-2)}
assert F(1,2)-1==F(-1,2)
average_factor=F(2)
kernel_derivative_factor=F(2)
assert average_factor*kernel_derivative_factor==4
result=dict(evidence_type='auxiliary exact polynomial/rational audit; not a certificate',
    representation='exp(s^2-z^2)*(P cos(2sz)+Q sin(2sz))',q_sz=fmt(mixed),mixed_orders_agree=True,
    convenient_decay_majorants=dict(Y_factor=str(average_factor),Yr_factor=str(average_factor*kernel_derivative_factor)),
    mean_value_half_loss=str(F(1,2)-1),derivative_margin='-Omega(r,0)/(2*Z), Z>0',
    zero_at_z0_is_not_a_nonzero_derivative_witness=True)
(Path(__file__).parent/'independent-axial-audit.json').write_bytes((json.dumps(result,ensure_ascii=False,indent=2)+'\n').encode('utf-8'))
print(json.dumps(result,ensure_ascii=False))
