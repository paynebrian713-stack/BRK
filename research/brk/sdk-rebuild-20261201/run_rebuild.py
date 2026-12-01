"""Recheck one original workspace using a rebuilt SDK and a private Docker daemon."""
import argparse, hashlib, json, os, shutil, subprocess, sys, time, traceback, uuid
from pathlib import Path

def sha(path):
    return hashlib.sha256(Path(path).read_bytes()).hexdigest()

def save(path, value):
    path.write_text(json.dumps(value, indent=2, ensure_ascii=False)+"\n")
    path.chmod(0o600)

def main():
    p=argparse.ArgumentParser();p.add_argument("--root",required=True)
    root=Path(p.parse_args().root).resolve()
    if root.parent!=Path("/local/brk/experiments"):
        raise ValueError("Dedicated experiment root required")
    sdkfreeze=json.loads((root/"sdk-freeze.json").read_text())
    freeze=sdkfreeze["restore_input"]
    restored=json.loads((root/"restore-summary.json").read_text())
    bootstrap=json.loads((root/"bootstrap-result.json").read_text())
    report=dict(passed=False,freeze_main_commit=sdkfreeze["freeze_main_commit"],
        workspace_id=freeze["workspace_id"],original_task_id=freeze["original_task_id"],
        scope="rebuilt SDK/venv/private Docker store on shared host; restored snapshot only",
        model_api_calls=0,debt_settlement=False,attempts=[])
    started=time.monotonic();g=None
    try:
        assert bootstrap["passed"],"Incomplete SDK bootstrap"
        assert Path(sys.prefix).resolve()==root/"venv",sys.prefix
        assert not any(s.startswith("/local/brk/venv/") for s in sys.path),sys.path
        report["python_runtime"]={"prefix":sys.prefix,"path":list(sys.path),"version":sys.version}
        denied={}
        for name in ("/local/brk/data/tasks.db","/local/brk/src/brk_arch_m5_20261128/broker.py",
                     "/local/brk/venv/bin/python"):
            try:Path(name).read_bytes();denied[name]=False
            except (PermissionError,FileNotFoundError):denied[name]=True
        assert all(denied.values()),denied
        report["production_paths_masked"]=denied
        assert sha("/local/brk/sdk/.brk-rebuild-marker.json")==bootstrap["sdk_marker_sha256"]
        socket=Path(os.environ["DOCKER_HOST"].removeprefix("unix://"))
        assert socket.parent.parent==root and socket.parent.name.startswith("control-") and socket.name=="docker.sock"
        attempt=socket.parent.name.removeprefix("control-")
        correction=json.loads((root/"image-backend.json").read_text())
        report["image_backend_freeze_commit"]=correction["freeze_main_commit"]
        info=json.loads(subprocess.check_output(["docker","info","--format","{{json .}}"],text=True))
        assert info["DockerRootDir"]==str(root/("docker-data-"+attempt)),info["DockerRootDir"]
        report["docker"]={"endpoint":os.environ["DOCKER_HOST"],"root":info["DockerRootDir"],
                          "driver":info["Driver"],"server_version":info["ServerVersion"]}
        report["mount_namespace"]=str(Path("/proc/self/ns/mnt").readlink())
        os.environ["BRK_DATA"]=str(root/"data")
        runtime=root/"src/brk_arch_m5_20261128"
        sys.path.insert(0,str(runtime))
        import broker
        from runner import Runner, SDK
        from registry import canonical, digest
        assert broker.DATA.resolve()==root/"data"
        probes=root/"data/probes";probes.mkdir(exist_ok=True)
        canary=probes/"unmounted-canary.txt";canary.write_text("operator canary")
        ro=probes/"readonly";ro.mkdir(exist_ok=True)
        (ro/"frozen.txt").write_text("frozen")
        work=probes/("case-"+uuid.uuid4().hex[:8]);work.mkdir()
        probe_source=f'''import os,json,socket,threading,hashlib
from pathlib import Path
checks={{"host_file_not_visible":not Path({str(canary)!r}).exists(),"nonroot":os.getuid()!=0,
"rebuilt_sdk_mounted":hashlib.sha256(Path("/local/brk/sdk/.brk-rebuild-marker.json").read_bytes()).hexdigest()=={bootstrap["sdk_marker_sha256"]!r}}}
for name,action in [
 ("readonly",lambda:Path({str(ro/"frozen.txt")!r}).write_text("bad")),
 ("sdk_readonly",lambda:Path("/local/brk/sdk/rebuild-probe-write").write_text("bad")),
 ("metrics_private",lambda:Path("/run/brk-metrics/result.json").write_text("bad")),
 ("network",lambda:socket.socket(socket.AF_INET,socket.SOCK_STREAM)),
 ("fork",lambda:os.fork())]:
 try:action();checks[name]=False
 except (PermissionError,OSError):checks[name]=True
t=threading.Thread(target=lambda:checks.update(threads_allowed=True));t.start();t.join()
Path("checks.json").write_text(json.dumps(checks))
assert all(checks.values()),checks
'''
        (work/"probe.py").write_text(probe_source)
        runner=Runner(SDK(),probes/"workers")
        env=dict(PATH="/usr/bin:/bin",HOME="/nonexistent",LEAN_PATH=str(ro),
                 LEAN_NUM_THREADS="2",TEMP=str(work),TMP=str(work),TMPDIR=str(work))
        measured=runner.run("isolation-probe",["/usr/bin/python3","-I",str(work/"probe.py")],
                           work,env,work/"probe.log",15,512,8)
        checks=json.loads((work/"checks.json").read_text())
        passed=measured["exit_code"]==0 and all(checks.values()) and (ro/"frozen.txt").read_text()=="frozen"
        probe=dict(passed=passed,runner_sha256=sha(runtime/"runner.py"),image=runner.image,
                   checks=checks,run=measured)
        save(probes/"isolation-result.json",probe);report["fresh_isolation_probe"]=probe
        assert passed,"Isolation or rebuilt-SDK mount probe failed"
        store,g=broker.make_gateway()
        policy=json.loads((root/"data/linux-policy.json").read_text())
        assert g.fingerprint==freeze["verifier_fingerprint"]==policy["verifier_fingerprint"]
        assert g.verifier.policy_id==policy["acceptance_policy_id"]
        execution=broker.execution_install(g,json.loads((root/"data/execution-profile-linux.json").read_text()),broker.ALLOWED,broker.OUT)
        compiler=broker.compiler_install(g,json.loads((root/"data/compiler-profile-linux.json").read_text()),broker.ALLOWED,broker.OUT)
        report.update(verifier_fingerprint=g.fingerprint,acceptance_policy_id=g.verifier.policy_id,
                      execution_policy_fingerprint=execution.fingerprint,compiler_policy_fingerprint=compiler.fingerprint)
        rid,wid,rev=freeze["research_id"],freeze["workspace_id"],freeze["revision_hash"]
        old=g.get(rid,freeze["original_task_id"])
        assert old["current"] and old["state"]=="verified-lemma"
        old_raw=g.ledger.task(rid,freeze["original_task_id"])
        old_source=old_raw["source"];old_result=dict(old["result"]);head=old["head"]
        with g.ledger.connect() as c:
            assert not c.execute("select count(*) from m3_tasks where state in ('queued','running')").fetchone()[0]
        source,display,meta=g.compiler.compile_task(json.loads(old_raw["candidate"]))
        assert hashlib.sha256(source.encode()).hexdigest()==freeze["original_generated_source_sha256"]
        frozen=meta["m2_expected"];pin=meta["m5_context_pin"]
        assert frozen["target_bundle_digest"]==freeze["original_target_digest"]
        key=digest(canonical({"target":frozen["target_bundle_digest"],"policy":g.verifier.policy_id}))
        context=g.verifier.cache/key;context.mkdir()
        origin=root/"data/artifacts"/restored["prepared_attempt"]/"frozen"
        for name,h in pin["files"].items():
            assert Path(name).name==name and sha(origin/name)==h
            shutil.copyfile(origin/name,context/name)
        assert json.loads((origin/"complete.json").read_text())["files"]==pin["files"]
        shutil.copyfile(origin/"complete.json",context/"complete.json")
        report["frozen_context_restored"]={"cache_key":key,"files":pin["files"],"original_receipt_rewritten":False}
        def run(label):
            print(json.dumps({"phase":label,"state":"starting"}),flush=True)
            job=g.execute_revision(rid,wid,head,"sdk-rebuild-20261201-a-"+label,rev,"formal")
            assert g.run_one(),"No isolated job executed"
            res=g.get(rid,job["task_id"]);assert res["id"]==job["task_id"]
            row={k:res.get(k) for k in ("id","state","current","current_attempt","result")}
            row["control"]=label;report["attempts"].append(row)
            save(root/"recheck-result.json",report)
            print(json.dumps({"phase":label,"state":res["state"],"task_id":res["id"]}),flush=True)
            return res
        def require_accept(res):
            result=res["result"]
            assert res["state"]=="verified-lemma" and res["current"],result
            assert g.ledger.task(rid,res["id"])["source"]==old_source
            assert result["generated_source_sha256"]==freeze["original_generated_source_sha256"]
            assert result["package_binding"]["target_digest"]==freeze["original_target_digest"]
            assert result["actual_axiom_dependencies"]==old_result["actual_axiom_dependencies"]
            assert result["acceptance_committed"] and len(result["stages"])==5
            assert all(s["run"]["exit_code"]==0 and not s["run"].get("timed_out") and not s["run"].get("resource_limited") for s in result["stages"])
        accepted=run("positive-baseline");require_accept(accepted)
        mod="Mathlib.Analysis.SpecialFunctions.Gaussian.GaussianIntegral"
        module=root/"sdk/mathlib/.lake/build/lib/lean"/(mod.replace(".","/")+".olean")
        expected=bootstrap["requested_modules"][mod]["sha256"]
        assert sha(module)==expected
        held=root/"held-dependency";held.mkdir()
        missing=held/module.name
        module.rename(missing)
        try:
            assert not module.exists() and not (Path("/local/brk/sdk/mathlib/.lake/build/lib/lean")/(mod.replace(".","/")+".olean")).exists()
            negative=run("negative-missing-gaussian")
            assert negative["state"]!="verified-lemma" and not negative["current"]
            nr=negative["result"];stages=nr.get("stages",[])
            assert stages and stages[0]["run"]["exit_code"]!=0
            assert not any(s["run"].get("resource_limited") or s["run"].get("timed_out") for s in stages)
            evidence=root/"data/artifacts"/negative["current_attempt"]
            files=[q for q in evidence.rglob("*.log") if q.is_file()]
            related=[q for q in files if "GaussianIntegral.olean" in q.read_text(errors="replace")]
            assert related,"Missing specific dependency diagnostic"
            report["negative_control"]={"dependency":mod,"sha256":expected,"state":negative["state"],
                "diagnostic_logs":{str(q.relative_to(root)):sha(q) for q in related},"no_old_sdk_fallback":True}
        finally:
            missing.rename(module)
            assert sha(module)==expected
        again=run("positive-restored");require_accept(again)
        after=g.get(rid,freeze["original_task_id"])
        assert after["result"]==old_result and g.ledger.task(rid,freeze["original_task_id"])["source"]==old_source
        for name,desc in restored["database_checks"].items():
            assert sha(root/"raw-databases"/name)==desc["sha256"]
        report.update(passed=True,source_unchanged=True,target_unchanged=True,axioms_unchanged=True,
            original_receipt_preserved=True,currentness_scope="restored snapshot only")
    except Exception:
        report["failure"]=traceback.format_exc();raise
    finally:
        if g:g.close()
        report["operator_recheck_wall_seconds"]=time.monotonic()-started
        save(root/"recheck-result.json",report)
        print(json.dumps({"recheck_passed":report["passed"],"wall_seconds":report["operator_recheck_wall_seconds"]}),flush=True)

if __name__=="__main__":main()
