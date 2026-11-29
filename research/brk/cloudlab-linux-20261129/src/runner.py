"""Linux per-stage isolation. All candidate execution is container-only, fail closed."""
from pathlib import Path
import os,json,uuid,subprocess,time,stat,shutil,tempfile,hashlib

def protected(path):
    # Enforced by nested read-only mounts, not by discretionary owner permissions.
    return None

def validate_namespace(root):
    pending=[Path(root)];count=0;total=0
    while pending:
        p=pending.pop();info=p.lstat();count+=1
        if stat.S_ISLNK(info.st_mode):raise RuntimeError('linked candidate output rejected')
        if stat.S_ISDIR(info.st_mode):pending.extend(p.iterdir())
        elif not stat.S_ISREG(info.st_mode) or info.st_nlink!=1:raise RuntimeError('non-private regular file rejected')
        else:total+=info.st_size
        if count>2048 or total>134217728:raise RuntimeError('candidate namespace disk budget exceeded')
    return count,total

def cli(args,timeout=20,check=True):
    r=subprocess.run(['docker',*map(str,args)],capture_output=True,timeout=timeout)
    if check and r.returncode:raise RuntimeError('container control failed: '+r.stderr.decode(errors='replace')[-1200:])
    return r

class SDK:
    def __init__(self):self.roots=[Path('/local/brk/sdk')]
    def close(self):pass

class Runner:
    def __init__(self,sdk,root):
        self.sdk=sdk;self.root=Path(root).resolve();self.root.mkdir(parents=True,exist_ok=True)
        self.image=(Path(__file__).parent/'container-image.txt').read_text().strip()
        if not self.image.startswith('sha256:') or len(self.image)!=71:raise RuntimeError('immutable container image required')
        image=cli(['image','inspect',self.image]);
        if not json.loads(image.stdout)[0]['Id']==self.image:raise RuntimeError('container image identity mismatch')
    def run(self,stage,args,cwd,env,log_path,seconds,memory_mb,cpu_seconds):
        original=Path(cwd).resolve();job=Path(log_path).resolve().parent
        readonly=[]
        for value in env.get('LEAN_PATH','').split(os.pathsep):
            if not value:continue
            p=Path(value).resolve()
            if p!=original and not any(p.is_relative_to(root) for root in self.sdk.roots):readonly.append(p)
        args=list(map(str,args));output_pair=None
        inspection=any(word in stage for word in ('audit','inspect','sanitize','extract','kernel-goal'))
        checking='check' in stage and not inspection
        work=original
        if inspection or checking:
            work=self.root/('s'+uuid.uuid4().hex);work.mkdir()
            readonly.extend([original,job])
            if inspection:
                destination=Path(args[-1]);temporary=work/'result.json';args[-1]=str(temporary);output_pair=(temporary,destination)
        allowed_env={'PATH','LEAN_SYSROOT','LEAN_PATH','LEAN_NUM_THREADS','HOME','TEMP','TMP','TMPDIR'}
        if set(env)-allowed_env:raise RuntimeError('unapproved candidate environment')
        env=dict(env,TEMP=str(work),TMP=str(work),TMPDIR=str(work))
        name='brk-'+uuid.uuid4().hex
        control=self.root/('control-'+name);control.mkdir(mode=0o700)
        request=control/'request.json';volume=name+'-metrics'
        cli(['volume','create','--label','brk-owned=true',volume])
        request.write_text(json.dumps(dict(argv=args,cwd=str(work),env=env,uid=os.getuid(),gid=os.getgid(),
            seconds=float(seconds),cpu_seconds=float(cpu_seconds))),encoding='utf-8')
        request.chmod(0o444) # fixed root init can read it after the service's private umask
        # Root supervisor owns this mount after startup. Untrusted UID cannot read/write its data.
        mounts={str(p):True for p in self.sdk.roots}
        for p in readonly:mounts[str(p)]=True
        mounts[str(work)]=False
        cmd=['create','--name',name,'--label','brk-owner='+hashlib.sha256(str(self.root).encode()).hexdigest(),
            '--hostname','brk-stage','--network','none','--read-only',
            '--cap-drop','ALL','--cap-add','SETUID','--cap-add','SETGID','--cap-add','KILL',
            '--security-opt','no-new-privileges:true','--pids-limit','128',
            '--memory',str(int(memory_mb))+'m','--memory-swap',str(int(memory_mb))+'m','--cpus','2',
            '--mount',f'type=bind,src={request},dst=/run/brk-request.json,readonly',
            '--mount',f'type=volume,src={volume},dst=/run/brk-metrics',
            '--tmpfs','/tmp:rw,nosuid,nodev,noexec,size=16m,mode=1777',
            '--ulimit','nofile=1024:1024']
        for path,ro in sorted(mounts.items(),key=lambda p:len(Path(p[0]).parts)):
            if not Path(path).is_dir():raise RuntimeError('missing mounted dependency')
            if ',' in path:raise RuntimeError('unsafe mount path')
            cmd+=['--mount',f'type=bind,src={path},dst={path}'+(',readonly' if ro else '')]
        cmd+=[self.image];started=time.monotonic();p=None;violation=None
        try:
            cli(cmd,timeout=45)
            with open(log_path,'wb') as log:
                p=subprocess.Popen(['docker','start','--attach',name],stdout=log,stderr=subprocess.STDOUT)
                while p.poll() is None:
                    if time.monotonic()-started>seconds+15:violation='outer-wall-watchdog'
                    if Path(log_path).stat().st_size>4194304:violation='diagnostic-output-budget'
                    try:validate_namespace(work)
                    except (OSError,RuntimeError) as e:violation=str(e)
                    if violation:cli(['kill',name],check=False);break
                    time.sleep(.1)
                try:p.wait(timeout=15)
                except subprocess.TimeoutExpired:cli(['kill',name],check=False);p.kill();p.wait()
            info=json.loads(cli(['inspect',name]).stdout)[0]
            copied=control/'trusted-metrics.json'
            cli(['cp',name+':/run/brk-metrics/result.json',str(copied)],check=True)
            r=json.loads(copied.read_text())
            att=r.get('child_attestation') or {}
            valid=(att.get('Uid','').split()[:1]==[str(os.getuid())] and att.get('CapEff')=='0000000000000000'
                and att.get('NoNewPrivs')=='1' and att.get('Seccomp')=='2' and r.get('measurement_complete') is True)
            if not valid:raise RuntimeError('trusted child isolation attestation missing')
            if r['exit_code']==0 and info['State']['ExitCode']!=0:raise RuntimeError('container exit contradicts trusted metrics')
            r.update(resource_limited=bool(violation or info['State'].get('OOMKilled') or r['exit_code'] in (-9,-24,-25)),
                timed_out=bool(r['timed_out'] or violation=='outer-wall-watchdog'),isolation='linux-docker-seccomp-v1',
                container_image=self.image,isolated_stage=stage,watchdog_violation=violation,
                container_security=dict(network='none',rootfs_readonly=True,child_capabilities='none',no_new_privileges=True,
                    untrusted_processes=1,pids_including_threads=128,memory_mb=memory_mb,cpus=2))
            validate_namespace(work)
            if output_pair and r['exit_code']==0 and not r['resource_limited']:
                source,destination=output_pair
                if not source.is_file() or source.is_symlink() or source.stat().st_size>67108864:raise RuntimeError('invalid inspection output')
                shutil.copyfile(source,destination)
                exported=Path(str(source)+'.olean')
                if exported.is_file():
                    if exported.is_symlink() or exported.stat().st_size>67108864:raise RuntimeError('invalid verified module')
                    shutil.copyfile(exported,Path(str(destination)+'.olean'))
            return r
        finally:
            cli(['rm','--force',name],check=False)
            cli(['volume','rm',volume],check=False)
            # Remove root-owned measurement directory via a fixed trusted container control path.
            # Keep its contents for audit; candidate never receives this path.
            if p and p.poll() is None:p.kill();p.wait()
