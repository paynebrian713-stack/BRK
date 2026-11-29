"""Read-only deployment preflight. Requires explicit SSH identity and host-key file.

This does not install a verifier, upload a ledger, restart a service or certify a theorem.
"""
from pathlib import Path
import argparse,json,re,subprocess

REMOTE=r'''set -u
printf 'SECTION identity\n'
hostname -f
id
uname -srmo
for p in /etc/emulab/nickname /var/emulab/boot/nickname; do
  if [ -r "$p" ]; then cat "$p"; fi
done
printf 'SECTION resources\n'
printf 'cpus='; nproc
awk '/MemTotal:|MemAvailable:/ {print}' /proc/meminfo
df -Pk / /local /data 2>/dev/null || true
printf 'SECTION runtime\n'
python3 --version
docker info --format 'Docker={{.ServerVersion}} Cgroup={{.CgroupVersion}} CPUs={{.NCPU}} Memory={{.MemTotal}} Security={{json .SecurityOptions}}' 2>&1 || true
docker ps -q 2>/dev/null | wc -l
printf 'SECTION port\n'
ss -lnt | awk 'NR==1 || /:18763[[:space:]]/'
printf 'SECTION lean\n'
command -v lean || true
command -v lake || true
'''

def command(host,user,port,identity,known_hosts):
    if not isinstance(host,str) or not re.fullmatch(r'[A-Za-z0-9][A-Za-z0-9.-]{0,252}',host):raise ValueError('invalid SSH hostname')
    if not isinstance(user,str) or not re.fullmatch(r'[a-z_][a-z0-9_.-]{0,31}',user):raise ValueError('invalid SSH username')
    if type(port) is not int or not 1<=port<=65535:raise ValueError('invalid SSH port')
    identity=Path(identity).resolve();known_hosts=Path(known_hosts).resolve()
    if not identity.is_file() or identity.suffix=='.pub':raise ValueError('existing private identity path required')
    if not known_hosts.is_file():raise ValueError('existing host-key file required')
    return ['ssh','-o','BatchMode=yes','-o','PasswordAuthentication=no','-o','IdentitiesOnly=yes',
            '-o','ForwardAgent=no','-o','StrictHostKeyChecking=yes','-o','UserKnownHostsFile='+str(known_hosts),
            '-o','ConnectTimeout=12','-o','ServerAliveInterval=10','-o','ServerAliveCountMax=2',
            '-i',str(identity),'-p',str(port),user+'@'+host,'bash','-s']

def run(host,user,port,identity,known_hosts):
    args=command(host,user,port,identity,known_hosts)
    try:
        result=subprocess.run(args,input=REMOTE,capture_output=True,text=True,timeout=60)
        return dict(host=host,exit_code=result.returncode,stdout=result.stdout,stderr=result.stderr,
            status='inspection-returned' if result.returncode==0 else 'connection-failed',
            deployed=False,mathematical_certificate=False,private_payload_uploaded=False)
    except subprocess.TimeoutExpired:
        return dict(host=host,status='connection-timeout',deployed=False,mathematical_certificate=False,private_payload_uploaded=False)

def main():
    p=argparse.ArgumentParser(description=__doc__)
    for name in ('host','user','identity','known-hosts','output'):p.add_argument('--'+name,required=True)
    p.add_argument('--port',type=int,default=22);a=p.parse_args()
    result=run(a.host,a.user,a.port,a.identity,a.known_hosts)
    Path(a.output).write_text(json.dumps(result,ensure_ascii=False,indent=2),encoding='utf-8')
    print(json.dumps(result,ensure_ascii=False))
    raise SystemExit(0 if result.get('exit_code')==0 else 1)
if __name__=='__main__':main()
