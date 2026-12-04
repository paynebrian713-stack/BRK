from pathlib import Path
import json,os,argparse
ap=argparse.ArgumentParser();ap.add_argument('--output',type=Path);args=ap.parse_args()
import sympy as s
t,r,z,d,b,C0,gamma,sigma,f,g,S,Cs,L=s.symbols('t r z d b C0 gamma sigma f g S Cs L',real=True)
tp=s.symbols('t',positive=True);dp=s.symbols('d',positive=True);bp=s.symbols('b',positive=True)
checks=[]
def ck(label,x):
    y=s.simplify(s.expand_log(x,force=False))
    assert y==0,(label,y)
    checks.append({'check':label,'result':'exact-zero'})
P=lambda x:x*(s.log(x)**2-2*s.log(x)+2)
ck('P derivative',s.diff(P(tp),tp)-s.log(tp)**2)
Q=r*r+dp*dp
ck('regularized logarithmic primitive',s.diff(P(Q)/2,r)-r*s.log(Q)**2)
ck('rational primitive',s.diff(-1/(2*Q),r)-r/Q**2)
ck('original Lg endpoint',C0**2*P(bp**2)/8-C0**2*bp**2/2*(s.log(bp)**2-s.log(bp)+s.Rational(1,2)))
A=lambda x:s.exp(-x*x)
B=lambda x:-2*x*s.exp(-x*x)
H=lambda x:(2-4*x*x)*s.exp(-x*x)
Al=A(dp**4*z);Ad=dp**4*B(dp**4*z)
ck('actual A ell derivative',s.diff(Al,z)-Ad)
ck('actual B derivative',s.diff(B(z),z)+H(z))
F=gamma*(f*Al+sigma*g*B(z))
J=gamma*(-f*Ad+sigma*g*H(z))
ck('original actual J sign',-s.diff(F,z)-J)
ck('F cross parity',(f*Al*g*B(z)).subs(z,-z)+f*Al*g*B(z))
ck('J cross parity',(-f*Ad*g*H(z)).subs(z,-z)-f*Ad*g*H(z))
u,v=s.symbols('u v',real=True)
ck('square identity modulo sigma squared',s.rem(s.expand((gamma*(u+sigma*v))**2-gamma**2*(u*u+v*v)-2*gamma**2*sigma*u*v),sigma**2-1,sigma))
I,Rf,Rg,CF,CJ,CL=s.symbols('I Rf Rg CF CJ CL',real=True)
ck('F core scale',(I/dp**4)*(C0**2/(2*dp**2))-C0**2*I/(2*dp**6))
ck('J core scale',(dp**4*I)*(C0**2/(2*dp**2))-C0**2*I*dp**2/2)
ck('lambda squared scale',(gamma*CF/dp**3)*(gamma*CJ)-gamma**2*(CF*CJ)/dp**3)
ck('original epsilon calibration',2*C0*(s.symbols('eps')/(2*C0))-s.symbols('eps'))
ck('uniform scale exponent',s.Rational(3,2)*(s.Rational(2,3)*L-Cs)+s.Rational(3,2)*Cs-L)
ck('denominator scale',s.exp(-S)**3*s.exp(s.Rational(3,2)*S)**2-1)
x,y,wx,wy,ww=s.symbols('x y wx wy ww')
ck('subadditivity decomposition',x*wx+y*wy-(x+y)*ww-(x*(wx-ww)+y*(wy-ww)))
ck('Gaussian B sup elementary square',(s.Abs(z)-1)**2-(z*z-2*s.Abs(z)+1))
out={'evidence_level':'internal exact-symbolic recomputation, not Lean acceptance or independent peer review',
     'sympy_version':s.__version__,'count':len(checks),'checks':checks,
     'limits':'Uniform inequalities, integrability and quantifiers are proved separately in the frozen Lean target; no numerical sampling substitutes for them.'}
if args.output:args.output.write_text(json.dumps(out,ensure_ascii=False,indent=2)+'\n',encoding='utf-8',newline='\n')
print(json.dumps({'passed':True,'checks':len(checks)}))
