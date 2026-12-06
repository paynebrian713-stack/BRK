"""Internal exact Gaussian/Fourier recomputation, independent of Lean sources/receipts.
Uses an existing SymPy installation. Numerical radius checks are labeled diagnostics.
"""
import argparse,json
from pathlib import Path
import sympy as s

ap=argparse.ArgumentParser();ap.add_argument('--output',default='independent-audit.json');args=ap.parse_args()
r,z,xi,k=s.symbols('r z xi k',real=True)
checks=[];controls=[];cases=[];points=[]
def eq(label,a,b):
 d=s.simplify(s.expand(a-b));assert d==0,(label,d);checks.append({'label':label,'residual':str(d)})
def differs(label,a,b,meaning):
 d=s.simplify(a-b);assert d.is_zero is False,(label,d)
 controls.append({'label':label,'actual_minus_wrong':str(d),'meaning':meaning})
def moment(n,decay,half=False):
 if not half and n%2:return s.Integer(0)
 return s.gamma(s.Rational(n+1,2))/(2*decay**s.Rational(n+1,2))*(1 if half else 2)
def integ1(poly,var,decay,half=False,weight=0):
 return s.simplify(sum(c*moment(n+weight,decay,half) for (n,),c in s.Poly(s.expand(poly),var).terms()))
def integ2(poly,y,ar,by):
 return s.simplify(sum(c*moment(n+1,ar,True)*moment(m,by) for (n,m),c in s.Poly(s.expand(poly),r,y).terms()))
def nsq(poly):return s.expand(poly*s.conjugate(poly))
def derivative_poly(poly,var,alpha):return s.expand(s.diff(poly,var)-2*alpha*var*poly)
def ft_poly(poly,beta):
 base=s.sqrt(s.pi/beta)*s.exp(-s.pi**2*xi**2/beta)
 out=sum(c*(s.I/(2*s.pi))**n*s.diff(base,xi,n) for (n,),c in s.Poly(poly,z).terms())
 return s.simplify(s.expand(out/s.exp(-s.pi**2*xi**2/beta)))
def radial(P,alpha):
 p=derivative_poly(P,r,alpha);a=derivative_poly(p,r,alpha)
 assert p.subs(r,0)==0
 g=s.cancel(p/r)
 return p,a,g,s.expand(a+3*g)
def physical(P,D,alpha,beta):
 p,a,g,b=radial(P,alpha)
 dz=derivative_poly(D,z,beta);dzz=derivative_poly(dz,z,beta)
 h=s.expand(b*D+P*dzz)
 hp=integ2(nsq(h),z,2*alpha,2*beta)
 zh=ft_poly(D,beta)
 hs=s.expand((b-(2*s.pi*xi)**2*P)*zh)
 spec=integ2(nsq(hs),xi,2*alpha,2*s.pi**2/beta)
 vz=integ1(nsq(dz),z,2*beta)
 return {'HP':hp,'HS':spec,'Vz':vz,'R':P,'alpha':alpha,'Zh':zh,'Hpoly':h,'Hspecpoly':hs}

# Direct evaluation of the defining Fourier integral for one Gaussian.
gauss=s.integrate(s.exp(-z*z)*s.exp(-2*s.pi*s.I*xi*z),(z,-s.oo,s.oo))
eq('actual defining Gaussian Fourier integral',gauss,s.sqrt(s.pi)*s.exp(-s.pi**2*xi**2))
profiles=[('real Gaussian',s.Integer(1),s.Integer(1),s.Integer(1),s.Integer(1)),
 ('complex axial polynomial',1+r*r,1+s.I*z+z*z,s.Rational(2,3),s.Rational(3,2)),
 ('zero axis',r*r,z+s.I*(1-z*z),s.Rational(3,2),s.Rational(2,3)),
 ('non-even radial Schwartz',1+r**3,1+s.I*z*z,s.Rational(5,4),s.Rational(4,5))]
for name,P,D,alpha,beta in profiles:
 out=physical(P,D,alpha,beta)
 zh=out['Zh'];dz=derivative_poly(D,z,beta);dzz=derivative_poly(dz,z,beta)
 eq(name+' exact first derivative Fourier multiplier',ft_poly(dz,beta),2*s.pi*s.I*xi*zh)
 eq(name+' exact second derivative Fourier multiplier',ft_poly(dzz,beta),-(2*s.pi*xi)**2*zh)
 eq(name+' axial Plancherel',integ1(nsq(D),z,2*beta),integ1(nsq(zh),xi,2*s.pi**2/beta))
 eq(name+' derivative Plancherel',out['Vz'],integ1(nsq(2*s.pi*xi*zh),xi,2*s.pi**2/beta))
 eq(name+' physical product partial Fourier isometry',out['HP'],out['HS'])
 assert out['HP'].is_positive
 for x in [s.Integer(0),s.Rational(1,7),s.Rational(1,2),s.Integer(1),s.Rational(3,2),s.Integer(2),s.Integer(5)]:
  value=s.simplify(nsq(P).subs(r,x)*s.exp(-2*alpha*x*x)*out['Vz'])
  slack=s.N(out['HP']-3*value,80)
  assert slack>=0
  points.append({'profile':name,'r':str(x),'squared_slack_80digit':str(slack)})
 cases.append({'profile':name,'physical_source_square':str(out['HP']),'spectral_source_square':str(out['HS']),'axial_derivative_square':str(out['Vz'])})

# Physical (r,z) rescaling has three measure dimensions, hence square budget factor |c|^2/lambda.
P,D,alpha,beta=profiles[1][1:]
baseline=physical(P,D,alpha,beta)
for lam in [s.Rational(1,2),s.Integer(2),s.Rational(3,2)]:
 scaled=physical(P.subs(r,r/lam),(2-s.I)*D.subs(z,z/lam),alpha/lam**2,beta/lam**2)
 eq(f'actual physical source scaling lambda={lam}',scaled['HP'],5*baseline['HP']/lam)
 eq(f'actual spectral source scaling lambda={lam}',scaled['HS'],5*baseline['HS']/lam)
 for x in [s.Integer(0),s.Integer(1)]:
  lv=s.simplify(nsq(scaled['R']).subs(r,lam*x)*s.exp(-2*scaled['alpha']*(lam*x)**2)*scaled['Vz'])
  rv=s.simplify(5/lam*nsq(P).subs(r,x)*s.exp(-2*alpha*x*x)*baseline['Vz'])
  eq(f'actual slice scaling lambda={lam} r={x}',lv,rv)

# Native xi and unitary angular k conventions, including the amplitude and Jacobian.
for beta in [s.Rational(1,2),s.Integer(1),s.Rational(3,2)]:
 normZ=integ1(s.Integer(1),z,2*beta)
 native_amp=s.sqrt(s.pi/beta)
 angular_amp=native_amp/s.sqrt(2*s.pi)
 angular_square=integ1(angular_amp**2,k,1/(2*beta))
 eq(f'unitary angular normalization beta={beta}',angular_square,normZ)
 eq(f'native to angular amplitude beta={beta}',native_amp/s.sqrt(2*s.pi),1/s.sqrt(2*beta))

g=physical(s.Integer(1),s.Integer(1),s.Integer(1),s.Integer(1))
hat1=s.sqrt(s.pi)*s.exp(-s.pi*s.pi)
differs('omit 2pi in the frequency multiplier',2*s.pi*hat1,hat1,'the actual derivative multiplier has angular wave number 2pi xi')
differs('omit imaginary derivative factor',2*s.pi*s.I*hat1,2*s.pi*hat1,'pointwise derivative Fourier identity includes I even though its norm is one')
differs('wrong derivative Fourier sign',2*s.pi*s.I*hat1,-2*s.pi*s.I*hat1,'the negative-exponent Fourier convention gives positive I for transforming a derivative')
differs('wrong second derivative sign',-4*s.pi**2*hat1,4*s.pi**2*hat1,'the axial Laplacian contributes minus the angular wave number squared')
differs('omit angular amplitude/Jacobian compensation',2*s.pi*s.sqrt(s.pi/2),s.sqrt(s.pi/2),'substitution k=2pi xi alone is not unitary in dk')
differs('insert a physical angular factor',g['HP'],2*s.pi*g['HP'],'physical target is r dr dz with no additional 2pi')
differs('require total-division operator link at the axis',-8*s.sqrt(s.pi),-2*s.sqrt(s.pi),'for radial exp(-r^2) at xi=0, classical L at r=0 differs from total division by 6 sqrt(pi)')
differs('delete zero Fourier mode',s.sqrt(s.pi),0,'the derivative multiplier vanishes at zero while the Gaussian Fourier value does not')
differs('drop the actual operator identification',g['Vz'],0,'U is a Gaussian and H=0: the claimed budget fails when H is no longer tied to L of the actual Fourier section')
differs('drop actual U Fourier identification',g['Vz'],0,'q=0 and H=0 obey the remaining identities, but a nonzero Gaussian U has a positive derivative slice')
imag=physical(s.Integer(1),s.I,s.Integer(1),s.Integer(1))
differs('discard pure imaginary physical field',imag['HP'],0,'the complex physical norm retains the imaginary component')
unweighted=integ1(nsq(g['Hpoly'].subs(z,0)),r,2,half=True)
weighted=integ1(nsq(g['Hpoly'].subs(z,0)),r,2,half=True,weight=1)
differs('replace radial r dr by dr at a physical slice',weighted,unweighted,'the radial measure has an explicit r weight')
beta2=physical(s.Integer(1),s.Integer(1),s.Integer(1),s.Integer(2))
actual_u_square=integ1(s.Integer(1),z,s.Integer(4))
differs('replace actual derivative consumer by U',beta2['Vz'],actual_u_square,'for exp(-2 z^2) the actual U_z squared norm differs from the actual U squared norm; no freely renamed budget is used')
differs('exchange sup and integral as equality',s.Integer(2),s.Integer(1),'the two-by-two array [[1,0],[0,1]] has integral of rowwise sup 2 and sup of row integrals 1; this is a finite logic control, not a PDE counterexample')
differs('use a one-dimensional scale factor for the physical source',5*baseline['HP']/2,5*baseline['HP']/4,'under joint coordinate dilation lambda=2 the physical square scales by |c|^2/lambda, not |c|^2/lambda^2')

report={'status':'passed','kind':'internal independent exact Gaussian/Fourier calculations with separately labeled numerical point diagnostics','reads_candidate_or_receipts':False,
 'exact_equalities':len(checks),'specific_error_controls':len(controls),'profile_cases':len(cases),'numerical_point_diagnostics':len(points),
 'checks':checks,'error_controls':controls,'cases':cases,'point_diagnostics':points,
 'not_certified':['original U interface coverage','whole original P02','full original minimax combination','new optimality or originality','external peer review','PDE/NS']}
Path(args.output).write_text(json.dumps(report,ensure_ascii=False,indent=2)+'\n',encoding='utf-8')
print(json.dumps({k:report[k] for k in ['status','exact_equalities','specific_error_controls','profile_cases','numerical_point_diagnostics']}))
