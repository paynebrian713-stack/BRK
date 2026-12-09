"""Auxiliary checks for the true swirl-source projection sign audit.

This checks algebra, Gaussian moments, and analytic error constants.
It does not simulate NS or certify a PDE theorem. Numeric integrals are not
interval enclosures. Requires sympy and mpmath; optional arg is JSON output.
"""
import json
from pathlib import Path
from fractions import Fraction as Q
import sys
import sympy as s
import mpmath as mp

checks={}
def verify(name, proposition):
    checks[name]=bool(proposition)
    if not checks[name]:
        raise AssertionError(name)

r,z,N,c=s.symbols('r z N c', positive=True)
def lap5(f):
    return s.diff(f,r,2)+3*s.diff(f,r)/r+s.diff(f,z,2)

# Independent polynomial jets: the three terms must be retained together.
source_cases=0
for ii,F in enumerate([1+r*r+z*z, 1+r**4+z**3, (1+r*r)*(1+z*z), 2+r*r*z+z**4]):
    for jj,psi in enumerate([r*r*z, r*r+z*z, 1+r**4*z, (1+r*r)*z**3]):
        br=-r*s.diff(psi,z)
        bz=2*psi+r*s.diff(psi,r)
        U=br/r
        verify(f'physical_divergence_{ii}_{jj}',s.expand(s.diff(br,r)+br/r+s.diff(bz,z))==0)
        ft=lap5(F)-br*s.diff(F,r)-bz*s.diff(F,z)-2*U*F
        G=s.diff(F*F,z)
        actual=s.diff(2*F*ft,z)+br*s.diff(G,r)+bz*s.diff(G,z)-lap5(G)
        sigma=-2*s.diff(s.diff(F,r)**2+s.diff(F,z)**2,z)-4*s.diff(U*F*F,z)-s.diff(br,z)*s.diff(F*F,r)-s.diff(bz,z)*s.diff(F*F,z)
        verify(f'joint_source_identity_{ii}_{jj}',s.expand(actual-sigma)==0)
        source_cases+=1

# Cartesian initial data, including the nonzero quotient at the axis.
x,y,zz=s.symbols('x y zz', real=True)
for idx,ff in enumerate([s.exp(-x*x-y*y-zz*zz),s.exp(-x*x-y*y-zz*zz/4)*s.cos(N*zz)]):
    verify(f'cartesian_divergence_{idx}',s.simplify(s.diff(-y*ff,x)+s.diff(x*ff,y))==0)
    verify(f'axis_velocity_zero_{idx}',(-y*ff).subs({x:0,y:0})==0 and (x*ff).subs({x:0,y:0})==0)

# The exact negative Gaussian sign, including the half-plane angular factors.
angle=s.symbols('angle',real=True)
verify('angular_sin_square',s.integrate(s.sin(angle)**2,(angle,0,s.pi))==s.pi/2)
verify('angular_sin_cos_square',s.integrate(s.sin(angle)**2*s.cos(angle)**2,(angle,0,s.pi))==s.pi/8)
a3,a5=s.symbols('a3 a5',real=True)
Bhc=-s.pi*a3/(2*c)+s.pi*(8*a3-a5)/(16*c)-2*s.pi*a5/(16*c)
verify('negative_bilinear_integration_by_parts',s.simplify(Bhc+3*s.pi*a5/(16*c))==0)
I6=s.integrate(s.sin(angle)**6,(angle,0,s.pi/4))
verify('negative_radial_integral',s.simplify(I6-(15*s.pi-44)/192)==0)
negative=-3*s.pi*c*(I6/c**2)/4
verify('negative_projection_constant',s.simplify(negative+s.pi*(15*s.pi-44)/(256*c))==0)

# Resolvent corrector and source decomposition, at the source equation level.
f=s.Function('f')(r,z)
t=-f*s.sin(2*N*z)/(4*N)
res= -lap5(t)-s.diff(f*s.cos(2*N*z),z)/2
res_expected=s.diff(s.diff(f,z)*s.sin(2*N*z)/(4*N),z)+(s.diff(f,r,2)+3*s.diff(f,r)/r)*s.sin(2*N*z)/(4*N)
verify('high_frequency_resolvent_corrector',s.simplify(s.expand(res-res_expected))==0)
phi=s.exp(-r*r-z*z/4)
fg=phi*phi
FN=phi*s.cos(N*z)
grad2=s.diff(FN,r)**2+s.diff(FN,z)**2
grad_expected=(s.diff(phi,r)**2+s.diff(phi,z)**2)*(1+s.cos(2*N*z))/2-N*s.diff(fg,z)*s.sin(2*N*z)/2+N*N*fg*(1-s.cos(2*N*z))/2
verify('true_initial_gradient_square_decomposition',s.trigsimp(s.expand_trig(grad2-grad_expected))==0)

# Gaussian integrals in the actual dr dz weights; all moment values exact.
def moment(poly):
    return s.simplify(s.integrate(s.integrate(s.expand(poly)*s.exp(-4*r*r-z*z),(r,0,s.oo)),(z,-s.oo,s.oo)))
moments={
    'M':(r*r,s.pi/32),
    'F2':(s.Integer(1),s.pi/4),
    'r_fz_square':(r*r*z*z,s.pi/64),
    'r2_fz_square':(r**4*z*z,3*s.pi/512),
    'r2_radial_laplace_square':(256*r**4*(r*r-1)**2,57*s.pi/64),
    'r_gradient_phi_square_squared':(r*r*(4*r*r+z*z/4)**2,267*s.pi/2048),
    'Dc_f':(16*r**4+r*r*z*z+s.Rational(1,2),21*s.pi/64),
}
moment_values={}
for name,(poly,expected) in moments.items():
    val=moment(poly)
    verify('gaussian_moment_'+name,s.simplify(val-expected)==0)
    moment_values[name]=str(val)

# Rational majorants use only 3<pi<22/7 and elementary positive squares.
pimax=Q(22,7)
verify('sqrt_pi_majorant',pimax<Q(9,5)**2)
verify('sqrt_114pi_majorant',114*pimax<19**2)
verify('Ce_majorant',(Q(9,5)+19)/32<Q(2,3))
verify('L0_majorant',3*pimax/1024<Q(1,10)**2)
verify('norm_f_majorant',pimax/4<Q(9,10)**2)
verify('T0_majorant',pimax/128<Q(1,6)**2)
verify('T1_majorant',21*pimax/1024<Q(9,32)**2)
verify('T_majorant',Q(1,6)+Q(9,32)<Q(1,2))
verify('R0_majorant',267*pimax/2048<Q(13,20)**2 and Q(9,40)+2*Q(13,20)<Q(8,5))
verify('C1_majorant',3*Q(9,5)/512<Q(1,80))
verify('inverse_sqrt3_majorant',Q(1,3)<Q(3,5)**2)
verify('inverse_sqrt2_majorant',Q(1,2)<Q(3,4)**2)
Cbound=Q(1,40)+Q(4,3)+Q(127,400)+Q(304,125)
verify('all_error_constants',Cbound==Q(24647,6000) and Cbound<5)
N0=1024
verify('finite_frequency_positive_sign',Q(3,512)-Q(5,N0)>0)

# Operator ordering: the Cayley receiver keeps norm and transposes B.
k=s.symbols('k',real=True)
K=s.Matrix([[0,-k],[k,0]]); Id=s.eye(2)
Cayley=(Id-K).inv()*(Id+K)
verify('cayley_isometry',s.simplify(Cayley.T*Cayley)==Id)
verify('cayley_bilinear_transpose',s.simplify(Cayley.T*(Id+K))==(Id-K))
e0,q0,eta=s.symbols('e0 q0 eta',positive=True)
verify('threshold_young_constant',s.simplify(eta*q0*q0+e0*e0/(3*eta)-2*e0*q0/s.sqrt(3)-(s.sqrt(eta)*q0-e0/s.sqrt(3*eta))**2)==0)

# Non-interval, independent quadrature of the negative radial integral.
mp.mp.dps=65
quadrature=[]
for cv in [mp.mpf('.5'),mp.mpf('1'),mp.mpf('2')]:
    def fp(R):
        if not R: return mp.mpf(0)
        jj=mp.gammainc(mp.mpf('3.5'),0,2*cv*R*R)/(2*(2*cv)**mp.mpf('3.5'))
        return 4*cv*jj/R**6
    actual=mp.quad(lambda R:R**5*fp(R)**2,[0,1,4,mp.inf])
    expected=(15*mp.pi-44)/(192*cv**2)
    err=abs(actual-expected)
    verify('radial_numeric_c_'+str(cv),err<mp.mpf('1e-40'))
    def direct_b(R):
        if not R: return mp.mpf(0)
        j4=mp.gammainc(mp.mpf('2.5'),0,2*cv*R*R)/(2*(2*cv)**mp.mpf('2.5'))
        ff=-j4/R**5
        ff1=fp(R)
        ff2=4*cv*mp.exp(-2*cv*R*R)-6*ff1/R
        gg=R*ff1/(2*cv)
        gg1=(ff1+R*ff2)/(2*cv)
        return 4*cv**2*(mp.pi*R**3*gg*ff/2+mp.pi*R**4*ff*gg1/8+mp.pi*R**5*gg1*ff1/8)
    direct=mp.quad(direct_b,[0,1,4,mp.inf])
    closed=-mp.pi*(15*mp.pi-44)/(256*cv)
    berr=abs(direct-closed)
    verify('direct_bilinear_numeric_c_'+str(cv),berr<mp.mpf('1e-40'))
    quadrature.append({'c':str(cv),'radial_integral':mp.nstr(actual,24),'absolute_error':mp.nstr(err,6),
                       'direct_projection':mp.nstr(direct,24),'direct_projection_error':mp.nstr(berr,6)})

result={'passed':all(checks.values()),'named_checks':checks,'named_check_count':len(checks),
        'polynomial_joint_source_cases':source_cases,'gaussian_moments':moment_values,
        'error_constant_upper':str(Cbound),'explicit_positive_frequency':N0,
        'numeric_dps':mp.mp.dps,'negative_gaussian_numeric_checks':quadrature,
        'scope':'Symbolic/rational auxiliary checks and non-interval quadrature only. No NS simulation, original gate activation, PDE kernel certification, or first-singular history.'}
out=Path(sys.argv[1]) if len(sys.argv)>1 else Path(__file__).with_suffix('.json')
out.write_text(json.dumps(result,ensure_ascii=False,indent=2)+'\n',encoding='utf-8')
print(json.dumps({'passed':result['passed'],'named_checks':len(checks),'joint_source_cases':source_cases,'numeric_checks':len(quadrature)},ensure_ascii=False))
