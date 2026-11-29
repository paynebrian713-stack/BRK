"""SQLite quota tests only. No Lean execution or mathematical acceptance is simulated."""
from pathlib import Path
import hashlib,json,os,sys,tempfile,unittest
OUT=Path(os.environ.get('BRK_RUNTIME_OUTPUTS',str(Path(__file__).resolve().parents[1])))
sys.path[:0]=[str(OUT/n) for n in ('brk_arch_m3_20261128','brk_arch_m2_20261128','brk_arch_m1_20261128','brk_v02','brk_lean_gateway')]
from ledger import Ledger
from registry import Invalid,canonical
CONFIG=dict(batch_attempts=12,batch_wall=2880.0,batch_cpu=2160.0)

class QuotaTests(unittest.TestCase):
    def setUp(self):
        self.tmp=tempfile.TemporaryDirectory();self.addCleanup(self.tmp.cleanup)
        self.path=Path(self.tmp.name)/'tasks.db';self.l=Ledger(self.path,CONFIG)
        for n in range(4):
            tid=self.enqueue('NS','old'+str(n))
            for k in range(3):
                a=self.l.claim(['NS']);self.assertEqual(a['task']['id'],tid)
                self.assertTrue(self.l.finish(a,'unverified',{},1.0,.5,[]))
                if k<2:self.l.retry('NS',tid,'h','retry'+str(n)+str(k))
        self.target=self.enqueue('NS','blocked')
        self.assertIsNone(self.l.claim(['NS']))
        self.assertEqual(self.l.task('NS',self.target)['state'],'budget-exhausted')
        self.budget=self.l.task('NS',self.target)['budget']
    def enqueue(self,rid,request,head='h'):
        return self.l.enqueue(rid,request,head,'c',{}, {'fixture':True},'-- not compiled','no mathematical target',{'declarations':[]},None)
    def grant(self,**kw):
        args=dict(rid='NS',tid=self.target,head='h',request='operator-01',added=12,expected_attempts=12,reason='unit-test operator grant')
        args.update(kw);return self.l.grant_batch_attempts(**args)
    def table_hash(self,table):
        with self.l.connect() as c:rows=[list(r) for r in c.execute('SELECT * FROM '+table+' ORDER BY rowid')]
        return hashlib.sha256(canonical(rows).encode()).hexdigest()
    def config(self,budget=None):
        with self.l.connect() as c:return json.loads(c.execute('SELECT config FROM m3_budgets WHERE id=?',(budget or self.budget,)).fetchone()[0])
    def test_additive_same_task_preserves_costs_and_limits(self):
        before=self.table_hash('m3_attempts');record=self.grant()
        self.assertEqual(self.table_hash('m3_attempts'),before)
        self.assertEqual(record['usage_before'],dict(attempts=12,wall=12.0,cpu=6.0))
        self.assertEqual(self.config(),dict(self.l.config,batch_attempts=24))
        a=self.l.claim(['NS']);self.assertEqual(a['task']['id'],self.target)
        self.assertEqual(a['ordinal'],1)
    def test_other_research_and_head_are_isolated(self):
        demo=self.enqueue('DEMO','demo');other=self.enqueue('NS','other-head','other-h')
        with self.l.connect() as c:c.execute("UPDATE m3_tasks SET state='unverified' WHERE id IN (?,?)",(demo,other))
        budgets=[self.l.task(r,t)['budget'] for r,t in [('DEMO',demo),('NS',other)]]
        self.grant()
        for b in budgets:self.assertEqual(self.config(b)['batch_attempts'],12)
    def test_duplicate_request_does_not_add_or_requeue(self):
        r=self.grant();a=self.l.claim(['NS']);r2=self.grant()
        self.assertTrue(r2['already_applied']);self.assertEqual(r['grant_id'],r2['grant_id'])
        self.assertEqual(self.config()['batch_attempts'],24)
        self.assertEqual(self.l.task('NS',self.target)['state'],'running')
    def test_request_collision_rejects(self):
        self.grant()
        with self.assertRaises(Invalid):self.grant(added=13)
    def test_stale_usage_rolls_back(self):
        before=self.table_hash('m3_meta')
        with self.assertRaises(Invalid):self.grant(expected_attempts=11)
        self.assertEqual(self.table_hash('m3_meta'),before)
        self.assertEqual(self.config()['batch_attempts'],12)
    def test_stale_head_and_research_reject(self):
        for kw in ({'head':'stale'},{'rid':'DEMO'}):
            with self.assertRaises(Invalid):self.grant(**kw)
    def test_pending_queue_rejects(self):
        self.enqueue('DEMO','queued')
        with self.assertRaises(Invalid):self.grant()
    def test_active_attempt_rejects(self):
        self.enqueue('DEMO','running');self.l.claim(['DEMO'])
        with self.assertRaises(Invalid):self.grant()
    def test_started_target_rejects(self):
        self.grant();a=self.l.claim(['NS']);self.l.finish(a,'budget-exhausted',{},0,0,[])
        with self.assertRaises(Invalid):self.grant(request='new',expected_attempts=13)
    def test_mismatched_batch_owner_rejects(self):
        with self.l.connect() as c:c.execute('UPDATE m3_budgets SET research=? WHERE id=?',('DEMO',self.budget))
        with self.assertRaises(Invalid):self.grant()
    def test_hard_ceiling_rejects(self):
        with self.assertRaises(Invalid):self.grant(added=39)
        self.assertEqual(self.config()['batch_attempts'],12)
    def test_invalid_increment_rejects(self):
        for value in [0,-1,True,1.5,51]:
            with self.assertRaises(Invalid):self.grant(added=value)
    def test_time_limits_cannot_be_bypassed(self):
        for column in ['charged_wall','charged_cpu']:
            with self.l.connect() as c:
                old=c.execute('SELECT '+column+' FROM m3_attempts LIMIT 1').fetchone()[0]
                c.execute('UPDATE m3_attempts SET '+column+'=100000 WHERE rowid=(SELECT min(rowid) FROM m3_attempts)')
            before=self.table_hash('m3_meta')
            with self.assertRaises(Invalid):self.grant()
            self.assertEqual(self.config()['batch_attempts'],12);self.assertEqual(self.table_hash('m3_meta'),before)
            with self.l.connect() as c:c.execute('UPDATE m3_attempts SET '+column+'=? WHERE rowid=(SELECT min(rowid) FROM m3_attempts)',(old,))
    def test_restart_accepts_recorded_override_only(self):
        self.grant();l2=Ledger(self.path,CONFIG)
        self.assertEqual(l2.task('NS',self.target)['state'],'queued')
        self.assertIsNotNone(l2.claim(['NS']))
    def test_silent_override_rejected_at_restart_and_claim(self):
        with self.l.connect() as c:
            c.execute('UPDATE m3_budgets SET config=? WHERE id=?',(canonical(dict(self.l.config,batch_attempts=24)),self.budget))
            c.execute("UPDATE m3_tasks SET state='queued' WHERE id=?",(self.target,))
        with self.assertRaises(Invalid):Ledger(self.path,CONFIG)
        with self.assertRaises(Invalid):self.l.claim(['NS'])
    def test_modified_grant_rejected(self):
        r=self.grant()
        with self.l.connect() as c:c.execute('UPDATE m3_meta SET value=? WHERE key=?',('{}','quota_grant:'+r['grant_id']))
        with self.assertRaises(Invalid):Ledger(self.path,CONFIG)
    def test_future_task_reuses_effective_batch_config(self):
        self.grant();new=self.enqueue('NS','next')
        self.assertEqual(self.l.task('NS',new)['budget'],self.budget)
        self.assertEqual(self.config()['batch_attempts'],24)
    def test_no_acceptance_or_retry_record_written(self):
        before={t:self.table_hash(t) for t in ['m3_attempts','m3_stages','m3_artifacts','m3_retries','m3_declarations']}
        self.grant()
        self.assertEqual(before,{t:self.table_hash(t) for t in before})
        self.assertIsNone(self.l.task('NS',self.target)['current_attempt'])

if __name__=='__main__':unittest.main(verbosity=2)
