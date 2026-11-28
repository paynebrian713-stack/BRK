"""Additional reference-kind and pre-extension proof-body compatibility checks."""
import sys,json,os,copy
from pathlib import Path
ROOT=Path(__file__).resolve().parent
sys.path.insert(0,str(ROOT.parent/'brk_rollout_m5_20261128'))
from common import *
from appcontainer import SDKAccess
from runner import Runner
ROOT=Path(__file__).resolve().parent
folder=ROOT/'extra';folder.mkdir()
binary=Path.home()/'.elan/toolchains/leanprover--lean4---v4.36.0/bin'
paths=sorted((CORE/'analysis_case/.lake/packages').glob('*/.lake/build/lib/lean'))
sdk=SDKAccess([binary,binary.parent/'lib/lean']+paths,folder/'sdk-acl.json')
try:
    runner=Runner(sdk,folder/'workers')
    data=read(ROOT/'test/reextract-v2/data.json')
    fixture=next(p for p in (ROOT/'test/artifacts').iterdir() if (p/'extract-proof-request.json').exists())
    exports=read(fixture/'extract-proof-request.json')['roots']
    altered=copy.deepcopy(data);altered['frozen_references'][1]['identity']+='altered-constructor-fields'
    wrongkind=copy.deepcopy(data);wrongkind['frozen_references'][0]['name']=[['s','BRKCutoff'],['s','f']]
    old=M5/'pipeline-a05/formal'
    cases=[('constructor-identity',altered,fixture,exports,False),('wrong-reference-kind',wrongkind,fixture,exports,False),
           ('legacy-no-reference-data',read(old/'untrusted-proof-data.json'),old,['BRKWorkspace.candidate'],True)]
    results=[]
    for label,payload,context,names,expected in cases:
        case=folder/label;case.mkdir()
        source=case/'KernelGate.lean';source.write_bytes((M5/'KernelGate.lean').read_bytes())
        save(case/'data.json',payload)
        save(case/'request.json',dict(mode='formal',data_file=str(case/'data.json'),exports=[dict(declaration=n,target=f'M2Targets.goal{i}') for i,n in enumerate(names)]))
        env={k:v for k,v in os.environ.items() if k.upper() in ('SYSTEMROOT','WINDIR')}
        env.update(LEAN_SYSROOT=str(binary.parent),LEAN_PATH=os.pathsep.join(str(p) for p in [context/'frozen']+paths),PATH=str(binary),TEMP=str(case),TMP=str(case))
        run=runner.run('extra-independent-audit',[binary/'lean.exe','--run',source,case/'request.json',case/'result.json'],case,env,case/'kernel.log',seconds=90,memory_mb=8192,cpu_seconds=60)
        accepted=run['exit_code']==0 and (case/'result.json').exists()
        results.append(dict(case=label,accepted=accepted,expected=expected,run=run,log=(case/'kernel.log').read_text(encoding='utf-8')))
        save(ROOT/'extra-regressions.json',results);print(label,accepted,flush=True)
        assert accepted==expected
finally:sdk.close()
