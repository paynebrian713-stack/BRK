from fractions import Fraction as F
from pathlib import Path
import json

# Independent exact arithmetic: t=z^2, P(t)=12(1+t)+8(1+t)^3.
p=[F(20),F(36),F(24),F(8)]
square=[sum((p[i]*p[k-i] for i in range(len(p)) if 0<=k-i<len(p)),F(0)) for k in range(7)]
moments=[F(1)]
for k in range(6):
    moments.append(moments[-1]*F(2*k+1,4))
terms=[c*m for c,m in zip(square,moments)]
coefficient=sum(terms,F(0))
assert square==list(map(F,[400,1440,2256,2048,1152,384,64]))
assert coefficient==F(169747,64)
record=dict(evidence_type='independent exact rational arithmetic; not formal acceptance',variable='t=z^2',R_polynomial=list(map(str,p)),R_squared_polynomial=list(map(str,square)),even_moments_over_I0=list(map(str,moments)),coefficient_terms=list(map(str,terms)),sum=str(coefficient),measure='Lebesgue volume on the entire real line; no angular factor',budget='(169747/64)*exp(1/2)*sqrt(pi/2)')
(Path(__file__).parent/'exact-rational-check.json').write_text(json.dumps(record,ensure_ascii=False,indent=2)+'\n',encoding='utf-8')
print(json.dumps(record,ensure_ascii=False))
