"""Known controls for effect boundaries, not mathematical or efficiency discovery."""
import copy
import importlib.util
import io
import json
import shutil
import sys
import tempfile
import unittest
from pathlib import Path
from unittest.mock import patch

sys.dont_write_bytecode = True
ROOT = Path(__file__).resolve().parent
spec = importlib.util.spec_from_file_location('preview', ROOT/'preview.py')
p = importlib.util.module_from_spec(spec)
spec.loader.exec_module(p)


def case(name='01-archival-conditional-target'):
    return p.json_value((ROOT/'cases'/(name+'.json')).read_bytes())


def run(value, **kwargs):
    return p.preview(value, p.Sources(ROOT), **kwargs)


def action(result, name):
    return next(x for x in result['actions'] if x['action'] == name)


class PreviewBoundaries(unittest.TestCase):
    def test_real_change_old_S_does_not_directly_cover_joint_target(self):
        r = run(case('02-real-S-to-joint-old-evidence'))
        self.assertTrue(r['mathematical_impact']['target_changed'])
        self.assertFalse(r['mathematical_impact']['declared_evidence_target_matches_proposed_target'])
        self.assertIn('bridge-or-new-proof', r['mathematical_impact']['classification'])
        self.assertFalse(r['formal_acceptance_granted'])

    def test_real_joint_receipt_is_retained_without_claiming_freshness(self):
        r = run(case('03-real-joint-own-evidence'))
        self.assertTrue(r['mathematical_impact']['declared_evidence_target_matches_proposed_target'])
        new = r['historical_evidence']['after']
        self.assertEqual(new['task_id'], 'lean_c5b83269d2734aa09d46637e1ce2a1a6')
        self.assertEqual(new['recorded_state'], 'verified-lemma')
        self.assertTrue(new['recorded_current'])
        self.assertIsNone(new['current_now'])

    def test_explicit_hypotheses_do_not_make_an_archived_conditional_theorem_invalid(self):
        value = case()
        text = p.Sources(ROOT).read('S_target.json')['term']
        self.assertIn('Hyp chi C0 C1 →', text)
        r = run(value)
        self.assertEqual(r['mathematical_impact']['classification'], 'same-declared-evidence-target-in-listed-footprint')
        self.assertEqual(r['historical_evidence']['after']['recorded_state'], 'verified-lemma')

    def test_pure_description_change_does_not_force_a_math_target_change(self):
        r = run(case('04-description-only'))
        self.assertFalse(r['mathematical_impact']['target_changed'])
        self.assertEqual(r['mathematical_impact']['changed_use_facets'], [])

    def test_STATUS_can_change_current_use_while_old_theorem_is_unchanged(self):
        r = run(case('05-status-consumer-change'))
        self.assertFalse(r['mathematical_impact']['target_changed'])
        self.assertIn('consumer', r['mathematical_impact']['changed_use_facets'])
        self.assertEqual(action(r, 'replace_consumer')['suggested_route'], 'DECIDE')
        self.assertEqual(action(r, 'explore')['suggested_route'], 'PROBE')

    def test_partial_dependency_graph_never_means_global_no_impact(self):
        r = run(case())
        self.assertTrue(any('not extracted' in x for x in r['unknowns']))
        self.assertIn('not an extracted complete proof DAG', r['mathematical_impact']['coverage_authority'])

    def test_fake_complete_annotation_is_not_a_proof(self):
        value = case(); value['coverage']['complete'] = True
        value['coverage']['uncovered'] = []
        r = run(value)
        self.assertIn('declared footprint', r['mathematical_impact']['coverage_authority'])
        self.assertFalse(r['formal_acceptance_granted'])
        self.assertIsNone(r['historical_evidence']['after']['current_now'])

    def test_forged_checked_bridge_or_human_label_cannot_upgrade(self):
        r = run(case('06-asserted-bridge-no-upgrade'))
        self.assertIn('bridge-or-new-proof', r['mathematical_impact']['classification'])
        self.assertTrue(any('proposals only' in x for x in r['remaining_obligations']))
        self.assertEqual(action(r, 'claim_current_acceptance')['suggested_route'], 'BLOCK')

    def test_actual_unknown_does_not_delete_a_supplied_upper_bound(self):
        r = run(case('07-unknown-actual-plus-bound'))
        self.assertEqual([x['kind'] for x in r['cost_observations']], ['unknown', 'upper_bound'])
        self.assertIsNone(r['cost_observations'][0]['value'])
        self.assertEqual(r['cost_observations'][1]['value'], '12')
        self.assertIn('not proved', r['cost_observations'][1]['bound_authority'])
        self.assertEqual(action(r, 'explore')['suggested_route'], 'PROBE')

    def test_continuous_null_ceiling_means_unbounded_not_unknown_or_old_cap(self):
        r = run(case())
        limits = r['operational_impact']['supplied_policy']['cumulative_limits']
        self.assertEqual(limits['task_attempts']['meaning'], 'unbounded')
        self.assertIsNone(limits['task_attempts']['value'])
        self.assertNotIn('12', json.dumps(limits))

    def test_capped_null_has_no_implicit_unlimited_semantics(self):
        value = case(); value['after']['execution_policy']['mode'] = 'capped'
        value['after']['execution_policy']['cumulative_limits_enforced'] = True
        r = run(value)
        self.assertEqual(r['operational_impact']['supplied_policy']['cumulative_limits']['task_attempts']['meaning'], 'unknown')

    def test_continuous_mode_does_not_resurrect_a_recorded_old_ceiling(self):
        value = case(); value['after']['execution_policy']['cumulative_limits']['task_attempts'] = 12
        with self.assertRaisesRegex(p.Invalid, 'recorded old caps'):run(value)

    def test_later_policy_change_invalidates_preview_for_action_not_theorem(self):
        value = case(); later = copy.deepcopy(value['context_at_preview'])
        later['authorization_epoch'] = 'revoked-or-changed'
        r = run(value, fresh_context=later)
        self.assertTrue(r['basis']['stale_against_supplied_context'])
        self.assertFalse(r['mathematical_impact']['target_changed'])
        self.assertEqual(action(r, 'explore')['suggested_route'], 'BLOCK')
        self.assertEqual(r['historical_evidence']['after']['recorded_state'], 'verified-lemma')

    def test_cosmetic_context_note_does_not_expire_the_preview(self):
        value = case(); later = copy.deepcopy(value['context_at_preview']); later['note'] = 'edited prose'
        r = run(value, fresh_context=later)
        self.assertFalse(r['basis']['stale_against_supplied_context'])

    def test_existing_declared_delegation_does_not_repeat_DECIDE(self):
        r = run(case('09-declared-existing-authorization'))
        a = action(r, 'replace_consumer')
        self.assertEqual(a['suggested_route'], 'EXECUTE')
        self.assertFalse(a['permission_granted'])
        self.assertIn('executor must validate', a['reason'])

    def test_other_action_or_target_does_not_inherit_a_delegation(self):
        value = case('09-declared-existing-authorization')
        value['after']['use']['consumer'] = 'a different actual change'
        self.assertEqual(action(run(value), 'replace_consumer')['suggested_route'], 'DECIDE')

    def test_coarse_actor_or_operation_label_is_not_exact_delegation(self):
        value = case('05-status-consumer-change')
        value['context_at_preview']['declared_delegations'] = [{'action':'replace_consumer','actor':'human'}]
        self.assertEqual(action(run(value), 'replace_consumer')['suggested_route'], 'DECIDE')

    def test_retiring_does_not_settle_or_guarantee_preservation(self):
        r = run(case('08-retirement-missing-guarantee'))
        self.assertEqual(action(r, 'retire_preserving_guarantee')['suggested_route'], 'PROBE')
        self.assertFalse(r['debt_settlement'])
        self.assertFalse(r['guarantee_replacement'])

    def test_BL_scope_change_is_explorable_but_not_formalized(self):
        r = run(case('10-BL356-scope-expansion'))
        self.assertIn('probability', r['mathematical_impact']['changed_use_facets'])
        self.assertIn('quantifiers', r['mathematical_impact']['changed_use_facets'])
        self.assertEqual(r['historical_evidence']['after']['recorded_state'], 'analysis-only')
        self.assertEqual(action(r, 'explore')['suggested_route'], 'PROBE')

    def test_NS_alternative_sufficient_route_is_not_a_global_BLOCK(self):
        r = run(case('11-NS355-alternative-route'))
        self.assertIn('resource_rule', r['mathematical_impact']['changed_use_facets'])
        self.assertEqual(action(r, 'explore')['suggested_route'], 'PROBE')
        self.assertEqual(action(r, 'save_candidate')['suggested_route'], 'EXECUTE')

    def test_trust_policy_changes_do_not_rewrite_history(self):
        r = run(case('12-trust-policy-change'))
        self.assertTrue(r['trust_impact']['policy_snapshot_changed'])
        self.assertFalse(r['historical_evidence']['records_rewritten'])

    def test_maintenance_closure_does_not_establish_eventual_delivery(self):
        r = run(case('13-closure-is-not-eventual-delivery'))
        self.assertTrue(any('progress argument' in x for x in r['remaining_obligations']))
        self.assertEqual(action(r, 'explore')['suggested_route'], 'PROBE')
        self.assertFalse(r['formal_acceptance_granted'])

    def test_per_round_bound_does_not_establish_finite_lifecycle_total(self):
        r = run(case('14-per-round-is-not-finite-total'))
        self.assertTrue(any('aggregate bound' in x for x in r['remaining_obligations']))
        self.assertEqual(r['cost_observations'][0]['value'], '1')
        self.assertFalse(r['formal_acceptance_granted'])

    def test_missing_use_facet_is_unknown_not_safe(self):
        value = case(); del value['after']['use']['probability']
        self.assertTrue(any('missing use facet: probability' == x for x in run(value)['unknowns']))

    def test_any_extra_use_facet_change_is_reported(self):
        value = case(); value['after']['use']['unrecognized-but-meaningful-dimension'] = 'changed'
        self.assertIn('unrecognized-but-meaningful-dimension', run(value)['mathematical_impact']['changed_use_facets'])

    def test_input_integrity_corruption_is_rejected(self):
        with tempfile.TemporaryDirectory() as temp:
            temp = Path(temp); shutil.copytree(ROOT/'sources', temp/'sources')
            shutil.copyfile(ROOT/'source-manifest.json', temp/'source-manifest.json')
            f = temp/'sources/S_target.json'; f.write_bytes(f.read_bytes()+b' ')
            with self.assertRaisesRegex(p.Invalid, 'source bytes differ'):
                p.preview(case(), p.Sources(temp))

    def test_forged_analysis_quote_is_rejected(self):
        with tempfile.TemporaryDirectory() as temp:
            temp = Path(temp); shutil.copytree(ROOT/'sources', temp/'sources')
            data = p.json_value((temp/'sources/BL356_claim.json').read_bytes())
            data['quoted_text'] = 'This unsupported statement is not present in the source.'
            raw = p.canonical(data); (temp/'sources/BL356_claim.json').write_bytes(raw)
            manifest = p.json_value((ROOT/'source-manifest.json').read_bytes())
            for entry in manifest['files']:
                if entry['file'] == 'BL356_claim.json':entry.update(bytes=len(raw),sha256=p.digest(raw))
            (temp/'source-manifest.json').write_bytes(p.canonical(manifest))
            with self.assertRaisesRegex(p.Invalid, 'must quote exact'):
                p.preview(case('10-BL356-scope-expansion'), p.Sources(temp))

    def test_path_escape_is_rejected(self):
        with self.assertRaisesRegex(p.Invalid, 'remain below root'):
            p.contained(ROOT, '../live-refresh-attempt.json')

    def test_duplicate_or_nonfinite_json_is_rejected(self):
        for raw in (b'{"x":1,"x":2}', b'{"x":NaN}', b'{"x":Infinity}'):
            with self.subTest(raw=raw), self.assertRaises(p.Invalid):p.json_value(raw)

    def test_case_boolean_version_is_not_version_one(self):
        value = case(); value['version'] = True
        with self.assertRaisesRegex(p.Invalid, 'unsupported preview'):run(value)

    def test_numeric_overflow_and_oversized_integer_are_rejected(self):
        for raw in (b'{"x":1e999}', b'{"x":-1e999}', b'{"x":'+b'9'*129+b'}'):
            with self.subTest(raw=raw), self.assertRaises(p.Invalid):p.json_value(raw)

    def test_nonobject_manifest_is_rejected_without_interpreting_it(self):
        with tempfile.TemporaryDirectory() as temp:
            temp = Path(temp); (temp/'source-manifest.json').write_bytes(b'[]')
            with self.assertRaisesRegex(p.Invalid, 'unsupported source manifest'):p.Sources(temp)

    def test_invalid_costs_do_not_become_zero(self):
        for row in ({'kind':'unknown','unit':'s','value':0},
                    {'kind':'measured','unit':'s','value':True},
                    {'kind':'measured','unit':'s','value':'-1'},
                    {'kind':'upper_bound','unit':'s','value':'1'}):
            with self.subTest(row=row), self.assertRaises(p.Invalid):p.cost_preview([row])

    def test_markdown_escapes_case_text(self):
        value = case(); value['id'] = '<script>\n|fake|'
        text = p.markdown(run(value))
        self.assertNotIn('<script>', text)
        self.assertIn('&lt;script&gt;', text)

    def test_sources_are_not_opened_for_writes(self):
        original = io.open
        def read_only(file, mode='r', *args, **kwargs):
            self.assertFalse(any(c in mode for c in 'wax+'))
            return original(file, mode, *args, **kwargs)
        with patch('io.open', read_only):
            run(case())

    def test_all_cases_match_existing_exact_target_comparison(self):
        for file in sorted((ROOT/'cases').glob('[0-9][0-9]-*.json')):
            value = p.json_value(file.read_bytes()); sources = p.Sources(ROOT)
            old = p.target(sources, value['before']['target']); new = p.target(sources, value['after']['target'])
            expected = old == new  # Existing NS129 audit's exact parsed-target baseline.
            r = p.preview(value, sources)
            self.assertEqual(r['mathematical_impact']['target_changed'], not expected)
            self.assertFalse(r['formal_acceptance_granted'])
            self.assertFalse(r['debt_settlement'])
            self.assertTrue(all(not a['permission_granted'] for a in r['actions']))


if __name__ == '__main__':unittest.main(verbosity=2)
