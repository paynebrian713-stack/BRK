"""Separate symbolic and actual-field diagnostic audit. No Lean execution."""
from pathlib import Path
import sympy as s
import json,math,cmath,hashlib
p=Path(__file__).resolve().parent;checks=[]
def check(name,value):
    ok=bool(value);checks.append({'name':name,'passed':ok});assert ok,name
def zero(name,value):check(name,s.simplify(s.expand(value))==0)
r,ell,gamma=s.symbols('r ell gamma',positive=True);z,k,L=s.symbols('z k L',real=True)
f,g,fp,gp=s.symbols('f g fp gp',real=True)
A=s.exp(-z*z/ell**2);B=-2*z*s.exp(-z*z)
for sig in [-1,1]:
    F=gamma*(f*A+sig*g*B);J=-s.diff(F,z);jr=gamma*(-fp*s.diff(A,z)-sig*gp*s.diff(B,z));Jz=s.diff(J,z)
    FR=F.subs(z,-z);FL=F.subs(z,z-L)
    zero('actual J reflection sign sigma '+str(sig),-s.diff(FR,z)+J.subs(z,-z))
    zero('actual Jr reflection sign sigma '+str(sig),gamma*(-fp*s.diff(A.subs(z,-z),z)-sig*gp*s.diff(B.subs(z,-z),z))+jr.subs(z,-z))
    zero('actual Jz reflection sign sigma '+str(sig),s.diff(-s.diff(FR,z),z)-Jz.subs(z,-z))
    zero('actual J translation sigma '+str(sig),-s.diff(FL,z)-J.subs(z,z-L))
    zero('actual Jz translation sigma '+str(sig),s.diff(-s.diff(FL,z),z)-Jz.subs(z,z-L))
zero('specific Fminus is reflected Fplus',gamma*(f*A-g*B)-(gamma*(f*A+g*B)).subs(z,-z))
ss=s.symbols('ss',real=True);q=s.exp(ss*ss-z*z)*s.cos(2*ss*z)
zero('actual q axial even',q.subs(z,-z)-q)
zero('actual qz axial odd',s.diff(q,z).subs(z,-z)+s.diff(q,z))
zero('actual qzz axial even',s.diff(q,z,2).subs(z,-z)-s.diff(q,z,2))
zero('actual qsz axial odd',s.diff(q,ss,z).subs(z,-z)+s.diff(q,ss,z))
x1,x2=s.symbols('x1 x2',real=True);profile=s.Function('F')(x1*x1+x2*x2,z)
sw1,sw2=-x2*profile,x1*profile
zero('swirl divergence remains zero',s.diff(sw1,x1)+s.diff(sw2,x2))
zero('swirl contributes no azimuthal curl',-x2*(-s.diff(sw2,z))+x1*s.diff(sw1,z))
UU,uz=s.symbols('UU uz',real=True)
zero('physical meridional swirl pointwise orthogonality',x1*UU*sw1+x2*UU*sw2)
normal=1/s.sqrt(2*s.pi)
FA=s.simplify(normal*s.integrate(s.exp(-z*z)*s.exp(-s.I*k*z),(z,-s.oo,s.oo)))
FB=s.simplify(normal*s.integrate((-2*z*s.exp(-z*z))*s.exp(-s.I*k*z),(z,-s.oo,s.oo)))
zero('original unitary angular Gaussian Fourier A',FA-s.exp(-k*k/4)/s.sqrt(2))
zero('original unitary angular Gaussian Fourier B',FB-s.I*k*s.exp(-k*k/4)/s.sqrt(2))
realpart=gamma*f*ell/s.sqrt(2)*s.exp(-ell*ell*k*k/4);imagpart=gamma*g*k/s.sqrt(2)*s.exp(-k*k/4)
for sig in [-1,1]:
    hat=realpart+sig*s.I*imagpart
    zero('actual Fourier conjugate reflection sigma '+str(sig),hat.subs(k,-k)-s.conjugate(hat))
    zero('actual Fourier modulus independent sigma '+str(sig),s.expand_complex(hat*s.conjugate(hat))-(realpart**2+imagpart**2))
zero('translation phase unimodular',s.exp(-s.I*k*L)*s.conjugate(s.exp(-s.I*k*L))-1)
rr,ff,jz,jj,PP,VV=s.symbols('rr ff jz jj PP VV',real=True)
zero('both direction complete T reflection',rr*ff*(jz*PP+jj*VV)+rr*ff*(jz*(-PP)-jj*VV))
qV=-s.diff(q,z,2);Fplus=gamma*(f*A+g*B)
zero('actual Q reflection with even q kernel',(r*Fplus.subs(z,-z)*qV)**2-((r*Fplus*qV)**2).subs(z,-z))
a,b,t=s.symbols('a b t',real=True)
zero('two point error gap decomposition',(a-t)-(b-t)-(a-b))
zero('signed same fiber diameter halves',s.Abs(2*a)/2-s.Abs(a))
zero('absolute pair quarter constant',(a-a/2)/2-a/4)
c0,m,Cj,CJz,O=s.symbols('c0 m Cj CJz O',positive=True)
cwit=c0*m/(2*s.sqrt(3)*O*(s.sqrt(m+Cj)+CJz))
zero('common three consumer coefficient',cwit/4-c0*m/(8*s.sqrt(3)*O*(s.sqrt(m+Cj)+CJz)))

# Illustrative actual Gaussian angular field, with fixed smooth chi and rho.
# Global translated F/J norms are handled analytically, not by a finite axial window.
def gl(n,lo,hi):
    ans=[]
    for i in range(1,n+1):
        x=math.cos(math.pi*(i-.25)/(n+.5))
        for _ in range(30):
            p0,p1=1.,x
            for j in range(2,n+1):p0,p1=p1,((2*j-1)*x*p1-(j-1)*p0)/j
            dp=n*(x*p1-p0)/(x*x-1);y=x-p1/dp
            if abs(y-x)<2e-15:x=y;break
            x=y
        ans.append(((lo+hi)/2+(hi-lo)*x/2,(hi-lo)/((1-x*x)*dp*dp)))
    return ans
ang=[(math.cos(t),2/math.pi*math.sin(t)**2*w) for t,w in gl(40,0,math.pi)]
znodes=gl(112,-8,8);delta=.125;ell=delta**-4
radial=[(delta*math.sinh(t),w*delta*math.cosh(t)) for t,w in gl(48,0,math.asinh(.25/delta))]+gl(72,.25,.5)
def chi(r):
    if r<=.25:return 1.,0.
    if r>=.5:return 0.,0.
    u,v=r-.25,.5-r;logit=1/v-1/u
    if logit>700:return 0.,0.
    if logit< -700:return 1.,0.
    c=1/(1+math.exp(logit));return c,-c*(1-c)*(1/u**2+1/v**2)
def background(r,z):
    yrz=V=0.
    for co,wt in ang:
        w=complex(r*co,z);q2=(2+4*w*w)*cmath.exp(w*w)
        yrz+=wt*co*(1j*q2).real;V+=wt*q2.real
    return -yrz,V
def factors(r,w,sign):
    c,cp=chi(r);den=r*r+delta*delta
    f=c/den;fp=cp/den-2*r*c/den**2;g=-c*math.log(den)/2;gp=-cp*math.log(den)/2-r*f
    A=math.exp(-(w/ell)**2);Ap=-2*w/ell**2*A;App=(4*w*w/ell**4-2/ell**2)*A
    local=math.exp(-w*w);B=-2*w*local;H=(2-4*w*w)*local;D3=(12*w-8*w**3)*local
    return r*(f*A+sign*g*B),-fp*Ap+sign*gp*H,-f*App-sign*g*D3
Ls=[0.,2.,8.,ell,2*ell,4*ell];rows={L:{'L':L,'T':0.,'Q01':0.,'Q025':0.,'Q1':0.} for L in Ls};refT=refQ=0.
for r,wr in radial:
    for z,wz in znodes:
        P,V=background(r,z);weight=wr*wz*r
        ph,j,jz=factors(r,z,-1);refT+=weight*ph*(jz*P-j*V);refQ+=weight*(ph*V)**2
        for L in Ls:
            ph,j,jz=factors(r,z-L,1);row=rows[L]
            row['T']+=weight*ph*(jz*P-j*V);q=weight*(ph*V)**2
            row['Q1']+=q
            if r<.1:row['Q01']+=q
            if r<.25:row['Q025']+=q
base=rows[0.];reflection={'T_plus':base['T'],'T_minus':refT,'T_sum':base['T']+refT,'Q1_plus':base['Q1'],'Q1_minus':refQ,'Q1_difference':refQ-base['Q1']}
assert abs(reflection['T_sum'])<1e-10 and abs(reflection['Q1_difference'])<1e-10
assert rows[4*ell]['Q1']<base['Q1']/2 and abs(rows[4*ell]['T'])<abs(base['T'])/2
out={'method':'Separate exact symbolic checks and illustrative quadrature of the actual field; same AI self-audit, not external peer review or kernel acceptance.','exact_check_count':len(checks),'exact_checks':checks,'actual_reflection_diagnostic':reflection,'actual_translation_diagnostics':list(rows.values()),'numeric_scope':{'delta':delta,'ell':ell,'gamma_normalized_to_1':True,'z_window':[-8,8],'z_nodes':112,'theta_nodes':40,'strict_numeric_error_interval':False,'truncated_Q01_has_radial_boundary_discretization':True,'all_global_norm_invariance':'proved by whole-axis change of variables; never inferred from this truncated window','small_S_not_threshold_certified':True},'script_sha256':hashlib.sha256(Path(__file__).read_bytes()).hexdigest()}
(p/'independent-fiber-audit.json').write_text(json.dumps(out,ensure_ascii=False,indent=2)+'\n',encoding='utf-8')
print(json.dumps({'exact_checks':len(checks),'all_passed':True,'reflection':reflection,'translations':list(rows.values())},ensure_ascii=False))
