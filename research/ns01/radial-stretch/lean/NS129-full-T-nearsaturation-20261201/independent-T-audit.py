"""Exact independent algebra and illustrative actual-field quadrature; no Lean execution."""
from pathlib import Path
import sympy as s
import math,cmath,json,hashlib
p=Path(__file__).resolve().parent;checks=[]
def check(name,ok):
    ok=bool(ok);checks.append({'name':name,'passed':ok});assert ok,name
def zero(name,x):check(name,s.simplify(s.expand(x))==0)
r,d,ell,m,S,C0,Cj,Ch,CR,CT,eta=s.symbols('r d ell m S C0 Cj Ch CR CT eta',positive=True)
z=s.symbols('z',real=True);A=s.exp(-z*z);B=s.diff(A,z);H=-s.diff(A,z,2);D3=s.diff(B,z,2);I=s.sqrt(s.pi/2)
zero('B second derivative polynomial',D3-(12*z-8*z**3)*A)
zero('B second derivative squared integral 15I',s.integrate(s.expand(D3**2),(z,-s.oo,s.oo))-15*I)
Al=s.exp(-(z/ell)**2)
for n,factor in [(0,ell*I),(1,I/ell),(2,3*I/ell**3)]:
    zero('actual Al derivative norm order '+str(n),s.integrate(s.expand(s.diff(Al,z,n)**2),(z,-s.oo,s.oo))-factor)
zero('Al double derivative even',s.diff(Al,z,2).subs(z,-z)-s.diff(Al,z,2))
zero('B double derivative odd',D3.subs(z,-z)+D3)
f,g,gamma=s.symbols('f g gamma',real=True)
for sig in [-1,1]:
    F=gamma*(f*Al+sig*g*B);J=-s.diff(F,z);Jz=s.diff(J,z)
    zero('actual Jz signs sigma '+str(sig),Jz+gamma*(f*s.diff(Al,z,2)+sig*g*D3))
    for name,expr,bg,pert in [('F',F,f*Al,g*B),('J',J,-f*s.diff(Al,z),g*H),('Jz',Jz,-f*s.diff(Al,z,2),-g*D3)]:
        zero('parity orthogonal square '+name+' sigma '+str(sig),(expr**2+expr.subs(z,-z)**2)/2-gamma**2*(bg**2+pert**2))
zero('Jz background exponent delta10',(d**12*(3*I)*C0**2/(2*d**2))-C0**2*(3*I)*d**10/2)
zero('J background exponent delta2',d**4*I*C0**2/(2*d**2)-C0**2*I*d**2/2)
zero('F background exponent delta-6',d**-4*I*C0**2/(2*d**2)-C0**2*I*d**-6/2)
Q=r*r+d*d
zero('f kernel primitive',s.diff(-s.Rational(1,2)/Q,r)-r/Q**2)
P=lambda t:t*(s.log(t)**2-2*s.log(t)+2)
zero('g kernel primitive',s.diff(P(Q)/8,r)-r*s.log(Q)**2/4)
b=s.Rational(1,2)
Lg=C0**2*b*b/2*(s.log(b)**2-s.log(b)+s.Rational(1,2))
zero('original Lg equals endpoint expression',C0**2*P(b*b)/8-Lg)
x,y,u,v=s.symbols('x y u v',real=True)
zero('log polynomial monotonic factor',(v*v-2*v+2)-(u*u-2*u+2)-(v-u)*(v+u-2))
hq,hx,hy=s.symbols('hq hx hy',real=True)
zero('subadditivity exact weighted comparison',(x+y)*hq-x*hx-y*hy-(x*(hq-hx)+y*(hq-hy)))
U=s.Function('U')(r,z);Ur=s.diff(U,r);Uz=s.diff(U,z)
A3=s.diff(U,r,2)+Ur/r+s.diff(U,z,2);L5=A3+2*Ur/r
zero('elliptic exact divergence identity',r*(L5**2-A3**2)-8*Ur**2/r-s.diff(2*Ur**2-2*Uz**2,r)-s.diff(4*Uz*Ur,z))
yf=s.Function('y')(r,z)
zero('actual L5U equals Omega_z',s.diff(-s.diff(yf,z),r,2)+3*s.diff(-s.diff(yf,z),r)/r+s.diff(-s.diff(yf,z),z,2)-s.diff(-(s.diff(yf,r,2)+3*s.diff(yf,r)/r+s.diff(yf,z,2)),z))
zero('axis flux has negative inward sign',(2*0**2-2*H**2)+2*H**2)
Ug=s.exp(-r*r-z*z);Ag=s.diff(Ug,r,2)+s.diff(Ug,r)/r+s.diff(Ug,z,2);Lg5=Ag+2*s.diff(Ug,r)/r
def norm2(expr):return s.simplify(s.integrate(s.integrate(s.expand(expr**2*r),(r,0,s.oo)),(z,-s.oo,s.oo)))
zero('elliptic Gaussian A norm 15I/4',norm2(Ag)-s.Rational(15,4)*I)
zero('elliptic Gaussian L5 norm 55I/4',norm2(Lg5)-s.Rational(55,4)*I)
zero('elliptic Gaussian full positive axis term',norm2(Lg5)-norm2(Ag)-8*norm2(s.diff(Ug,r)/r)-2*I)
alpha,beta,res,e,sigma=s.symbols('alpha beta res e sigma',real=True)
polar=m*S+(alpha+beta-res)/2
zero('full T retains signed remainder',(polar+sigma*e-m*S)-((alpha+beta-res)/2+sigma*e))
zero('original S0 sign numerator',(Cj+Ch+CR+2*CT)-2*((Cj+Ch+CR)/2+CT))
zero('near saturation AMGM',(x*x+y*y-res)/2-(x*y-res/2)-(x-y)**2/2)
zero('eta threshold multiplication',eta*(m*S)-S*(m*eta))
zero('denominator sqrt S budget',S*(m+Cj)-(m*S+Cj)-Cj*(S-1))
K,cstar,clambda,c0=s.symbols('K cstar clambda c0',positive=True)
sexpr=s.Rational(2,3)*s.log(K)-cstar
zero('uniform K scaling identity',s.exp(s.Rational(3,2)*sexpr)-K*s.exp(-s.Rational(3,2)*cstar))
vpos=s.symbols('vpos',positive=True)
zero('Cstar logarithmic branch',vpos*s.exp(-s.Rational(3,2)*(s.Rational(2,3)*s.log(vpos)))-1)
zero('S lower comparison with log K',sexpr-s.log(K)/3-(s.log(K)/3-cstar))
zero('uniform lower coefficient sqrt3',(c0*m/(2*s.sqrt(3)))-c0*m/2*s.sqrt(s.Rational(1,3)))

# Diagnostic integration of the actual angular field. No strict quadrature error bound.
def gl(n,lo,hi):
    out=[]
    for i in range(1,n+1):
        q=math.cos(math.pi*(i-.25)/(n+.5))
        for _ in range(30):
            q0,q1=1.,q
            for k in range(2,n+1):q0,q1=q1,((2*k-1)*q*q1-(k-1)*q0)/k
            dp=n*(q*q1-q0)/(q*q-1);new=q-q1/dp
            if abs(new-q)<2e-15:q=new;break
            q=new
        out.append(((lo+hi)/2+(hi-lo)*q/2,(hi-lo)/((1-q*q)*dp*dp)))
    return out
angles=[(math.cos(t),2/math.pi*math.sin(t)**2*w) for t,w in gl(40,0,math.pi)]
znodes=gl(112,-8,8)
def cutoff(r,a,b):
    if r<=a:return 1.,0.,0.
    if r>=b:return 0.,0.,0.
    u,v=r-a,b-r;L=1/v-1/u
    if L>700:return 0.,0.,0.
    if L< -700:return 1.,0.,0.
    c=1/(1+math.exp(L));lp=1/v**2+1/u**2;lpp=2/v**3-2/u**3
    return c,-c*(1-c)*lp,c*(1-c)*((1-2*c)*lp*lp-lpp)
def meridional(r,z):
    yz=yrz=rrz_plus_zzz=V=0.
    for co,wt in angles:
        w=complex(r*co,z);ex=cmath.exp(w*w);p2=(2+4*w*w)*ex;p3=(12*w+8*w**3)*ex
        yz+=wt*(2j*w*ex).real
        yrz+=wt*co*(1j*p2).real
        rrz_plus_zzz+=wt*(co*co-1)*(1j*p3).real
        V+=wt*p2.real
    return yz,yrz,rrz_plus_zzz,V
I0=math.sqrt(math.pi/2);mm=3*I0
o2=wr2=a2=0.
for r,wr in gl(72,0,1)+gl(96,1,2):
    rho,rp,rpp=cutoff(r,1,2)
    for z,wz in znodes:
        yz,yrz,other,V=meridional(r,z)
        ur=-rp*yz-rho*yrz
        omz=-(rpp+3*rp/r)*yz-2*rp*yrz
        aa=-(rpp+rp/r)*yz-(2*rp+rho/r)*yrz-rho*other
        weight=wr*wz*r
        o2+=weight*omz**2;wr2+=weight*(ur/r)**2;a2+=weight*aa**2
elliptic={'Omega_z_norm_squared':o2,'Ur_over_r_norm_squared':wr2,'A3U_norm_squared':a2,'axis_trace_squared':mm,'identity_residual':o2-a2-8*wr2-2*mm,'relative_identity_residual':(o2-a2-8*wr2-2*mm)/o2,'O_squared_ge_2m':o2>=2*mm}
assert abs(elliptic['relative_identity_residual'])<2e-7
numeric=[]
for delta in [.25,.125,.0625,.03125]:
    radial=[(delta*math.sinh(t),w*delta*math.cosh(t)) for t,w in gl(48,0,math.asinh(.25/delta))]+gl(72,.25,.5)
    i2=i3=nfp=nf=ng=nh=inner=Eplus=Eminus=0.
    for r,wr in radial:
        chi,cp,_=cutoff(r,.25,.5);den=r*r+delta*delta
        f=chi/den;fp=cp/den-2*r*chi/den**2;g=-chi*math.log(den)/2;gp=-cp*math.log(den)/2-r*f
        i2+=wr*r*gp*gp;i3+=wr*r**3*f*f;nfp+=wr*r*fp*fp;nf+=wr*r*f*f;ng+=wr*r*g*g
        for z,wz in znodes:
            _,yrz,_,V=meridional(r,z);ur=-yrz
            A=math.exp(-delta**8*z*z);Ap=-2*delta**8*z*A;App=(4*delta**16*z*z-2*delta**8)*A
            B=-2*z*math.exp(-z*z);H=(2-4*z*z)*math.exp(-z*z);D3=(12*z-8*z**3)*math.exp(-z*z)
            jp=-fp*Ap+gp*H;hp=r*(f*A+g*B)*V
            weight=wr*wz*r
            nh+=weight*hp*hp;inner+=weight*jp*hp
            Eplus+=weight*(r*(f*A+g*B))*(-f*App-g*D3)*ur
            Eminus+=weight*(r*(f*A-g*B))*(-f*App+g*D3)*ur
    nj=delta**4*I0*nfp+mm*i2
    njz=delta**12*mm*nf+15*I0*ng
    T=Eplus-inner;remainder=nj+nh+2*inner
    numeric.append({'delta':delta,'S':-math.log(delta),'E_plus':Eplus,'E_minus':Eminus,'E_reflection_sum':Eplus+Eminus,'minus_inner':-inner,'complete_T_plus':T,'T_minus_mS':T+mm*math.log(delta),'Jz_norm_squared':njz,'j_norm_squared':nj,'h_norm_squared':nh,'residual_norm_squared':remainder,'near_saturation_ratio':abs(inner)/math.sqrt(nj*nh),'E_is_nonzero_diagnostic':abs(Eplus)>1e-7})
    assert abs(Eplus+Eminus)<1e-10 and remainder>=-1e-9 and abs(inner)<=math.sqrt(nj*nh)*(1+1e-10)
out={'method':'Separate exact symbolic derivation and bounded actual-field quadrature, by the same AI session. Not external peer review or a kernel certificate.','exact_check_count':len(checks),'exact_checks':checks,'actual_field_elliptic_diagnostic':elliptic,'actual_full_T_diagnostics':numeric,'numeric_scope':{'rho':'fixed smooth even cutoff, one on |r|<=1 and zero on |r|>=2','chi':'fixed smooth even cutoff, one on |r|<=1/4 and zero on |r|>=1/2','gamma':1,'two_sigma_signs':True,'axial_truncation':[-8,8],'axial_nodes':112,'angular_nodes':40,'strict_error_interval':False,'wide_Al_derivative_norms':'exact Gaussian formulas; not a truncated axial integral'},'script_sha256':hashlib.sha256(Path(__file__).read_bytes()).hexdigest()}
(p/'independent-T-audit.json').write_text(json.dumps(out,ensure_ascii=False,indent=2)+'\n',encoding='utf-8')
print(json.dumps({'exact_checks':len(checks),'all_exact_passed':True,'elliptic':elliptic,'full_T_diagnostics':numeric},ensure_ascii=False))
