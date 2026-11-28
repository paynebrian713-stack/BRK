"""Synthetic reviewer declarations below are test fixtures, never actual expert reviews."""
import copy
import json
from pathlib import Path
import subprocess
import sys
import tempfile
import sqlite3
import unittest
from unittest.mock import patch
import zipfile
from brk import Rejected
from researchdebtbench.development import build
from researchdebtbench.review import (prepare,public_metadata,ReviewLog,preflight,
    structural_fingerprint,load_packet,review_template)


class ResearchReviewTests(unittest.TestCase):
    def setUp(self):
        self.temp=tempfile.TemporaryDirectory();self.addCleanup(self.temp.cleanup)
        self.root=Path(self.temp.name);self.tasks,self.gold=build()
        self.folder=self.root/'packet';self.meta=public_metadata(self.tasks)
        self.packet=prepare(self.tasks,self.meta,self.folder)
        self.log=ReviewLog(self.root/'reviews.sqlite3')

    def report(self,role='mathematics',reviewer='test-fixture-reviewer-1'):
        result=review_template(self.packet,self.tasks,role)
        result.update(reviewer_id=reviewer,source='external-human',independence_declared=True,gold_access='not-seen')
        for j in result['judgments']:
            j.update(judgment='accept',proposed_decision=self.gold[j['id']],rationale='Synthetic unit-test judgment, not a real external review.')
        return result

    def protocol(self):
        return dict(model_version='test-only',prompt_digest='0'*64,tools_version='test-only',
            primary_endpoint='test-only',analysis_plan='test-only',stop_rule='test-only',token_budget=10,
            wall_seconds_budget=10,human_seconds_budget=10,repeats=1,sample_size=1,model_cost_budget=1)

    def test_connections_close_on_normal_return_retry_and_conflict(self):
        real_connect=sqlite3.connect;connections=[]
        def tracked(*args,**kwargs):
            db=real_connect(*args,**kwargs);connections.append(db);return db
        with patch('researchdebtbench.review.sqlite3.connect',side_effect=tracked):
            log=ReviewLog(self.root/'close.sqlite3')
            report=self.report()
            first=log.record(self.folder,'close-check',report)
            self.assertEqual(log.record(self.folder,'close-check',report),first)
            changed=copy.deepcopy(report);changed['reviewer_id']='different-test-reviewer'
            with self.assertRaises(Rejected):log.record(self.folder,'close-check',changed)
            self.assertEqual(log.status(self.folder)['review_events'],1)
        self.assertEqual(len(connections),5)
        # Keeping every handle alive makes this regression independent of GC.
        for db in connections:
            with self.assertRaises(sqlite3.ProgrammingError):db.execute('SELECT 1')

    def gate(self,protocol=None):
        return preflight(self.folder,self.log,self.tasks,self.meta['family_ids'],protocol or {})

    def test_packet_has_only_tasks_pending_templates_and_guide(self):
        self.assertEqual(set(p.name for p in self.folder.iterdir()),
            {'packet.json','tasks.json','mathematics.template.json','formal-methods.template.json','REVIEWER_GUIDE.md'})
        for role in ('mathematics','formal-methods'):
            template=json.loads((self.folder/(role+'.template.json')).read_text())
            self.assertIsNone(template['reviewer_id'])
            self.assertTrue(all(j['judgment']=='pending' for j in template['judgments']))

    def test_public_unreviewed_dataset_cannot_be_a_holdout(self):
        result=self.gate()
        self.assertEqual(result['status'],'blocked');self.assertFalse(result['heldout_validated'])
        self.assertIn('not-declared-private',result['blockers'])
        self.assertEqual(len(result['development_copy_ids']),14)
        self.assertIn('missing-review:mathematics',result['blockers'])

    def test_record_idempotence_and_conflicting_retry(self):
        r=self.report();event=self.log.record(self.folder,'one',r)
        self.assertEqual(event,self.log.record(self.folder,'one',r))
        other=copy.deepcopy(r);other['gold_access']='seen'
        with self.assertRaises(Rejected):self.log.record(self.folder,'one',other)

    def test_pending_templates_are_not_completed_external_reviews(self):
        with self.assertRaises(Rejected):self.log.record(self.folder,'pending',review_template(self.packet,self.tasks,'mathematics'))
        self.assertFalse(self.log.status(self.folder)['reported_consensus_complete'])

    def test_fake_test_consensus_still_never_authenticates_people_or_holdout(self):
        self.log.record(self.folder,'math',self.report())
        self.log.record(self.folder,'formal',self.report('formal-methods','test-fixture-reviewer-2'))
        status=self.log.status(self.folder)
        self.assertTrue(status['reported_consensus_complete'])
        self.assertFalse(status['reviewer_identity_authenticated'])
        self.assertFalse(status['independent_mathematical_review_verified'])
        self.assertEqual(self.gate(self.protocol())['status'],'blocked')

    def test_same_person_cannot_fill_both_roles(self):
        self.log.record(self.folder,'math',self.report())
        self.log.record(self.folder,'formal',self.report('formal-methods'))
        self.assertIn('same-reviewer-in-both-roles',self.log.status(self.folder)['blockers'])

    def test_automation_gold_exposure_author_and_custodian_are_disclosed(self):
        for i,change in enumerate([dict(source='automated-assistance'),dict(gold_access='seen'),
                dict(independence_declared=False),dict(reviewer_id='brk-development-process'),dict(reviewer_id='local-operator')]):
            r=self.report();r.update(change);self.log.record(self.folder,'r'+str(i),r)
            self.assertIn('review-not-declared-independent:mathematics',self.log.status(self.folder)['blockers'])

    def test_disagreement_and_revision_remain_unresolved(self):
        self.log.record(self.folder,'math',self.report())
        r=self.report('formal-methods','test-fixture-reviewer-2')
        r['judgments'][0]['proposed_decision']=dict(debt_outcome='unverified',consumer_loss=None,settlement='not-requested')
        r['judgments'][0]['judgment']='revise'
        self.log.record(self.folder,'formal',r)
        status=self.log.status(self.folder)
        self.assertEqual(status['disagreements'],['case-001'])
        self.assertFalse(status['reported_consensus_complete'])

    def test_latest_append_can_withdraw_previously_accepted_review(self):
        self.log.record(self.folder,'math',self.report())
        self.log.record(self.folder,'formal',self.report('formal-methods','test-fixture-reviewer-2'))
        r=self.report();r['judgments'][0]['judgment']='pending'
        self.log.record(self.folder,'withdraw',r)
        status=self.log.status(self.folder)
        self.assertEqual(status['review_events'],3);self.assertFalse(status['reported_consensus_complete'])

    def test_wrong_packet_missing_duplicate_and_blank_rationale_rejected(self):
        original=self.report()
        for mode in range(4):
            r=copy.deepcopy(original)
            if mode==0:r['packet_id']='wrong'
            if mode==1:r['judgments'].pop()
            if mode==2:r['judgments'].append(r['judgments'][0])
            if mode==3:r['judgments'][0]['rationale']=' '
            with self.assertRaises(Rejected):self.log.record(self.folder,'bad'+str(mode),r)

    def test_task_edits_require_new_packet_and_new_reviews(self):
        tasks=json.loads((self.folder/'tasks.json').read_text());tasks[0]['contract']['budget_version']='changed'
        (self.folder/'tasks.json').write_text(json.dumps(tasks))
        with self.assertRaises(Rejected):load_packet(self.folder)

    def test_simple_renaming_and_new_versions_cannot_hide_development_copy(self):
        original=self.tasks[0];task=copy.deepcopy(original);task['id']='case-101'
        c=task['contract'];c['research']='new';c['context_version']='new';c['budget_version']='new'
        c['debts'][0]['name']='renamed-a';c['debts'][1]['name']='renamed-b';c['root']='renamed-a'
        c['debts'][0]['goal']='X';c['debts'][1]['goal']=['and','X','Y']
        task['query_debt']='renamed-a';task['proposals'][0]['source']='renamed-a';task['proposals'][0]['target']='renamed-b'
        self.assertEqual(structural_fingerprint(task),structural_fingerprint(original))
        private=dict(visibility='custodian-reported-private',custodian_id='test-custodian',author_ids=['test-author'],
            derived_from_public_development=False,answer_custody='custodian-reported-only',family_ids={'case-101':'claimed-new-family'})
        folder=self.root/'candidate';prepare([task],private,folder)
        result=preflight(folder,self.log,self.tasks,self.meta['family_ids'],self.protocol())
        self.assertIn('development-copy-or-simple-renaming',result['blockers'])

    def test_fixed_protocol_budget_fields_cannot_be_unknown(self):
        result=self.gate()
        self.assertIn('protocol-missing:token_budget',result['blockers'])
        self.assertIn('protocol-missing:model_version',result['blockers'])

    def test_preflight_can_only_be_ready_for_human_custodian_check(self):
        # Entirely synthetic declarations exercise the positive process branch.
        # This does not establish external authorship or actual private custody.
        tasks=copy.deepcopy(self.tasks[:1]);tasks[0]['contract']['debts'][1]['goal']=['and','P',['and','Q','R']]
        folder=self.root/'synthetic-private'
        metadata=dict(visibility='custodian-reported-private',custodian_id='test-custodian',author_ids=['test-author'],
            derived_from_public_development=False,answer_custody='custodian-reported-only',family_ids={'case-001':'test-new-family'})
        packet=prepare(tasks,metadata,folder)
        for i,role in enumerate(('mathematics','formal-methods')):
            r=review_template(packet,tasks,role)
            r.update(reviewer_id='test-external-'+str(i),source='external-human',independence_declared=True,gold_access='not-seen')
            r['judgments'][0].update(judgment='accept',proposed_decision=self.gold['case-001'],rationale='Synthetic test fixture.')
            self.log.record(folder,'new-'+role,r)
        result=preflight(folder,self.log,self.tasks,self.meta['family_ids'],self.protocol())
        self.assertEqual(result['status'],'ready-for-custodian-check')
        self.assertFalse(result['heldout_validated']);self.assertFalse(result['independent_evaluation_completed'])

    def test_nonfinite_protocol_and_invalid_prompt_digest(self):
        p=self.protocol();p['model_cost_budget']=float('nan')
        with self.assertRaises(Rejected):self.gate(p)
        p=self.protocol();p['prompt_digest']='not-a-frozen-prompt'
        self.assertIn('protocol-invalid:prompt_digest',self.gate(p)['blockers'])

    def test_zip_is_allowlisted_and_changed_templates_are_rejected(self):
        (self.folder/'gold.json').write_text('SHOULD NOT BE SENT')
        cmd=[sys.executable,'-m','researchdebtbench.review_cli','zip','--packet',str(self.folder),'--out',str(self.root/'review.zip')]
        run=subprocess.run(cmd,capture_output=True,text=True,encoding='utf-8',timeout=30)
        self.assertEqual(run.returncode,0,run.stderr)
        with zipfile.ZipFile(self.root/'review.zip') as archive:self.assertNotIn('gold.json',archive.namelist())
        (self.folder/'mathematics.template.json').write_text(json.dumps(self.report()))
        cmd[-1]=str(self.root/'unsafe.zip')
        self.assertNotEqual(subprocess.run(cmd,capture_output=True,timeout=30).returncode,0)
        self.assertFalse((self.root/'unsafe.zip').exists())


if __name__=='__main__':unittest.main()
