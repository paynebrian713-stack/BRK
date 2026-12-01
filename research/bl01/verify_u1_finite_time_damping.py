"""Exact channel and finite-latent diagnostics, not U(1) or formal acceptance."""
from fractions import Fraction as Q
from itertools import product, combinations
from pathlib import Path
import json, math

signs=(-1,1)
def mm(A,B):
    return [[sum(A[i][k]*B[k][j] for k in range(2)) for j in range(2)] for i in range(2)]
def transpose(A):
    return [list(x) for x in zip(*A)]
matrix_checks=0
for a,m,sgn in product((Q(1,2),Q(1,4),Q(1,16)),signs,signs):
    gamma=1-a*a
    rho=[[1-a*a/2,a*m/2],[a*m/2,a*a/2]]
    co,si=Q(40,41),sgn*Q(9,41)
    U=[[co,-si],[si,co]]
    evolved=mm(mm(U,rho),transpose(U))
    observed=evolved[0][1]+evolved[1][0]
    b,c=2*co*si,co*co-si*si
    assert observed==gamma*b+a*c*m
    assert abs(observed)<=1
    for lam in (Q(1,10),Q(1,2)):
        determinant=(1-lam)*a*a-a*a
        assert determinant==-lam*a*a<0
    matrix_checks+=1

def flips(state,eps):
    for ff in product((0,1),repeat=2):
        prob=Q(1)
        for f in ff:
            prob*=eps if f else 1-eps
        yield tuple(x*(-1 if f else 1) for x,f in zip(state,ff)),prob

history_checks=0
for n,a in product((3,4,6,8),(Q(1,4),Q(1,32))):
    gamma=1-a*a
    eps=Q(1,16)
    h=1-2*eps
    actual={t:{key:Q(0) for key in product(signs,repeat=3)} for t in range(2,n)}
    ref={t:{key:Q(0) for key in product(signs,repeat=3)} for t in range(2,n)}
    for latent in product(signs,repeat=n):
        lp=(1-Q(1,64)*sum(latent[i]*latent[j] for i,j in combinations(range(n),2)))/2**n
        assert lp>0
        dist={(latent[0],-latent[0]):Q(1)}
        for t in range(n):
            if t:
                updated={}
                for state,prob in dist.items():
                    for st,pr in flips(state,eps):
                        updated[st]=updated.get(st,Q(0))+prob*pr
                dist=updated
            slot=t%2
            nextdist={}
            b,c=latent[t]*Q(5,13),Q(12,13)
            for state,prob in dist.items():
                mean=gamma*b+a*c*state[slot]
                assert abs(mean)<=1
                # Local coupling bounds hold even with the opposite old input.
                assert abs(mean-gamma*b)/2<=a/2
                assert abs((gamma*b+a*c)-(gamma*b-a*c))/2<=a
                for z in signs:
                    chance=(1+z*mean)/2
                    if t>=2:
                        actual[t][state[slot],state[1-slot],z]+=lp*prob*chance
                    st=list(state)
                    st[slot]=z
                    st=tuple(st)
                    nextdist[st]=nextdist.get(st,Q(0))+prob*chance
            dist=nextdist
            if t>=2:
                means=(gamma*h*h*latent[t-2]*Q(5,13),gamma*h*latent[t-1]*Q(5,13),gamma*b)
                for key in ref[t]:
                    prob=Q(1)
                    for val,mu in zip(key,means):
                        prob*=(1+val*mu)/2
                    ref[t][key]+=lp*prob
    for t in range(2,n):
        assert sum(actual[t].values())==sum(ref[t].values())==1
        tv=sum(abs(actual[t][k]-ref[t][k]) for k in actual[t])/2
        assert tv<=3*a/2
        history_checks+=1

glo=Q(1,4096*3**18)
a=glo/1024
gamma=1-a*a
delta=Q(1,3*2**50)
alpha=gamma**4*Q(7,8)**4
penalty=12*a+24*delta+glo/64
assert alpha>Q(1,4) and penalty<glo/8
assert alpha*glo-penalty>glo/8
out={'evidence':'exact channel and finite-latent diagnostics; not physical/formal acceptance',
     'matrix_and_choi_cases':matrix_checks,'finite_history_triple_bounds':history_checks,
     'longest_finite_history':8,'correlated_initial_slots':True,
     'all_checks_passed':True,'explicit_a':str(a),
     'uniform_risk_gain_lower_bound':str(glo/8),
     'illustrative_dimensionless_reset_time':2*math.log(float(1/a))}
Path(__file__).with_name('u1-finite-time-damping-check-20261202.json').write_text(
    json.dumps(out,indent=2)+'\n',encoding='utf-8')
print(json.dumps(out,indent=2))

