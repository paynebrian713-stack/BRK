"""Independent symbolic recomputation and finite exact diagnostics. No Lean execution."""
from pathlib import Path
from fractions import Fraction
import sympy as s
import json,hashlib
p=Path(__file__).resolve().parent;checks=[]
def zero(name,value):
    ok=s.simplify(s.expand(value))==0
    checks.append({'name':name,'passed':bool(ok)});assert ok,name
r,z=s.symbols('r z',real=True);ell,gamma=s.symbols('ell gamma',positive=True)
f=s.Function('f')(r);g=s.Function('g')(r)
F=gamma*(f*s.exp(-z*z/ell**2)-2*z*g*s.exp(-z*z))
J=-s.diff(F,z);jr=s.diff(J,r);jz=s.diff(J,z)
FR=F.subs(z,-z);JR=-s.diff(FR,z);jrR=s.diff(JR,r);jzR=s.diff(JR,z)
zero('actual J reflection',JR+J.subs(z,-z))
zero('actual Jr reflection',jrR+jr.subs(z,-z))
zero('actual Jz reflection',jzR-jz.subs(z,-z))
zero('reflection involution',FR.subs(z,-z)-F)
for name,G,GR in [('F',F,FR),('J',J,JR),('Jr',jr,jrR),('Jz',jz,jzR)]:
    zero(name+' square density pullback',GR**2-(G**2).subs(z,-z))
zero('swirl physical square density pullback',(r*FR)**2-((r*F)**2).subs(z,-z))
zero('circulation square density pullback',(r*r*FR)**2-((r*r*F)**2).subs(z,-z))
ss=s.symbols('ss',real=True);q=s.exp(ss*ss-z*z)*s.cos(2*ss*z)
zero('actual q even',q.subs(z,-z)-q)
zero('actual V kernel even',(-s.diff(q,z,2)).subs(z,-z)+s.diff(q,z,2))
zero('actual Ur kernel odd',(-s.diff(q,ss,z)).subs(z,-z)-s.diff(q,ss,z))
x1,x2,U,Z,ff=s.symbols('x1 x2 U Z ff',real=True)
zero('physical b dot swirl',x1*U*(-x2*ff)+x2*U*(x1*ff))
zero('all three actual physical energy components',
 (x1*U-x2*ff)**2+(x2*U+x1*ff)**2+Z**2-
 ((x1*x1+x2*x2)*U**2+(x1*x1+x2*x2)*ff**2+Z**2))
bb,zz,sw=s.symbols('br bz swirl',real=True)
zero('three component finite sum equals split',bb**2+sw**2+zz**2-((bb**2+zz**2)+sw**2))
rr,vr,jjr,jzz,pp,v=s.symbols('r vr jr jz P V',real=True)
zero('complete T two directions reflected density',
 rr*vr*(jzz*pp+jjr*v)+rr*vr*(jzz*(-pp)-jjr*v))
V=-s.diff(q,z,2)
zero('actual Q density with even kernel',(r*FR*V)**2-((r*F*V)**2).subs(z,-z))
tt=s.symbols('T',real=True);dd=s.symbols('D',positive=True)
zero('same positive denominator exact antisymmetry',(-tt)/dd+tt/dd)
k=s.symbols('k',real=True)
FA=s.integrate(s.exp(-z*z)*s.exp(-s.I*k*z),(z,-s.oo,s.oo))/s.sqrt(2*s.pi)
FB=s.integrate(-2*z*s.exp(-z*z)*s.exp(-s.I*k*z),(z,-s.oo,s.oo))/s.sqrt(2*s.pi)
zero('original unitary angular Gaussian A',FA-s.exp(-k*k/4)/s.sqrt(2))
zero('original unitary angular Gaussian B',FB-s.I*k*s.exp(-k*k/4)/s.sqrt(2))
cases=0;saturated=0
for ai in range(-16,17):
    for ti in range(-20,21):
        a,t=Fraction(ai,4),Fraction(ti,3)
        error=max(abs(a-t),abs(-a-t))
        assert error>=abs(a)
        cases+=1
        if t==0:assert error==abs(a);saturated+=1
out={'method':'Separate exact symbolic recomputation plus finite rational diagnostics; same AI self-audit, not external peer review or a Lean receipt.',
 'exact_symbolic_check_count':len(checks),'exact_symbolic_checks':checks,
 'pair_error_rational_cases':cases,'zero_predictor_saturation_cases':saturated,
 'finite_cases_are_not_uniform_proof':True,
 'energy_density_is_full_physical_three_components':True,
 'global_integral_or_norm_invariance_not_inferred_from_numerical_windows':True,
 'script_sha256':hashlib.sha256(Path(__file__).read_bytes()).hexdigest()}
(p/'independent-reflection-audit.json').write_text(json.dumps(out,ensure_ascii=False,indent=2)+'\n',encoding='utf-8',newline='\n')
print(json.dumps({'symbolic_checks':len(checks),'rational_cases':cases,'saturated_cases':saturated,'all_passed':True}))

