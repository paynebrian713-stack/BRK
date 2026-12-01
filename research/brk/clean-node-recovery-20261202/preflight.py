"""Read-only admission check for a freshly assigned BRK recovery node."""
import argparse, hashlib, json, os, shutil, socket, subprocess
from pathlib import Path

def main():
    p=argparse.ArgumentParser()
    p.add_argument("--expected-experiment",default="brk-recovery-1202")
    a=p.parse_args()
    hostname=socket.getfqdn()
    names={str(x):x.read_text().strip() for x in (Path('/etc/emulab/nickname'),Path('/var/emulab/boot/nickname')) if x.is_file()}
    info={line.split(':',1)[0]:line.split(':',1)[1].strip() for line in Path('/proc/meminfo').read_text().splitlines()}
    memory=int(info['MemTotal'].split()[0])*1024
    release=Path('/etc/os-release').read_text()
    cpus=os.cpu_count() or 0
    roots=('/local/brk/data','/local/brk/src','/local/brk/sdk','/local/brk/venv','/local/brk/experiments')
    present={s:Path(s).exists() for s in roots}
    checks={
        'different_physical_host':hostname.lower()!='pc612.emulab.net',
        'expected_experiment_identity':any(a.expected_experiment.lower() in s.lower() for s in names.values()),
        'ubuntu_24_04':'VERSION_ID="24.04"' in release,
        'minimum_cpus':cpus>=4,
        'minimum_memory':memory>=10*1024**3,
        'minimum_free_disk':shutil.disk_usage('/').free>=25*1024**3,
        'cgroup_v2':Path('/sys/fs/cgroup/cgroup.controllers').is_file(),
        'no_existing_brk_paths':not any(present.values()),
        'no_lean_on_system_path':shutil.which('lean') is None and shutil.which('lake') is None,
        'backup_manifest_available':Path('/proj/NYU-NetSec/lvtao-brk/20261129/snapshot-20261201T152644Z/manifest.json').is_file(),
    }
    images=None
    if shutil.which('docker'):
        env=dict(os.environ)
        for k in ('DOCKER_HOST','DOCKER_CONTEXT','DOCKER_TLS_VERIFY','DOCKER_CERT_PATH'):env.pop(k,None)
        env['DOCKER_CONFIG']='/nonexistent'
        try:
            r=subprocess.run(['sudo','-n','docker','--host','unix:///var/run/docker.sock','image','ls','--no-trunc','--format','{{.ID}}'],
                             capture_output=True,text=True,timeout=15,env=env)
            images=r.stdout.splitlines() if r.returncode==0 else None
            checks['empty_local_image_store']=images==[]
        except (OSError,subprocess.TimeoutExpired):checks['empty_local_image_store']=False
    else:checks['empty_local_image_store']=not Path('/var/lib/docker').exists() and not Path('/var/lib/containerd').exists()
    result={'task':'BRK-CLEAN-NODE-RECOVERY-20261202','read_only':True,'passed':all(checks.values()),
            'hostname':hostname,'nickname':names,'os_release':release,'uname':list(os.uname()),
            'machine_id_sha256':hashlib.sha256(Path('/etc/machine-id').read_bytes()).hexdigest(),
            'cpus':cpus,'memory_bytes':memory,'free_disk_bytes':shutil.disk_usage('/').free,
            'existing_brk_paths':present,'installed_container_images':images,'checks':checks,
            'rejection_reasons':[k for k,v in checks.items() if not v],
            'mathematical_acceptance':False,'production_cutover':False}
    print(json.dumps(result,indent=2))
    raise SystemExit(0 if result['passed'] else 2)

if __name__=='__main__':main()
