"""Admission/storage tests on temporary data. No mathematical proof is simulated."""
from pathlib import Path
import ast,copy,inspect,json,os,sys,tempfile,textwrap,time,unittest
from types import SimpleNamespace
HERE=Path(__file__).resolve().parent
OUT=Path(os.environ.get('BRK_RUNTIME_OUTPUTS',str(HERE.parent)))
sys.path.insert(0,str(OUT/'brk_rollout_m5_20261128'))
import common
from continuous_execution import *
from m3_engine import Lifecycle
from m3_verifier import StageFailure
CONFIG=dict(batch_attempts=12,batch_wall=2880.0,batch_cpu=2160.0)

def profile():
    p=dict(schema_version=1,mode='continuous-research-v1',research_ids=['NS'],proof_verifier_fingerprint='0'*64,
           authorized_by='unit-test fixture only',sources={x:'0'*64 for x in CORE_PATHS})
    return ExecutionProfile(dict(payload=p,sha256=digest(canonical(p))))

class ContinuousTests(unittest.TestCase):
    def setUp(self):
        self.tmp=tempfile.TemporaryDirectory();self.addCleanup(self.tmp.cleanup)
        self.path=Path(self.tmp.name)/'tasks.db';self.profile=profile()
        self.l=ContinuousLedger(self.path,CONFIG,self.profile)
        self.w=ContinuousWorkspaces(self.path,None,self.profile)
    def enqueue(self,rid='NS',request='one'):
        return self.l.enqueue(rid,request,'h','c',{}, {'fixture':True},'-- no execution','fixture only',{'declarations':[]},None)
    def create(self,rid='NS',request='one'):
        return self.w.create(rid,'h','c',request,dict(kind='lean_goal',term='True',imports=['Lean']))
    def test_past_all_cumulative_attempt_and_time_caps(self):
        tid=self.enqueue()
        for n in range(60):
            a=self.l.claim(['NS']);self.assertEqual(a['task']['id'],tid)
            self.assertTrue(self.l.finish(a,'unverified',{},240,180,[]))
            self.l.retry('NS',tid,'h','retry'+str(n))
        with self.l.connect() as c:
            usage=self.l.usage(c,task=tid);self.assertEqual(usage,dict(attempts=60,wall=14400,cpu=10800))
        self.assertIsNotNone(self.l.claim(['NS']))
    def test_no_automatic_retry(self):
        self.enqueue();a=self.l.claim(['NS']);self.l.finish(a,'unverified',{},1,.5,[])
        self.assertIsNone(self.l.claim(['NS']))
    def test_per_attempt_reservation_unchanged(self):
        self.enqueue();a=self.l.claim(['NS'])
        self.assertEqual((a['wall'],a['cpu'],a['lease']),(240,180,20))
    def test_attempt_timeout_still_rejects_acceptance(self):
        self.enqueue();a=self.l.claim(['NS'])
        self.l.finish(a,'verified-lemma',{'test_fixture':'rejection test only'},241,1,[])
        row=self.l.task('NS',a['task']['id']);self.assertEqual(row['state'],'resource-limit')
        with self.l.connect() as c:result=json.loads(c.execute('SELECT result FROM m3_attempts WHERE id=?',(a['id'],)).fetchone()[0])
        self.assertFalse(result['acceptance_committed']);self.assertFalse(result['debt_settlement'])
    def test_lifecycle_wall_gate_unchanged(self):
        self.enqueue();a=self.l.claim(['NS']);life=Lifecycle(self.l,a,time.monotonic()-241)
        try:
            with self.assertRaises(StageFailure):life.check_budget()
        finally:life.close()
    def test_one_worker_and_queue_cap_retained(self):
        for i in range(16):self.enqueue(request='q'+str(i))
        with self.assertRaises(Invalid):self.enqueue(request='overflow')
        self.assertIsNotNone(self.l.claim(['NS']));self.assertIsNone(self.l.claim(['NS']))
    def test_lifetime_task_limit_removed(self):
        tid=self.enqueue()
        with self.l.connect() as c:
            c.execute("UPDATE m3_tasks SET state='unverified' WHERE id=?",(tid,))
            cols=[r[1] for r in c.execute('PRAGMA table_info(m3_tasks)') if r[1]!='seq']
            seed=dict(c.execute('SELECT * FROM m3_tasks WHERE id=?',(tid,)).fetchone())
            for i in range(500):
                row=dict(seed,id='lean_'+format(i,'032x'),request='seed'+str(i))
                c.execute('INSERT INTO m3_tasks('+','.join(cols)+') VALUES('+','.join('?' for x in cols)+')',[row[x] for x in cols])
        self.assertIsNotNone(self.enqueue(request='beyond500'))
    def test_workspace_count_past32(self):
        for n in range(40):self.create(request='ws'+str(n))
        with self.w.connect() as c:self.assertEqual(c.execute('SELECT count(*) FROM m5_workspaces').fetchone()[0],40)
    def test_revisions_past32_are_immutable(self):
        wid=self.create();parent=None
        for n in range(40):parent=self.w.save('NS',wid,'rev'+str(n),parent,'proof_body','-- '+str(n)+'\ntrivial')
        self.assertEqual(self.w.revision('NS',wid,parent)['source'],'-- 39\ntrivial')
        with self.w.connect() as c:self.assertEqual(c.execute('SELECT count(*) FROM m5_revisions').fetchone()[0],40)
    def test_idempotency_and_conflicts_remain(self):
        tid=self.enqueue();self.assertEqual(tid,self.enqueue())
        with self.assertRaises(Invalid):self.l.enqueue('NS','one','different','c',{}, {'fixture':True},'x','x',{'declarations':[]},None)
        wid=self.create();self.assertEqual(wid,self.create())
        with self.assertRaises(Invalid):self.w.create('NS','h','c','one',dict(kind='lean_goal',term='False'))
        revision=self.w.save('NS',wid,'r',None,'proof_body','trivial')
        self.assertEqual(revision,self.w.save('NS',wid,'r',None,'proof_body','trivial'))
        with self.assertRaises(Invalid):self.w.save('NS',wid,'new',None,'proof_body','trivial')
        with self.assertRaises(Invalid):self.w.save('NS',wid,'r',None,'proof_body','sorry')
    def test_source_and_target_bounds_remain(self):
        wid=self.create()
        for source in ['x'*65537,'x\0','']:
            with self.assertRaises(Invalid):self.w.save('NS',wid,'bad',None,'proof_body',source)
        with self.assertRaises(Invalid):self.w.create('NS','h','c','bad',dict(kind='lean_goal',term='x'*32769))
        with self.assertRaises(Invalid):self.w.create('NS','h','c','bad',dict(kind='lean_goal',term='True',imports=['C:/host']))
    def test_other_research_stays_capped_and_isolated(self):
        tid=self.enqueue('OTHER')
        for n in range(3):
            a=self.l.claim(['OTHER']);self.l.finish(a,'unverified',{},1,1,[])
            if n<2:self.l.retry('OTHER',tid,'h','r'+str(n))
        with self.assertRaises(Invalid):self.l.retry('OTHER',tid,'h','exhausted')
        for n in range(32):self.create('OTHER','w'+str(n))
        with self.assertRaises(Invalid):self.create('OTHER','overflow')
    def test_unknown_profile_cannot_open_limits(self):
        doc=copy.deepcopy(self.profile.document);doc['payload']['mode']='anything'
        doc['sha256']=digest(canonical(doc['payload']))
        with self.assertRaises(Invalid):ExecutionProfile(doc)
        doc=copy.deepcopy(self.profile.document);doc['sha256']='0'*64
        with self.assertRaises(Invalid):ExecutionProfile(doc)
    def test_effective_limits_are_null_with_costs_separate(self):
        result=self.profile.budget(dict(policy=self.l.config,task_usage_including_active_reservations=dict(attempts=99)), 'NS')
        for k in CUMULATIVE:self.assertIsNone(result['policy'][k])
        self.assertEqual(result['policy']['attempt_wall'],240)
        self.assertEqual(result['recorded_capped_policy']['batch_attempts'],12)
        self.assertEqual(result['task_usage_including_active_reservations']['attempts'],99)
    def test_restarted_profile_keeps_costs(self):
        self.enqueue();a=self.l.claim(['NS']);self.l.finish(a,'unverified',{},2,1,[])
        again=ContinuousLedger(self.path,CONFIG,self.profile)
        with again.connect() as c:self.assertEqual(again.usage(c,task=a['task']['id'])['wall'],2)
    def test_profile_recorded_on_new_attempts(self):
        self.enqueue();a=self.l.claim(['NS']);self.l.finish(a,'unverified',{},1,1,[])
        with self.l.connect() as c:result=json.loads(c.execute('SELECT result FROM m3_attempts WHERE id=?',(a['id'],)).fetchone()[0])
        self.assertEqual(result['execution_policy_fingerprint'],self.profile.fingerprint)
        self.assertFalse(result['cumulative_limits_enforced'])
    def test_install_rejects_wrong_proof_identity(self):
        with self.assertRaises(Invalid):install(SimpleNamespace(fingerprint='f'*64),self.profile.document,['NS'],OUT)
    def test_install_rejects_changed_core(self):
        with self.assertRaises(Invalid):install(SimpleNamespace(fingerprint='0'*64),self.profile.document,['NS'],OUT)
    def test_admission_copies_change_only_lifetime_guards(self):
        for base,new,message in [(Ledger.enqueue,ContinuousLedger.enqueue,'bounded task quota reached'),
             (Workspaces.create,ContinuousWorkspaces.create,'workspace quota reached'),
             (Workspaces.save,ContinuousWorkspaces.save,'revision quota reached')]:
            a=ast.parse(textwrap.dedent(inspect.getsource(base))).body[0]
            b=ast.parse(textwrap.dedent(inspect.getsource(new))).body[0]
            class RemoveQuota(ast.NodeTransformer):
                count=0
                def visit_If(self,node):
                    if any(isinstance(x,ast.Constant) and x.value==message for x in ast.walk(node)):
                        self.count+=1;return None
                    return self.generic_visit(node)
            remover=RemoveQuota();a=remover.visit(a);self.assertEqual(remover.count,1)
            b.body=b.body[1:]
            self.assertEqual(ast.dump(a,include_attributes=False),ast.dump(b,include_attributes=False))

if __name__=='__main__':unittest.main(verbosity=2)
