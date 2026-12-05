"""Independent exact algebra and diagnostic corners, not physical witnesses or Lean."""
import json,os
from pathlib import Path
ROOT=Path(__file__).resolve().parent
if os.name=='nt' and not str(ROOT).startswith('\\\\?\\'):ROOT=Path('\\\\?\\'+str(ROOT))
def dump(name,value):(ROOT/name).write_bytes((json.dumps(value,ensure_ascii=False,indent=2)+'\n').encode())
import itertools
import sympy as s
m,c0,ep,O,t,W,K=s.symbols('m c0 eps O t W K',positive=True)
Cj,Z,Cs,S0=s.symbols('Cj Z Cs S0',nonnegative=True)
S,L=s.symbols('S L',positive=True)
g=c0*ep;den=ep*g*O*W*s.sqrt(S);alpha=c0*m/(2*O*W);sharp=alpha/s.sqrt(3)
ids=[]
def eq(name,a,b):
    assert s.simplify(s.expand(a-b))==0,name
    ids.append(name)
eq('gamma/epsilon calibration',g/ep,c0)
eq('actual denominator epsilon scaling',ep*(g*t+g*Z)*O,c0*ep**2*(t+Z)*O)
eq('squared j upper bound slack',g**2*(m+Cj)*S-g**2*(m*S+Cj),g**2*Cj*(S-1))
eq('absorbing Jz into sqrt S slack',g*Z*s.sqrt(S)-g*Z,g*Z*(s.sqrt(S)-1))
eq('common actual denominator cap',ep*(g*s.sqrt(m+Cj)*s.sqrt(S)+g*Z*s.sqrt(S))*O,ep*g*O*(s.sqrt(m+Cj)+Z)*s.sqrt(S))
eq('calibrated normalized lower bound',g**2*m*S/(2*den),alpha*s.sqrt(S))
eq('cross-multiplied normalization',alpha*s.sqrt(S)*den,g**2*m*S/2)
eq('exact original coefficient',sharp,c0*m/(2*s.sqrt(3)*O*W))
eq('root conversion at L=3S',sharp*s.sqrt(3*S),alpha*s.sqrt(S))
eq('root conversion squared slack',3*S-L,3*(S-L/3))
eq('S definition first threshold slack',s.Rational(2,3)*(s.Rational(3,2)*(S0+Cs))-Cs,S0)
eq('S definition second threshold slack',s.Rational(2,3)*(3*Cs)-Cs,(3*Cs)/3)
eq('uniform K selection Lambda exponent',s.Rational(3,2)*(s.Rational(2,3)*s.log(K)-Cs),s.log(K)-s.Rational(3,2)*Cs)
eq('delta cubic scale',s.exp(-S)**3*s.exp(s.Rational(3,2)*S)**2,1)
for sigma in [1,-1]:
    target=sigma*g**2*m*S/2
    eq('signed full T normalization '+str(sigma),sigma*target/(ep*g*O*W*s.sqrt(S)),alpha*s.sqrt(S))
    eq('absolute full T normalization '+str(sigma),abs(target)/(ep*g*O*W*s.sqrt(S)),alpha*s.sqrt(S))
neg={
 'reversing denominator comparison can invalidate lower bound':s.Rational(1,4)<s.Rational(1,2),
 'dropping epsilon in D loses epsilon-uniformity':s.Rational(1,10)*alpha<alpha,
 'gamma zero gives zero denominator':s.simplify(den.subs(c0,0))==0,
 'O zero gives zero denominator':s.simplify(den.subs(O,0))==0,
 'S below one invalidates absorbing Jz':s.sqrt(s.Rational(1,4))<1,
 'dropping Cj underestimates j at S=1':s.sqrt(1+3)>s.sqrt(1),
 'dropping Jz underestimates actual D':1+4>1,
 'missing sqrt3 overstates conversion at L=3S':s.sqrt(3)>1,
 'norm is not squared norm':s.sqrt(4)<4,
 'omitting sigma fails negative branch':-s.Rational(1,2)<s.Rational(1,2)
}
assert all(bool(v) for v in neg.values())
counterexamples={
 'denominator direction':{'T':'1/2','D':'2','comparison_D':'1','actual_ratio':'1/4','incorrect_claim':'1/2'},
 'missing epsilon':{'eps':'1/10','gamma':'1/10','T':'1/200','wrong_D_without_eps':'1/10','actual_wrong_ratio':'1/20','uniform_claim':'1/2'},
 'gamma zero':{'gamma':'0','D':'0','issue':'positive denominator is lost'},
 'O zero':{'O':'0','D':'0','issue':'positive denominator is lost'},
 'S below one':{'S':'1/4','m':'1','gamma':'1','j':'1/2','Jz':'1','D':'3/2','claimed_cap':'1'},
 'missing Cj':{'S':'1','m':'1','Cj':'3','j':'2','Jz':'0','D':'2','claimed_cap':'1'},
 'missing Jz':{'S':'1','j':'1','Jz':'4','D':'5','claimed_cap':'1'},
 'missing sqrt3':{'S':'1','logK':'3','T':'1/2','D':'1','actual_ratio':'1/2','wrong_claim':'sqrt(3)/2'},
 'norm versus squared norm':{'squared_norm':'4','norm':'2','incorrect_norm_lower_bound':'4'},
 'missing sigma':{'sigma':'-1','T':'-1/2','D':'1','actual_unsigned_ratio':'-1/2','signed_lower_bound':'1/2'}
}
assert s.Rational(1,2)/2<s.Rational(1,2)/1
assert (s.Rational(1,10)**2/2)/s.Rational(1,10)<s.Rational(1,2)
assert s.Rational(1,2)+1>(s.sqrt(1)+1)*s.sqrt(s.Rational(1,4))
assert s.sqrt(1+3)>s.sqrt(1) and 1+4>1
assert s.Rational(1,2)<s.sqrt(3)/2
cases=0
for mv,cj,zv,c0v,ov,epsv,sv,lv,sigma in itertools.product([1,3],[0,2],[0,4],[s.Rational(1,8),s.Rational(1,2)],[s.Rational(1,5),3],[1,s.Rational(1,2**40)],[1,9],[1,3],[1,-1]):
    gv=c0v*epsv;Lval=lv*sv
    jv=gv*s.sqrt(mv*sv+cj);jzv=gv*zv
    D=epsv*(jv+jzv)*ov;B=s.sqrt(mv+cj)+zv
    Tv=sigma*gv**2*mv*sv/2;cv=c0v*mv/(2*s.sqrt(3)*ov*B)
    residuals=[D,epsv*gv*ov*B*s.sqrt(sv)-D,sigma*Tv/D-cv*s.sqrt(Lval)]
    assert s.N(residuals[0],80)>0
    for q in residuals[1:]:
        assert s.simplify(q)==0 or s.N(q,80)>=0,(mv,cj,zv,c0v,ov,epsv,sv,lv,sigma,q)
    cases+=1
out={'passed':True,'exact_identity_count':len(ids),'identities':ids,'negative_controls':{k:bool(v) for k,v in neg.items()},'diagnostic_corner_cases':cases,
 'negative_control_cases':counterexamples,
 'epsilon_values':['1','2^-40'],'diagnostic_scope':'Finite scalar corners saturating the j/Jz and T budgets, both sigma branches, S=1 or 9 and logK=S or 3S. Does not assert these scalars arise from a common physical witness and does not prove the universal theorem.',
 'sympy_version':s.__version__,'scope':'Original coefficient, epsilon cancellation, denominator comparison direction, root conversion and uniform thresholds. No external peer review, originality or NS claim.'}
dump('independent-audit.json',out);print(json.dumps({k:v for k,v in out.items() if k not in ['identities','negative_controls']}))
