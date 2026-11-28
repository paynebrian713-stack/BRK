from pathlib import Path
import difflib,hashlib,json,sqlite3,subprocess,sys,time
HERE=Path(__file__).resolve().parent
sys.path.insert(0,str(HERE.parent/'brk_rollout_m5_20261128'))
from common import *
import control

def main():
    begin=time.monotonic()
    run=subprocess.run([str(control.PYTHON),str(HERE/'test_operator_quota.py')],capture_output=True,text=True,timeout=60)
    log=run.stdout+run.stderr;(HERE/'quota-tests.log').write_text(log,encoding='utf-8')
    assert run.returncode==0 and 'Ran 18 tests' in log
    save(HERE/'test-result.json',dict(passed=True,tests=18,exit_code=run.returncode,wall_seconds=time.monotonic()-begin,
        log_sha256=digest(log),test_source_sha256=digest((HERE/'test_operator_quota.py').read_bytes()),
        scope='SQLite execution quota unit tests; no Lean proof or certificate simulated'))
    paths={'ledger.py':OUT/'brk_arch_m3_20261128/ledger.py','m3_engine.py':OUT/'brk_arch_m3_20261128/m3_engine.py','broker.py':ROOT/'broker.py'}
    chunks=[]
    for name,path in paths.items():
        old=(HERE/'baseline'/name).read_text(encoding='utf-8').splitlines(keepends=True)
        new=path.read_text(encoding='utf-8').splitlines(keepends=True)
        rel=path.relative_to(OUT.parent).as_posix()
        chunks.extend(difflib.unified_diff(old,new,fromfile='a/'+rel,tofile='b/'+rel))
    (HERE/'runtime-quota.patch').write_text(''.join(chunks),encoding='utf-8')
    backup=DATA/'operator-backups/BRK01-QUOTA-TOPUP-20261129-01/tasks.db'
    with sqlite3.connect(backup.as_uri()+'?mode=ro',uri=True) as old,sqlite3.connect((DATA/'tasks.db').as_uri()+'?mode=ro',uri=True) as live:
        old.row_factory=live.row_factory=sqlite3.Row
        checks={}
        for table in ['m3_attempts','m3_stages','m3_artifacts','m3_retries','m5_workspaces','m5_revisions','m3_declarations']:
            rows=[list(r) for r in old.execute('SELECT * FROM '+table+' ORDER BY rowid')]
            current={r[0]:list(r)[1:] for r in live.execute('SELECT rowid,* FROM '+table)}
            ids=[r[0] for r in old.execute('SELECT rowid FROM '+table+' ORDER BY rowid')]
            preserved=all(current.get(i)==row for i,row in zip(ids,rows))
            assert preserved,table+' changed historical rows'
            checks[table]=dict(historical_rows=len(rows),all_prior_rows_unchanged=preserved,sha256=digest(canonical(rows)))
        old_tasks=[dict(r) for r in old.execute('SELECT * FROM m3_tasks ORDER BY seq')]
        for row in old_tasks:
            now=dict(live.execute('SELECT * FROM m3_tasks WHERE id=?',(row['id'],)).fetchone())
            if row['id']=='lean_2dd2ed2035954ad08f82855b572e7dd2':
                assert all(now[k]==v for k,v in row.items() if k not in ('state','current_attempt'))
            else:assert now==row,'non-target task changed'
        summary=dict(historical_tables=checks,all_non_target_tasks_unchanged=True,
            target_source_statement_context_and_id_unchanged=True,
            core_ledger_unchanged=digest((CORE/'data/brk.sqlite3').read_bytes())==read(HERE/'invariants-before-worker.json')['core_sha256'],
            health=control.health(),tunnel=control.tunnel_ready())
        assert summary['core_ledger_unchanged']
    summary['lean_version']=subprocess.check_output([str(Path.home()/'.elan/toolchains/leanprover--lean4---v4.36.0/bin/lean.exe'),'--version'],text=True).strip()
    summary['mathlib_commit']=subprocess.check_output(['git','rev-parse','HEAD'],cwd=CORE/'analysis_case/.lake/packages/mathlib',text=True).strip()
    summary['lean_toolchain']=(CORE/'analysis_case/lean-toolchain').read_text().strip()
    summary['lake_manifest_sha256']=digest((CORE/'analysis_case/lake-manifest.json').read_bytes())
    summary['runtime_source_sha256']={n:digest(p.read_bytes()) for n,p in paths.items()}
    save(HERE/'post-deployment-invariants.json',summary)
    print(json.dumps(summary))
if __name__=='__main__':main()
