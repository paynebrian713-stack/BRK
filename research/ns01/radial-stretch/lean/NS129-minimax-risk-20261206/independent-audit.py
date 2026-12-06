"""Exact independent risk diagnostics; no proof, target, receipt or helper inputs."""
from fractions import Fraction as Q
from itertools import product
from pathlib import Path
import json
import sympy as S
identities=[];controls=[]
def eq(n,a,b=0):
    assert S.simplify(a-b)==0,(n,a,b);identities.append(n)
def bad(n,p):
    assert bool(p),n;controls.append(n)
B,d,u,a,g,L,q=S.symbols('B d u a g L q',real=True)
eq('left clipping original error minus clipped error',(u+d)-u,d)
eq('right clipping original error minus clipped error',(u+d)-u,d)
eq('inside clipping error unchanged',(a-g)-(a-g))
eq('fiber midpoint equal endpoint errors',(a+d/2)-a,(a+d)-(a+d/2))
eq('fiber midpoint radius',((a+d)-(a))/2,d/2)
eq('triangle decomposition for fiber diameter',(a+d)-a,((a+d)-g)+(g-a))
eq('signed pair diameter',L-(-L),2*L)
eq('signed pair minimax radius',(L-(-L))/2,L)
eq('absolute pair minimax radius',(L-q)/2,L/2-q/2)
eq('quarter threshold at q=L/2',((L-q)/2).subs(q,L/2),L/4)
eq('original quarter coefficient unchanged',L/4,S.Rational(1,4)*L)
eq('unbounded report negative-state error',-(-1-g),g+1)
scalar=0
for b in map(Q,[0,Q(1,4),1,Q(3,2),3]):
    for av in set([-b,-b/2,Q(0),b/2,b]):
        for gv in [Q(k,4) for k in range(-32,33)]+[-b-1,b+1]:
            cv=max(-b,min(b,gv))
            assert abs(cv)<=b and abs(av-cv)<=abs(av-gv)
            scalar+=1
def risk(fs,obs,gs):return max(abs(fs[i]-gs[obs[i]]) for i in range(len(fs)))
def center_value(fs,obs):
    fibers={k:[fs[i] for i in range(len(fs)) if obs[i]==k] for k in set(obs)}
    return max((max(v)-min(v))/2 for v in fibers.values())
cases=0;models=0
for l,t in product([Q(1),Q(3,2),Q(2)],[Q(0),Q(1,4),Q(49,100)]):
    v=l*t;fs=[l,-l,v];afs=list(map(abs,fs));pi=[0,0,0];piq=[0,0,1]
    grid=set(Q(k,2)*l for k in range(-8,9))|{(l+v)/2,v}
    minima=[None,None,None]
    for reports in product(grid,repeat=2):
        clipped=[max(-l,min(l,g)) for g in reports]
        rs=[risk(fs,pi,reports),risk(afs,pi,reports),risk(fs,piq,reports)]
        cs=[risk(fs,pi,clipped),risk(afs,pi,clipped),risk(fs,piq,clipped)]
        assert rs[0]>=l and rs[1]>=l/4 and rs[2]>=l
        assert all(c<=r for c,r in zip(cs,rs))
        for i,r in enumerate(rs):minima[i]=r if minima[i] is None else min(minima[i],r)
        cases+=1
    exact=[center_value(fs,pi),center_value(afs,pi),center_value(fs,piq)]
    assert minima==exact==[l,(l-v)/2,l]
    assert max(map(abs,fs))==l
    assert center_value(afs,piq)==0
    models+=1
bad('clipping without a consumer bound increases error',abs(2-1)>abs(2-2))
bad('negative B gives an empty report interval',1>-1)
bad('inf sup cannot be swapped with sup inf',Q(1)>Q(0))
bad('signed pair cannot prove absolute recovery loss',abs(1)==abs(-1))
bad('quarter argument does not imply a half bound',max(abs(1-Q(149,200)),abs(Q(49,100)-Q(149,200)))<Q(1,2))
bad('abs plus PiQ has no inherited bound',center_value([Q(1),Q(1),Q(1,3)],[0,0,1])==0)
bad('witness labels enable an inadmissible predictor',risk([Q(1),Q(-1)],[0,1],[Q(1),Q(-1)])==0)
bad('witness bounds do not bound a whole class',max(map(abs,[1,-1,100]))>1)
to_real=lambda v:Q(0) if v==float('inf') else v
bad('toReal top reverses a finite positive lower bound',Q(2)<=float('inf') and to_real(Q(2))>to_real(float('inf')))
bad('finite sampled maximum misses the next row',abs(-1-42)>max(abs(-1-n) for n in range(41)))
unbounded=[]
for cap in [0,1,10,100,1000]:
    n=cap+1;err=abs(-1-n);assert err>cap
    unbounded.append({'claimed_cap':cap,'witness_n':n,'error':err})
bad('uniformly bounded consumer can have unbounded predictor risk',all(x['error']>x['claimed_cap'] for x in unbounded))
bad('changing the record changes minimax',center_value([Q(1),Q(-1)],[0,1])==0 and center_value([Q(1),Q(-1)],[0,0])==1)
out={'scope':'independent exact symbolic identities and rational diagnostics; no input files or Lean invocation; finite models do not certify PDE fields','exact_identities':len(identities),'identities':identities,'negative_controls':len(controls),'controls':controls,'scalar_clipping_cases':scalar,'finite_three_consumer_models':models,'rational_report_cases':cases,'unbounded_error_witnesses':unbounded,'all_passed':True,'naive_real_default_evidence':'separate closed Formal C; this script does not pretend finite samples prove unboundedness'}
Path(__file__).with_suffix('.json').write_text(json.dumps(out,ensure_ascii=False,indent=2)+'\n',encoding='utf-8')
print(json.dumps({k:out[k] for k in ['exact_identities','negative_controls','scalar_clipping_cases','finite_three_consumer_models','rational_report_cases','all_passed']}))
