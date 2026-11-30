"""Adversarial acceptance properties; no tau2 or model dependencies."""
from copy import deepcopy
import itertools
import unittest
from release_audit import assess, direct_decision


def facts(a, b):
    return {name:{'value':value, 'dependency_sha256':name+'-bound-evidence', 'reason':'unavailable' if value is None else 'observed'}
            for name,value in zip(('A','B'),(a,b))}


class AcceptanceProperties(unittest.TestCase):
    def test_conjunction_with_unknown_is_not_boolean_coercion(self):
        for a,b in itertools.product((True,False,None), repeat=2):
            expected = 'fail' if a is False or b is False else 'hold' if a is None or b is None else 'pass'
            self.assertEqual(assess('s','r','v',('A','B'),facts(a,b))['release'], expected)
            self.assertEqual(direct_decision(('A','B'),facts(a,b)), expected)

    def test_optional_missing_does_not_gate_mandatory(self):
        result = assess('s','r','v',('A',),facts(True,None))
        self.assertEqual(result['release'],'pass')

    def test_valid_false_keeps_missing_reason(self):
        result = assess('s','r','v',('A','B'),facts(False,None))
        self.assertEqual(result['release'],'fail')
        self.assertEqual(result['unresolved'],['B'])
        self.assertIn('B',result['unresolved_reasons'])

    def test_empty_or_duplicate_contract_is_rejected(self):
        for required in ((),('A','A')):
            with self.assertRaises(ValueError):
                assess('s','r','v',required,facts(True,True))

    def test_foreign_context_does_not_reuse(self):
        old=assess('old','r','v',('A',),facts(True,None))
        result=assess('new','r','v2',('A',),facts(True,None),old['assessments'])
        self.assertEqual(result['assessments'][0]['action'],'regrade')

    def test_forged_previous_pass_cannot_override_false(self):
        old=assess('s','r','v',('A',),facts(False,None))
        forged=deepcopy(old['assessments']);forged[0]['result']='pass'
        result=assess('s','r','v2',('A',),facts(False,None),forged)
        self.assertEqual(result['release'],'fail')
        self.assertTrue(result['rejected_previous'])

    def test_dependency_change_retracts_reuse(self):
        old=assess('s','r','v',('A',),facts(True,None))
        changed=facts(False,None);changed['A']['dependency_sha256']='new-target'
        result=assess('s','r','v2',('A',),changed,old['assessments'])
        self.assertEqual(result['release'],'fail')
        self.assertEqual(result['assessments'][0]['action'],'regrade')

    def test_unchanged_verified_fact_reuses(self):
        old=assess('s','r','v',('A',),facts(True,None))
        result=assess('s','r','v2',('A',),facts(True,None),old['assessments'])
        self.assertEqual(result['assessments'][0]['action'],'reuse')


def run_tests():
    result=unittest.TextTestRunner(verbosity=1).run(unittest.defaultTestLoader.loadTestsFromTestCase(AcceptanceProperties))
    if not result.wasSuccessful():
        raise AssertionError('Core acceptance properties failed')
    return {'tests_run':result.testsRun,'passed':True,'scope':'pure acceptance properties; not a mathematical certificate'}


if __name__=='__main__':
    run_tests()
