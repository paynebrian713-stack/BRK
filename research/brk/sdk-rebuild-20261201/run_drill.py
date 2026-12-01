"""Operator SSH entry: fresh SDK/venv/private containerd; no model API calls."""
import argparse, json, re, shlex, subprocess, tempfile, uuid
from pathlib import Path

SDK_FREEZE="11947e0fd150c0b0fdf8e9491afd8fef869406a6"
BACKEND_FREEZE="77ac953d6770c1c9750cae7122f3b401f6db53b4"

def main():
    p=argparse.ArgumentParser()
    p.add_argument("--ssh-config",required=True)
    p.add_argument("--host",default="brk-linux")
    p.add_argument("--backup-root",default="/proj/NYU-NetSec/lvtao-brk/20261129")
    p.add_argument("--restore-root",required=True)
    p.add_argument("--out",required=True)
    a=p.parse_args()
    if not re.fullmatch(r"/local/brk/experiments/sdk-rebuild-[A-Za-z0-9_-]+",a.restore_root):
        raise ValueError("A new dedicated SDK rebuild directory is required")
    if a.backup_root!="/proj/NYU-NetSec/lvtao-brk/20261129":
        raise ValueError("This drill is pinned to the existing authorized backup root")
    if not re.fullmatch(r"[A-Za-z0-9_.-]+",a.host) or a.host.startswith("-"):
        raise ValueError("Invalid SSH host alias")
    out=Path(a.out).resolve();out.mkdir(parents=True,exist_ok=False)
    code=Path(__file__).resolve().parent
    restore=code.parent/"workspace-recovery-20261201/prepare_restore.py"
    if not restore.is_file():
        raise FileNotFoundError("Keep the original repository research/brk directory layout")
    ssh=["ssh","-F",a.ssh_config,"-o","BatchMode=yes","-o","ConnectTimeout=15",
         "-o","ServerAliveInterval=15","-o","ServerAliveCountMax=6",a.host,"bash","-s"]
    scp=["scp","-F",a.ssh_config,"-o","BatchMode=yes"]
    def run(argv,label,input=None,timeout=600):
        result=subprocess.run(argv,input=input,capture_output=True,timeout=timeout)
        (out/(label+".stdout.log")).write_bytes(result.stdout)
        (out/(label+".stderr.log")).write_bytes(result.stderr)
        if result.returncode:
            raise RuntimeError(label+" failed; logs retained at "+str(out))
        return result
    tag=uuid.uuid4().hex[:12];base="/local/brk/build/sdk-rebuild-"+tag
    f=json.loads((code/"freeze.json").read_text(encoding="utf-8"));f["freeze_main_commit"]=SDK_FREEZE
    backend=json.loads((code/"image-backend.json").read_text(encoding="utf-8"));backend["freeze_main_commit"]=BACKEND_FREEZE
    with tempfile.TemporaryDirectory(prefix="brk-sdk-freeze-") as folder:
        temp=Path(folder)
        for name,obj in (("sdk-freeze.json",f),("restore-input.json",dict(f["restore_input"],freeze_main_commit=SDK_FREEZE)),
                         ("image-backend.json",backend)):
            file=temp/name;file.write_text(json.dumps(obj,indent=2),encoding="utf-8")
            run(scp+[str(file),a.host+":"+base+"-"+name],"upload-"+name)
    run(scp+[str(restore),a.host+":"+base+"-prepare.py"],"upload-prepare")
    command=shlex.join(["/usr/bin/python3",base+"-prepare.py","--backup-root",a.backup_root,
                       "--root",a.restore_root,"--freeze",base+"-restore-input.json"])
    run(ssh,"prepare",("set -eu\numask 077\n"+command+"\n").encode())
    for name in ("sdk-freeze.json","image-backend.json"):
        command=shlex.join(["cp",base+"-"+name,a.restore_root+"/"+name])
        run(ssh,"install-"+name,("set -eu\n"+command+"\n").encode())
    for name in ("bootstrap.py","bootstrap-namespace.sh","run_rebuild.py","run-isolated.sh"):
        run(scp+[str(code/name),a.host+":"+a.restore_root+"/"+name],"upload-"+name)
    exports="export BRK_REBUILD_ROOT="+shlex.quote(a.restore_root)+"\nexport BRK_BACKUP_ROOT="+shlex.quote(a.backup_root)+"\n"
    run(ssh,"bootstrap",(exports+"bash "+shlex.quote(a.restore_root+"/bootstrap-namespace.sh")+"\n").encode(),timeout=4200)
    run(ssh,"formal-controls",(exports+"bash "+shlex.quote(a.restore_root+"/run-isolated.sh")+"\n").encode(),timeout=900)
    for name in ("restore-summary.json","bootstrap-result.json","recheck-result.json"):
        run(scp+[a.host+":"+a.restore_root+"/"+name,str(out/name)],"download-"+name)
    result=json.loads((out/"recheck-result.json").read_text())
    if result.get("passed") is not True:
        raise RuntimeError("Rebuild acceptance failed")
    print(json.dumps({"passed":True,"scope":result["scope"],"attempts":[
        {k:item[k] for k in ("control","id","state","current")} for item in result["attempts"]],"output":str(out)},indent=2))

if __name__=="__main__":main()
