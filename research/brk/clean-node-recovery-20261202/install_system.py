"""Trusted operator bootstrap, restricted to the newly allocated experiment."""
import argparse, hashlib, json, os, pwd, shutil, subprocess, time, traceback
from pathlib import Path

def main():
    p=argparse.ArgumentParser();p.add_argument('--freeze',required=True);p.add_argument('--preflight',required=True)
    a=p.parse_args();f=json.loads(Path(a.freeze).read_text());pre=json.loads(Path(a.preflight).read_text())
    if os.getuid()!=0:raise RuntimeError('Operator sudo required')
    if not pre.get('passed') or pre.get('task')!=f['task']:raise RuntimeError('Fresh-node admission did not pass')
    names=[x.read_text().strip() for x in (Path('/etc/emulab/nickname'),Path('/var/emulab/boot/nickname')) if x.is_file()]
    if not any(f['cloudlab']['name'].lower() in s.lower() for s in names):raise RuntimeError('Wrong experiment')
    if Path('/local/brk').exists():raise RuntimeError('Existing BRK root must not be changed')
    control=Path('/local/brk-clean-setup-20261202');control.mkdir(mode=0o700)
    report={'passed':False,'freeze_main_commit':f.get('freeze_main_commit','b75d32b3ccd47d5eafe3aa6655224a8ed08de62d'),'stages':[]}
    started=time.monotonic()
    def save():(control/'result.json').write_text(json.dumps(report,indent=2))
    def run(label,argv,timeout=1200):
        before=time.monotonic()
        with (control/(label+'.log')).open('wb') as log:
            r=subprocess.run(argv,stdout=log,stderr=subprocess.STDOUT,timeout=timeout,env=dict(os.environ,DEBIAN_FRONTEND='noninteractive'))
        report['stages'].append({'label':label,'exit_code':r.returncode,'wall_seconds':time.monotonic()-before,
            'log_sha256':hashlib.sha256((control/(label+'.log')).read_bytes()).hexdigest()});save()
        if r.returncode:raise RuntimeError('Bootstrap failed: '+label)
    try:
        packages=[k+'='+v for k,v in f['system_runtime_packages'].items()]
        run('apt-refresh',['apt-get','update'])
        run('apt-simulation',['apt-get','--simulate','--no-install-recommends','install',*packages])
        run('apt-download',['apt-get','-y','--download-only','--no-install-recommends','install',*packages])
        debs=control/'debs';debs.mkdir()
        report['downloaded_debs']={}
        for file in Path('/var/cache/apt/archives').glob('*.deb'):
            target=debs/file.name;shutil.copyfile(file,target)
            report['downloaded_debs'][file.name]={'sha256':hashlib.sha256(target.read_bytes()).hexdigest(),'bytes':target.stat().st_size}
        save()
        run('apt-install',['apt-get','-y','--no-install-recommends','install',*packages])
        actual={}
        for name,version in f['system_runtime_packages'].items():
            value=subprocess.check_output(['dpkg-query','-W','-f=${Version}',name],text=True).strip()
            if value!=version:raise RuntimeError('Wrong installed version: '+name)
            actual[name]=value
        report['installed_required_packages']=actual
        # Only this newly admitted node is touched; no second service is deployed.
        run('stop-new-default-daemons',['systemctl','disable','--now','docker.service','docker.socket','containerd.service'])
        run('grant-local-docker-group',['usermod','-aG','docker','lvtao'])
        (control/'system-packages.txt').write_bytes(subprocess.check_output(['dpkg-query','-W','-f=${Package}=${Version}\n']))
        user=pwd.getpwnam('lvtao')
        for name in ('','/build','/data','/src','/sdk','/venv','/experiments'):
            directory=Path('/local/brk'+name);directory.mkdir(mode=0o700)
            os.chown(directory,user.pw_uid,user.pw_gid)
        report['passed']=True
    except Exception:
        report['failure']=traceback.format_exc();raise
    finally:
        report['wall_seconds']=time.monotonic()-started;save()
        print(json.dumps(report))

if __name__=='__main__':main()
