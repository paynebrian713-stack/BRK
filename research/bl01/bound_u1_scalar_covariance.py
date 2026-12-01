"""Conservative bounded quadrature with Decimal guards; no formal certificate.

Decimal precision 50, aggregate guard 1e-20. Cos Taylor remainder is bounded
by 8**42/42!; all trigonometric arguments have absolute value below 8.
Only a positive finite piece of the vacuum variance is used as lower bound.
"""
from decimal import Decimal as D, getcontext
from fractions import Fraction as F
from math import factorial
from pathlib import Path
import json
getcontext().prec=50
N=512
P=512
guard=D('1e-20')
tiny=D('1e-35')
pl,pu=D('3.14159'),D('3.14160')
def atan_box(q,n=24):
    x=F(1,q)
    s=sum(((-1)**k*x**(2*k+1)/ (2*k+1) for k in range(n)),F(0))
    rem=x**(2*n+1)/(2*n+1)
    return (s,s+rem) if n%2==0 else (s-rem,s)
al,au=atan_box(5);bl,bu=atan_box(239)
pi_l=4*(4*al-bu);pi_u=4*(4*au-bl)
assert F(pl)<pi_l<pi_u<F(pu)
dx=D(1)/N
edges=[-D(1)/2+D(i)/N for i in range(N+1)]
def f(x):
    if abs(x)==D(1)/2:return D(0)
    return (-1/(1-4*x*x)).exp()
flo=[];fhi=[]
for l,r in zip(edges,edges[1:]):
    far=max(abs(l),abs(r));near=D(0) if l<=0<=r else min(abs(l),abs(r))
    flo.append(max(D(0),f(far)-tiny));fhi.append(f(near)+tiny)
norm2=sum(z*z*dx for z in fhi)+guard
global_deriv=16*(-D(2)).exp()+tiny
deriv2=D(0)
for i,(l,r) in enumerate(zip(edges,edges[1:])):
    far=max(abs(l),abs(r));den=1-4*far*far
    bound=global_deriv if den==0 else min(global_deriv,8*far*fhi[i]/den**2)
    deriv2+=bound*bound*dx
upper_v=(norm2*(deriv2+guard)).sqrt()/2+norm2/(2*pl)+guard
rem=D(8)**42/D(factorial(42))+tiny
dp=D(16)/P
low_v=D(0)
for j in range(P):
    lo_p=D(j)*dp;mid_p=lo_p+dp/2
    lo_sum=D(0);hi_sum=D(0)
    for i,(l,r) in enumerate(zip(edges,edges[1:])):
        mid_x=(l+r)/2
        z=mid_p*mid_x
        term=D(1);co=D(1)
        for k in range(1,21):
            term*=-z*z/D((2*k-1)*(2*k));co+=term
        radius=rem+mid_p*dx/2+abs(mid_x)*dp/2+dp*dx/4
        clo=max(D(-1),co-radius);chi=min(D(1),co+radius)
        products=(flo[i]*clo,flo[i]*chi,fhi[i]*clo,fhi[i]*chi)
        lo_sum+=min(products)*dx;hi_sum+=max(products)*dx
    absolute=max(D(0),lo_sum,-hi_sum)
    low_v+=lo_p*absolute*absolute*dp/(2*pu)
low_v-=guard
cov_boxes={}
for distance in (2,4):
    low=D(0);high=D(0)
    kernels={}
    for delta in range(-N,N+1):
        d=D(distance)+D(delta)/N
        sh=((d/2).exp()-(-d/2).exp())/2
        kernels[delta]=(1/(8*pu*(sh+tiny)**2),1/(8*pl*(sh-tiny)**2))
    for i in range(N):
        for k in range(N):
            # actual separation lies in d+[k-i-1,k-i+1]/N.
            low+=flo[i]*flo[k]*kernels[k-i+1][0]*dx*dx
            high+=fhi[i]*fhi[k]*kernels[k-i-1][1]*dx*dx
    cov_boxes[str(distance)]=[str(low-guard),str(high+guard)]
assert low_v>D('.08') and upper_v<D('.14')
assert D(cov_boxes['2'][1])<D('.0016')
assert D(cov_boxes['4'][0])>D('.00015')
# Scalar hypotheses for the analytic Gaussian correlation proof.
assert F(1,50)**2 < F(3,2800)/2
out={'evidence':'bounded analytic quadrature implemented in Decimal; not kernel/formal acceptance',
     'decimal_precision':50,'aggregate_outward_guard':str(guard),
     'x_cells':N,'p_cells':P,'p_range':[0,16],
     'cos_taylor_remainder_bound':str(rem),'pi_machin_bracket_checked':True,
     'variance_lower':str(low_v),'variance_upper':str(upper_v),
     'absolute_covariance_bounds':cov_boxes,
     'coarse_bounds_passed':True}
Path(__file__).with_name('u1-scalar-covariance-bounds-20261202.json').write_text(json.dumps(out,indent=2)+'\n',encoding='utf-8')
print(json.dumps(out,indent=2))

