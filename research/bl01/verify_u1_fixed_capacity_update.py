"""Exact finite algebra checks, not a certificate for the U(1) model."""
from fractions import Fraction as F
from itertools import product
import json
from pathlib import Path

def check(a,b,c):
    rows=[]
    for x,y,t in product((-1,1), repeat=3):
        p=(1+a*x*y+b*x*t+c*y*t)/8
        assert p>0
        pred=(b*x+c*y)/(1+a*x*y)
        rows.append((x,y,t,p,pred))
    old=sum(p*(t-c*y)**2 for x,y,t,p,pred in rows)
    new=sum(p*(t-pred)**2 for x,y,t,p,pred in rows)
    gain=(b-a*c)**2/(1-a*a)
    assert old==1-c*c and old-new==gain
    for yy in (-1,1):
        assert 2*sum(p*((t-c*y)**2-(t-pred)**2)
                     for x,y,t,p,pred in rows if y==yy)==gain
    return gain

n=0
for den in (8,16,32,64):
    r=-F(1,den)
    for ratio in (F(1,8),F(1,16),F(1,32)):
        q=r*ratio
        s=q*ratio
        D=check(r,s,q)
        G=check(r,r,q)  # A=Z, B=Y1, T=Y3
        g2=check(r,q,r)
        assert D<r*r/60
        assert G-D>F(59,60)*r*r
        assert G-D-g2>F(43,60)*r*r
        n+=1
glo=F(1,4096*3**18)
delta=F(1,3*2**50)
assert 32*delta<glo/32
third=F(59,60)*glo-glo/8-32*delta
total=F(43,60)*glo-glo/4-64*delta
assert third>0 and total>0
out={'evidence':'exact rational algebra; illustrative parameter grid, not physical sampling',
     'parameter_triples':n,'triple_risk_checks':3*n,
     'branch_checks':6*n,'all_residuals_zero':True,
     'third_window_robust_lower_bound':str(third),
     'two_query_robust_lower_bound':str(total)}
Path(__file__).with_name('u1-fixed-capacity-update-check-20261202.json').write_text(
    json.dumps(out,indent=2)+'\n',encoding='utf-8')
print(json.dumps(out,indent=2))


