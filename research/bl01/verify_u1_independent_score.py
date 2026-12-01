"""Fresh-score moment formulas, exact finite diagnostics, seeded RQMC evidence."""
from pathlib import Path
from itertools import product, combinations
from fractions import Fraction as Q
import json, math
import numpy as np
from scipy.integrate import simpson
from scipy.stats import qmc, norm
from numpy.polynomial.legendre import leggauss
from numpy.polynomial.hermite import hermgauss

def covariance(n):
    x,w=leggauss(192)
    x=x/2
    wf=w/2*np.exp(-1/(1-4*x*x))
    p=np.linspace(0,256,8193)
    fh=np.empty_like(p)
    for st in range(0,len(p),512):
        fh[st:st+512]=np.cos(np.outer(p[st:st+512],x))@wf/np.sqrt(2*np.pi)
    mult=np.empty_like(p)
    mult[0]=1/np.pi
    mult[1:]=p[1:]/np.tanh(np.pi*p[1:])
    cov=np.empty(n)
    cov[0]=simpson(mult*fh*fh,x=p)
    for j in range(1,n):
        d=2*j+x[None,:]-x[:,None]
        cov[j]=wf@(-1/(8*np.pi)/np.sinh(d/2)**2)@wf
    return cov

exact_checks=0
for n in (3,4,6):
    moments={t:[Q(0),Q(0),Q(0)] for t in range(2,n)}
    law={t:{k:Q(0) for k in product((-1,1),repeat=3)} for t in range(2,n)}
    for latent in product((-1,1),repeat=n):
        lp=(1-Q(1,64)*sum(latent[i]*latent[j] for i,j in combinations(range(n),2)))/2**n
        dist={st:Q(1,4) for st in product((-1,1),repeat=2)}
        mu=[]
        for t in range(n):
            if t:
                nd={}
                for st,pr in dist.items():
                    for flips in product((0,1),repeat=2):
                        chance=Q(1)
                        for f in flips: chance*=Q(1,16) if f else Q(15,16)
                        ns=tuple(x*(-1 if f else 1) for x,f in zip(st,flips))
                        nd[ns]=nd.get(ns,Q(0))+pr*chance
                dist=nd
            b,c=latent[t]*Q(5,13),Q(12,13)
            m=Q(3,4)*b
            if t>=2:
                old=Q(7,8)**2*mu[t-2]
                new=Q(7,8)*mu[t-1]
                for j,v in enumerate((old*new,old*b,new*b)):moments[t][j]+=lp*v
                for st,pr in dist.items():
                    for y in (-1,1):law[t][st[t%2],st[1-t%2],y]+=lp*pr*(1+y*b)/2
                m+=Q(1,2)*c*old
            mu.append(m)
            nd={}
            for st,pr in dist.items():
                mean=Q(3,4)*b+Q(1,2)*c*st[t%2]
                for z in (-1,1):
                    ns=list(st);ns[t%2]=z;ns=tuple(ns)
                    nd[ns]=nd.get(ns,Q(0))+pr*(1+z*mean)/2
            dist=nd
    for t in range(2,n):
        A,B,C=moments[t]
        for (u,v,y),pr in law[t].items(): assert pr==(1+A*u*v+B*u*y+C*v*y)/8
        exact_checks+=1

def calculate(cov,power,seed):
    a,gamma,h,nu=.5,.75,7/8,.5
    n=len(cov)
    R=cov[np.abs(np.arange(n)[:,None]-np.arange(n)[None,:])]/cov[0]
    chol=np.linalg.cholesky(R[:-1,:-1])
    targets=(2,3,7,15,35,47,82)
    nodes,weights=hermgauss(96)
    cbar=float(weights@np.sqrt(1-nu*nu*np.sin(np.sqrt(2)*nodes)**2)/np.sqrt(np.pi))
    rho=a*h*h*cbar
    pairs=nu*nu*np.exp(-1)*np.sinh(cov/cov[0])
    pairs[0]=nu*nu*(1-np.exp(-2))/2
    coefs={}
    for j in range(n-1):
        coefs[j]={j-2*k:gamma*rho**k for k in range(j//2+1)}
    regression={}
    for t in targets:
        w=np.linalg.solve(R[:t,:t],R[:t,t])
        regression[t]=(w,nu*np.exp(-(1-R[:t,t]@w)/2))
    sums={t:np.zeros(3) for t in targets}
    sob=qmc.Sobol(n-1,scramble=True,seed=seed)
    total=2**power
    batch=2**14
    clipped=0
    for start in range(0,total,batch):
        uniforms=sob.random(batch)
        clipped+=int(np.count_nonzero((uniforms<=0)|(uniforms>=1)))
        uniforms=np.clip(uniforms,2.0**-53,1-2.0**-53)
        x=norm.ppf(uniforms)@chol.T
        assert np.all(np.isfinite(x))
        b=nu*np.sin(x)
        c=np.sqrt(1-b*b)
        mu=np.zeros_like(b);lin=np.zeros_like(b)
        for j in range(n-1):
            mu[:,j]=gamma*b[:,j]
            lin[:,j]=gamma*b[:,j]
            if j>=2:
                mu[:,j]+=a*h*h*c[:,j]*mu[:,j-2]
                lin[:,j]+=rho*lin[:,j-2]
        for t in targets:
            j,k=t-2,t-1
            w,scale=regression[t]
            fresh=scale*np.sin(x[:,:t]@w)
            AB=sum(v*z*pairs[abs(i-l)] for i,v in coefs[j].items() for l,z in coefs[k].items())
            BT=sum(v*pairs[t-i] for i,v in coefs[j].items())
            CT=sum(v*pairs[t-i] for i,v in coefs[k].items())
            sums[t]+=np.array((h**3*(AB+np.mean(mu[:,j]*mu[:,k]-lin[:,j]*lin[:,k])),
                              h*h*(BT+np.mean((mu[:,j]-lin[:,j])*fresh)),
                              h*(CT+np.mean((mu[:,k]-lin[:,k])*fresh))))*batch/total
    rows=[]
    for t in targets:
        A,B,C=map(float,sums[t]);D=B-A*C;g=D*D/(1-A*A)
        rows.append({'t':t,'corr_AB':A,'corr_A_fresh':B,'corr_B_fresh':C,
                     'signed_partial_witness':D,'two_bit_extra_gain':g,
                     'risk_one':1-C*C,'risk_two':1-C*C-g,
                     'table':{str(u)+','+str(v):(B*u+C*v)/(1+A*u*v) for u in (-1,1) for v in (-1,1)}})
    assert all(math.isfinite(r['two_bit_extra_gain']) for r in rows)
    return {'power':power,'seed':seed,'cbar_control_variate':cbar,'endpoint_coordinates_clipped':clipped,'rows':rows}

cov=covariance(84)
M=Q(32,79);E=Q(224,6241);h=Q(7,8)
kB=h*h*(Q(1,16)-Q(77,6241))
kC=h*M*Q(1,3)*Q(33,32)
kA=h**3*M*M*Q(9,4)
assert kB-kA*kC/2==Q(11783471,504871936)>Q(1,64)
G=Q(1,4096000000)
delta=Q(1,3*2**50)
assert 16*Q(1,2)**40+48*delta+G/16<G/4
runs=[calculate(cov,p,s) for p,s in ((18,7),(19,19))]
K=40
out={'evidence':'exact finite diagnostics plus conditional Gaussian/control-variate randomized QMC; no interval certificate',
     'parameters':{'a':.5,'epsilon':1/16,'nu':.5,'Gamma_T':2*math.log(2)},
     'exact_finite_round_checks':exact_checks,'exact_probability_cells':8*exact_checks,
     'variance':float(cov[0]),'K':K,'tail_TV_bound':float(2*Q(1,2)**K),
     'risk_difference_tail_penalty':float(16*Q(1,2)**K),
     'analytic_uniform_optimal_gain_lower_bound':str(G),
     'exact_gaussian_bound_constants_checked':True,
     'uncoupled_exact_gain':0,'runs':runs}
Path(__file__).with_name('u1-independent-score-check-20261202.json').write_text(json.dumps(out,indent=2,allow_nan=False)+'\n',encoding='utf-8')
print(json.dumps({k:v for k,v in out.items() if k!='runs'},indent=2))
for run in runs:print(run['power'],run['seed'],[(r['t'],r['signed_partial_witness'],r['two_bit_extra_gain']) for r in run['rows']])

