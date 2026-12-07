"""Restore an immutable checkpoint copy and source, without Gateway/worker imports."""
from concurrent.futures import ThreadPoolExecutor, as_completed
from decimal import Decimal
from pathlib import Path
import gzip,hashlib,json,os,re,shutil,sqlite3,tarfile,time

os.umask(0o077)
BASE=Path('/proj/NYU-NetSec/lvtao-brk/20261129')
ROOT=Path('/local/brk/experiments/platform-recovery-20261207')
SRC=Path('/local/brk/src')
SNAPSHOT='snapshot-20261206T123013Z'
EXPECTED='deb12d42f8573b6391275c4eaa384408d4ca2e7ae0f2691b5fe2a6a230c3c0ac'
sha=lambda b:hashlib.sha256(b).hexdigest()
canonical=lambda value:json.dumps(value,sort_keys=True,separators=(',',':'),ensure_ascii=False).encode()
started=time.monotonic()
if ROOT.exists() or any(SRC.iterdir()):raise RuntimeError('Restore destination already populated')
if (BASE/'LATEST').read_text().strip()!=SNAPSHOT:raise RuntimeError('LATEST changed; review first')
manifest_bytes=(BASE/SNAPSHOT/'manifest.json').read_bytes()
if sha(manifest_bytes)!=EXPECTED:raise RuntimeError('Manifest differs')
m=json.loads(manifest_bytes)
ROOT.mkdir(mode=0o700);data=ROOT/'checkpoint-data';data.mkdir()
report={'passed':False,'snapshot':SNAPSHOT,'manifest_sha256':EXPECTED,'read_only_source':True,'production_cutover':False,'worker_started':False,'new_Lean_execution':False,'stages':[]}
def save(): (ROOT/'restore-result.json').write_text(json.dumps(report,indent=2)+'\n')
try:
    dbs={}
    if set(m['databases'])!={'tasks.db','research.sqlite3','legacy.sqlite3'}:raise RuntimeError('Unexpected database set')
    for name,desc in m['databases'].items():
        if Path(desc['archive']).name!=desc['archive']:raise RuntimeError('Unsafe database path')
        target=data/name;h=hashlib.sha256();size=0
        with gzip.open(BASE/SNAPSHOT/desc['archive'],'rb') as source,target.open('xb') as dest:
            for block in iter(lambda:source.read(1048576),b''):
                size+=len(block)
                if size>desc['size']:raise RuntimeError('Database over declared length')
                dest.write(block);h.update(block)
        if size!=desc['size'] or h.hexdigest()!=desc['sha256']:raise RuntimeError('Database bytes differ')
        with sqlite3.connect(target.as_uri()+'?mode=ro',uri=True) as conn:
            if conn.execute('PRAGMA integrity_check').fetchone()[0]!='ok':raise RuntimeError('Database integrity failed')
            counts={}
            for table in m['stats'][name]:
                if not re.fullmatch(r'[A-Za-z0-9_]+',table):raise RuntimeError('Bad table name')
                counts[table]=conn.execute('SELECT count(*) FROM "'+table+'"').fetchone()[0]
            if counts!=m['stats'][name]:raise RuntimeError('Table counts changed')
        target.chmod(0o400);dbs[name]={'sha256':h.hexdigest(),'bytes':size,'integrity_check':'ok','counts_match':True}
    report['databases']=dbs;save()
    archive=BASE/'deployment/node-source-final.tar.gz'
    if sha(archive.read_bytes())!='6bd9a110973f39d43dc7f5c90a2a29d490b5555c603b21d373da1ca71c129790':raise RuntimeError('Source archive differs')
    source_count=0
    with tarfile.open(archive,'r:gz') as bundle:
        for member in bundle:
            rel=Path(member.name);target=(SRC/rel).resolve()
            if rel.is_absolute() or '..' in rel.parts or not target.is_relative_to(SRC):raise RuntimeError('Unsafe source member')
            if member.isdir():target.mkdir(parents=True,exist_ok=True)
            elif member.isfile():
                target.parent.mkdir(parents=True,exist_ok=True)
                with bundle.extractfile(member) as source,target.open('xb') as dest:shutil.copyfileobj(source,dest)
                target.chmod(0o600);source_count+=1
            else:raise RuntimeError('Linked/special source member rejected')
    report['source_files']=source_count
    for name in ['linux-policy.json','execution-profile-linux.json','compiler-profile-linux.json','workspace-migrations.json','migration-report.json','latest-ns-native-recheck.json','deployment-final.json']:
        source=BASE/SNAPSHOT/name
        if source.is_file():
            payload=source.read_bytes();json.loads(payload);(data/name).write_bytes(payload);(data/name).chmod(0o400)
    policy=json.loads((data/'linux-policy.json').read_bytes())
    profiles={}
    for name,key in [('execution-profile-linux.json','sources'),('compiler-profile-linux.json','core_sources')]:
        profile=json.loads((data/name).read_bytes())
        if sha(canonical(profile['payload']))!=profile['sha256']:raise RuntimeError('Profile identity mismatch')
        for rel,expected in profile['payload'][key].items():
            p=(SRC/rel).resolve()
            if not p.is_relative_to(SRC) or sha(p.read_bytes())!=expected:raise RuntimeError('Pinned profile source changed')
        profiles[name]=profile['sha256']
    paths=['brk_arch_m5_20261128/'+p for p in ['linux_engine.py','workspaces.py','m5_verifier.py','runner.py','linux_supervisor.py']]
    paths+=['brk_arch_m3_20261128/'+p for p in ['m3_engine.py','ledger.py']]
    paths+=['brk_arch_m2_20261128/'+p for p in ['m2_engine.py','m2_registry.py','algebra_target.py']]
    paths+=['brk_arch_m1_20261128/'+p for p in ['engine.py','registry.py']]+['brk_lean_gateway/algebra.py']
    image=(SRC/'brk_arch_m5_20261128/container-image.txt').read_text().strip()
    fingerprint=sha(canonical({'policy':policy['acceptance_policy_id'],'image':image,'code':{p:sha((SRC/p).read_bytes()) for p in paths}}))
    if fingerprint!=policy['verifier_fingerprint'] or fingerprint!='59d26762d47874d37361928f7ffd61ba7753fa1138efa104a34abdada76d4256':raise RuntimeError('Proof fingerprint changed')
    report.update(verifier_fingerprint=fingerprint,execution_and_compiler_profiles=profiles,image=image);save()
    total=0;count=0
    def copy_evidence(item):
        name,desc=item;rel=Path(name)
        if rel.is_absolute() or '..' in rel.parts:raise RuntimeError('Unsafe evidence name')
        source=BASE/rel;dest=data/rel
        if source.is_symlink() or not source.resolve().is_relative_to(BASE):raise RuntimeError('Unsafe evidence source')
        dest.parent.mkdir(parents=True,exist_ok=True);h=hashlib.sha256();size=0
        with source.open('rb') as inp,dest.open('xb') as out:
            for block in iter(lambda:inp.read(1048576),b''):out.write(block);h.update(block);size+=len(block)
        if size!=desc['size'] or h.hexdigest()!=desc['sha256']:raise RuntimeError('Evidence mismatch')
        dest.chmod(0o400);return size
    with ThreadPoolExecutor(max_workers=8) as pool:
        futures=[pool.submit(copy_evidence,item) for item in m['files'].items()]
        for future in as_completed(futures):
            total+=future.result();count+=1
            if count%1000==0:print(json.dumps({'phase':'evidence-copy','verified':count,'bytes':total}),flush=True)
    report.update(evidence_files=count,evidence_bytes=total)
    with sqlite3.connect((data/'tasks.db').as_uri()+'?mode=ro',uri=True) as conn:
        conn.row_factory=sqlite3.Row
        wid='ws_bedaf9ceea7c405785b0fd680506ab3b'
        workspace=dict(conn.execute('SELECT id,head,contract,latest FROM m5_workspaces WHERE id=?',(wid,)).fetchone())
        known=[]
        for row in conn.execute('SELECT id,candidate,state FROM m3_tasks WHERE research=?',('NS_INTERACTION_DEV_V01',)):
            if json.loads(row['candidate']).get('workspace_id')==wid:known.append(row['id'])
        cpu=sum((Decimal(str(row[0])) for task in known for row in conn.execute('SELECT charged_cpu FROM m3_attempts WHERE task=?',(task,))),Decimal(0))
        missing=conn.execute('SELECT count(*) FROM m3_tasks WHERE id=?',('lean_929d01c0735c467199bf3805715d7184',)).fetchone()[0]==0
        queue=dict(conn.execute("SELECT state,count(*) FROM m3_tasks WHERE state IN ('queued','running') GROUP BY state"))
        report['T_checkpoint']={'workspace':workspace,'recorded_cpu_seconds':str(cpu),'known_v3_task_missing':missing,'known_client_v3_cpu_seconds':'31.340226','confirmed_combined_T_cpu_seconds':str(cpu+Decimal('31.340226')),'v4_effect':'unknown','global_later_tail':'unknown','snapshot_active_states':queue}
        if cpu!=Decimal('151.292793') or not missing:raise RuntimeError('T baseline changed; review differences')
    if (BASE/'LATEST').read_text().strip()!=SNAPSHOT or sha((BASE/SNAPSHOT/'manifest.json').read_bytes())!=EXPECTED:raise RuntimeError('Original backup identity changed')
    report.update(passed=True,original_LATEST_unchanged=True,production_history_complete=False,services_started=False,restore_scope='historical checkpoint copy; no acceptance or original workspace write permission')
finally:
    report['wall_seconds']=time.monotonic()-started;save()
    print(json.dumps({k:v for k,v in report.items() if k not in ['databases','T_checkpoint']},indent=2),flush=True)
