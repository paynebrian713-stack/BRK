"""Exact internal recomputation using SymPy; reads no Lean candidate or receipt.
Finite profiles/controls do not prove the general Schwartz theorem or full NS.
"""
import argparse,json
from pathlib import Path
import sympy as s
ap=argparse.ArgumentParser();ap.add_argument('--output',default='independent-audit.json');arg=ap.parse_args()
r,z,t,xi=s.symbols('r z t xi',real=True)
checks=[];controls=[];profiles=[];geometry=[]
def eq(name,a,b):
 d=s.simplify(s.expand(a-b));assert d==0,(name,d);checks.append({'label':name,'residual':str(d)})
def different(name,a,b,reason):
 d=s.simplify(a-b);assert d.is_zero is False,(name,d);controls.append({'label':name,'actual_minus_wrong':str(d),'reason':reason})
def ft(P,b):
 base=s.sqrt(s.pi/b)*s.exp(-s.pi**2*xi**2/b)
 return s.simplify(sum(c*(s.I/(2*s.pi))**n*s.diff(base,xi,n) for (n,),c in s.Poly(P,t).terms()))
def radial(P,a,b,c):return s.expand(s.diff(P,r)-c*s.diff(P,t)-2*a*r*P+2*b*c*t*P)
def axial(P,b):return s.expand(s.diff(P,t)-2*b*t*P)
def actual(P,a,b,c):return P.subs(t,z-c*r)*s.exp(-a*r*r-b*(z-c*r)**2)
def transform(P,a,b,c):return s.exp(-a*r*r-2*s.pi*s.I*c*r*xi)*ft(P,b)
def val(x):return s.simplify(x.subs({r:1,xi:1,z:1}))

# Direct defining integral, then exact translation/rescaling and Gaussian moments.
direct=s.integrate(s.exp(-t*t-2*s.pi*s.I*xi*t),(t,-s.oo,s.oo))
eq('defining negative-exponent Gaussian Fourier integral',direct,s.sqrt(s.pi)*s.exp(-s.pi**2*xi**2))
for b in [s.Rational(1,2),s.Integer(1),s.Rational(3,2)]:
 eq(f'actual axial Gaussian rescaling b={b}',direct.subs(xi,xi/s.sqrt(b))/s.sqrt(b),ft(s.Integer(1),b))
for n in range(5):
 eq(f'zero-frequency Gaussian moment n={n}',ft(t**n,s.Integer(1)).subs(xi,0),s.integrate(t**n*s.exp(-t*t),(t,-s.oo,s.oo)))

data=[('coupled tilted Gaussian',s.Integer(1),s.Integer(1),s.Integer(1),s.Rational(1,2)),
 ('complex coupled polynomial',1+s.I*t+r*r*t*t,s.Rational(2,3),s.Rational(3,2),s.Rational(2,3)),
 ('axis-regular nonseparable polynomial',1+s.I*t+r*r*(1+t*t),s.Rational(3,2),s.Rational(2,3),s.Integer(0)),
 ('axis-regular odd axial polynomial',r*r+s.I*t**3,s.Rational(5,4),s.Rational(4,5),s.Integer(0))]
for name,P,a,b,c in data:
 U=actual(P,a,b,c);Q=transform(P,a,b,c);R1=radial(P,a,b,c);R2=radial(R1,a,b,c);Z1=axial(P,b);Z2=axial(Z1,b)
 eq(name+' actual first radial chain rule',actual(R1,a,b,c),s.diff(U,r))
 eq(name+' actual second radial chain rule',actual(R2,a,b,c),s.diff(U,r,2))
 eq(name+' Fourier and first radial derivative commute',transform(R1,a,b,c),s.diff(Q,r))
 eq(name+' Fourier and second radial derivative commute',transform(R2,a,b,c),s.diff(Q,r,2))
 eq(name+' actual axial derivative multiplier',transform(Z1,a,b,c),2*s.pi*s.I*xi*Q)
 eq(name+' actual axial second derivative multiplier',transform(Z2,a,b,c),-(2*s.pi*xi)**2*Q)
 Hhat=transform(R2+3*R1/r+Z2,a,b,c)
 eq(name+' actual positive-radius source operator',Hhat,s.diff(Q,r,2)+3*s.diff(Q,r)/r-(2*s.pi*xi)**2*Q)
 if c==0:
  eq(name+' original axis derivative zero',s.diff(U,r).subs(r,0),0)
  eq(name+' transformed axis derivative zero',s.diff(Q,r).subs(r,0),0)
 profiles.append({'profile':name,'a':str(a),'b':str(b),'tilt':str(c),'polynomial':str(P),'q':str(Q),'axis_input_zero':c==0})

# A genuinely coupled, even-r pair: not a single radial-times-axial product.
P=1+r*r;a=s.Integer(1);b=s.Rational(3,2);c=s.Rational(1,2)
Upair=actual(P,a,b,c)+actual(P,a,b,-c);Qpair=transform(P,a,b,c)+transform(P,a,b,-c)
eq('coupled pair original radial parity',Upair.subs(r,-r),Upair)
eq('coupled pair original axis derivative',s.diff(Upair,r).subs(r,0),0)
eq('coupled pair transformed axis derivative',s.diff(Qpair,r).subs(r,0),0)
pairR1=transform(radial(P,a,b,c),a,b,c)+transform(radial(P,a,b,-c),a,b,-c)
pairR2=transform(radial(radial(P,a,b,c),a,b,c),a,b,c)+transform(radial(radial(P,a,b,-c),a,b,-c),a,b,-c)
eq('coupled pair actual first derivative commute',pairR1,s.diff(Qpair,r))
eq('coupled pair actual second derivative commute',pairR2,s.diff(Qpair,r,2))
profiles.append({'profile':'even coupled pair','a':str(a),'b':str(b),'tilt_plus_minus':str(c),'q':str(Qpair),'axis_input_zero':True})

# Scaling is recomputed on actual tilted functions and derivatives.
U=actual(s.Integer(1),s.Integer(1),s.Integer(1),s.Rational(1,2));Q=transform(s.Integer(1),s.Integer(1),s.Integer(1),s.Rational(1,2))
for lam in [s.Rational(1,2),s.Integer(2)]:
 C=2-s.I
 scaled=transform(C,s.Integer(1)/lam**2,s.Integer(1)/lam**2,s.Rational(1,2))
 expected=C*lam*Q.subs({r:r/lam,xi:lam*xi},simultaneous=True)
 eq(f'actual partial Fourier scaling lambda={lam}',scaled,expected)
 eq(f'actual first radial derivative scaling lambda={lam}',s.diff(scaled,r),C*s.diff(Q,r).subs({r:r/lam,xi:lam*xi},simultaneous=True))
 eq(f'actual second radial derivative scaling lambda={lam}',s.diff(scaled,r,2),C/lam*s.diff(Q,r,2).subs({r:r/lam,xi:lam*xi},simultaneous=True))

# Counterexamples test actual functions, not relabelled free budgets.
axisq=s.diff(Q,r).subs({r:0,xi:1})
different('joint Schwartz alone does not imply transformed axis derivative zero',axisq,0,'tilted Gaussian has a nonzero actual U_r(0,z)')
different('wrong negative-exponent translation phase',Q.subs({r:1,xi:s.Rational(1,4)}),Q.subs({r:1,xi:s.Rational(-1,4)}),'translation by c*r gives exp(-2pi i c*r*xi)')
different('drop chain-rule correction at fixed z',val(s.diff(U,r)),val(actual(-2*r,s.Integer(1),s.Integer(1),s.Rational(1,2))),'partial radial derivative holds z fixed, not z-c*r fixed')
different('omit 2pi in axial multiplier',val(2*s.pi*s.I*xi*Q),val(s.I*xi*Q),'native frequency is xi and angular wave number is 2pi xi')
different('wrong axial second-derivative sign',val(-(2*s.pi*xi)**2*Q),val((2*s.pi*xi)**2*Q),'source multiplier is negative omega squared')
different('omit 3U_r/r from the source',val(s.diff(Q,r,2)+3*s.diff(Q,r)/r-(2*s.pi*xi)**2*Q),val(s.diff(Q,r,2)-(2*s.pi*xi)**2*Q),'same actual source consumer')
different('use coefficient one instead of three',val(3*s.diff(Q,r)/r),val(s.diff(Q,r)/r),'axisymmetric operator coefficient is three')
different('delete zero frequency',Q.subs({r:0,xi:0}),0,'the native Fourier value at zero is not discarded')
different('use a different radial field',Q.subs({r:1,xi:0}),Q.subs({r:0,xi:0}),'q and rows must come from the same U')
g=s.exp(-r*r-z*z)
classical=(s.diff(g,r,2)+3*s.diff(g,r)/r+s.diff(g,z,2))
axis_classical=s.limit(classical,r,0)
axis_total=(s.diff(g,r,2)+s.diff(g,z,2)).subs(r,0)
different('replace classical axis limit by total-division zero',axis_classical.subs(z,0),axis_total.subs(z,0),'3U_r/r has limit 3U_rr, not zero')

# Each axial row may be Schwartz while the joint uniform condition fails.
moving=s.exp(-r*r-(z-s.exp(r*r))**2)
movingq=s.sqrt(s.pi)*s.exp(-r*r-s.pi**2*xi*xi-2*s.pi*s.I*xi*s.exp(r*r))
eq('moving-centre diagonal weighted violation',s.simplify((z*z*moving).subs(z,s.exp(r*r))),s.exp(r*r))
realder=s.diff(s.sqrt(s.pi)*s.exp(-r*r-s.pi**2),r)
imagder=-4*s.pi*r*s.exp(r*r)*s.sqrt(s.pi)*s.exp(-r*r-s.pi**2)
modsq=s.simplify(realder**2+imagder**2)
eq('moving-centre actual source change of variable',moving.subs(z,t+s.exp(r*r)),s.exp(-r*r-t*t))
actual_dq=s.diff(movingq,r).subs(xi,1)
eq('moving-centre actual Fourier derivative squared norm',actual_dq*s.conjugate(actual_dq),modsq)
different('rowwise Schwartz is insufficient for radial derivative decay',s.limit(modsq,r,s.oo),s.Integer(0),'the actual q derivative squared tends to infinity at xi=1')
different('omit Fourier scaling Jacobian',Q.subs({r:1,xi:1}),2*Q.subs({r:1,xi:1}),'rescaling axial Lebesgue measure contributes lambda')

# Finite exact geometric envelope diagnostics, separately from identities/proof.
for rv in [s.Rational(-3,2),s.Integer(0),s.Rational(2,3),s.Integer(3)]:
 for zv in [s.Integer(-2),s.Integer(0),s.Rational(1,2)]:
  for k in range(4):
   slack=(1+max(abs(rv),abs(zv)))**(k+2)-abs(rv)**k*(1+abs(zv))**2
   assert slack>=0;geometry.append({'r':str(rv),'z':str(zv),'k':k,'exact_slack':str(slack)})
v=s.symbols('v',positive=True)
eq('explicit auxiliary envelope integral N=2',2*s.integrate((1+v)**(-2),(v,0,s.oo)),s.Integer(2))
out={'passed':True,'scope':'Internal exact finite coupled Gaussian-polynomial recomputation, not general proof, PDE or external peer review','reads_Lean_or_receipts':False,'exact_equalities':checks,'negative_controls':controls,'profiles':profiles,'geometric_diagnostics':geometry,'general_Schwartz_is_formal_target_not_inferred_from_profiles':True}
Path(arg.output).write_text(json.dumps(out,ensure_ascii=False,indent=2)+'\n',encoding='utf-8')
print(json.dumps({'passed':True,'exact_equalities':len(checks),'negative_controls':len(controls),'profiles':len(profiles),'geometric_diagnostics':len(geometry)}))
