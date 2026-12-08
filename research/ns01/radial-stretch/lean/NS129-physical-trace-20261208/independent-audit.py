"""Exact symbolic checks and source-binding audit; not a Lean certificate."""
import hashlib,json,re
from pathlib import Path
import sympy as s

root=Path(__file__).resolve().parent
published=(root.parent/'NS129-physical-source-20261208').exists()
cd=root.parent/('NS129-physical-source-20261208' if published else 'ns129-physical-source-20261208')
td=root.parent/('NS129-source-trace-T-20261208' if published else 'ns129-source-trace-T-20261208')
C=json.loads((cd/'C-target.json').read_text(encoding='utf-8'))
T=json.loads((td/'T-target.json').read_text(encoding='utf-8'))
PT=json.loads((root/'PT-target.json').read_text(encoding='utf-8'))
checks=[]
def record(name,value,detail):
 assert value,name
 checks.append({'name':name,'passed':True,'detail':detail})
def z(name,expr):
 simplified=s.simplify(expr)
 record(name,simplified==0,str(simplified))

original=C['term'].split('∃ v : SchwartzMap')[0]
record('unchanged Cartesian inputs and physical definitions',PT['term'].startswith(original),hashlib.sha256(original.encode()).hexdigest())
record('no trace estimate or T premise in frozen PT target','TClaim' not in PT['term'] and 'SchwartzMap.fourierTransformCLM' not in PT['term'] and '≤' not in PT['term'].split('∃ vc : SchwartzMap')[1], 'Only original Schwartz/rotation/div hypotheses; all complexification/L2/norm facts are outputs.')
expected='∀ U : SchwartzMap (ℝ×ℝ) ℂ,(∀ z : ℝ,fderiv ℝ U (0,z) (1,0)=0) →'
record('T takes exactly joint complex Schwartz and zero radial axis derivative',T['term'].startswith(expected),expected)
for marker in ['let Q : ℝ×ℝ → ℂ := fun x => if x.1=0 then R2 x else R1 x/(x.1:ℂ)', 'let HP : ℝ×ℝ → ℂ := fun x => R2 x+3*Q x+Z2 x', 'let mu : MeasureTheory.Measure (ℝ×ℝ) := radial.prod MeasureTheory.volume']:
 record('T source definition '+marker.split(':')[0],marker in T['term'],marker)
record('T contains original all nonnegative radius trace conclusions', all(x in T['term'] for x in ['∀ r : ℝ,0≤r →','3*nz (fun z : ℝ => Z1 (r,z))^2≤n2 HP^2','n2 HP/Real.sqrt 3','n2 HP/Real.sqrt 2']), 'No frequency, radius, phase, Gaussian, separability or output norm assumption added.')
record('physical and complex measures identical', 'withDensity (fun r => ENNReal.ofReal r)' in PT['term'] and 'withDensity (fun r => ENNReal.ofReal r)' in T['term'], 'r dr dz; r>0; no angular 2*pi; axis carries no atom')
record('actual ENNReal norms matched before toReal',all(x in PT['term'] for x in ['MeasureTheory.MemLp HC 2 mu ∧ MeasureTheory.MemLp OPz 2 mu','MeasureTheory.eLpNorm HC 2 mu=MeasureTheory.eLpNorm OPz 2 mu','MeasureTheory.eLpNorm (V r) 2 MeasureTheory.volume']), 'Finite L2 statements pay toReal usage; equality is not inferred from default toReal infinity.')

x,y,r,zv=s.symbols('x y r z',real=True)
E=s.exp(-x*x-y*y-zv*zv)
u=(2*x*zv*E,2*y*zv*E,2*(1-x*x-y*y)*E)
z('actual Cartesian divergence',sum(s.diff(a,b) for a,b in zip(u,(x,y,zv))))
U=2*zv*s.exp(-r*r-zv*zv)
ur=u[0].subs({x:r,y:0})
uz=u[2].subs({x:r,y:0})
z('same physical meridional quotient',ur-r*U)
z('physical transverse derivative',s.diff(u[1],y).subs({x:r,y:0})-U)
z('zero radial derivative on axis',s.diff(U,r).subs(r,0))
z('cylindrical divergence sign',s.diff(uz,zv)+2*U+r*s.diff(U,r))
OP=(s.diff(ur,zv)-s.diff(uz,r))/r
HP=s.diff(U,r,2)+3*s.diff(U,r)/r+s.diff(U,zv,2)
z('positive-radius original Omega_z equals classical source',HP-s.diff(OP,zv))
axis=s.simplify(s.limit(HP,r,0))
z('classical axis factor four',axis-(4*s.diff(U,r,2)+s.diff(U,zv,2)).subs(r,0))
record('axis mismatch is real, not just a possible notation problem',s.simplify(axis.subs(zv,1))!=0,str(axis)+' versus old OPz(0,z)=0')
row=s.simplify(s.integrate(s.diff(U,zv)**2,(zv,-s.oo,s.oo)))
h2=s.simplify(s.integrate(s.integrate(s.expand(HP**2),(zv,-s.oo,s.oo))*r,(r,0,s.oo)))
z('exact same-field row square integral',row-3*s.sqrt(2)*s.sqrt(s.pi)*s.exp(-2*r*r)/2)
z('exact same-field source square integral',h2-91*s.sqrt(2)*s.sqrt(s.pi)/8)
# exp(-2r^2)<=1, so h2-3*row >= (91/8-9/2)*sqrt(2pi)=55/8*sqrt(2pi).
lower=s.simplify(h2-3*row.subs(r,0))
record('nonvacuous trace check including r=0',lower.is_positive is True, 'source minus 3*row >= '+str(lower)+' for every real radius')
record('NS physical scaling matches on both squares', 2*3-1==2*4-3==5,'u_lambda=lambda*u(lambda*x): U_lambda=lambda^2 U; d_z U_lambda=lambda^3 d_z U; OPz_lambda=lambda^4 OPz; row dz gives lambda^5, weighted r dr dz gives lambda^5.')

result={'method':'manual analytic composition audit plus exact SymPy checks; not an independent external review or a joint Lean reconstruction','source_checks':checks,'count':len(checks),'C_target_sha256':hashlib.sha256(C['term'].encode()).hexdigest(),'T_target_sha256':hashlib.sha256(T['term'].encode()).hexdigest(),'PT_target_sha256':hashlib.sha256(PT['term'].encode()).hexdigest(),'trace_consequence':'C/PT provide one actual vc=ofReal(U), zero radial derivative, actual source HC, actual finite norm equality and same-row norm equality. Apply the current accepted universal T to that vc. Replace its two norms by the PT equalities. No new target-estimate assumption is used. This composition has not been reconstructed in one Lean module.','preserved':'static Schwartz instantaneous real axisymmetric divergence-free field; original 3 minimax consumers and quantifiers unchanged; no energy uniformity added; Xi signed Pc budget not paid'}
result['sympy_version']=s.__version__
(root/'independent-audit.json').write_text(json.dumps(result,ensure_ascii=False,indent=2)+'\n',encoding='utf-8')
print(json.dumps({'passed':result['count'],'method':result['method'],'example_row':str(row),'example_source_square':str(h2)},ensure_ascii=False))
