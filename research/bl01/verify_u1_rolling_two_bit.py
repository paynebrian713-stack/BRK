"""Exact algebra/finite-history diagnostics; no U(1) or formal certificate."""
from fractions import Fraction as Q
from itertools import product, combinations
from pathlib import Path
import json

r,q,s=-Q(1,64),-Q(1,512),-Q(1,4096)
g=(q-r*r)**2/(1-r*r)
R2=1-r*r-g
D=(s-r*q)**2/(1-r*r)
G=(r-r*q)**2/(1-r*r)
assert 1-q*q-G==R2 and G-D>Q(59,60)*r*r
def report(u,v):
    return (q*u+r*v)/(1+r*u*v)

history_checks=0
marginal_checks=0
# A positive finite diagnostic family with nonzero fourth moments.
# It shares the desired pair correlations for n<=9, not a U(1) state.
for n in range(3,10):
    rows=[]
    for ys in product((-1,1),repeat=n):
        weight=Q(1)
        for i,j in combinations(range(n),2):
            weight+=r*Q(1,8)**(j-i-1)*ys[i]*ys[j]
        for ix in combinations(range(n),4):
            weight+=Q(1,10**6)*ys[ix[0]]*ys[ix[1]]*ys[ix[2]]*ys[ix[3]]
        assert weight>0
        rows.append((ys,weight/2**n))
    assert sum(p for ys,p in rows)==1
    total_gain=Q(0)
    for t in range(2,n):
        risks=[Q(0),Q(0)]
        marginal={k:Q(0) for k in product((-1,1),repeat=3)}
        for ys,p in rows:
            u,v,w=ys[t-2:t+1]
            marginal[u,v,w]+=p
            risks[0]+=p*(w-r*v)**2
            risks[1]+=p*(w-report(u,v))**2
        for (u,v,w),p in marginal.items():
            assert p==(1+r*u*v+q*u*w+r*v*w)/8
            marginal_checks+=1
        assert risks[0]==1-r*r and risks[1]==R2
        total_gain+=risks[0]-risks[1]
        history_checks+=1
    assert total_gain==(n-2)*g

# Exact local output flips and rounded report: directly verify TV/risk bound.
triples=list(product((-1,1),repeat=3))
ideal={(u,v,w):(1+r*u*v+q*u*w+r*v*w)/8 for u,v,w in triples}
noise_checks=0
for eps in (Q(0),Q(1,1000),Q(1,100)):
    actual={k:Q(0) for k in triples}
    for original,p in ideal.items():
        for flips in product((0,1),repeat=3):
            chance=Q(1)
            for flip in flips:
                chance*=eps if flip else 1-eps
            observed=tuple(x*(-1 if flip else 1) for x,flip in zip(original,flips))
            actual[observed]+=p*chance
    tv=sum(abs(actual[k]-ideal[k]) for k in triples)/2
    assert tv<=3*eps
    for denom in (1024,65536):
        table={(u,v):Q(round(report(u,v)*denom),denom)
               for u,v in product((-1,1),repeat=2)}
        eta=max(abs(table[u,v]-report(u,v)) for u,v in table)
        risk=sum(p*(w-table[u,v])**2 for (u,v,w),p in actual.items())
        base=Q(0)
        for v in (-1,1):
            mass=sum(p for (u,vv,w),p in actual.items() if vv==v)
            mean=sum(p*w for (u,vv,w),p in actual.items() if vv==v)/mass
            base+=sum(p*(w-mean)**2 for (u,vv,w),p in actual.items() if vv==v)
        assert base-risk>=g-8*tv-eta*eta
        assert abs(risk-R2)<=4*tv+eta*eta
        noise_checks+=1

glo=Q(1,4096*3**18)
delta=Q(1,3*2**50)
assert 24*delta<glo/32
for L in (1,2,10,10000):
    eps=[Q(j+1,10**9) for j in range(L+2)]
    windows=sum(sum(eps[t-2:t+1]) for t in range(2,L+2))
    assert windows<=3*sum(eps)
    E=Q(1,100)
    assert 24*L*(E/(48*L))+L*(E/(2*L))==E
out={'evidence':'exact rational finite diagnostics, not physical or formal acceptance',
     'finite_history_lengths':list(range(3,10)),
     'round_risk_checks':history_checks,'triple_marginal_cells':marginal_checks,
     'local_noise_and_report_checks':noise_checks,
     'risk_identities_exact':True,'nonzero_fourth_moments_included':True,
     'analytic_margin_glo':str(glo),'uniform_control_penalty':str(24*delta)}
Path(__file__).with_name('u1-rolling-two-bit-check-20261202.json').write_text(
    json.dumps(out,indent=2)+'\n',encoding='utf-8')
print(json.dumps(out,indent=2))

