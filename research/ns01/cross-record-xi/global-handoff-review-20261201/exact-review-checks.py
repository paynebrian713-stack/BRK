"""Exact diagnostics for the review's finite calculations; no Lean and no NS simulation."""
from fractions import Fraction as Q
from pathlib import Path
import hashlib,json
import sympy as s
checks=[]
def check(name,condition):
    assert condition,name
    checks.append({"name":name,"passed":True})
check("two clipping coefficients consume 1/24",Q(1,48)+Q(1,48)==Q(1,24))
check("remaining budget for the unchanged 1/12 target",Q(1,12)-Q(1,24)==Q(1,24))
check("same-query necessary lower share",Q(1,3)-Q(1,12)==Q(1,4))
lam=s.symbols("lam",real=True)
check("complementary near-pair weight remains one",s.expand((1-lam)+lam)==1)
check("two full near-pair reads would count twice",1+1==2)
x=s.symbols("x",positive=True)
check("shrinking adjacent windows have positive overlap",s.simplify((1-x/4)-(1-x/2))==x/4)
check("each window still ends strictly below its limiting time",s.simplify(1-(1-x/4))==x/4)
allowed=[{0},{1}]
check("each hidden history has an allowed action",all(bool(a) for a in allowed))
check("one identical prefix need not admit a common action",not set.intersection(*allowed))
check("signed subset need not retain lower share",sum([Q(1),-Q(1,2)])>0 and sum([-Q(1,2)])<0)
D=s.diag(1,-1);U=s.Matrix([[1,-1],[1,1]])/s.sqrt(2)
E=lambda A:s.diag(A[0,0],A[1,1])
alpha=lambda A:s.simplify(U*A*U.T)
check("finite-dimensional example has unitary evolution",s.simplify(U*U.T)==s.eye(2))
check("one-step compressed query vanishes",E(alpha(D))==s.zeros(2))
left=s.simplify(E(alpha(alpha(D)))-E(alpha(E(alpha(D)))))
right=s.simplify(E(alpha(alpha(D)-E(alpha(D)))))
check("typed closure defect identity in the example",left==right)
check("the example's closure defect has norm one",left==-D)
out={"method":"Exact rational and symbolic diagnostics written in the same AI review; not external peer review or a Lean receipt.","check_count":len(checks),"checks":checks,"scope":"Finite identities and counterexamples to generic logical implications only. They are not NS trajectories or counterexamples to the actual NS estimates.","script_sha256":hashlib.sha256(Path(__file__).read_bytes()).hexdigest(),"lean_executed":False}
Path(__file__).with_suffix(".json").write_text(json.dumps(out,ensure_ascii=False,indent=2)+"\n",encoding="utf-8",newline="\n")
print(json.dumps({"check_count":len(checks),"all_passed":True}))

