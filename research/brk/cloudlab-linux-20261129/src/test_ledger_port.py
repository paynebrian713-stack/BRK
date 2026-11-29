"""Focused runtime regressions. Fixtures are transition tests, never mathematical evidence."""
from pathlib import Path
import sys,tempfile,unittest,json,concurrent.futures,os
OUT=Path(os.environ.get('BRK_SOURCE','/local/brk/src'))
sys.path[:0]=[str(OUT/n) for n in ('brk_arch_m5_20261128','brk_arch_m3_20261128','brk_arch_m2_20261128','brk_arch_m1_20261128','brk_v02','brk_lean_gateway','brk_rollout_m5_20261128')]
from ledger import Ledger
from registry import Invalid,canonical,digest
from continuous_execution import ContinuousLedger,ExecutionProfile,CORE_PATHS
class LedgerPort(unittest.TestCase):
 def setUp(self):
    self.tmp=tempfile.TemporaryDirectory();self.addCleanup(self.tmp.cleanup);self.now=1000.;self.path=Path(self.tmp.name)/'tasks.db'
 def ledger(self):return Ledger(self.path,dict(lease_seconds=2),clock=lambda:self.now)
 def enqueue(self,l,request='r',rid='TEST'):
    return l.enqueue(rid,request,'head','contract',dict(scope='finite',context_version=1,budget_version=1),{},'source','statement',dict(declarations=['Fixture.candidate']),None)
 def test_concurrent_idempotency(self):
    l=self.ledger()
    with concurrent.futures.ThreadPoolExecutor(max_workers=8) as p:ids=list(p.map(lambda _:self.enqueue(l),range(8)))
    self.assertEqual(len(set(ids)),1)
 def test_expired_owner_cannot_publish(self):
    l=self.ledger();t=self.enqueue(l);a=l.claim({'TEST'});self.now+=3
    self.assertFalse(l.finish(a,'verified-lemma',{},1,1,[]));self.assertEqual(l.task('TEST',t)['state'],'interrupted-unverified')
 def test_unknown_cost_full_reservation(self):
    l=self.ledger();self.enqueue(l);a=l.claim({'TEST'});l.begin_stage(a,'missing-measurement')
    l.finish(a,'verified-lemma',{},.01,0,[])
    with l.connect() as c:r=c.execute('SELECT * FROM m3_attempts').fetchone()
    self.assertEqual((r['state'],r['measurement_complete'],r['charged_wall'],r['charged_cpu']),('interrupted-unverified',0,240,180))
 def test_context_isolation(self):
    l=self.ledger();t=self.enqueue(l)
    with self.assertRaises(Invalid):l.task('OTHER',t)
 def test_authenticated_cursor_rejects_tamper(self):
    l=self.ledger();token=l.token(dict(kind='test',context='one'));self.assertEqual(l.untoken(token)['context'],'one')
    with self.assertRaises(Invalid):l.untoken(token[:-1]+'z')
 def test_cumulative_mode_retains_usage(self):
    p=dict(schema_version=1,mode='continuous-research-v1',research_ids=['TEST'],proof_verifier_fingerprint='0'*64,authorized_by='test transition authorization',sources={x:'0'*64 for x in CORE_PATHS})
    profile=ExecutionProfile(dict(payload=p,sha256=digest(canonical(p))))
    l=ContinuousLedger(self.path,dict(batch_attempts=1,task_attempts=1),profile)
    first=self.enqueue(l,'first');a=l.claim({'TEST'});l.finish(a,'unverified',{},1,1,[])
    second=self.enqueue(l,'second');a=l.claim({'TEST'});self.assertEqual(a['task']['id'],second)
    l.finish(a,'unverified',{},1,1,[])
    with l.connect() as c:self.assertEqual(l.usage(c,budget=l.task('TEST',first)['budget'])['attempts'],2)
 def test_single_active_owner(self):
    l=self.ledger();self.enqueue(l,'one');self.enqueue(l,'two');self.assertIsNotNone(l.claim({'TEST'}));self.assertIsNone(l.claim({'TEST'}))
if __name__=='__main__':unittest.main(verbosity=2)
