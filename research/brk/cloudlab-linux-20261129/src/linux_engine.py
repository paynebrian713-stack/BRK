"""Linux platform adapter; reuses immutable workspaces, durable ledger and proof gates."""
from pathlib import Path
import os,json,threading,subprocess
from m3_engine import Gateway as M3Gateway,worker_lock
from m5_verifier import Verifier
from runner import Runner,SDK
from ledger import Ledger
from workspaces import Workspaces,Compiler,request_id
from registry import canonical,digest,Invalid
ROOT=Path(__file__).resolve().parent
def protect_private(path):
    p=Path(path);p.mkdir(parents=True,exist_ok=True);p.chmod(0o700)
class Gateway(M3Gateway):
    def __init__(self,core,store,db,artifacts,allowed,registry,isolation_report=None):
        protect_private(Path(db).parent)
        self.core=Path(core).resolve();self.store=store;self.db=Path(db).resolve()
        self.artifacts=Path(artifacts).resolve();self.artifacts.mkdir(parents=True,exist_ok=True)
        self.allowed=frozenset(allowed);self.stop=threading.Event();self.thread=None
        self.workspaces=Workspaces(db,registry);self.compiler=Compiler(registry,self.workspaces)
        self.ledger=Ledger(db,dict(batch_attempts=12,batch_wall=2880.0,batch_cpu=2160.0))
        self.lean=Path('/local/brk/sdk/lean/bin/lean')
        v=subprocess.run([str(self.lean),'--version'],capture_output=True,text=True,timeout=10)
        if v.returncode or 'version 4.36.0,' not in v.stdout:raise Invalid('wrong pinned native Lean')
        self.version=v.stdout.strip();self.sdk=SDK()
        self.verifier=Verifier(core,self.artifacts.parent/'context-cache',Runner(self.sdk,self.artifacts.parent/'workers'))
        # Proof, target and applicability code are pinned. Operations-only broker,
        # backup, tunnel and SDK cache warming have separately measured lifecycles.
        files=['brk_arch_m5_20261128/'+x for x in ('linux_engine.py','workspaces.py','m5_verifier.py','runner.py','linux_supervisor.py')]
        files+=['brk_arch_m3_20261128/'+x for x in ('m3_engine.py','ledger.py')]
        files+=['brk_arch_m2_20261128/'+x for x in ('m2_engine.py','m2_registry.py','algebra_target.py')]
        files+=['brk_arch_m1_20261128/'+x for x in ('engine.py','registry.py')]
        files+=['brk_lean_gateway/algebra.py']
        self.fingerprint=digest(canonical(dict(policy=self.verifier.policy_id,
            image=self.verifier.runner.image,code={name:digest((ROOT.parent/name).read_bytes()) for name in files})))
        self.compiler.fingerprint=self.fingerprint
        self.isolation_available=False;self.isolation_reason='Linux runner probes not supplied; no host fallback'
        if isolation_report:
            report=json.loads(Path(isolation_report).read_text())
            if not report.get('passed') or report.get('runner_sha256')!=digest((ROOT/'runner.py').read_bytes()):raise Invalid('current Linux isolation probes missing or failed')
            if report.get('image')!=self.verifier.runner.image:raise Invalid('Linux probe image changed')
            self.isolation_available=True;self.isolation_reason='actual nonroot, no-capability, no-network, readonly and process probes passed; root-protected wait4 metrics'
    def current_workspace(self,rid,wid,head):
        r=self.guard(rid);w=self.workspaces.get(rid,wid)
        if (head,w['contract'])!=(r['head'],r['contract_key']) or w['head']!=head:raise Invalid('workspace context stale; new target context required')
        return w
    def submit(self,rid,head,request,candidate,research_step=None):
        if candidate.get('kind')=='workspace_revision':
            if candidate.get('research_id')!=rid:raise Invalid('workspace research mismatch')
            w=self.current_workspace(rid,candidate['workspace_id'],head)
            if candidate.get('mode')=='prepare' and request!='m5p_'+w['id'][3:]:raise Invalid('workspace preparation has one fixed idempotent request')
        return super().submit(rid,head,request,candidate,research_step)
    def create_workspace(self,rid,head,request,target):
        r=self.guard(rid)
        if r['head']!=head:raise Invalid('stale contract head')
        wid=self.workspaces.create(rid,head,r['contract_key'],request,target)
        job=self.submit(rid,head,'m5p_'+wid[3:],dict(kind='workspace_revision',workspace_id=wid,revision_hash=None,mode='prepare',research_id=rid))
        with self.workspaces.connect() as c:c.execute('UPDATE m5_workspaces SET prepare_task=? WHERE id=? AND prepare_task IS NULL',(job['task_id'],wid))
        return dict(workspace_id=wid,preparation_task_id=job['task_id'],goal_status='preparing-not-proved',debt_settlement=False)
    def save_revision(self,rid,wid,head,request,parent,fmt,source):
        self.current_workspace(rid,wid,head);h=self.workspaces.save(rid,wid,request,parent,fmt,source)
        return dict(workspace_id=wid,revision_hash=h,state='candidate-unverified',debt_settlement=False)
    def execute_revision(self,rid,wid,head,request,h,mode):
        self.current_workspace(rid,wid,head);request_id(request)
        if mode not in ('explore','formal'):raise Invalid('explicit explore or formal mode required')
        return self.submit(rid,head,request,dict(kind='workspace_revision',workspace_id=wid,revision_hash=h,mode=mode,research_id=rid))
    def workspace(self,rid,wid):
        r=self.guard(rid);w=self.workspaces.get(rid,wid);prepared=None
        if w['prepare_task']:
            row=self.get(rid,w['prepare_task']);prepared=dict(task_id=row['id'],state=row['state'])
            if row.get('result') and row['result'].get('actual_goal'):
                graph=row['result']['actual_goal']
                if len(canonical(graph).encode())<=24000:prepared['actual_goal']=graph
                else:prepared['actual_goal']='full checked graph available through preparation artifacts'
        with self.workspaces.connect() as c:
            revisions=[dict(x) for x in c.execute('SELECT hash,parent,format,created FROM m5_revisions WHERE workspace=? ORDER BY created DESC LIMIT 10',(wid,))]
        return dict(workspace_id=wid,research_id=rid,head=w['head'],context_current=w['head']==r['head'] and w['contract']==r['contract_key'],
          target=json.loads(w['target']),preparation=prepared,latest_revision=w['latest'],recent_revisions=revisions,
          target_authority='sanitized kernel-checked declarations, not candidate text/stdout',consumer_binding='not-established',debt_settlement=False)
    def revision(self,rid,wid,h):
        self.guard(rid);return dict(self.workspaces.revision(rid,wid,h),state='immutable-candidate-source; acceptance must be read separately',debt_settlement=False)
    def recover(self):
        # A crashed broker does not prove its sibling container is dead. Kill its
        # labelled stages only while holding the same OS worker lock, before
        # freezing interrupted artifacts or recovering a lease.
        import hashlib
        from runner import cli
        with worker_lock(self.db.with_suffix('.worker.lock')) as held:
            if not held:return 0
            inner=self.verifier.runner
            while hasattr(inner,'inner'):inner=inner.inner
            owner=hashlib.sha256(str(inner.root).encode()).hexdigest()
            ids=cli(['ps','-aq','--filter','label=brk-owner='+owner]).stdout.decode().split()
            for cid in ids:cli(['rm','--force',cid])
            count=self.ledger.recover()
            with self.ledger.connect() as c:
                rows=c.execute("SELECT id FROM m3_attempts WHERE state='interrupted-unverified' AND NOT EXISTS(SELECT 1 FROM m3_artifacts x WHERE x.attempt=m3_attempts.id)").fetchall()
            for row in rows:
                folder=self.artifacts/row['id']
                if folder.is_dir():
                    try:self.ledger.recover_artifacts(row['id'],self.index_artifacts(folder,{}))
                    except (Invalid,OSError):pass
            return count
    def close(self):
        self.stop.set()
        if self.thread:self.thread.join(timeout=270)
        if self.thread and self.thread.is_alive():raise RuntimeError('Linux worker still running; no silent shutdown')
