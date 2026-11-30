"""Finite independent algebraic cross-checks; never executes Lean."""
from pathlib import Path
from fractions import Fraction
from math import factorial
import json
import sympy as S
w=S.symbols('w')
a,b,z,s=S.symbols('a b z s',real=True)
P=[S.Integer(1)]
for n in range(16):P.append(S.expand(S.diff(P[-1],w)+2*w*P[-1]))
checks=[]
def zero(name,expr):
 value=S.simplify(S.expand(expr))
 assert value==0,(name,value)
 checks.append(name)
for n,p in enumerate(P):
 closed=sum(S.Rational(factorial(n)*2**(n-2*l),factorial(l)*factorial(n-2*l))*w**(n-2*l) for l in range(n//2+1))
 zero('P_closed_coefficient_'+str(n),p-closed)
 zero('P_Hermite_physics_normalization_'+str(n),p-(-S.I)**n*S.hermite(n,S.I*w))
q=S.exp(s*s-z*z)*S.cos(2*s*z)
mixed_count=0
for i in range(7):
 for j in range(7-i):
  c=S.expand(S.I**j*P[i+j].subs(w,s+S.I*z))
  predicted=S.exp(s*s-z*z)*(S.re(c)*S.cos(2*s*z)-S.im(c)*S.sin(2*s*z))
  zero('actual_mixed_q_'+str(i)+'_'+str(j),S.diff(q,s,i,z,j)-predicted)
  mixed_count+=1
moments=[]
for h in range(13):
 u=S.symbols('u',real=True)
 actual=S.integrate(2*u**(h+1),(u,0,1))
 assert actual==S.Rational(2,h+2)
 moments.append({'horizontal_order':h,'normalized_disk_absolute_parameter_weight':str(actual)})
f=S.Function('f')(a,b,z)
B=[-a*S.diff(f,z),-b*S.diff(f,z),2*f+a*S.diff(f,a)+b*S.diff(f,b)]
velocity_checks=0
for total in range(4):
 for i in range(total+1):
  for j in range(total-i+1):
   k=total-i-j
   df=lambda u,di=i,dj=j,dk=k:S.diff(u,a,di,b,dj,z,dk)
   p1=-a*S.diff(f,a,i,b,j,z,k+1)
   if i:p1-=i*S.diff(f,a,i-1,b,j,z,k+1)
   p2=-b*S.diff(f,a,i,b,j,z,k+1)
   if j:p2-=j*S.diff(f,a,i,b,j-1,z,k+1)
   p3=(2+i+j)*df(f)+a*S.diff(f,a,i+1,b,j,z,k)+b*S.diff(f,a,i,b,j+1,z,k)
   for m,v in enumerate([p1,p2,p3]):
    zero('velocity_Leibniz_'+str(i)+'_'+str(j)+'_'+str(k)+'_'+str(m),df(B[m])-v)
    velocity_checks+=1
r=S.symbols('r',positive=True)
r1,r2,Y,Yr=S.symbols('rho1 rho2 Y Yr',real=True)
zero('Omega_annular_Euler_rewrite',(-r2-3*r1/r)*Y+(-2*r1/r)*(r*Yr)-(-(r2+3*r1/r)*Y-2*r1*Yr))
t=S.symbols('t',real=True)
zero('absorption_scalar_margin',(2+2*t*t)-(1+t)-(2*(t-S.Rational(1,4))**2+S.Rational(7,8)))
result={'kind':'finite-symbolic-audit-not-Lean-or-peer-review','sympy':S.__version__,
 'polynomial_coefficient_checks':17,'Hermite_normalization_checks':17,
 'actual_mixed_derivative_checks':mixed_count,'disk_parameter_moments':len(moments),
 'velocity_Leibniz_checks':velocity_checks,'other_algebra_checks':2,
 'total_checks':len(checks)+len(moments),'all_exact':True,'checks':checks,'moments':moments,
 'scope':'Finite checks of recurrence normalization, actual q derivatives, disk parameter moments, velocity Leibniz coefficients and annular Omega rewrite. They do not prove the all-order formal target or the complete Cartesian Schwartz combination.'}
p=Path(__file__).resolve().parent
(p/'independent-schwartz-audit.json').write_text(json.dumps(result,ensure_ascii=False,indent=2)+'\n',encoding='utf-8')
print(json.dumps({k:v for k,v in result.items() if k not in ['checks','moments']}))
