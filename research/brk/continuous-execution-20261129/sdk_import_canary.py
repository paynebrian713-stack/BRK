"""Bounded operator diagnostic for the observed trusted module-loading error."""
from pathlib import Path
from types import SimpleNamespace
import json,sqlite3,sys,win32security
HERE=Path(__file__).resolve().parent
sys.path.insert(0,str(HERE.parent/'brk_rollout_m5_20261128'))
from common import *
from appcontainer import run_contained
with sqlite3.connect((DATA/'tasks.db').as_uri()+'?mode=ro',uri=True) as c:
    assert not c.execute("SELECT 1 FROM m3_attempts WHERE state='running'").fetchone(),'wait for verifier'
root=Path.home()/'.elan/toolchains/leanprover--lean4---v4.36.0'
record=read(DATA/'sdk-acl.json');sdk=SimpleNamespace(sid=win32security.ConvertStringSidToSid(record['sid']))
source='''import Lean
open Lean
def main : IO Unit := do
  initSearchPath (← findSysroot)
  let env ← importModules #[{module := `Lean}] {} (loadExts := false)
  IO.println s!"trusted imports loaded: {env.header.moduleNames.size}"
'''
out=[]
for label,opts in [('default',[]),('single-thread',['-j1'])]:
    folder=DATA/'operator-canaries'/('continuous-sdk-import-'+label);protect_private(folder)
    code=folder/'Import.lean';code.write_text(source,encoding='utf-8')
    run=run_contained([root/'bin/lean.exe']+opts+['--run',code],folder,dict(LEAN_SYSROOT=str(root),LEAN_PATH=str(root/'lib/lean')),folder/'import.log',sdk,seconds=55,memory_mb=8192,cpu_seconds=40)
    out.append(dict(label=label,run=run,log=(folder/'import.log').read_text(encoding='utf-8',errors='replace')))
    save(HERE/'sdk-import-canary.json',dict(scope='operator diagnostics only; not a proof or receipt',runs=out))
    print(json.dumps(out[-1]),flush=True)
