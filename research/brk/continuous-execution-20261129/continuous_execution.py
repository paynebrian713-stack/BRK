"""Operator-owned execution policy, separate from mathematical certificate identity.

Only cumulative admission/storage ceilings change. Original target compilation,
leases, per-attempt limits, artifact accounting and acceptance gates are inherited.
"""
from pathlib import Path
import json,time,uuid
from ledger import Ledger
from workspaces import Workspaces,request_id,text
from registry import canonical,digest,Invalid

CUMULATIVE=('task_attempts','task_wall','task_cpu','batch_attempts','batch_wall','batch_cpu')
CORE_PATHS=('brk_arch_m3_20261128/ledger.py','brk_arch_m3_20261128/m3_engine.py',
    'brk_arch_m3_20261128/m3_verifier.py','brk_arch_m5_20261128/workspaces.py',
    'brk_arch_m5_20261128/m5_engine.py','brk_arch_m5_20261128/m5_verifier.py',
    'brk_arch_m5_20261128/appcontainer.py','brk_arch_m5_20261128/runner.py',
    'brk_arch_m5_20261128/RawDeclarations.lean','brk_arch_m5_20261128/KernelGate.lean',
    'brk_arch_m5_20261128/ProofData.lean')

class ExecutionProfile:
    def __init__(self,document):
        if type(document) is not dict or set(document)!={'payload','sha256'}:raise Invalid('invalid execution profile envelope')
        p=document['payload']
        if type(p) is not dict or set(p)!={'schema_version','mode','research_ids','proof_verifier_fingerprint','authorized_by','sources'}:
            raise Invalid('invalid execution profile fields')
        if digest(canonical(p))!=document['sha256']:raise Invalid('execution profile integrity mismatch')
        if type(p['schema_version']) is not int or p['schema_version']!=1 or p['mode']!='continuous-research-v1':raise Invalid('unsupported execution mode')
        ids=p['research_ids']
        if type(ids) is not list or not ids or any(type(v) is not str for v in ids) or len(set(ids))!=len(ids):raise Invalid('explicit research allowlist required')
        from brk_mcp.storage import identifier
        for rid in ids:identifier(rid)
        if type(p['authorized_by']) is not str or not 1<=len(p['authorized_by'])<=1000:raise Invalid('execution authorization required')
        if type(p['sources']) is not dict or set(p['sources'])!=set(CORE_PATHS):raise Invalid('explicit reviewed core hashes required')
        hashes=[p['proof_verifier_fingerprint']]+list(p['sources'].values())
        if any(type(v) is not str or len(v)!=64 or any(c not in '0123456789abcdef' for c in v) for v in hashes):
            raise Invalid('explicit reviewed core hashes required')
        self.payload=p;self.document=document
        self.fingerprint=digest(canonical(dict(profile=document,adapter_sha256=digest(Path(__file__).read_bytes()))))
    def enabled(self,rid):return rid in self.payload['research_ids']
    def effective(self,recorded,rid):
        return dict(recorded,**{k:None for k in CUMULATIVE}) if self.enabled(rid) else dict(recorded)
    def describe(self,rid):
        enabled=self.enabled(rid)
        return dict(mode='continuous-research' if enabled else 'capped',fingerprint=self.fingerprint,
            cumulative_limits_enforced=not enabled,unlimited_sentinel=None,
            lifetime_tasks=None if enabled else 500,workspaces=None if enabled else 32,
            revisions_per_workspace=None if enabled else 32,active_queue=16,worker_concurrency=1,
            automatic_retries=False,usage_accounting='retained; never reset')
    def capabilities(self,result,rid):
        out=dict(result,execution_policy=self.describe(rid),proof_verifier_fingerprint=result['verifier_fingerprint'])
        if 'execution_limits' in out:
            out['recorded_capped_execution_limits']=out['execution_limits']
            out['execution_limits']=self.effective(out['execution_limits'],rid)
        out['execution_limit_scope']='null cumulative limits mean no ceiling; per-attempt/queue/source/isolation limits remain enforced; get_lean_execution_budget retains actual usage'
        return out
    def budget(self,result,rid):
        return dict(result,recorded_capped_policy=result['policy'],policy=self.effective(result['policy'],rid),execution_policy=self.describe(rid))

class ContinuousLedger(Ledger):
    def __init__(self,path,config,profile):
        self.execution_profile=profile;super().__init__(path,config)
    def permits(self,c,t):
        if not self.execution_profile.enabled(t['research']):return super().permits(c,t)
        row=c.execute('SELECT research,head,config FROM m3_budgets WHERE id=?',(t['budget'],)).fetchone()
        if row is None or (row['research'],row['head'])!=(t['research'],t['head']):raise Invalid('execution batch context mismatch')
        self.validate_budget_config(c,t['budget'],json.loads(row['config']))
        return True
    def enqueue(self,rid,request,head,contract,binding,candidate,source,statement,meta,step):
        if not self.execution_profile.enabled(rid):return super().enqueue(rid,request,head,contract,binding,candidate,source,statement,meta,step)
        # Same immutable/idempotent transaction as Ledger.enqueue, minus lifetime count.
        context={k:v for k,v in binding.items() if k!='package_binding'}
        budget=digest(canonical(dict(research=rid,head=head,contract=contract,context=context,batch=self.config['batch_id'])))
        tid='lean_'+uuid.uuid4().hex
        with self.connect() as c:
            c.execute('BEGIN IMMEDIATE')
            old=c.execute('SELECT * FROM m3_tasks WHERE research=? AND request=?',(rid,request)).fetchone()
            if old:
                if (old['head'],old['candidate'],old['step'])!=(head,canonical(candidate),step):raise Invalid('request id reused for different task')
                return old['id']
            prior=c.execute('SELECT config FROM m3_budgets WHERE id=?',(budget,)).fetchone()
            if prior:self.validate_budget_config(c,budget,json.loads(prior[0]))
            c.execute('INSERT OR IGNORE INTO m3_budgets VALUES(?,?,?,?)',(budget,rid,head,canonical(self.config)))
            if c.execute("SELECT count(*) FROM m3_tasks WHERE state IN ('queued','running')").fetchone()[0]>=16:raise Invalid('bounded queue full')
            c.execute('''INSERT INTO m3_tasks(id,research,request,head,contract,binding,candidate,source,statement,
                      package_digest,step,budget,state,created) VALUES(?,?,?,?,?,?,?,?,?,?,?,?,?,?)''',
                      (tid,rid,request,head,contract,canonical(binding),canonical(candidate),source,statement,
                       (meta.get('package_binding') or {}).get('package_digest'),step,budget,'queued',self.clock()))
            c.executemany('INSERT INTO m3_declarations VALUES(?,?)',[(tid,n) for n in meta['declarations']]);self.bump(c)
        return tid
    def finish(self,a,state,result,wall,cpu,artifacts):
        if self.execution_profile.enabled(a['task']['research']):
            result=dict(result,execution_policy_fingerprint=self.execution_profile.fingerprint,
                execution_mode='continuous-research',cumulative_limits_enforced=False)
        return super().finish(a,state,result,wall,cpu,artifacts)

class ContinuousWorkspaces(Workspaces):
    def __init__(self,path,registry,profile):
        self.execution_profile=profile;super().__init__(path,registry)
    def create(self,rid,head,contract,request,proposal):
        if not self.execution_profile.enabled(rid):return super().create(rid,head,contract,request,proposal)
        request_id(request);proposal=self.target(proposal);raw=canonical(proposal)
        with self.connect() as c:
            c.execute('BEGIN IMMEDIATE');old=c.execute('SELECT * FROM m5_workspaces WHERE research=? AND request=?',(rid,request)).fetchone()
            if old:
                if (old['head'],old['target'])!=(head,raw):raise Invalid('workspace request reused for changed head/target')
                return old['id']
            wid='ws_'+uuid.uuid4().hex
            c.execute('INSERT INTO m5_workspaces VALUES(?,?,?,?,?,?,NULL,NULL,?)',(wid,rid,request,head,contract,raw,time.time()));return wid
    def save(self,rid,wid,request,parent,fmt,source):
        if not self.execution_profile.enabled(rid):return super().save(rid,wid,request,parent,fmt,source)
        request_id(request);text(source);w=self.get(rid,wid)
        if fmt not in ('proof_body','module_fragment'):raise Invalid('unknown revision format')
        if json.loads(w['target'])['kind']=='lean_goal' and fmt!='proof_body':raise Invalid('new goals accept a proof body; frozen declarations are separate')
        payload=dict(workspace=wid,parent=parent,format=fmt,source=source);h=digest(canonical(payload))
        with self.connect() as c:
            c.execute('BEGIN IMMEDIATE');old=c.execute('SELECT * FROM m5_revisions WHERE workspace=? AND request=?',(wid,request)).fetchone()
            if old:
                if old['hash']!=h:raise Invalid('revision request reused for other source/parent')
                return h
            latest=c.execute('SELECT latest FROM m5_workspaces WHERE id=?',(wid,)).fetchone()[0]
            if latest!=parent:raise Invalid('revision conflict; reread current parent')
            c.execute('INSERT INTO m5_revisions VALUES(?,?,?,?,?,?,?)',(h,wid,parent,request,fmt,source,time.time()))
            c.execute('UPDATE m5_workspaces SET latest=? WHERE id=?',(h,wid));return h

def install(g,document,allowed,outputs):
    profile=ExecutionProfile(document)
    if not set(profile.payload['research_ids'])<=set(allowed):raise Invalid('execution profile exposes unknown research')
    if profile.payload['proof_verifier_fingerprint']!=g.fingerprint:raise Invalid('execution profile targets another verifier')
    for rel,expected in profile.payload['sources'].items():
        if digest((Path(outputs)/rel).read_bytes())!=expected:raise Invalid('reviewed mathematical core changed: '+rel)
    # Explicit composition. No patch to the compiler, checker, proof policy or identity.
    g.ledger=ContinuousLedger(g.db,g.ledger.config,profile)
    g.workspaces=ContinuousWorkspaces(g.db,g.workspaces.registry,profile)
    g.compiler.workspaces=g.workspaces
    return profile
