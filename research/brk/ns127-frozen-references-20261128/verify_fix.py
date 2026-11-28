"""Operator regression: real original package through unchanged isolated policy limits."""
import sys,json,time,copy,os
from pathlib import Path
ROOT=Path(__file__).resolve().parent
sys.path.insert(0,str(ROOT.parent/'brk_rollout_m5_20261128'))
from common import *
from brk import ResearchKernel
ROOT=Path(__file__).resolve().parent

folder=ROOT/'test';folder.mkdir(exist_ok=True)
protect_private(folder)
store=Store(folder/'core.db')
kernel=ResearchKernel(read(CORE/'examples/contract.json'))
head=store.state('TEST')['head'] if ('--retry' in sys.argv or '--stage-only' in sys.argv) else store.install_snapshot('TEST',kernel.snapshot())['head']
g=Gateway(CORE,store,folder/'tasks.db',folder/'artifacts',['TEST'],Registry(M4/'release/catalog',M4/'release/targets'),M5/'security-a04/result.json')
try:
    old=read(ROOT/'original-task.json')
    candidate=json.loads(old['candidate'])
    job=g.submit('TEST',head,'frozen-reference-regression-20261128',candidate)
    if '--retry' in sys.argv:
        prior=g.get('TEST',job['task_id'])
        save(ROOT/('regression-preserved-'+prior['current_attempt']+'.json'),prior)
        g.retry('TEST',job['task_id'],head,'frozen-reference-regression-retry-2')
    if '--stage-only' not in sys.argv:g.run_one()
    row=g.get('TEST',job['task_id'])
    if '--stage-only' not in sys.argv:save(ROOT/'original-package-regression.json',row)
    print('original package:',row['state'],row['current'],(row.get('result') or {}).get('reason'),flush=True)
    if '--stage-only' not in sys.argv:assert row['state']=='verified-lemma' and row['current']
    attempt=folder/'artifacts'/row['current_attempt']
    if '--stage-only' in sys.argv:
        stage=folder/'reextract-v2';stage.mkdir()
        extractor=stage/'RawDeclarations.lean';extractor.write_bytes((M5/'RawDeclarations.lean').read_bytes())
        save(stage/'request.json',read(attempt/'extract-proof-request.json'))
        env={k:v for k,v in os.environ.items() if k.upper() in ('SYSTEMROOT','WINDIR')}
        env.update(LEAN_SYSROOT=str(g.verifier.bin.parent),LEAN_PATH=os.pathsep.join(str(p) for p in [attempt/'frozen',attempt/'checked-module']+g.verifier.paths),PATH=str(g.verifier.bin),TEMP=str(stage),TMP=str(stage))
        run=g.verifier.runner.run('regression-data-extract',[g.verifier.bin/'lean.exe','--run',extractor,stage/'request.json',stage/'data.json'],stage,env,stage/'extract.log',seconds=90,memory_mb=8192,cpu_seconds=60)
        save(ROOT/'reextract-run.json',run)
        print('reextract',run['exit_code'],flush=True)
        assert run['exit_code']==0,(stage/'extract.log').read_text(encoding='utf-8')
        proof=read(stage/'data.json')
    else:proof=read(attempt/'untrusted-proof-data.json')
    refs=proof['frozen_references'];print('frozen references:',[r['name'] for r in refs],flush=True)
    assert any(r['name']==[['s','BRKCutoff'],['s','Hyp']] for r in refs)
    # Reuse the exact trusted frozen context and actual produced JSON. All
    # mutations still pass through a fresh AppContainer and the real Lean gate.
    cases={'valid-control':copy.deepcopy(proof)}
    bad=copy.deepcopy(proof);bad['frozen_references'][0]['identity']+='tampered';cases['altered-structure-identity']=bad
    bad=copy.deepcopy(proof);bad['frozen_references'][0]['name']=[['s','UnknownStructure']];cases['new-structure']=bad
    bad=copy.deepcopy(proof);bad['frozen_references'].append(copy.deepcopy(refs[0]));cases['duplicate-reference']=bad
    bad=copy.deepcopy(proof);bad['declarations'][0]['kind']='axiom';cases['new-axiom']=bad
    bad=copy.deepcopy(proof);bad['nodes'].append(['a',len(bad['nodes']),0]);cases['cyclic-expression']=bad
    bad=copy.deepcopy(proof);bad['imports'].append('../Candidate');cases['import-injection']=bad
    bad=copy.deepcopy(proof);bad['nodes'].append(['c',[['s','True'],['s','intro']],[]])
    bad['declarations'][0]['value']=len(bad['nodes'])-1;cases['forged-proof']=bad
    results=[]
    exports=read(attempt/'extract-proof-request.json')['roots']
    for label,data in cases.items():
        case=folder/label;case.mkdir()
        source=case/'KernelGate.lean';source.write_bytes((M5/'KernelGate.lean').read_bytes())
        save(case/'data.json',data)
        save(case/'request.json',dict(mode='formal',data_file=str(case/'data.json'),exports=[dict(declaration=n,target=f'M2Targets.goal{i}') for i,n in enumerate(exports)]))
        env={k:v for k,v in os.environ.items() if k.upper() in ('SYSTEMROOT','WINDIR')}
        env.update(LEAN_SYSROOT=str(g.verifier.bin.parent),LEAN_PATH=os.pathsep.join(str(p) for p in [attempt/'frozen']+g.verifier.paths),PATH=str(g.verifier.bin),TEMP=str(case),TMP=str(case))
        run=g.verifier.runner.run('regression-independent-audit',[g.verifier.bin/'lean.exe','--run',source,case/'request.json',case/'result.json'],case,env,case/'kernel.log',seconds=90,memory_mb=8192,cpu_seconds=60)
        accepted=run['exit_code']==0 and (case/'result.json').exists()
        result=dict(case=label,accepted=accepted,expected=label=='valid-control',run=run,log=(case/'kernel.log').read_text(encoding='utf-8'))
        results.append(result);save(ROOT/'security-regressions.json',results)
        print(label,accepted,flush=True)
        assert accepted==(label=='valid-control')
    save(ROOT/'new-policy.json',dict(fingerprint=g.fingerprint,policy_id=g.verifier.policy_id,axioms=sorted(__import__('m5_verifier').AXIOMS)))
finally:g.close()
