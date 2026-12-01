"""Replay the bounded operator drill with an existing SSH account and pinned SDK."""
import argparse, json, re, shlex, subprocess, tempfile, uuid
from pathlib import Path

def main():
    p=argparse.ArgumentParser()
    p.add_argument("--ssh-config", required=True)
    p.add_argument("--host", default="brk-linux")
    p.add_argument("--backup-root", required=True)
    p.add_argument("--restore-root", required=True)
    p.add_argument("--freeze", default=str(Path(__file__).with_name("freeze.json")))
    p.add_argument("--freeze-commit", required=True)
    p.add_argument("--out", required=True)
    a=p.parse_args()
    if not re.fullmatch(r"/local/brk/experiments/[A-Za-z0-9_-]+",a.restore_root):
        raise ValueError("Use a fresh dedicated recovery directory")
    if not re.fullmatch(r"[A-Za-z0-9_.-]+",a.host) or a.host.startswith("-"):
        raise ValueError("Invalid SSH host alias")
    if not re.fullmatch(r"[0-9a-f]{40}",a.freeze_commit):
        raise ValueError("Actual merged freeze commit required")
    out=Path(a.out).resolve()
    out.mkdir(parents=True,exist_ok=False)
    code=Path(__file__).resolve().parent
    tag=uuid.uuid4().hex[:12]
    base="/local/brk/build/recovery-"+tag
    ssh=["ssh","-F",a.ssh_config,"-o","BatchMode=yes","-o","ConnectTimeout=15",
         "-o","ServerAliveInterval=15","-o","ServerAliveCountMax=6",a.host,"bash","-s"]
    scp=["scp","-F",a.ssh_config,"-o","BatchMode=yes"]
    def checked(argv,label,input=None,timeout=600):
        r=subprocess.run(argv,input=input,capture_output=True,timeout=timeout)
        (out/(label+".stdout.log")).write_bytes(r.stdout)
        (out/(label+".stderr.log")).write_bytes(r.stderr)
        if r.returncode:
            raise RuntimeError(label+" failed; see retained logs in "+str(out))
        return r
    frozen=json.loads(Path(a.freeze).read_text(encoding="utf-8"))
    frozen["freeze_main_commit"]=a.freeze_commit
    with tempfile.TemporaryDirectory(prefix="brk-recovery-input-") as temp:
        cfg=Path(temp)/"freeze.json"
        cfg.write_text(json.dumps(frozen,indent=2),encoding="utf-8")
        checked(scp+[str(cfg),a.host+":"+base+"-freeze.json"],"upload-freeze")
    checked(scp+[str(code/"prepare_restore.py"),a.host+":"+base+"-prepare.py"],"upload-prepare")
    command=shlex.join(["/local/brk/venv/bin/python",base+"-prepare.py",
        "--backup-root",a.backup_root,"--root",a.restore_root,"--freeze",base+"-freeze.json"])
    checked(ssh,"prepare",("set -eu\numask 077\n"+command+"\n").encode())
    checked(scp+[str(code/"run_recheck.py"),a.host+":"+a.restore_root+"/run_recheck.py"],"upload-recheck")
    script="export BRK_RECOVERY_ROOT="+shlex.quote(a.restore_root)+"\n"
    script+=(code/"run-isolated.sh").read_text(encoding="utf-8")
    checked(ssh,"independent-recheck",script.encode())
    for name in ("restore-summary.json","recheck-result.json"):
        checked(scp+[a.host+":"+a.restore_root+"/"+name,str(out/name)],"download-"+name)
    result=json.loads((out/"recheck-result.json").read_text())
    if result.get("passed") is not True:
        raise RuntimeError("Recovery acceptance failed")
    print(json.dumps({"passed":True,"workspace_id":result["workspace_id"],
        "new_task_id":result["new_task_id"],"currentness_scope":result["currentness_scope"],
        "scope":result["scope"],"output":str(out)},indent=2))

if __name__=="__main__":
    main()
