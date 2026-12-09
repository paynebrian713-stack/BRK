"""Run the bounded integration checks and retain actual logs in a new directory."""
from pathlib import Path
import argparse,hashlib,json,os,subprocess,sys,time

ROOT=Path(__file__).resolve().parent
NAMES=['preview_records.py','preview-registry.json','mount_preview.py','test_preview_records.py',
       'mcp_fixture_server.py','run_mcp_checks.py','run_validation.py']

def hashes(bundle):
    files={str(p.relative_to(bundle)):hashlib.sha256(p.read_bytes()).hexdigest()
           for p in bundle.rglob('*') if p.is_file() and '__pycache__' not in p.parts}
    return {'bundle':files,'integration':{n:hashlib.sha256((ROOT/n).read_bytes()).hexdigest() for n in NAMES}}

def main():
    p=argparse.ArgumentParser(description=__doc__)
    p.add_argument('--runtime-source',type=Path,required=True)
    p.add_argument('--bundle',type=Path,required=True)
    p.add_argument('--recovery-broker',type=Path,required=True)
    p.add_argument('--output',type=Path,required=True)
    a=p.parse_args();out=a.output.resolve();out.mkdir(parents=True,exist_ok=False)
    bundle=a.bundle.resolve(strict=True);runtime=a.runtime_source.resolve(strict=True)
    before=hashes(bundle);start=time.monotonic();steps=[]
    def run(name,args):
        t=time.monotonic()
        with (out/(name+'.stdout.log')).open('xb') as stdout,(out/(name+'.stderr.log')).open('xb') as stderr:
            r=subprocess.run([sys.executable]+[str(x) for x in args],stdout=stdout,stderr=stderr,
                env=dict(os.environ,PYTHONDONTWRITEBYTECODE='1'),timeout=120)
        row={'name':name,'exit_code':r.returncode,'wall_seconds':time.monotonic()-t,
             'stdout_sha256':hashlib.sha256((out/(name+'.stdout.log')).read_bytes()).hexdigest(),
             'stderr_sha256':hashlib.sha256((out/(name+'.stderr.log')).read_bytes()).hexdigest()}
        steps.append(row)
        if r.returncode:raise RuntimeError('Verification failed: '+name)
    report={'passed':False,'classification':'retrospective regression and adversarial integration checks',
            'model_API_calls':0,'Lean_runs':0,'production_changed':False}
    try:
        run('adapter-unit',[ROOT/'test_preview_records.py'])
        run('offline-regression',[bundle/'test_preview.py'])
        run('offline-package',[bundle/'verify_package.py'])
        run('operator-help',[ROOT/'mount_preview.py','--help'])
        run('mcp-recovery-integration',[ROOT/'run_mcp_checks.py','--runtime-source',runtime,
            '--bundle',bundle,'--recovery-broker',a.recovery_broker.resolve(strict=True),'--output',out/'mcp'])
        report['inputs_unchanged']=before==hashes(bundle)
        if not report['inputs_unchanged']:raise RuntimeError('Read inputs changed')
        report['passed']=True
    finally:
        report.update(steps=steps,wall_seconds=time.monotonic()-start,inputs=before)
        (out/'validation.json').write_text(json.dumps(report,indent=2)+'\n',encoding='utf-8')
        print(json.dumps({k:v for k,v in report.items() if k!='inputs'},ensure_ascii=False))

if __name__=='__main__':main()
