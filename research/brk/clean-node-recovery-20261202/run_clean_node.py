"""Operator entry; proves fresh-node admission before any upload or install."""
import argparse, json, re, shlex, subprocess, tempfile
from pathlib import Path

def main():
    p=argparse.ArgumentParser();p.add_argument('--ssh-config',required=True);p.add_argument('--host',required=True)
    p.add_argument('--out',required=True);p.add_argument('--preflight-only',action='store_true')
    p.add_argument('--name',default='brk-dr-1202')
    a=p.parse_args()
    if not re.fullmatch(r'[A-Za-z0-9_.-]+',a.host) or a.host.startswith('-'):raise ValueError('Invalid host')
    if not re.fullmatch(r'[A-Za-z0-9][A-Za-z0-9_-]{1,15}',a.name):raise ValueError('Invalid experiment name')
    code=Path(__file__).resolve().parent;out=Path(a.out).resolve();out.mkdir(parents=True,exist_ok=False)
    ssh=['ssh','-F',a.ssh_config,'-o','BatchMode=yes','-o','ConnectTimeout=15',a.host,'bash','-s']
    scp=['scp','-F',a.ssh_config,'-o','BatchMode=yes']
    def command(argv,label,input=None,timeout=120):
        r=subprocess.run(argv,input=input,capture_output=True,timeout=timeout)
        (out/(label+'.stdout.log')).write_bytes(r.stdout);(out/(label+'.stderr.log')).write_bytes(r.stderr)
        return r
    source=(code/'preflight.py').read_text()
    remote=shlex.join(['python3','-','--expected-experiment',a.name])+" <<'BRK_PREFLIGHT_SOURCE'\n"+source+"\nBRK_PREFLIGHT_SOURCE\n"
    checked=command(ssh,'preflight',remote.encode())
    result=json.loads(checked.stdout);(out/'preflight.json').write_text(json.dumps(result,indent=2))
    if checked.returncode or not result.get('passed'):
        print(json.dumps({'state':'preflight-rejected','reasons':result.get('rejection_reasons'),
            'uploaded':False,'installed':False,'formal_executed':False}));raise SystemExit(2)
    if a.preflight_only:print(json.dumps(result));return
    revision=json.loads((code/'NAME-REVISION-V2.json').read_text())
    if a.name!=revision['override']['cloudlab']['name']:raise RuntimeError('Name differs from frozen revision')
    frozen=json.loads((code/'freeze.json').read_text());frozen['cloudlab']['name']=a.name
    frozen['name_revision_freeze']=revision.get('freeze_main_commit','5991c18a3252519c340ef83cffca215245f153c2')
    runtime_freeze=out/'runtime-freeze.json';runtime_freeze.write_text(json.dumps(frozen,indent=2))
    scripts=code.parent/'sdk-rebuild-20261201'
    if not (scripts/'run_drill.py').is_file():raise RuntimeError('Keep original repository layout')
    made=command(ssh,'temporary-directory',b"umask 077\nmktemp -d /tmp/brk-clean-bootstrap-XXXXXXXX\n")
    temp=made.stdout.decode().strip()
    if made.returncode or not re.fullmatch(r'/tmp/brk-clean-bootstrap-[A-Za-z0-9]+',temp):raise RuntimeError('No private staging directory')
    for name,file in [('freeze.json',runtime_freeze),('preflight.json',out/'preflight.json'),('install_system.py',code/'install_system.py')]:
        r=command(scp+[str(file),a.host+':'+temp+'/'+name],'upload-'+name)
        if r.returncode:raise RuntimeError('Upload failed; no automatic retry')
    argv=['sudo','-n','python3',temp+'/install_system.py','--freeze',temp+'/freeze.json','--preflight',temp+'/preflight.json']
    installed=command(ssh,'system-install',(shlex.join(argv)+'\n').encode(),timeout=3600)
    if installed.returncode:raise RuntimeError('System bootstrap failed; retained remote/local logs')
    root='/local/brk/experiments/sdk-rebuild-clean-20261202-a'
    replay=subprocess.run([__import__('sys').executable,str(scripts/'run_drill.py'),'--ssh-config',a.ssh_config,
        '--host',a.host,'--restore-root',root,'--out',str(out/'formal')])
    if replay.returncode:raise SystemExit(replay.returncode)
    print(json.dumps({'state':'formal-controls-completed','remote_root':root,
        'archive_and_teardown':'operator must hash-check private evidence before releasing only this experiment'}))

if __name__=='__main__':main()
