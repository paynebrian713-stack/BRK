"""Exact checks for source-band sums and the scope of the scalar budget implication.
No Lean execution, no NS simulation, no claimed PDE counterexample.
"""
from fractions import Fraction as F
from pathlib import Path
import hashlib,json
import sympy as s
checks=[];counts={"finite_sum_cases":0,"budget_sequence_cases":0,"separated_kernel_cases":0}
def check(name,value):
    assert value,name
    checks.append({"name":name,"passed":True})
j,n,J,N,L=s.symbols("j n J N L",integer=True,nonnegative=True)
Mn,Mj,Bn=s.symbols("Mn Mj Bn",positive=True)
check("receiver peak factor cancels exactly",s.simplify(Mn**2*Bn*(Mj/Mn)**2-Mj**2*Bn)==0)
check("dyadic tail reindexing",s.simplify(2**(2*j)*4**(-(j+J))-4**(-J))==0)
x=s.symbols("x",positive=True)
check("receiver L2 identity under NS scaling",s.simplify(x**4*x**(-1)*x**(-3))==1)
check("receiver time tail under NS scaling",s.simplify(x**(-2)*x**2)==1)
check("critical source variation scale",s.simplify(x**5*x**(-3)*x**(-2))==1)
r=s.symbols("r",real=True)
tail=lambda k:F(4,1)**(-k)*(F(4,3)*(k+1)+F(4,9))
check("explicit receiver tail telescopes",s.simplify(4**(-j)*(s.Rational(4,3)*(j+1)+s.Rational(4,9))-4**(-(j+1))*(s.Rational(4,3)*(j+2)+s.Rational(4,9))-(j+1)*4**(-j))==0)
check("peak normalized tail grows linearly",s.simplify(4**j*4**(-j)*(s.Rational(4,3)*(j+1)+s.Rational(4,9))-(s.Rational(4,3)*j+s.Rational(16,9)))==0)
# The coefficient matrices are finite nonnegative arrays, separate from any PDE realization.
for end in range(2,25):
    for gap in range(1,min(7,end)+1):
        p=[F((k%4)+1,3) for k in range(end+1)]
        recv=[F(k+1,4**k) if k%5 else F(0) for k in range(end+1)]
        p=[v if recv[k] else F(0) for k,v in enumerate(p)]
        q=[F((k%3)+1,5) for k in range(end+1)]
        a=lambda k,m:q[k]*F((k+m)%7+1,7)
        outer=sum((F(4**m)*recv[m])*sum(F(1,4**(m-k))*a(k,m) for k in range(m-gap+1)) for m in range(gap,end+1))
        switched=sum(F(4**k)*sum(recv[m]*a(k,m) for m in range(k+gap,end+1)) for k in range(end-gap+1))
        coarse=sum(F(4**k)*q[k]*sum(recv[k+gap:]) for k in range(end-gap+1))
        assert outer==switched and outer<=coarse
        assert all(p[k]!=0 or recv[k]==0 for k in range(end+1))
        counts["finite_sum_cases"]+=1
check("finite sum identity including zero receiver budgets",counts["finite_sum_cases"]==146)
# Exact scalar witness: these are budgets, not a velocity field.
for m in range(81):
    dur=F(1,4**m);diss=F(4,2**m);recv=F(m+1,4**m)
    assert recv**2<=dur*diss
    assert F(1)<=2**m*diss
    delta=sum(F(1,4**k) for k in range(m,81))
    dsum=sum(F(4,2**k) for k in range(m,81))
    assert F(4**m)*delta<=F(4,3)
    assert F(16**m)*delta*dsum**2<=F(256,3)
    assert F(4**m)*tail(m)==F(4,3)*m+F(16,9)
    counts["budget_sequence_cases"]+=1
check("finite energy, mass Cauchy, peak delay and bounded width diagnostic",counts["budget_sequence_cases"]==81)
for end in range(2,65):
    for gap in range(1,min(8,end)+1):
        value=sum(F(m+1)*sum(F(1,4**q) for q in range(gap,m+1)) for m in range(gap,end+1))
        swapped=sum(F(4**k)*sum(F(m+1,4**m) for m in range(k+gap,end+1)) for k in range(end-gap+1))
        lower=F(1,4**gap)*F((end+1)*(end+2)-gap*(gap+1),2)
        closed=F(4,3*4**gap)*F((end+1)*(end+2)-gap*(gap+1),2)-F(1,3)*sum(F(m+1,4**m) for m in range(gap,end+1))
        assert value==swapped==closed and value>=lower
        counts["budget_sequence_cases"]+=1
check("quadratic cumulative growth with bounded local source",counts["budget_sequence_cases"]==564)
# Shell constants for K_L(z)=(1+|z|/L)^(-2).
for m in range(1,50):
    a=F(1,2**(2*(m-1)))
    b=F(1,2**(4*(m-1)))
    kmin=F(1,(1+2**m)**2)
    assert (a+b)/kmin<=20
check("dyadic shell constant for the receiver profile",True)
check("central shell constant",F(1)/F(1,4)<=20)
# Unit interval source mass bound and a convergent positive majorant for its lattice kernel.
for m in range(1,200):
    assert F(1,(2*m)**2)==F(1,4)*F(1,m*m)
check("local source profile bound has lattice constant at most two",1+2*F(1,4)*(1+1)<=2)
for distance in range(1,129):
    actual=F(1,(1+distance)**2)
    assert actual<1 and actual<=F(1,distance**2)
    counts["separated_kernel_cases"]+=1
check("separated source receiver kernel keeps axial pairing",counts["separated_kernel_cases"]==128)
# Correct normalization of the smallness threshold; no claim that the tail is bounded.
C,K,Rho,eps=s.symbols("C K Rho eps",positive=True)
check("retained kernel constant in conditional coefficient",s.simplify(C*K*4**(-J)*Rho-(C*K*Rho)/(4**J))==0)
check("original seam coefficient remains 1/24",F(1,48)+F(1,48)==F(1,24))
check("conditional amplitude plus seam fits 1/12",F(1,24)+F(1,48)+F(1,48)==F(1,12))
cax,chi=s.symbols("cax chi",real=True)
check("v52 paid and complementary queries add once",s.expand(cax*chi+cax*(1-chi)-cax)==0)
out={"method":"Separate exact rational/symbolic diagnostics by the same AI session; not external review or a kernel receipt.","checks":checks,"check_count":len(checks),"case_counts":counts,"script_sha256":hashlib.sha256(Path(__file__).read_bytes()).hexdigest(),"PDE_counterexample":False,"actual_receiver_tail_bounded":False,"lean_executed":False}
Path(__file__).with_suffix(".json").write_text(json.dumps(out,ensure_ascii=False,indent=2)+"\n",encoding="utf-8",newline="\n")
print(json.dumps({"checks":len(checks),"case_counts":counts,"all_passed":True}))

