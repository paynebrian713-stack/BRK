"""Install pinned SDK and packages without access to the original installations."""
import argparse, hashlib, json, os, shutil, subprocess, sys, time, traceback
from pathlib import Path

def sha(p):
    h=hashlib.sha256()
    with Path(p).open("rb") as f:
        for chunk in iter(lambda:f.read(1048576),b""):
            h.update(chunk)
    return h.hexdigest()

def main():
    p=argparse.ArgumentParser()
    p.add_argument("--root",required=True)
    p.add_argument("--backup-root",required=True)
    a=p.parse_args()
    root=Path(a.root).resolve()
    assert root.parent==Path("/local/brk/experiments")
    frozen=json.loads((root/"sdk-freeze.json").read_text())
    logs=root/"bootstrap-logs";logs.mkdir(exist_ok=True)
    started=time.monotonic()
    report={"passed":False,"freeze_main_commit":frozen["freeze_main_commit"],"stages":[]}
    def save():
        (root/"bootstrap-result.json").write_text(json.dumps(report,indent=2))
    def run(name,argv,*,cwd=None,timeout=1200):
        print(json.dumps({"phase":name,"status":"starting"}),flush=True)
        t=time.monotonic()
        with (logs/(name+".log")).open("wb") as log:
            r=subprocess.run(list(map(str,argv)),cwd=cwd,stdout=log,stderr=subprocess.STDOUT,
                             timeout=timeout,env=env)
        row={"phase":name,"exit_code":r.returncode,"wall_seconds":time.monotonic()-t,
             "log_sha256":sha(logs/(name+".log"))}
        report["stages"].append(row);save();print(json.dumps(row),flush=True)
        if r.returncode:
            raise RuntimeError("Bootstrap failed: "+name)
        if shutil.disk_usage(root).free<12*1024**3:
            raise RuntimeError("Free-space reserve reached")
    env=dict(os.environ)
    for key in ("PYTHONPATH","PYTHONHOME","LEAN_PATH","MATHLIB_CACHE_GET_URL","PIP_INDEX_URL","PIP_EXTRA_INDEX_URL"):
        env.pop(key,None)
    sdk=root/"sdk";sdk.mkdir(exist_ok=True)
    env.update(HOME=str(root/"home"),PATH="/usr/bin:/bin",PIP_CONFIG_FILE="/dev/null",
        PIP_CACHE_DIR=str(root/"cache/pip"),MATHLIB_CACHE_DIR=str(root/"cache/mathlib"),
        XDG_CACHE_HOME=str(root/"cache"),LAKE_HOME=str(root/"cache/lake"),
        ELAN_HOME=str(root/"cache/elan"),LEAN_NUM_THREADS="2",
        GIT_CONFIG_GLOBAL="/dev/null",GIT_CONFIG_NOSYSTEM="1",GIT_TERMINAL_PROMPT="0")
    (root/"home").mkdir(exist_ok=True)
    try:
        denied={}
        for name in ("/local/brk/data/tasks.db","/local/brk/src/brk_arch_m5_20261128/broker.py",
                     "/local/brk/sdk/lean/bin/lean","/local/brk/venv/bin/python"):
            try:Path(name).read_bytes();denied[name]=False
            except (PermissionError,FileNotFoundError):denied[name]=True
        report["original_paths_unavailable"]=denied
        assert all(denied.values()),denied
        archive=Path(a.backup_root)/"deployment/lean-4.36.0-linux.tar.zst"
        assert sha(archive)==frozen["lean_archive_sha256"]
        run("lean-extract",["tar","--zstd","-xf",archive,"-C",sdk])
        (sdk/"lean").symlink_to("lean-4.36.0-linux")
        env["PATH"]=str(sdk/"lean/bin")+":/usr/bin:/bin"
        env["LEAN_SYSROOT"]=str(sdk/"lean")
        run("lean-version",[sdk/"lean/bin/lean","--version"])
        lean_version=(logs/"lean-version.log").read_text().strip()
        assert "version 4.36.0," in lean_version
        report["lean_version"]=lean_version
        run("venv-create",["/usr/bin/python3","-m","venv",root/"venv"])
        lock=root/"requirements-lock.txt"
        lock.write_text("\n".join(frozen["python_requirements"])+"\n")
        wheelhouse=root/"wheelhouse";wheelhouse.mkdir(exist_ok=True)
        python=root/"venv/bin/python"
        run("python-wheel-download",[python,"-m","pip","download","--only-binary=:all:",
            "--index-url","https://pypi.org/simple","--dest",wheelhouse,"-r",lock])
        run("python-install",[python,"-m","pip","install","--no-index","--find-links",wheelhouse,"-r",lock])
        run("python-versions",[python,"-m","pip","freeze","--all"])
        actual=set((logs/"python-versions.log").read_text().splitlines())
        assert actual==set(frozen["python_requirements"]),(actual,set(frozen["python_requirements"]))
        report["python_packages"]=sorted(actual)
        report["python_runtime"]=subprocess.check_output([str(python),"-c",
            "import json,sys;print(json.dumps({'version':sys.version,'prefix':sys.prefix,'path':sys.path}))"],
            text=True,env=env).strip()
        report["wheel_artifacts"]={q.name:{"sha256":sha(q),"bytes":q.stat().st_size}
                                  for q in wheelhouse.iterdir() if q.is_file()}
        mathlib=sdk/"mathlib"
        run("mathlib-init",["git","init",mathlib])
        run("mathlib-remote",["git","remote","add","origin","https://github.com/leanprover-community/mathlib4.git"],cwd=mathlib)
        run("mathlib-fetch",["git","-c","protocol.version=2","fetch","--depth=1","origin",frozen["mathlib_commit"]],cwd=mathlib)
        run("mathlib-checkout",["git","checkout","--detach","FETCH_HEAD"],cwd=mathlib)
        rev=subprocess.check_output(["git","rev-parse","HEAD"],cwd=mathlib,text=True,env=env).strip()
        assert rev==frozen["mathlib_commit"]
        before=sha(mathlib/"lake-manifest.json")
        run("mathlib-module-cache",[sdk/"lean/bin/lake","exe","cache","get",*frozen["imports"]],cwd=mathlib,timeout=2400)
        assert sha(mathlib/"lake-manifest.json")==before,"Lock manifest changed"
        report["mathlib_commit"]=rev
        report["mathlib_lake_manifest_sha256"]=before
        modules={}
        for mod in frozen["imports"]:
            file=mathlib/".lake/build/lib/lean"/(mod.replace(".","/")+".olean")
            assert file.is_file(),file
            modules[mod]={"sha256":sha(file),"bytes":file.stat().st_size}
        report["requested_modules"]=modules
        report["pinned_binaries"]={name:sha(sdk/"lean/bin"/name) for name in ("lean","leanchecker","lake")}
        marker={"task":"independent-sdk-rebuild","freeze_main_commit":frozen["freeze_main_commit"]}
        (sdk/".brk-rebuild-marker.json").write_text(json.dumps(marker))
        report["sdk_marker_sha256"]=sha(sdk/".brk-rebuild-marker.json")
        report["passed"]=True
    except Exception:
        report["failure"]=traceback.format_exc()
        raise
    finally:
        report["wall_seconds"]=time.monotonic()-started;save()
        print(json.dumps({"bootstrap_passed":report["passed"],"wall_seconds":report["wall_seconds"]}),flush=True)

if __name__=="__main__":
    main()
