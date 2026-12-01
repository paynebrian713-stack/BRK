"""Exact noise-channel diagnostics; finite latent examples are not U(1) states."""
from fractions import Fraction as Q
from itertools import product, combinations
from pathlib import Path
import json

signs=(-1,1)
r,q=-Q(1,64),-Q(1,512)
checks=0
for p,eps in product((Q(0),Q(1,8),Q(1,4)),(Q(0),Q(1,16),Q(1,4))):
    k,h=1-2*p,1-2*eps
    a,b,c=k*k*h**3*r,k*k*h*h*q,k*k*h*r
    gain=(b-a*c)**2/(1-a*a)
    formula=k**4*h**4*(q-k*k*h*h*r*r)**2/(1-k**4*h**6*r*r)
    assert gain==formula and gain>k**4*h**4*q*q
    risks=[Q(0),Q(0)]
    for u,v,z in product(signs,repeat=3):
        mass=(1+a*u*v+b*u*z+c*v*z)/8
        assert mass>0
        f=(b*u+c*v)/(1+a*u*v)
        risks[0]+=mass*(z-c*v)**2
        risks[1]+=mass*(z-f)**2
    assert risks[0]-risks[1]==gain
    checks+=1

def noise_states(state,eps):
    for f0,f1 in product((0,1),repeat=2):
        chance=(eps if f0 else 1-eps)*(eps if f1 else 1-eps)
        yield (state[0]*(-1 if f0 else 1),state[1]*(-1 if f1 else 1)),chance

history_checks=0
max_ratio=Q(0)
# Pythagorean sin/cos values give an exact version of the rotation channel.
for n,zeta in product((3,4,6),(Q(0),Q(1,8),Q(1,2))):
    p,eps=Q(1,8),Q(1,16)
    k,h=1-2*p,1-2*eps
    actual={t:{key:Q(0) for key in product(signs,repeat=3)} for t in range(2,n)}
    reference={t:{key:Q(0) for key in product(signs,repeat=3)} for t in range(2,n)}
    for latent in product(signs,repeat=n):
        lp=(1-Q(1,32)*sum(latent[i]*latent[j] for i,j in combinations(range(n),2)))/2**n
        assert lp>0
        # Initial slots may already depend on the bath. A successful replacement cuts this.
        dist={(latent[0],-latent[0]):Q(1)}
        for t in range(n):
            if t:
                flipped={}
                for state,prob in dist.items():
                    for st,noise in noise_states(state,eps):
                        flipped[st]=flipped.get(st,Q(0))+prob*noise
                dist=flipped
            slot=t%2
            newdist={}
            b=latent[t]*Q(5,13)
            for state,prob in dist.items():
                # Failed reset retains sigma_x pointer: mean = old * cos(2 theta).
                mean=(1-zeta)*k*b+zeta*state[slot]*Q(12,13)
                for z in signs:
                    chance=(1+z*mean)/2
                    if t>=2:
                        actual[t][state[slot],state[1-slot],z]+=lp*prob*chance
                    updated=list(state)
                    updated[slot]=z
                    st=tuple(updated)
                    newdist[st]=newdist.get(st,Q(0))+prob*chance
            dist=newdist
            if t>=2:
                means=(k*h*h*latent[t-2]*Q(5,13),k*h*latent[t-1]*Q(5,13),k*b)
                for key in reference[t]:
                    probability=Q(1)
                    for value,mu in zip(key,means):
                        probability*= (1+value*mu)/2
                    reference[t][key]+=lp*probability
    bound=1-(1-zeta)**3
    for t in range(2,n):
        assert sum(actual[t].values())==sum(reference[t].values())==1
        tv=sum(abs(actual[t][key]-reference[t][key]) for key in actual[t])/2
        assert tv<=bound
        if zeta==0:
            assert tv==0
        else:
            max_ratio=max(max_ratio,tv/bound)
        history_checks+=1

glo=Q(1,4096*3**18)
alpha=Q(3,4)**4*Q(7,8)**4
delta=Q(1,3*2**50)
zeta=alpha*glo/512
eta2=alpha*glo/16
penalty=24*delta+8*(1-(1-zeta)**3)+eta2
assert alpha>Q(1,8) and penalty<alpha*glo/2
out={'evidence':'exact rational noise/channel diagnostics, not physical or formal acceptance',
     'calibrated_risk_cases':checks,'finite_history_reset_bounds':history_checks,
     'longest_latent_history':6,'correlated_initial_slots':True,
     'reset_tv_bound_passed':True,'max_observed_tv_to_bound_ratio':str(max_ratio),
     'explicit_alpha':str(alpha),'uniform_advantage_lower_bound':str(alpha*glo/2),
     'explicit_reset_failure_ceiling':str(zeta)}
Path(__file__).with_name('u1-reset-storage-noise-check-20261202.json').write_text(
    json.dumps(out,indent=2)+'\n',encoding='utf-8')
print(json.dumps(out,indent=2))

