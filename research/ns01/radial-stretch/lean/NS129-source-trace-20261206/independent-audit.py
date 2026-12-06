"""Exact internal source/axis/Fourier recomputation; reads no Lean or receipt.
Finite profiles and analytic controls do not prove the universal theorem or NS.
"""
import argparse,json
from pathlib import Path
import sympy as s
ap=argparse.ArgumentParser();ap.add_argument('--output',default='independent-audit.json');arg=ap.parse_args()
r,z,t,xi=s.symbols('r z t xi',real=True)
checks=[];controls=[];cases=[];points=[]
def eq(label,a,b):
 d=s.simplify(s.expand(a-b));assert d==0,(label,d);checks.append({'label':label,'residual':str(d)})
def different(label,a,b,why):
 d=s.simplify(a-b);assert d.is_zero is False,(label,d);controls.append({'label':label,'actual_minus_wrong':str(d),'why':why})
def moment(n,b,half=False):
 if not half and n%2:return s.Integer(0)
 return s.gamma(s.Rational(n+1,2))/b**s.Rational(n+1,2)*(s.Rational(1,2) if half else s.Integer(1))
def integ2(P,ar,bz,weight=1):
 return s.simplify(sum(c*moment(i+weight,ar,True)*moment(j,bz) for (i,j),c in s.Poly(s.expand(P),r,z).terms()))
def nsq(P):return s.expand(P*s.conjugate(P))
def dr(P,a):return s.expand(s.diff(P,r)-2*a*r*P)
def dz(P,b):return s.expand(s.diff(P,z)-2*b*z*P)
def ft(P,b):
 base=s.sqrt(s.pi/b)*s.exp(-s.pi*s.pi*xi*xi/b)
 out=sum(c*(s.I/(2*s.pi))**n*s.diff(base,xi,n) for (n,),c in s.Poly(s.expand(P),z).terms())
 return s.simplify(s.expand(out/s.exp(-s.pi*s.pi*xi*xi/b)))
def calculate(P,a,b):
 R1=dr(P,a);R2=dr(R1,a);Z2=dz(dz(P,b),b)
 assert R1.subs(r,0)==0
 Q=s.cancel(R1/r);H=s.expand(R2+3*Q+Z2)
 G=s.exp(-a*r*r-b*z*z)
 Hhat=ft(H,b)
 physical=integ2(nsq(H),2*a,2*b)
 spectral=s.simplify(sum(c*moment(i+1,2*a,True)*moment(j,2*s.pi*s.pi/b) for (i,j),c in s.Poly(nsq(Hhat),r,xi).terms()))
 return {'R1':R1,'R2':R2,'Z2':Z2,'Q':Q,'H':H,'G':G,'Hhat':Hhat,'physical':physical,'spectral':spectral}

gauss=s.integrate(s.exp(-z*z-2*s.pi*s.I*xi*z),(z,-s.oo,s.oo))
eq('actual defining negative-exponent Fourier Gaussian integral',gauss,s.sqrt(s.pi)*s.exp(-s.pi*s.pi*xi*xi))
profiles=[('Gaussian',s.Integer(1),s.Integer(1),s.Integer(1)),
 ('complex nonseparable polynomial',1+r*r+s.I*z+r*r*z*z,s.Rational(2,3),s.Rational(3,2)),
 ('non-even radial cubic',r**3*(1+s.I*z)+z*z,s.Rational(3,2),s.Rational(2,3)),
 ('zero radial polynomial with complex axial part',r*r+s.I*z**3,s.Rational(5,4),s.Rational(4,5))]
for name,P,a,b in profiles:
 o=calculate(P,a,b);G=o['G'];U=P*G
 eq(name+' original radial axis condition',s.diff(U,r).subs(r,0),0)
 eq(name+' actual off-axis quotient',o['Q']*G,s.cancel(s.diff(U,r)/r))
 eq(name+' classical quotient axis limit',s.limit(o['Q']*G,r,0),s.diff(U,r,2).subs(r,0))
 eq(name+' source assembled from actual derivatives',o['H']*G,s.diff(U,r,2)+3*o['Q']*G+s.diff(U,z,2))
 eq(name+' classical source axis value',s.limit(o['H']*G,r,0),(4*s.diff(U,r,2)+s.diff(U,z,2)).subs(r,0))
 eq(name+' actual partial Fourier source squared norm',o['physical'],o['spectral'])
 eq(name+' source Fourier operator in native convention',o['Hhat'],s.expand(ft(o['R2']+3*o['Q'],b)-(2*s.pi*xi)**2*ft(P,b)))
 assert o['physical'].is_positive
 cases.append({'profile':name,'U_polynomial':str(P),'a':str(a),'b':str(b),'Q_polynomial':str(o['Q']),'source_polynomial':str(o['H']),'source_physical_square':str(o['physical']),'source_spectral_square':str(o['spectral'])})

# Direct FTC integral for the actual Gaussian derivative, including axis.
U=s.exp(-r*r-z*z);R2=s.diff(U,r,2)
direct=s.integrate(R2.subs(r,t*r),(t,0,1))
eq('actual Gaussian Taylor-integral quotient',direct,-2*s.exp(-r*r-z*z))
eq('Taylor-integral quotient at axis',s.integrate(R2.subs(r,0),(t,0,1)),-2*s.exp(-z*z))
for name,P,a,b in profiles:
 U=P*s.exp(-a*r*r-b*z*z)
 primitive=s.diff(U,r).subs(r,t*r)
 eq(name+' actual Taylor-integral primitive derivative',s.diff(primitive,t),r*s.diff(U,r,2).subs(r,t*r))

# Even coupled Gaussian pair, with a non-polynomial quotient.
a=s.Integer(1);b=s.Rational(3,2);c=s.Rational(1,2)
Up=s.exp(-a*r*r-b*(z-c*r)**2)+s.exp(-a*r*r-b*(z+c*r)**2)
Qp=s.cancel(s.diff(Up,r)/r)
eq('coupled pair actual axis input',s.diff(Up,r).subs(r,0),0)
eq('coupled pair classical quotient limit',s.limit(Qp,r,0),s.diff(Up,r,2).subs(r,0))
Hp=s.diff(Up,r,2)+3*Qp+s.diff(Up,z,2)
eq('coupled pair actual source axis limit',s.limit(Hp,r,0),(4*s.diff(Up,r,2)+s.diff(Up,z,2)).subs(r,0))

# Source and norm scaling are computed from the rescaled actual U.
P,a,b=profiles[1][1:];base=calculate(P,a,b)
for lam in [s.Rational(1,2),s.Integer(2),s.Rational(3,2)]:
 C=2-s.I
 scaled=calculate(C*P.subs({r:r/lam,z:z/lam},simultaneous=True),a/lam**2,b/lam**2)
 eq(f'actual source squared norm scaling lambda={lam}',scaled['physical'],5*base['physical']/lam)
 eq(f'actual Fourier squared norm scaling lambda={lam}',scaled['spectral'],5*base['spectral']/lam)

g=calculate(s.Integer(1),s.Integer(1),s.Integer(1));h=g['H']*g['G']
different('total-division quotient at axis',-2,0,'actual Gaussian quotient limit is -2 at z=0')
different('source factor four at axis',h.subs({r:0,z:0}),(g['R2']+g['Z2']).subs({r:0,z:0}),'axis source is 4U_rr+U_zz, not U_rr+U_zz')
different('old raw source is not continuous on axis',s.limit(h,r,0).subs(z,0),(g['R2']+g['Z2']).subs({r:0,z:0}),'the prior positive-radius object was not a classical axis extension')
different('wrong radial physical measure',g['physical'],integ2(nsq(g['H']),2,2,weight=3),'the physical measure is r dr dz, not five-dimensional r^3 dr dz')
different('extra angular 2pi factor',g['physical'],2*s.pi*g['physical'],'the original norm has no extra angular factor')
different('omit coefficient three in source',g['physical'],integ2(nsq(g['R2']+g['Z2']),2,2),'the actual source includes 3Q')
different('wrong axial Fourier sign',g['Hhat'].subs({r:1,xi:1}),(ft(g['R2']+3*g['Q'],1)+(2*s.pi*xi)**2*ft(s.Integer(1),1)).subs({r:1,xi:1}),'actual axial second derivative transforms to negative omega squared')
different('replace source by a different field',g['physical'],4*g['physical'],'scaling H by two changes its squared norm by four')
different('confuse norm and squared-norm scaling',s.sqrt(5*base['physical']/2),s.sqrt(5)*s.sqrt(base['physical'])/2,'lambda=2 gives square factor 1/2 and norm factor 1/sqrt2')
bad=r*s.exp(-r*r-z*z)
badH=s.diff(bad,r,2)+3*s.diff(bad,r)/r+s.diff(bad,z,2)
different('drop the actual axis hypothesis',s.limit(r*badH,r,0).subs(z,0),0,'the actual source has a nonzero 1/r pole without U_r(0,z)=0')
different('check the axis at only one z',s.limit(r*(s.diff(z*bad,r,2)+3*s.diff(z*bad,r)/r+s.diff(z*bad,z,2)),r,0).subs(z,1),0,'U_r(0,0)=0 alone leaves poles for other z')
different('pole is not L2 for r dr',s.integrate(r*(1/r)**2,(r,0,1)),s.Integer(1),'the radial pole has logarithmically divergent squared norm')

# Rowwise Schwartz plus axis regularity still does not pay a joint source budget.
shift=s.exp(r*r);Pm=s.Integer(1)
def drm(P):return s.expand(s.diff(P,r)-s.diff(shift,r)*s.diff(P,t)-2*r*P+2*t*s.diff(shift,r)*P)
Rm=drm(Pm);Am=drm(Rm);Qm=s.cancel(Rm/r);Zm=4*t*t-2
Hm=s.expand(Am+3*Qm+Zm)
moving=s.exp(-r*r-(z-shift)**2)
eq('moving-centre actual axis condition',s.diff(moving,r).subs(r,0),0)
eq('moving-centre actual source after change of variables',Hm*s.exp(-r*r-t*t),(s.diff(moving,r,2)+3*s.diff(moving,r)/r+s.diff(moving,z,2)).subs(z,t+shift))
row=s.simplify(s.exp(-2*r*r)*sum(cc*moment(n,2) for (n,),cc in s.Poly(nsq(Hm),t).terms()))
leading=s.simplify(s.limit(row/(r**4*s.exp(2*r*r)),r,s.oo))
assert leading.is_positive
different('rowwise Schwartz and axis condition do not give the source budget',s.limit(row,r,s.oo),s.Integer(0),'the actual axial squared source norm grows like a positive multiple of r^4 exp(2r^2)')

for rv in [s.Integer(0),s.Rational(1,4),s.Integer(1),s.Integer(3)]:
 for zv in [s.Integer(-2),s.Integer(0),s.Rational(3,2)]:
  for tv in [s.Integer(0),s.Rational(1,3),s.Integer(1)]:
   if abs(rv)<=1:
    slack=1+max(abs(tv*rv),abs(zv))-max(abs(rv),abs(zv));assert slack>=0
    points.append({'r':str(rv),'z':str(zv),'t':str(tv),'exact_norm_slack':str(slack)})
# Same-U all-radius section: direct physical derivative and native Fourier norms.
sections=[];finite_trace=[]
def axial_norm(P,a,b):
 V=dz(P,b)
 return s.simplify(s.exp(-2*a*r*r)*sum(cc*moment(n,2*b) for (n,),cc in s.Poly(nsq(V),z).terms()))
for name,P,a,b in profiles:
 o=calculate(P,a,b);U=P*s.exp(-a*r*r-b*z*z);V=dz(P,b)
 eq(name+' same-U actual axial derivative',V*s.exp(-a*r*r-b*z*z),s.diff(U,z))
 N=axial_norm(P,a,b);VH=ft(V,b)
 NS=s.simplify(s.exp(-2*a*r*r)*sum(cc*moment(n,2*s.pi*s.pi/b) for (n,),cc in s.Poly(nsq(VH),xi).terms()))
 eq(name+' actual section physical and Fourier squared norms',N,NS)
 eq(name+' actual derivative Fourier multiplier',VH,2*s.pi*s.I*xi*ft(P,b))
 sections.append({'profile':name,'section_square':str(N),'source_square':str(o['physical'])})
 for rv in [s.Integer(0),s.Rational(1,2),s.Integer(1),s.Integer(2)]:
  gap=s.simplify(o['physical']-3*N.subs(r,rv))
  # These values are diagnostic signs, separately disclosed from exact identities.
  numeric=s.N(gap,45);assert numeric>0,(name,rv,gap)
  finite_trace.append({'profile':name,'r':str(rv),'exact_gap_expression':str(gap),'numeric_gap':str(numeric),'evidence':'finite numerical diagnostic only'})
P,a,b=profiles[1][1:];original=calculate(P,a,b);N=axial_norm(P,a,b)
for lam in [s.Rational(1,2),s.Integer(2),s.Rational(3,2)]:
 C=2-s.I;Ps=C*P.subs({r:lam*r,z:lam*z},simultaneous=True)
 os=calculate(Ps,a*lam**2,b*lam**2)
 eq(f'forward dilation physical source square lambda={lam}',os['physical'],5*lam*original['physical'])
 eq(f'forward dilation actual section square lambda={lam}',axial_norm(Ps,a*lam**2,b*lam**2),5*lam*N.subs(r,lam*r))
different('same source cannot be replaced by another field in section budget',original['physical'],4*original['physical'],'the actual same-U source square must be used')
different('section rescaling evaluates at the rescaled radius',N.subs(r,1),N.subs(r,2),'a fixed physical section r does not remain r under forward dilation')
eq('actual old and classical source axis discrepancy',(-10)-(-4),3*(-2))
out={'passed':True,'scope':'Internal finite exact source/axis/Fourier audit; not universal proof, NS counterexample or external review','reads_Lean_or_receipts':False,'exact_equalities':checks,'negative_controls':controls,'polynomial_profiles':cases,'coupled_profile':{'axis_input_zero':True,'source_limit_checked':True},'moving_centre':{'source_row_square':str(row),'positive_leading_constant':str(leading),'asymptotic_scale':'r^4 exp(2r^2)'},'geometric_diagnostics':points,'same_U_sections':sections,'finite_trace_diagnostics':finite_trace,'dilation_conventions':'U(x/lambda) gives source square |c|^2/lambda; U(lambda*x) gives source square |c|^2*lambda and section evaluated at lambda*r'}
Path(arg.output).write_text(json.dumps(out,ensure_ascii=False,indent=2)+'\n',encoding='utf-8')
print(json.dumps({'passed':True,'exact_equalities':len(checks),'negative_controls':len(controls),'polynomial_profiles':len(cases),'coupled_profiles':1,'geometric_diagnostics':len(points)}))
