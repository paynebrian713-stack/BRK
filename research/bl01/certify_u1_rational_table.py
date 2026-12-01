"""Bounded scalar Simpson calculation and exact rational report certificate.
No sampling; not a Lean/BRK certificate. IEEE binary64 evaluation is protected
by explicit 1e-9 pointwise and 1e-7 aggregate guards; transcendental inputs
use Decimal or a range-reduced Taylor polynomial with analytic remainder.
"""
from decimal import Decimal as D, getcontext
from fractions import Fraction as Q
from math import factorial, comb
from pathlib import Path
import json
import numpy as np
from u1_rational_predictor import predict, predict_mixed_score
getcontext().prec=60
def atan_box(q,n=32):
    x=Q(1,q)
    s=sum(((-1)**k*x**(2*k+1)/(2*k+1) for k in range(n)),Q(0))
    r=x**(2*n+1)/(2*n+1)
    return (s,s+r) if n%2==0 else (s-r,s)
al,au=atan_box(5);bl,bu=atan_box(239)
pi_l=4*(4*al-bu);pi_u=4*(4*au-bl)
pi=float((pi_l+pi_u)/2)
assert abs(Q(pi)-pi_l)<Q(1,10**15) and abs(Q(pi)-pi_u)<Q(1,10**15)
def dec(q):return D(q.numerator)/D(q.denominator)
pl,pu=dec(pi_l),dec(pi_u)
# f^(k)=f*P_k(x,u), u=(1-4x*x)^(-1).
poly={(0,0):1};deriv=[]
for k in range(5):
    bound=D(0)
    for (ix,iu),coef in poly.items():
        maximum=D(1).exp()**(-1) if iu==0 else D(iu)**iu*(-D(iu)).exp()
        bound+=D(abs(coef))*D(2)**(-ix)*maximum
    deriv.append(float(bound+D('1e-30'))+1e-8)
    nxt={}
    for (ix,iu),coef in poly.items():
        for key,val in (((ix-1,iu),ix*coef),((ix+1,iu+1),8*iu*coef),((ix+1,iu+2),-8*coef)):
            if val:nxt[key]=nxt.get(key,0)+val
    poly={key:v for key,v in nxt.items() if v}

NX=2048;NP=16384;PMAX=128
x=np.linspace(-.5,.5,NX+1)
f=[]
for v in x:
    z=D(float(v))
    f.append(0. if abs(z)==D('.5') else float((-1/(1-4*z*z)).exp()))
f=np.array(f)
wx=np.ones(NX+1);wx[1:-1:2]=4;wx[2:-1:2]=2
wf=wx*f/(3*NX)
p=np.linspace(0,PMAX,NP+1)
I=np.empty_like(p)
for start in range(0,len(p),128):
    args=np.outer(p[start:start+128],x)
    reduced=args-2*pi*np.rint(args/(2*pi))
    assert np.max(np.abs(reduced))<3.142
    term=np.ones_like(reduced);co=term.copy()
    for k in range(1,19):
        term*=-reduced*reduced/((2*k-1)*(2*k));co+=term
    I[start:start+128]=co@wf
# <=3.142**38/38! plus reduction, arithmetic and f evaluation errors.
assert 3.142**38/factorial(38)<1e-20
epsx=sum(comb(4,k)*deriv[k]*p**(4-k) for k in range(5))/(180*NX**4)+1e-9
glo=[];ghi=[]
for v in p:
    z=D(float(v))
    val=1/pl if z==0 else z*(1+2/((2*pl*z).exp()-1))
    # pi bracket is far narrower than 1e-30; node absolute guard 1e-9.
    glo.append(float(val)-1e-9);ghi.append(float(val)+1e-9)
glo=np.array(glo);ghi=np.array(ghi)
low=glo*np.maximum(np.abs(I)-epsx,0)**2/(2*float(pu))
high=ghi*(np.abs(I)+epsx)**2/(2*float(pl))
wp=np.ones(NP+1);wp[1:-1:2]=4;wp[2:-1:2]=2
dxp=PMAX/NP
# Cauchy disk radius 1/2: |g(z) fhat(z) fhat(-z)| <= (PMAX+1)/5.
fourth=24*16*(PMAX+1)/5
outer_error=PMAX/180*dxp**4*fourth
sample_lower=float(wp@low)*dxp/3-outer_error-1e-7
sample_upper=float(wp@high)*dxp/3+outer_error+1e-7
# Bound ||f''||_2^2 by positive cell envelopes, enough for spectral tail.
edges=[-D(1)/2+D(i)/NX for i in range(NX+1)]
cap=16*D(4)**4*(-D(4)).exp()+32*D(3)**3*(-D(3)).exp()+8*D(2)**2*(-D(2)).exp()
norm2=D(0)
for l,r in zip(edges,edges[1:]):
    far=max(abs(l),abs(r));near=D(0) if l<=0<=r else min(abs(l),abs(r))
    fm=(-1/(1-4*near*near)).exp()+D('1e-30')
    if far==D('.5'):bnd=cap
    else:
        u=1/(1-4*far*far)
        bnd=min(cap,(64*far*far*u**4+128*far*far*u**3+8*u*u)*fm)
    norm2+=bnd*bnd/NX
tail=(norm2+D('1e-20'))/2*(D(PMAX)**(-3)+1/pl*D(PMAX)**(-4))
upper=sample_upper+float(tail)+1e-9
assert sample_lower>.09 and upper<.091

# Conservative scalar inputs from PR180 bounded covariance calculation.
v_lo,v_hi=Q(9,100),Q(91,1000)
c2_lo,c2_hi=Q(15329,10**7),Q(15628,10**7)
c4_lo=Q(1544,10**7)
xlo,xhi=c2_lo/v_hi,c2_hi/v_lo
ylo,yhi=c4_lo/v_hi,xhi/4
z_hi=xhi/50
assert xhi<Q(1,50) and yhi<Q(1,200)
assert (Q(1,16)+Q(1,2500))/(Q(371,375)*Q(49,50)) < Q(4,15)**2
M=Q(32,79);h=Q(7,8);rho=Q(49,128)
rest=M*Q(33,32)*(Q(7,144)*xhi*yhi+z_hi/2)+M/3*(Q(4,15)*xhi)**3
Crest=h*rho*rest
def sinh(z):return (z.exp()-(-z).exp())/2
# r=-exp(-1)*sinh(x)/4. Outward decimal guard dwarfs arithmetic errors.
leadlo=-D(21)/32*(-D(1)).exp()*sinh(dec(xhi))/4-D('1e-25')
leadhi=-D(21)/32*(-D(1)).exp()*sinh(dec(xlo))/4+D('1e-25')
Clo=Q(leadlo)-Crest;Chi=Q(leadhi)+Crest
kB=Q(245441,6390784);kA=Q(3087,12482)
B_hi=-kB*ylo;Aabs=kA*xhi
puv,qv=-Q(60,10**6),-Q(1034,10**6)
Cerror=max(abs(Clo-qv),abs(Chi-qv))
margin=2*abs(puv)*(-B_hi-abs(qv)*Aabs)-puv*puv-Cerror*Cerror
delta=Q(1,3*2**50)
implemented=margin-48*delta
assert implemented>Q(1,10**9)
table={f'{u},{v}':str(puv*u+qv*v) for u,v in ((-1,-1),(-1,1),(1,-1),(1,1))}
for u,v in ((-1,-1),(-1,1),(1,-1),(1,1)):
    assert predict(u,v)==puv*u+qv*v and abs(predict(u,v))<1
eta,score_error=Q(1,10**10),Q(1,10**11)
robust=implemented-4*eta-eta*eta-8*score_error
assert robust>Q(1,10**9)
kappa=Q(3,4)
mixed_robust=kappa*kappa*implemented-4*eta-eta*eta-8*score_error
assert mixed_robust>Q(1,2*10**9)
for u,v in ((-1,-1),(-1,1),(1,-1),(1,1)):
    assert predict_mixed_score(u,v)==kappa*predict(u,v)
out={'evidence':'analytic and guarded scalar arithmetic risk certificate; not Lean/BRK acceptance',
     'no_sampling':True,'fourier_x_panels':NX,'fourier_p_panels':NP,'p_max':PMAX,
     'f_derivative_global_bounds':deriv,'inner_pointwise_guard':1e-9,'aggregate_guard':1e-7,
     'cauchy_outer_simpson_error':outer_error,'second_derivative_norm_squared_upper':str(norm2),
     'spectral_tail_upper':str(tail),'variance_lower':sample_lower,'variance_upper':upper,
     'coarse_variance_interval':['9/100','91/1000'],
     'covariance_inputs_source':'PR180@977937dbfe1ddd7a1f5027ba88890989172026f4',
     'x_interval':[str(xlo),str(xhi)],'C_interval':[str(float(Clo)),str(float(Chi))],
     'A_abs_upper':str(float(Aabs)),'B_upper':str(float(B_hi)),
     'C_residual_chaos_bound':str(float(Crest)),
     'older_coefficient':str(puv),'newer_coefficient':str(qv),'table':table,
     'ideal_risk_gain_lower_bound_decimal':str(float(margin)),
     'finite_N24_risk_gain_lower_bound_decimal':str(float(implemented)),
     'report_absolute_error_tolerance':str(eta),
     'fresh_score_initial_trace_distance_tolerance':str(score_error),
     'combined_robust_risk_gain_lower_bound_decimal':str(float(robust)),
     'mixed_score_visibility':str(kappa),
     'mixed_score_combined_robust_gain_lower_bound_decimal':str(float(mixed_robust)),
     'certified_gain_rational':'1/1000000000',
     'finite_rational_margin_exact':str(implemented),
     'valid_from_scoring_round':2,'warmup_table_count':0}
Path(__file__).with_name('u1-rational-table-certificate-20261202.json').write_text(json.dumps(out,indent=2,allow_nan=False)+'\n',encoding='utf-8')
print(json.dumps({k:v for k,v in out.items() if k!='finite_rational_margin_exact'},indent=2))

