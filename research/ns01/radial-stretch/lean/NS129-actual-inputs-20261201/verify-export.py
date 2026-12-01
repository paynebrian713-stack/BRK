"""Verify exported identities against exact sources; never execute Lean."""
from pathlib import Path
import json,re,textwrap,hashlib,argparse
ap=argparse.ArgumentParser();ap.add_argument('--prior-repo',type=Path);ap.add_argument('--write-identity',action='store_true');args=ap.parse_args()
p=Path(__file__).resolve().parent
read=lambda n:json.loads((p/n).read_text(encoding='utf-8'))
sha=lambda b:hashlib.sha256(b).hexdigest()
blob=lambda b:hashlib.sha1(b'blob '+str(len(b)).encode()+b'\0'+b).hexdigest()
checks=[]
def check(name,value):
    assert value,name
    checks.append({'name':name,'passed':True})
def body(s):return textwrap.dedent(s.split('theorem candidate : BRKWorkspace.target := by\n',1)[1].rsplit('\nend BRKWorkspace',1)[0])
def raw(s):return json.loads(re.search(r'let raw : String := ("(?:[^"\\]|\\.)*")',s).group(1))
def definition(s,name):return next(l.strip() for l in s.splitlines() if l.strip().startswith('let '+name+' :'))
sources={};targets={}
for part in ['S','B']:
    leaf=p/part
    rec=json.loads((leaf/'formal-readback.json').read_text(encoding='utf-8'))['record'];r=rec['result']
    t=json.loads((leaf/'target.json').read_text(encoding='utf-8'));targets[part]=t
    candidate=(leaf/'Candidate.lean').read_bytes();frozen=(leaf/'FrozenBase.lean').read_bytes();sources[part]=body(candidate.decode())+'\n'
    check(part+' accepted current',rec['state']=='verified-lemma' and rec['current'] and r['acceptance_committed'])
    check(part+' exact generated source',sha(candidate)==r['generated_source_sha256'])
    check(part+' exact frozen term',raw(frozen.decode())==t['term'])
    check(part+' exact imports',[l[7:] for l in frozen.decode().splitlines() if l.startswith('import ')][1:]==t['imports'])
    check(part+' independent scope',not r['debt_settlement'] and r['consumer_binding_status']=='not-established')
    check(part+' actual axioms',set(r['actual_axiom_dependencies'])=={'propext','Classical.choice','Quot.sound'})
    check(part+' five successful stages',len(r['stages'])==5 and all(x['run']['exit_code']==0 for x in r['stages']))
    check(part+' unchanged execution policy',r['execution_policy_fingerprint']=='04bca636edb36278f7748a9480826e5349ad2e2f512cfd6fdeacf85b253b6250')
    for x in json.loads((leaf/'artifact-hash-checks.json').read_text(encoding='utf-8')):
        b=(leaf/x['label']).read_bytes();check(part+' artifact '+x['label'],len(b)==x['bytes'] and sha(b)==x['sha256'])
prov=read('provenance.json')
if args.prior_repo:
    for x in prov['prior_sources']:
        b=(args.prior_repo/x['path']).read_bytes()
        check('prior bytes '+x['path'],sha(b)==x['sha256'] and blob(b)==x['git_blob_sha1'])
    oldbase=args.prior_repo/'research/ns01/radial-stretch/lean'
    for name in ['G','R']:
        leaf=oldbase/'NS129-full-T-nearsaturation-20261201'/name
        term=json.loads((leaf/'target.json').read_text(encoding='utf-8'))['term'];proof=body((leaf/'Candidate.lean').read_text(encoding='utf-8'))
        replay='have old'+name+' : ('+term+') := by\n'+textwrap.indent(proof,'  ')+'\n'
        check('exact full '+name+' target and proof replay',textwrap.indent(replay,'  ') in sources['S'])
    physical=body((oldbase/'NS128-physical-l2-20261130/Candidate.lean').read_text(encoding='utf-8'))
    for name,left,right in [('q Y calculus','  have qreal','  have angularCalc'),('q Y bounds','  have avgConst','  have expDom'),('Yz continuity','  have cJ :','  have cK :')]:
        fragment=textwrap.dedent(physical[physical.index(left):physical.index(right)])
        check('exact physical fragment '+name,textwrap.indent(fragment,'  ') in sources['B'])
    old=json.loads((oldbase/'NS128-physical-l2-20261130/target.json').read_text(encoding='utf-8'))['term']
    consumer=json.loads((oldbase/'NS129-full-record-reflection-20261201/target.json').read_text(encoding='utf-8'))['term']
    for name in ['N','q','Y']:
        check('B original physical definition '+name,definition(old,name)==definition(targets['B']['term'],name))
    check('B original cutoff multiplication',definition(old,'y').replace('ρ','rho')==definition(targets['B']['term'],'y'))
    for name in ['q','Y','y','U','br','bz','radial','mu']:
        check('B original consumer definition '+name,re.sub(r'\s+','',definition(consumer,name))==re.sub(r'\s+','',definition(targets['B']['term'],name)))
    for name in ['radial','mu']:
        check('S original consumer measure '+name,definition(consumer,name)==definition(targets['S']['term'],name))
    for name in ['J','jr','jz']:
        specialized=definition(consumer,name).replace('(ℝ → ℝ → ℝ) → ','',1).replace('fun F r z =>','fun r z =>').replace('J F ','J ')
        check('S actual consumer derivative '+name,specialized==definition(targets['S']['term'],name))
    for expr in ['F x.1 x.2) 2 mu','J F x.1 x.2) 2 mu','jr F x.1 x.2) 2 mu','jz F x.1 x.2) 2 mu','x.1*F x.1 x.2) 2 mu','x.1^2*F x.1 x.2) ⊤ mu','MeasureTheory.Integrable (F r) MeasureTheory.volume']:
        check('explicit original consumer input '+expr,expr in consumer)
s=targets['S']['term'];b=targets['B']['term']
for name,expr in [('C1 original cutoff','ContDiff ℝ 1 chi'),('positive bounded scale','∀ d : ℝ, 0 < d → d ≤ a'),('all real coefficients','∀ gamma sigma : ℝ'),('original ell','let ell : ℝ := (d^4)⁻¹'),('original f','chi r/(r^2+d^2)'),('original g','-(chi r*Real.log (r^2+d^2))/2'),('original F','gamma*(f r*Al z+sigma*g r*B z)'),('actual negative axial derivative','-deriv (F r) z'),('actual Jr','deriv (fun t : ℝ => J t z) r'),('actual Jz','deriv (J r) z'),('all slices L1','∀ r : ℝ, MeasureTheory.Integrable (F r) MeasureTheory.volume'),('original pointwise circulation budget','(abs gamma)*C0*(1+(abs sigma))')]:
    check(name,expr in s)
check('five L2 conclusions',s.count(') 2 mu')==5 and s.count(') ⊤ mu')==1)
check('no integrability assumed in S',s.index('MeasureTheory.MemLp')>s.index('let jz :'))
check('S actual derivative identities',all(x in sources['S'] for x in ['have jexpr','have jrexpr','have jzexpr','HasDerivAt (F r)','have msw','have mGam','aInt.comp_div ellpos.ne']))
check('S compact derivative endpoint included','uniqueDiffOn_Icc' in sources['S'] and 'hfd.continuous_deriv_one' in sources['S'])
check('B original smooth even cutoff','ContDiff ℝ N rho → Function.Even rho' in b and '2 ≤ |r|' in b)
check('B actual squared energy integrability','(br x.1 x.2)^2+(bz x.1 x.2)^2) mu' in b)
check('B no MemLp premise',b.index('MeasureTheory.MemLp')>b.index('let bz :'))
check('B both Leibniz contributions retained','(2*rho r+r*deriv rho r)*Y r z+(r*rho r)*I r z' in sources['B'])
check('B true Gaussian envelope square','Real.exp 8*Real.exp (-(2:ℝ)*z^2)' in sources['B'])
check('actual product L2 in both proofs',all('hp.integrable_sq.mul_prod hq.integrable_sq' in v for v in sources.values()))
check('positive radius a.e. in both proofs',all('MeasureTheory.Measure.ae_prod_iff_ae_ae' in v for v in sources.values()))
hist=read('history-readback.json');hs=read('history-sources.json')
check('all eleven actual tasks',len(hist['tasks'])==11 and [hist['metrics'][k]['tasks'] for k in ['prepare','explore','formal']]==[3,6,2])
check('all five failed tasks retained',sum(x['record']['state']=='unverified' for x in hist['tasks'])==5)
check('no resource failures or missing measurement',all(x['record']['state']!='resource-limit' for x in hist['tasks']) and all(a['measurement_complete'] for x in hist['tasks'] for a in x['attempts']))
for x in hs:
    wrapper=('import FrozenBase\nnamespace BRKWorkspace\ntheorem candidate : BRKWorkspace.target := by\n'+'\n'.join('  '+l for l in x['source'].splitlines())+'\nend BRKWorkspace\n').encode()
    check(x['part']+' explored wrapper '+str(x['version']),sha(wrapper)==x['wrapper_sha256'])
    check(x['part']+' frozen target unchanged '+str(x['version']),x['target']==targets[x['part']])
for part in ['S','B']:
    check(part+' final formal body equals explored body',sources[part]==next(x['source'] for x in hs if x['part']==part and x['version']==3))
for x in read('history-compiler-logs.json'):
    rawbytes=x['text'].encode()
    check('complete raw compiler log '+x['task_id']+' '+x['index']['label'],len(rawbytes)==x['index']['size_bytes'] and sha(rawbytes)==x['index']['sha256'])
a=read('independent-input-audit.json')
check('independent script bytes',a['script_sha256']==sha((p/'independent-input-audit.py').read_bytes()))
check('24 exact recomputations',a['exact_check_count']==24 and all(x['passed'] for x in a['checks']))
out={'check_count':len(checks),'checks':checks,'formal_tasks':2,'formal_stages':10,'prior_source_bytes_checked':bool(args.prior_repo),'actual_integrability_inputs_accepted':True,'inputs_and_record_theorem_jointly_kernel_accepted':False,'full_cartesian_class_binding_kernel_accepted':False,'original_record_image_instantiation_kernel_accepted':False,'translation_decay_kernel_accepted':False,'whole_paper_lean_accepted':False,'source_identity_is_not_kernel_transport':True,'lean_executed':False}
if args.write_identity:(p/'definition-identity.json').write_text(json.dumps(out,ensure_ascii=False,indent=2)+'\n',encoding='utf-8',newline='\n')
print(json.dumps(out,ensure_ascii=False))

