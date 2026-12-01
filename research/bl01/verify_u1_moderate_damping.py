"""Deterministic seeded randomized-QMC diagnostics, not certified quadrature."""
from pathlib import Path
import json, math
from fractions import Fraction as Q
from itertools import product, combinations
import numpy as np
from numpy.polynomial.legendre import leggauss
from scipy.integrate import simpson
from scipy.stats import qmc, norm

def covariance(n,order=192,pmax=256):
    nodes,weights=leggauss(order)
    nodes=nodes/2
    wf=weights/2*np.exp(-1/(1-4*nodes*nodes))
    p=np.linspace(0,pmax,int(pmax*32)+1)
    fh=np.empty_like(p)
    for st in range(0,len(p),512):
        fh[st:st+512]=np.cos(np.outer(p[st:st+512],nodes))@wf/np.sqrt(2*np.pi)
    mult=np.empty_like(p)
    mult[0]=1/np.pi
    mult[1:]=p[1:]/np.tanh(np.pi*p[1:])
    v=float(simpson(mult*fh*fh,x=p))
    cov=np.empty(n)
    cov[0]=v
    for j in range(1,n):
        d=2*j+nodes[None,:]-nodes[:,None]
        cov[j]=wf@(-1/(8*np.pi)/np.sinh(d/2)**2)@wf
    return cov

def calculate(cov,power,seed,retention=.5,nu=.5,eps=1/16):
    n=len(cov)
    matrix=cov[np.abs(np.arange(n)[:,None]-np.arange(n)[None,:])]/cov[0]
    chol=np.linalg.cholesky(matrix)
    x=norm.ppf(qmc.Sobol(n,scramble=True,seed=seed).random_base2(power))@chol.T
    b=nu*np.sin(x)
    c=np.sqrt(1-b*b)
    del x
    a=retention
    gamma=1-a*a
    h=1-2*eps
    mu=np.zeros_like(b)
    results=[]
    for t in range(n):
        mu[:,t]=gamma*b[:,t]
        if t>=2:
            old=h*h*mu[:,t-2]
            newer=h*mu[:,t-1]
            # Slot innovations independent given the full Gaussian spectrum.
            A=float(np.mean(old*newer))
            B=float(np.mean(a*c[:,t]+gamma*old*b[:,t]))
            C=float(np.mean(newer*(gamma*b[:,t]+a*c[:,t]*old)))
            gain=(B-A*C)**2/(1-A*A)
            r1=1-C*C
            if t in (2,3,7,15,n-1):
                table={(str(u)+','+str(v)):(B*u+C*v)/(1+A*u*v) for u in (-1,1) for v in (-1,1)}
                results.append({'t':t,'corr_AB':A,'corr_AT':B,'corr_BT':C,
                                'gain_two_vs_one':gain,'risk_one':r1,'risk_two':r1-gain,
                                'actual_model_table_estimate':table})
            mu[:,t]+=a*c[:,t]*old
    return results

G=Q(135,200704)
assert 16*Q(1,2)**16<G/2
delta=Q(1,3*2**50)
assert 16*Q(1,2)**16+48*delta+G/8<3*G/4
# Exact uncoupled control with fair independent initial slots.
assert Q(1,2)**2==Q(1,4)
exact_rounds=0
for n in (3,4,6):
    laws={t:{key:Q(0) for key in product((-1,1),repeat=3)} for t in range(2,n)}
    moments={t:[Q(0),Q(0),Q(0)] for t in range(2,n)}
    for latent in product((-1,1),repeat=n):
        lp=(1-Q(1,64)*sum(latent[i]*latent[j] for i,j in combinations(range(n),2)))/2**n
        dist={st:Q(1,4) for st in product((-1,1),repeat=2)}
        mu=[]
        for t in range(n):
            if t:
                flipped={}
                for st,prob in dist.items():
                    for ff in product((0,1),repeat=2):
                        pr=Q(1)
                        for f in ff:
                            pr*=Q(1,16) if f else Q(15,16)
                        ns=tuple(x*(-1 if f else 1) for x,f in zip(st,ff))
                        flipped[ns]=flipped.get(ns,Q(0))+prob*pr
                dist=flipped
            b,c=latent[t]*Q(5,13),Q(12,13)
            m=Q(3,4)*b
            if t>=2:
                old=Q(7,8)**2*mu[t-2]
                newer=Q(7,8)*mu[t-1]
                vals=(old*newer,Q(1,2)*c+Q(3,4)*old*b,
                      newer*(Q(3,4)*b+Q(1,2)*c*old))
                for j,value in enumerate(vals):
                    moments[t][j]+=lp*value
                m+=Q(1,2)*c*old
            mu.append(m)
            nd={}
            slot=t%2
            for st,prob in dist.items():
                mean=Q(3,4)*b+Q(1,2)*c*st[slot]
                for z in (-1,1):
                    chance=(1+z*mean)/2
                    if t>=2:
                        laws[t][st[slot],st[1-slot],z]+=lp*prob*chance
                    ns=list(st)
                    ns[slot]=z
                    ns=tuple(ns)
                    nd[ns]=nd.get(ns,Q(0))+prob*chance
            dist=nd
    for t in range(2,n):
        A,B,C=moments[t]
        assert sum(laws[t].values())==1
        for (u,v,z),mass in laws[t].items():
            assert mass==(1+A*u*v+B*u*z+C*v*z)/8
        assert (B-A*C)**2/(1-A*A)>G
        exact_rounds+=1
cov=covariance(36)
runs=[]
for power,seed in ((17,7),(18,19)):
    runs.append({'power':power,'seed':seed,'rows':calculate(cov,power,seed)})
out={'evidence':'analytic risk bound plus seeded randomized-QMC diagnostic; not certified integration',
     'parameters':{'a':.5,'Gamma_T':2*math.log(2),'epsilon':1/16,'nu':.5},
     'variance_quadrature':float(cov[0]),'covariance_lag_one':float(cov[1]),
     'rigorous_uniform_bayes_gain_lower_bound':str(G),
     'fixed_lookup_tail_K':16,'fixed_lookup_uniform_bound':str(G/4),
     'uncoupled_nu_zero_exact_gain':.25,'runs':runs}
out['exact_finite_round_checks']=exact_rounds
out['exact_finite_probability_cells']=8*exact_rounds
Path(__file__).with_name('u1-moderate-damping-check-20261202.json').write_text(json.dumps(out,indent=2)+'\n',encoding='utf-8')
print(json.dumps({k:v for k,v in out.items() if k!='runs'},indent=2))
for run in runs:
    print('run',run['power'],run['seed'],[(r['t'],r['gain_two_vs_one']) for r in run['rows']])

