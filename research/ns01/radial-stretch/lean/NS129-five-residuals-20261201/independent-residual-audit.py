"""Separately written exact algebra checks; no Lean execution or peer-review claim."""
from pathlib import Path
import json
import sympy as S
r,z=S.symbols('r z',real=True);d,gamma=S.symbols('d gamma',positive=True);sigma=S.symbols('sigma',real=True)
f=S.Function('f')(r);g=S.Function('g')(r);Al=S.Function('Al')(z);B=S.Function('B')(z);H=S.Function('H')(z);V=S.Function('V')(r,z)
F=gamma*(f*Al+sigma*g*B);j=S.diff(-S.diff(F,z),r).subs(S.diff(B,z),-H);h=r*F*V
e=S.diff(g,r)+r*f
terms=[-S.diff(f,r)*S.diff(Al,z),sigma*e*H,sigma*r*f*Al*(V-H),sigma*r*f*(Al-1)*H,r*g*B*V]
def zero(x):return S.simplify(S.expand(x))==0
checks={'fifth_term_has_no_sigma':zero((j+sigma*h)/gamma-sum(terms)-(sigma**2-1)*r*g*B*V)}
for sign in [-1,1]:checks[f'actual_mixed_derivative_residual_sigma_{sign}']=zero(((j+sigma*h)/gamma-sum(terms)).subs(sigma,sign))
chi=S.Function('chi')(r);fr=chi/(r*r+d*d);gr=-chi*S.log(r*r+d*d)/2
checks['actual_cutoff_defect']=zero(S.diff(gr,r)+r*fr+S.diff(chi,r)*S.log(r*r+d*d)/2)
A=S.exp(-z*z);Bg=-2*z*A;Hg=(2-4*z*z)*A;ell=d**(-4);As=S.exp(-(z/ell)**2)
checks['A_derivative_B']=zero(S.diff(A,z)-Bg)
checks['B_derivative_negative_H']=zero(S.diff(Bg,z)+Hg)
checks['actual_scaled_derivative']=zero(S.diff(As,z)-d**4*Bg.subs(z,d**4*z))
checks['first_envelope_pair_cancels']=zero(d**2*d**(-2)-1)
checks['first_squared_pair_scaling']=zero(d**4*d**(-4)-1)
checks['fourth_squared_radial_scaling']=zero((d**8)**2-d**16)
checks['scaled_remainder_coefficient']=zero(ell**(-2)-d**8)
vstar=S.exp(S.Rational(1,4)-z*z)*(2+4*(S.Rational(1,4)+z*z))
dstar=S.Rational(1,2)*S.exp(S.Rational(1,4)-z*z)*(12+48*(S.Rational(1,4)+z*z)+16*(S.Rational(1,4)+z*z)**2)
checks['Vstar_polynomial_coefficients']=zero(vstar-S.exp(S.Rational(1,4))*S.exp(-z*z)*(3+4*z*z))
checks['Dstar_polynomial_coefficients']=zero(dstar-S.exp(S.Rational(1,4))*S.exp(-z*z)*(S.Rational(25,2)+28*z*z+8*z**4))
t=S.symbols('t0:5',real=True)
checks['factor_five_exact_square_identity']=zero(5*sum(x*x for x in t)-sum(t)**2-sum((t[i]-t[k])**2 for i in range(5) for k in range(i+1,5)))
checks['physical_radial_r3_integral']=S.integrate(r**3,(r,0,S.Rational(1,2)))==S.Rational(1,64)
checks['physical_annulus_radial_integral']=S.integrate(r,(r,S.Rational(1,4),S.Rational(1,2)))==S.Rational(3,32)
checks['physical_radial_r_integral']=S.integrate(r,(r,0,S.Rational(1,2)))==S.Rational(1,8)
assert all(checks.values()),checks
out={'method':'exact symbolic algebra, written separately from proof source','sympy_version':S.__version__,'all_passed':True,'checks':checks,'limits':'Finite algebra does not certify the angular integral, all analytic hypotheses, MemLp, uniform C_R, or any NS evolution.'}
Path(__file__).with_suffix('.json').write_text(json.dumps(out,ensure_ascii=False,indent=2)+'\n',encoding='utf-8')
print(json.dumps({'all_passed':True,'checks':len(checks)}))
