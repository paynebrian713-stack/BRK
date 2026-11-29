"""Operator diagnostic: isolated reads of two already-trusted SDK files, no proof acceptance."""
from pathlib import Path
from types import SimpleNamespace
import json,os,sys,win32security
HERE=Path(__file__).resolve().parent
sys.path.insert(0,str(HERE.parent/'brk_rollout_m5_20261128'))
from common import *
from appcontainer import run_contained
with sqlite3.connect((DATA/'tasks.db').as_uri()+'?mode=ro',uri=True) as c:
    assert c.execute("SELECT count(*) FROM m3_attempts WHERE state='running'").fetchone()[0]==0,'wait for the single verifier worker'
folder=DATA/'operator-canaries/continuous-sdk-read';protect_private(folder)
root=Path.home()/'.elan/toolchains/leanprover--lean4---v4.36.0'
targets=[root/'lib/lean/Std/Data/TreeMap/Lemmas.olean.private',root/'lib/lean/Std/Data/DTreeMap/Internal/Lemmas.olean']
source='import Lean\ndef main : IO Unit := do\n'
for p in targets:
    source+='  let bytes ← IO.FS.readBinFile '+json.dumps(str(p))+'\n  IO.println s!"SDK bytes={bytes.size}"\n'
code=folder/'Read.lean';code.write_text(source,encoding='utf-8')
record=read(DATA/'sdk-acl.json');sdk=SimpleNamespace(sid=win32security.ConvertStringSidToSid(record['sid']))
run=run_contained([root/'bin/lean.exe','--run',code],folder,dict(LEAN_SYSROOT=str(root),LEAN_PATH=str(root/'lib/lean')),folder/'read.log',sdk,seconds=45,memory_mb=8192,cpu_seconds=30)
log=(folder/'read.log').read_text(encoding='utf-8',errors='replace')
result=dict(scope='operator AppContainer SDK read diagnostic, never a mathematical certificate',run=run,log=log,
    host_reads=[dict(path=str(p),bytes=len(p.read_bytes())) for p in targets])
save(HERE/'sdk-read-canary.json',result);print(json.dumps(result))
