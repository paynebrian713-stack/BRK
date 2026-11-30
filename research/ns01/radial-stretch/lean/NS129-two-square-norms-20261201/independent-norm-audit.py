"""Read-only exact algebra plus diagnostic quadrature; never executes Lean."""
from pathlib import Path
import json,math,hashlib
import sympy as s
p=Path(__file__).resolve().parent
checks=[]
def check(name,x):
    ok=bool(x)
    checks.append({'name':name,'passed':ok})
    assert ok,name
def zero(name,x):check(name,s.simplify(s.expand(x))==0)
z,r,d,a,b,t,ell,gamma=s.symbols('z r d a b t ell gamma',positive=True)
zz,ss=s.symbols('zz ss',real=True)
A=s.exp(-zz**2);B=s.diff(A,zz);H=-s.diff(A,zz,2)
I=s.sqrt(s.pi/2);m=3*I
Vs=s.exp(s.Rational(1,4)-zz**2)*(3+4*zz**2)
Ds=s.exp(s.Rational(1,4)-zz**2)*(s.Rational(25,2)+28*zz**2+8*zz**4)
W=(2+4*zz**2)*s.exp(-zz**2)
q=s.exp(ss**2-zz**2)*s.cos(2*ss*zz)
zero('B prime equals minus H',s.diff(B,zz)+H)
zero('actual q even in z',q.subs(zz,-zz)-q)
zero('actual q even in s',q.subs(ss,-ss)-q)
zero('actual V even in z',s.diff(q,zz,2).subs(zz,-zz)-s.diff(q,zz,2))
zero('Y radial first jet at axis vanishes',s.diff(q,ss).subs(ss,0))
zero('V radial first jet at axis vanishes',s.diff(q,ss,1,zz,2).subs(ss,0))
zero('angular normalization',2/s.pi*s.integrate(s.sin(t)**2,(t,0,s.pi))-1)
zero('V on axis equals H',-s.diff(q,zz,2).subs(ss,0)-H)
zero('V angular integrand sign',-s.diff(q,zz,2)-s.exp(ss**2-zz**2)*((2+4*ss**2-4*zz**2)*s.cos(2*ss*zz)-8*ss*zz*s.sin(2*ss*zz)))
Al=s.exp(-d**8*zz**2)
zero('Al substitution ell=d^-4',s.exp(-(zz/ell)**2).subs(ell,d**-4)-Al)
zero('Al derivative odd',s.diff(Al,zz).subs(zz,-zz)+s.diff(Al,zz))
zero('H even',H.subs(zz,-zz)-H)
zero('B odd',B.subs(zz,-zz)+B)
def gauss_integral(expr):
    return s.simplify(s.integrate(s.expand(expr),(zz,-s.oo,s.oo)))
zero('B squared integral I',gauss_integral(B**2)-I)
zero('H squared integral m',gauss_integral(H**2)-m)
zero('Al prime squared integral d^4 I',gauss_integral(s.diff(Al,zz)**2)-d**4*I)
zero('z^2 H^2 integral 7/4 I',gauss_integral(zz**2*H**2)-s.Rational(7,4)*I)
zero('(z^2 H)^2 integral 57/16 I',gauss_integral((zz**2*H)**2)-s.Rational(57,16)*I)
zero('(B Vs)^2 integral KB',gauss_integral((B*Vs)**2)-s.Rational(87,8)*s.exp(s.Rational(1,2))*s.sqrt(s.pi/4))
zero('Ds Vs integral 104 exp(1/2) I',gauss_integral(Ds*Vs)-104*s.exp(s.Rational(1,2))*I)
zero('Ds W integral 83 exp(1/4) I',gauss_integral(Ds*W)-83*s.exp(s.Rational(1,4))*I)
check('Ds coefficients positive',all(c>0 for c in s.Poly(s.Rational(25,2)+28*t+8*t**2,t).all_coeffs()))
zero('radial primitive derivative',s.diff((s.log(r**2+d**2)+d**2/(r**2+d**2))/2,r)-r**3/(r**2+d**2)**2)
R=lambda x:(s.log(1+x)+x/(1+x))/2
# Factor logarithms using positive a,d, then compare the exact endpoint formula.
endpoint=(s.log(a**2+d**2)+d**2/(a**2+d**2)-2*s.log(d)-1)/2
zero('radial endpoint equals log a-log d-1/2+R',s.expand_log(endpoint-(s.log(a)-s.log(d)-s.Rational(1,2)+R(d**2/a**2)),force=True))
zero('core original log4 convention',s.log(s.Rational(1,4))+s.log(4))
zero('annular r integral 3/32',s.integrate(r,(r,s.Rational(1,4),s.Rational(1,2)))-s.Rational(3,32))
zero('annular reciprocal integral log2',s.integrate(1/r,(r,s.Rational(1,4),s.Rational(1,2)))-s.log(2))
zero('J5 integral factor 1/8',s.integrate(r,(r,0,s.Rational(1,2)))-s.Rational(1,8))
zero('strong radial budget factor 1/64',s.integrate(r**3,(r,0,s.Rational(1,2)))-s.Rational(1,64))
C0,C1=s.symbols('C0 C1',nonnegative=True)
f,fp,g,gp,v=s.symbols('f fp g gp v',real=True)
for sig in [-1,1]:
    F=gamma*(f*Al+sig*g*B)
    zero('j derivative signs sigma='+str(sig),-gamma*(fp*s.diff(Al,zz)+sig*gp*s.diff(B,zz))-gamma*(-fp*s.diff(Al,zz)+sig*gp*H))
    j=gamma*(-fp*s.diff(Al,zz)+sig*gp*H)
    zero('j paired reflection square sigma='+str(sig),(j**2+j.subs(zz,-zz)**2)/2-gamma**2*(fp**2*s.diff(Al,zz)**2+gp**2*H**2))
    h=r*F*v
    zero('h paired reflection square sigma='+str(sig),(h**2+h.subs(zz,-zz)**2)/2-gamma**2*((r*f*Al*v)**2+(r*g*B*v)**2))
zero('h square subtraction identity',Al**2*v**2-H**2-(Al**2*(v**2-H**2)+(Al**2-1)*H**2))
zero('Ch scale error coefficient',2*(C0**2/64)*s.Rational(7,4)*I-(C0**2/32)*s.Rational(7,4)*I)
check('distinct Gaussian weights',s.Rational(7,4)!=s.Rational(57,16))

# Separately written, bounded diagnostic quadrature of the actual angular V.
# It illustrates the analytic identities; it is neither interval arithmetic nor a proof.
def gl(n,lo,hi):
    nodes=[]
    for i in range(1,n+1):
        x=math.cos(math.pi*(i-.25)/(n+.5))
        for _ in range(30):
            p0,p1=1.,x
            for k in range(2,n+1):p0,p1=p1,((2*k-1)*x*p1-(k-1)*p0)/k
            dp=n*(x*p1-p0)/(x*x-1)
            y=x-p1/dp
            if abs(y-x)<2e-15:x=y;break
            x=y
        nodes.append(((lo+hi)/2+(hi-lo)*x/2,(hi-lo)/((1-x*x)*dp*dp)))
    return nodes
angular=[(math.cos(t),2/math.pi*math.sin(t)**2*w) for t,w in gl(36,0,math.pi)]
znodes=gl(96,-8,8)
def cutoff(r,negative):
    if r<=.25:return 1.,0.
    if r>=.5:return 0.,0.
    u,w=r-.25,.5-r
    L=1/w-1/u
    if L>700:base,db=0.,0.
    elif L< -700:base,db=1.,0.
    else:
        base=1/(1+math.exp(L));db=-base*(1-base)*(1/w**2+1/u**2)
    if not negative:return base,db
    t=4*u
    fac=1-140*t**3*(1-t)**3
    dfac=-1680*t*t*(1-t)**2*(1-2*t)
    return base*fac,db*fac+base*dfac
def vt(r,z):
    return sum(w*math.exp((r*c)**2)*((2+4*(r*c)**2-4*z*z)*math.cos(2*r*c*z)-8*r*c*z*math.sin(2*r*c*z)) for c,w in angular)
def sample(delta,negative):
    radial=[(delta*math.sinh(t),w*delta*math.cosh(t)) for t,w in gl(48,0,math.asinh(.25/delta))]+gl(72,.25,.5)
    i2=i3=njbg=nh=nhsplit=j5=0.
    pair_error=0.
    for r,wr in radial:
        chi,cp=cutoff(r,negative);den=r*r+delta*delta
        f=chi/den;fp=cp/den-2*r*chi/den**2
        g=-chi*math.log(den)/2;gp=-cp*math.log(den)/2-r*f
        i2+=wr*r*gp*gp;i3+=wr*r**3*f*f
        njbg+=wr*r*fp*fp*delta**4*math.sqrt(math.pi/2)
        j5+=wr*r**5*f*f
        ax=axs=0.
        for z,wz in znodes:
            e=math.exp(-z*z);V=e*vt(r,z);B=-2*z*e;Al=math.exp(-delta**8*z*z)
            h0=r*f*Al*V;h1=r*g*B*V
            paired=((h0+h1)**2+(h0-h1)**2)/2
            ax+=wz*paired;axs+=wz*(h0*h0+h1*h1)
            pair_error=max(pair_error,abs(paired-h0*h0-h1*h1))
        nh+=wr*r*ax;nhsplit+=wr*r*axs
    main=3*math.sqrt(math.pi/2)*(-math.log(delta))
    return {'delta':delta,'profile':'smooth-sign-changing' if negative else 'smooth-unit-cutoff','I2_minus_S':i2+math.log(delta),'I3_minus_S':i3+math.log(delta),'j2_minus_mS':njbg+3*math.sqrt(math.pi/2)*i2-main,'h2_minus_mS':nh-main,'h_reflection_split_difference':nh-nhsplit,'pointwise_pair_roundoff':pair_error,'delta8_I3':delta**8*i3,'J5':j5}
diagnostics=[sample(d,neg) for neg in [False,True] for d in [.25,.125,.0625,.03125]]
for row in diagnostics:
    assert abs(row['h_reflection_split_difference'])<1e-10
out={'method':'Independent SymPy exact algebra, exact Gaussian integration, and separately written standard-library diagnostic quadrature. Not kernel verification, interval proof, or external peer review.','exact_check_count':len(checks),'exact_checks':checks,'diagnostics':diagnostics,'numeric_limits':{'angular_gauss_legendre':36,'axial_gauss_legendre':96,'axial_truncation':[-8,8],'core_radial_rule':'48 nodes after r=delta*sinh(t)','annular_nodes':72,'not_a_certified_error_bound':True},'script_sha256':hashlib.sha256(Path(__file__).read_bytes()).hexdigest()}
(p/'independent-norm-audit.json').write_text(json.dumps(out,ensure_ascii=False,indent=2)+'\n',encoding='utf-8')
print(json.dumps({'exact_checks':len(checks),'all_exact_passed':True,'diagnostics':diagnostics},ensure_ascii=False))
