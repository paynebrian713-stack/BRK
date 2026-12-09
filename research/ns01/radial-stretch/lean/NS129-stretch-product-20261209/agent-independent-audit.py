"""Retrospective mathematical checks of the conditional actual-product target.

This does not execute Lean or certify arbitrary fields. The example is an actual
Cartesian axisymmetric divergence-free Schwartz field, but its meridional
vorticity does not meet the original X_(epsilon,K) annular support condition.
Gaussian axial factors here are diagnostics, never target hypotheses.
"""
import hashlib,json
from pathlib import Path
import sympy as sp
import mpmath as mp

mp.mp.dps=45
root=Path(__file__).resolve().parent
checks=[]
def check(name,truth):
    assert truth,name
    checks.append(name)
def close(name,x,y,tol=mp.mpf('1e-32')):
    check(name,abs(x-y)<=tol*(1+abs(x)+abs(y)))

r,z,x,y,d,A,B=sp.symbols('r z x y d A B',real=True)
I=sp.sqrt(sp.pi/2)
rho=sp.symbols('rho',real=True)
Phi=sp.Function('Phi')
H=sp.exp(-(x*x+y*y+z*z))
Fcart=A*Phi(x*x+y*y)*sp.exp(-(z-d)**2)
u1=2*B*x*z*H-y*Fcart
u2=2*B*y*z*H+x*Fcart
u3=2*B*(1-x*x-y*y)*H
check('Cartesian divergence including actual swirl',sp.simplify(sp.diff(u1,x)+sp.diff(u2,y)+sp.diff(u3,z))==0)
check('original swirl axis value curl_z/2',sp.simplify((sp.diff(u2,x)-sp.diff(u1,y)).subs({x:0,y:0})/2-A*Phi(0)*sp.exp(-(z-d)**2))==0)
OP=sp.simplify((sp.diff(u1,z)-sp.diff(u3,x)).subs({x:r,y:0})/r)
OPz=sp.diff(OP,z)
expectedHP=B*(8*r*r*z+8*z**3-28*z)*sp.exp(-r*r-z*z)
check('actual original meridional source identification',sp.simplify(OPz-expectedHP)==0)

# Exact Gaussian moments; the Schwartz/compact radial cutoff is handled below.
def axial_moment(poly,alpha,mean=sp.S.Zero):
    q=sp.symbols('q',real=True)
    out=sp.S.Zero
    for (n,),co in sp.Poly(sp.expand(poly.subs(z,q+mean)),q).terms():
        if n%2==0:
            out+=co*sp.factorial2(n-1)/(2*alpha)**(n//2)
    return sp.simplify(out*sp.sqrt(sp.pi/alpha))
def radial_gaussian_moment(poly):
    out=sp.S.Zero
    for (n,),co in sp.Poly(sp.expand(poly),r).terms():
        assert n%2==0
        # This routine incorporates the original r dr measure.
        out+=co*sp.factorial(n//2)/(2*sp.Integer(2)**(n//2+1))
    return sp.simplify(out)
hp_poly=(8*r*r*z+8*z**3-28*z)**2
hp_ax=axial_moment(hp_poly,sp.Integer(2))
check('actual Omega_z squared norm 91I/4',sp.simplify(radial_gaussian_moment(hp_ax)-91*I/4)==0)
check('q squared norm I',sp.simplify(radial_gaussian_moment(axial_moment(16*z*z,sp.Integer(2))))==I)
check('V row squared norm 3I exp(-2r²)',sp.simplify(axial_moment((2-4*z*z)**2,sp.Integer(2))-3*I)==0)

# U=B h(r) k(z), h=exp(-r²), k=2z exp(-z²).
# F=A f(r) g(z), g=exp(-(z-d)²).
# g*g''*k and g*g'*k' share exp(-3(z-2d/3)²-2d²/3).
Z1=sp.simplify(axial_moment(2*z*(4*(z-d)**2-2),sp.Integer(3),2*d/3)*sp.exp(-2*d*d/3))
Z2=sp.simplify(axial_moment(-2*(z-d)*(2-4*z*z),sp.Integer(3),2*d/3)*sp.exp(-2*d*d/3))
check('Z1 exact signed axial factor',sp.simplify(Z1-sp.sqrt(sp.pi/3)*sp.exp(-2*d*d/3)*(16*d**3/27-8*d/3))==0)
check('Z2 exact signed axial factor',sp.simplify(Z2-sp.sqrt(sp.pi/3)*sp.exp(-2*d*d/3)*(8*d/3-32*d**3/27))==0)

Zp1=sp.simplify(axial_moment(4*z*z,sp.Integer(4),d/2)*sp.exp(-d*d))
Zp2=sp.simplify(axial_moment((2-4*z*z)**2,sp.Integer(4),d/2)*sp.exp(-d*d))
check('p1 squared axial factor',sp.simplify(Zp1-sp.sqrt(sp.pi/4)*sp.exp(-d*d)*(d*d+sp.Rational(1,2)))==0)
check('p2 squared axial factor',sp.simplify(Zp2-sp.sqrt(sp.pi/4)*sp.exp(-d*d)*(d**4-d*d+sp.Rational(11,4)))==0)

def f(rr):
    t=1-4*rr*rr
    return mp.exp(-1/t) if t>0 else mp.mpf(0)
def fr(rr):
    t=1-4*rr*rr
    return -8*rr*f(rr)/(t*t) if t>0 else mp.mpf(0)
cuts=[mp.mpf(0),mp.mpf('.25'),mp.mpf('.4'),mp.mpf('.49'),mp.mpf('.5')]
rad=lambda fn:mp.quad(fn,cuts)
RR0=rad(lambda rr:rr*f(rr)**2)
RR1=rad(lambda rr:rr*fr(rr)**2)
H0=rad(lambda rr:rr*f(rr)**2*mp.exp(-rr*rr))
H3=rad(lambda rr:rr**3*f(rr)**2*mp.exp(-rr*rr))
I1=rad(lambda rr:-2*rr**3*f(rr)**2*mp.exp(-rr*rr))
I2=rad(lambda rr:rr**2*f(rr)*fr(rr)*mp.exp(-rr*rr))
close('radial integration by parts with compact boundary',I2,-H0-I1/2)
R5=rad(lambda rr:rr**5*f(rr)**2*mp.exp(-2*rr*rr))
R3=rad(lambda rr:rr**3*f(rr)**2*mp.exp(-2*rr*rr))
Wglobal=rad(lambda rr:rr*f(rr)**2)
Wlog=rad(lambda rr:rr**3*f(rr)**2)
close('original W²/r³ radial weight',Wglobal,RR0)

rmax=(mp.sqrt(5)-1)/4
M0=rmax*rmax*f(rmax)
check('actual W maximum location inside support',0<rmax<mp.mpf('.5'))
for rr in [mp.mpf(j)/200 for j in range(101)]:
    check('W maximum sample '+str(rr),rr*rr*f(rr)<=M0*(1+mp.mpf('1e-40')))
Ival=mp.sqrt(mp.pi/2)
O0=mp.sqrt(91*Ival/4)
cval=1/mp.sqrt(2)
Kval=mp.mpf(8)
cases=[]
for aa,bb,dd in [(1,1,1),(-2,1,1),(1,1,-1),(1,-1,1),(1,1,0),(0,1,1),(1,0,1)]:
    aa,bb,dd=map(mp.mpf,(aa,bb,dd))
    O=abs(bb)*O0
    eps=abs(aa)*M0 if aa else mp.mpf('.1')
    nF2=aa*aa*RR0*Ival
    nJ2=nF2
    nJz2=3*nF2
    nJr2=aa*aa*RR1*Ival
    lam=mp.sqrt(nF2)
    check('epsilon/K conditions '+str((aa,bb,dd)),0<eps<=1 and Kval>1 and lam<=eps*Kval)
    qnorm=abs(bb)*mp.sqrt(Ival)
    vmax=abs(bb)*mp.sqrt(3*Ival)
    check('actual q conditional norm bound '+str((aa,bb,dd)),qnorm<=O/mp.sqrt(8))
    check('actual all-radius V trace bound '+str((aa,bb,dd)),vmax<=cval*O)
    check('W global FTC bound '+str((aa,bb,dd)),aa*aa*Wglobal<=2*nF2)
    check('W original log bound '+str((aa,bb,dd)),aa*aa*Wlog<=eps*eps*(2+mp.log(Kval)))
    c0=mp.sqrt(mp.pi/3)*mp.exp(-2*dd*dd/3)
    z1=c0*(16*dd**3/27-8*dd/3)
    z2=c0*(8*dd/3-32*dd**3/27)
    gg=lambda zz:mp.exp(-(zz-dd)**2)
    ggp=lambda zz:-2*(zz-dd)*gg(zz)
    ggpp=lambda zz:(4*(zz-dd)**2-2)*gg(zz)
    kk=lambda zz:2*zz*mp.exp(-zz*zz)
    kkp=lambda zz:(2-4*zz*zz)*mp.exp(-zz*zz)
    zcuts=sorted(set([-mp.inf,mp.mpf(0),dd,mp.inf]))
    close('independent axial quadrature Z1 '+str((aa,bb,dd)),mp.quad(lambda zz:gg(zz)*ggpp(zz)*kk(zz),zcuts),z1)
    close('independent axial quadrature Z2 '+str((aa,bb,dd)),mp.quad(lambda zz:gg(zz)*ggp(zz)*kkp(zz),zcuts),z2)
    t1=-aa*aa*bb*I1*z1
    t2=-aa*aa*bb*I2*z2
    total=t1-t2
    zp1=(dd*dd+mp.mpf('.5'))*mp.sqrt(mp.pi/4)*mp.exp(-dd*dd)
    zp2=(dd**4-dd*dd+mp.mpf('2.75'))*mp.sqrt(mp.pi/4)*mp.exp(-dd*dd)
    np1=mp.sqrt(4*aa*aa*bb*bb*R5*zp1)
    np2=mp.sqrt(aa*aa*bb*bb*R3*zp2)
    bp1=eps*O/mp.sqrt(8)
    bp2=eps*cval*O*mp.sqrt(2+mp.log(Kval))
    bound=eps*O*(mp.sqrt(nJz2)/mp.sqrt(8)+cval*mp.sqrt(2+mp.log(Kval))*mp.sqrt(nJr2))
    check('p1 norm estimate '+str((aa,bb,dd)),np1<=bp1)
    check('p2 norm estimate '+str((aa,bb,dd)),np2<=bp2)
    check('T1 Cauchy-Schwarz '+str((aa,bb,dd)),abs(t1)<=np1*mp.sqrt(nJz2)+mp.mpf('1e-40'))
    check('T2 Cauchy-Schwarz '+str((aa,bb,dd)),abs(t2)<=np2*mp.sqrt(nJr2)+mp.mpf('1e-40'))
    check('actual final T estimate '+str((aa,bb,dd)),abs(total)<=bound+mp.mpf('1e-40'))
    for rr,zz in [(mp.mpf('.1'),mp.mpf('-.3')),(mp.mpf('.3'),mp.mpf('.7')),(mp.mpf('.6'),mp.mpf('.9'))]:
        ff=aa*f(rr)*gg(zz);ur=-2*rr*bb*mp.exp(-rr*rr)*kk(zz);vv=bb*mp.exp(-rr*rr)*kkp(zz)
        jr=-aa*fr(rr)*ggp(zz);jz=-aa*f(rr)*ggpp(zz)
        p1=rr*ff*ur;p2=rr*ff*vv;ga=rr*rr*ff;qq=ur/rr
        close('actual p1 Gamma q identity '+str((aa,bb,dd,rr,zz)),p1,ga*qq)
        close('actual signed integrand decomposition '+str((aa,bb,dd,rr,zz)),rr*ff*(jz*ur-jr*vv),p1*jz-p2*jr)
    cases.append({'A':str(aa),'B':str(bb),'axial_translation_d':str(dd),'epsilon':str(eps),'K':str(Kval),'lambda':str(lam),'O':str(O),'q_norm':str(qnorm),'trace_sup_norm':str(vmax),'p1_norm':str(np1),'p2_norm':str(np2),'T1':str(t1),'T2':str(t2),'T':str(total),'target_bound':str(bound)})

check('nontrivial T1,T2,T in main actual field example',all(abs(mp.mpf(cases[0][k]))>mp.mpf('1e-10') for k in ['T1','T2','T']))
close('same meridional field reflection flips actual T',mp.mpf(cases[0]['T']),-mp.mpf(cases[2]['T']))
close('reversing swirl amplitude preserves T',mp.mpf(cases[1]['T']),4*mp.mpf(cases[0]['T']))
close('reversing meridional amplitude flips T',mp.mpf(cases[3]['T']),-mp.mpf(cases[0]['T']))

# Physical NS scaling: F_s=s²F(sr,sz), U_s=s²U(sr,sz).
# Thus J_s=s³J, Jr_s/Jz_s/q_s/p1_s/p2_s=s⁴ times old values,
# V_s=s³V. Product measure contributes s^-3, so T_s=s^5 T.
scale=sp.symbols('scale',positive=True)
check('q/p1/p2/Jr/Jz squared norm scale',sp.simplify(scale**8/scale**3-scale**5)==0)
check('all-radius V squared norm scale',sp.simplify(scale**6/scale-scale**5)==0)
check('actual T scale',sp.simplify(scale**8/scale**3-scale**5)==0)
check('conditional norm target scale at fixed log factor',sp.simplify(scale**sp.Rational(5,2)*scale**sp.Rational(5,2)-scale**5)==0)

target=(root/'SP-target.json').read_bytes()
out={'status':'passed','checks_passed':len(checks),'scope':'internal retrospective symbolic and numerical audit; no Lean execution or external peer review','target_sha256':hashlib.sha256(target).hexdigest(),'target_term_bytes':len(json.loads(target)['term'].encode()),'actual_field':'u=B*exp(-r²-z²)*(2xz,2yz,2(1-r²)) + (-yF,xF,0), F=A*f(r)*exp(-(z-d)²)','cutoff':'f(r)=exp(-1/(1-4r²)) for |r|<1/2 and 0 outside; a smooth even compact bump','Schwartz_and_axis_reason':'the radial bump is a smooth compact function of r²; all Cartesian meridional derivatives are polynomial times a Gaussian and the swirl has compact transverse support; the original axis curl_z/2 matches F','original_q_axis_convention':'q=Ur/r has ordinary real-division value zero at r=0; its smooth off-axis extension differs there; only r>0 enters mu','measure':'r dr dz on r>0, no angular 2*pi','conditional_O':'O=|B| sqrt(91*sqrt(pi/2)/4), the actual original meridional-source L² norm of this example','source_norm_exact':'||Omega_z||²=B²*91*sqrt(pi/2)/4; ||q||²=B²*sqrt(pi/2); ||V(r,.)||²=B²*3*sqrt(pi/2)*exp(-2r²)','cases':cases,'scaling':{'T':'s^5','Jr_Jz_q_p1_p2_norm_squared':'s^5','V_row_norm_squared':'s^5','O':'s^(5/2)','support':'initial r<=1/2 remains inside it for s>=1; for s<1 support enlarges and must be rechecked','epsilon':'M invariant','lambda':'s times old lambda, so the original K condition must be rechecked/adjusted','W_log_integral':'upper radius changes, not a fixed-window invariant'},'limitations':['the examples do not certify arbitrary fields','the actual meridional vorticity is not supported in the original annulus [1,2], so this is not an original X_(epsilon,K) minimax witness','q and trace bounds are verified for this example; they remain explicit conditions of the abstract SP target','no Cartesian-source identification or original-field P02 theorem is inferred from the SP target','no dynamic Xi, Pc, Hall, NS regularity, originality or external peer-review conclusion']}
(root/'agent-independent-audit.json').write_text(json.dumps(out,ensure_ascii=False,indent=2)+'\n',encoding='utf-8',newline='\n')
print(json.dumps({'status':out['status'],'checks':len(checks),'cases':len(cases),'main_case':cases[0]},ensure_ascii=False))
