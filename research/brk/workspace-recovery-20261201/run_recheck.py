"""Operator drill in a private mount namespace. Candidate Lean stays container-only."""
import argparse, hashlib, json, os, shutil, sqlite3, sys, time, traceback, uuid
from pathlib import Path

def sha(data):
    return hashlib.sha256(data).hexdigest()

def save(path, obj):
    path.write_text(json.dumps(obj, indent=2, ensure_ascii=False) + "\n")
    path.chmod(0o600)

def main():
    p=argparse.ArgumentParser()
    p.add_argument("--root", required=True)
    a=p.parse_args()
    root=Path(a.root).resolve()
    if root.parent != Path("/local/brk/experiments"):
        raise ValueError("Dedicated recovery root required")
    data=root/"data"
    freeze=json.loads((root/"freeze.json").read_text())
    restored=json.loads((root/"restore-summary.json").read_text())
    report=dict(freeze_main_commit=freeze["freeze_main_commit"], workspace_id=freeze["workspace_id"],
        original_task_id=freeze["original_task_id"], snapshot=freeze["snapshot"],
        scope="one restored workspace on shared host/SDK; isolated snapshot acceptance, not production acceptance",
        production_service_started=False, production_credentials_loaded=False,
        model_api_calls=0, debt_settlement=False, passed=False, attempts=[])
    started=time.monotonic()
    try:
        denied={}
        for name in ("/local/brk/data/tasks.db", "/local/brk/src/brk_arch_m5_20261128/broker.py"):
            try:
                Path(name).read_bytes()
                denied[name]=False
            except (PermissionError, FileNotFoundError):
                denied[name]=True
        report["production_paths_masked"]=denied
        if not all(denied.values()):
            raise ValueError("Production namespace not masked")
        report["mount_namespace"]=Path("/proc/self/ns/mnt").readlink().as_posix()
        report["masked_mounts"]=[l for l in Path("/proc/self/mountinfo").read_text().splitlines()
                                 if " /local/brk/data " in l or " /local/brk/src " in l]
        os.environ["BRK_DATA"]=str(data)
        runtime=root/"src"/"brk_arch_m5_20261128"
        sys.path.insert(0,str(runtime))
        import broker
        from runner import Runner, SDK
        from registry import canonical, digest
        if broker.DATA.resolve()!=data:
            raise ValueError("BRK_DATA was not applied before importing")
        probes=data/"probes"
        probes.mkdir(exist_ok=True)
        canary=probes/"unmounted-canary.txt"
        canary.write_text("operator canary")
        ro=probes/"readonly"
        ro.mkdir(exist_ok=True)
        (ro/"frozen.txt").write_text("frozen")
        work=probes/("case-"+uuid.uuid4().hex[:8])
        work.mkdir()
        source=f"""import os,json,socket,threading
from pathlib import Path
checks={{'host_file_not_visible':not Path({str(canary)!r}).exists(),'nonroot':os.getuid()!=0}}
for name,action in [
 ('readonly',lambda:Path({str(ro/'frozen.txt')!r}).write_text('bad')),
 ('sdk_readonly',lambda:Path('/local/brk/sdk/restore-probe-write').write_text('bad')),
 ('metrics_private',lambda:Path('/run/brk-metrics/result.json').write_text('bad')),
 ('network',lambda:socket.socket(socket.AF_INET,socket.SOCK_STREAM)),
 ('fork',lambda:os.fork())]:
 try:action();checks[name]=False
 except (PermissionError,OSError):checks[name]=True
t=threading.Thread(target=lambda:checks.update(threads_allowed=True));t.start();t.join()
Path('checks.json').write_text(json.dumps(checks))
assert all(checks.values()),checks
"""
        (work/"probe.py").write_text(source)
        runner=Runner(SDK(),probes/"workers")
        env=dict(PATH="/usr/bin:/bin",HOME="/nonexistent",LEAN_PATH=str(ro),
                 LEAN_NUM_THREADS="2",TEMP=str(work),TMP=str(work),TMPDIR=str(work))
        measured=runner.run("isolation-probe",["/usr/bin/python3","-I",str(work/"probe.py")],
                           work,env,work/"probe.log",15,512,8)
        checks=json.loads((work/"checks.json").read_text())
        passed=measured["exit_code"]==0 and all(checks.values()) and (ro/"frozen.txt").read_text()=="frozen"
        probe=dict(passed=passed,runner_sha256=sha((runtime/"runner.py").read_bytes()),
                   image=runner.image,checks=checks,run=measured)
        save(probes/"isolation-result.json",probe)
        report["fresh_isolation_probe"]=probe
        if not passed:
            raise ValueError("Restored-profile isolation probe failed")
        store,g=broker.make_gateway()
        policy=json.loads((data/"linux-policy.json").read_text())
        if g.fingerprint!=freeze["verifier_fingerprint"] or policy["verifier_fingerprint"]!=g.fingerprint:
            raise ValueError("Restored verifier fingerprint differs")
        if policy["acceptance_policy_id"]!=g.verifier.policy_id:
            raise ValueError("Restored proof policy differs")
        execution=broker.execution_install(g,json.loads((data/"execution-profile-linux.json").read_text()),broker.ALLOWED,broker.OUT)
        compiler=broker.compiler_install(g,json.loads((data/"compiler-profile-linux.json").read_text()),broker.ALLOWED,broker.OUT)
        report.update(verifier_fingerprint=g.fingerprint,acceptance_policy_id=g.verifier.policy_id,
                      execution_policy_fingerprint=execution.fingerprint,compiler_policy_fingerprint=compiler.fingerprint)
        rid,wid,rev=freeze["research_id"],freeze["workspace_id"],freeze["revision_hash"]
        old=g.get(rid,freeze["original_task_id"])
        if not old["current"] or old["state"]!="verified-lemma":
            raise ValueError("Restored old receipt does not verify its exact archived evidence")
        old_raw=g.ledger.task(rid,freeze["original_task_id"])
        old_source=old_raw["source"]
        old_result=dict(old["result"])
        head=old["head"]
        with g.ledger.connect() as c:
            if c.execute("select count(*) from m3_tasks where state in ('queued','running')").fetchone()[0]:
                raise ValueError("No inherited active queue may run")
        def run(request):
            job=g.execute_revision(rid,wid,head,request,rev,"formal")
            if not g.run_one():
                raise ValueError("No isolated job executed")
            result=g.get(rid,job["task_id"])
            if result["id"]!=job["task_id"]:
                raise ValueError("Wrong task executed")
            public={k:result.get(k) for k in ("id","state","current","current_attempt","result")}
            report["attempts"].append(public)
            save(root/"recheck-result.json",report)
            return result
        negative=run("recovery_empty_context_20261201_a")
        if negative["state"]=="verified-lemma" or negative["current"]:
            raise ValueError("Empty restored context incorrectly accepted")
        reason=(negative.get("result") or {}).get("reason","")
        if not any(word in reason for word in ("PermissionError","FileNotFoundError","frozen workspace")):
            raise ValueError("Negative control failed for an unrelated reason: "+reason)
        report["negative_control"]="failed-closed on unavailable original pinned context"
        candidate=json.loads(old_raw["candidate"])
        source,display,meta=g.compiler.compile_task(candidate)
        if sha(source.encode())!=freeze["original_generated_source_sha256"]:
            raise ValueError("Generated restored source differs")
        frozen=meta["m2_expected"]
        if frozen["target_bundle_digest"]!=freeze["original_target_digest"]:
            raise ValueError("Frozen target digest differs")
        pin=meta["m5_context_pin"]
        key=digest(canonical({"target":frozen["target_bundle_digest"],"policy":g.verifier.policy_id}))
        context=g.verifier.cache/key
        if context.exists():
            context.rename(g.verifier.cache/("failed-empty-"+key))
        context.mkdir()
        origin=data/"artifacts"/restored["prepared_attempt"]/"frozen"
        for name,h in pin["files"].items():
            if Path(name).name!=name or sha((origin/name).read_bytes())!=h:
                raise ValueError("Restored frozen context differs")
            shutil.copyfile(origin/name,context/name)
        marker=json.loads((origin/"complete.json").read_text())
        if marker["files"]!=pin["files"]:
            raise ValueError("Restored context marker differs")
        shutil.copyfile(origin/"complete.json",context/"complete.json")
        report["frozen_context_restored"]={"cache_key":key,"files":pin["files"],
                                          "original_receipt_rewritten":False}
        accepted=run("recovery_restored_context_20261201_a")
        result=accepted["result"]
        if accepted["state"]!="verified-lemma" or not accepted["current"]:
            raise ValueError("Independent recheck did not accept")
        if g.ledger.task(rid,accepted["id"])["source"]!=old_source or result["generated_source_sha256"]!=freeze["original_generated_source_sha256"]:
            raise ValueError("Original source changed")
        if result["package_binding"]["target_digest"]!=freeze["original_target_digest"]:
            raise ValueError("Checked target changed")
        if result["actual_axiom_dependencies"]!=old_result["actual_axiom_dependencies"]:
            raise ValueError("Actual axioms changed")
        if not result.get("acceptance_committed") or len(result["stages"])!=5:
            raise ValueError("Independent acceptance gates incomplete")
        original_after=g.get(rid,freeze["original_task_id"])
        if g.ledger.task(rid,freeze["original_task_id"])["source"]!=old_source or original_after["result"]!=old_result:
            raise ValueError("Old receipt mutated")
        for name,desc in restored["database_checks"].items():
            if sha((root/"raw-databases"/name).read_bytes())!=desc["sha256"]:
                raise ValueError("Preserved raw backup changed")
        report.update(passed=True,new_task_id=accepted["id"],new_attempt_id=accepted["current_attempt"],
            original_receipt_preserved=True,currentness_scope="restored snapshot only",
            source_unchanged=True,target_unchanged=True,axioms_unchanged=True)
        g.close()
    except Exception:
        report["failure"]=traceback.format_exc()
        raise
    finally:
        report["operator_recheck_wall_seconds"]=time.monotonic()-started
        save(root/"recheck-result.json",report)
        print(json.dumps({k:v for k,v in report.items() if k not in ("attempts","failure","fresh_isolation_probe")}))

if __name__=="__main__":
    main()
