"""Read-only, offline use-impact preview. No proof checking or execution authority.

Uses exact JSON target comparison from the existing NS129 reuse audit. Structured
purpose/dependency annotations are caller declarations, not inferred mathematics.
"""
import argparse
import hashlib
import json
import math
from fractions import Fraction
from pathlib import Path

MAX_BYTES = 4 * 1024 * 1024
FACETS = ('consumer', 'assumptions', 'quantifiers', 'history', 'probability',
          'resource_rule', 'guarantee')
ACTIONS = {'save_candidate', 'explore', 'reuse_archival_record',
           'claim_current_acceptance', 'replace_consumer', 'retire_preserving_guarantee'}
CONTEXT_KEYS = ('head', 'consumer_version', 'trust_policy', 'execution_policy',
                'authorization_epoch', 'declared_delegations')


class Invalid(ValueError):
    pass


def require(test, message):
    if not test:
        raise Invalid(message)


def digest(raw):
    # Same exact byte hash used by certificate-reuse-audit/replay.py.
    return hashlib.sha256(raw).hexdigest()


def canonical(value):
    # Same canonical JSON convention as brk.certified; not semantic equivalence.
    return json.dumps(value, ensure_ascii=True, sort_keys=True,
                      separators=(',', ':'), allow_nan=False).encode('utf-8')


def json_value(raw):
    def pairs(items):
        result = {}
        for k, v in items:
            require(k not in result, 'duplicate JSON key: ' + k)
            result[k] = v
        return result

    def constant(value):
        raise Invalid('non-finite JSON number: ' + value)

    def integer(value):
        require(len(value) <= 128, 'JSON integer exceeds preview size bound')
        return int(value)

    def floating(value):
        require(len(value) <= 128, 'JSON number exceeds preview size bound')
        number = float(value)
        require(math.isfinite(number), 'non-finite JSON numeric result')
        return number

    try:
        return json.loads(raw, object_pairs_hook=pairs, parse_constant=constant,
                          parse_int=integer, parse_float=floating)
    except (ValueError, UnicodeDecodeError, RecursionError) as exc:
        raise Invalid('invalid JSON: ' + str(exc)) from exc


def contained(root, relative):
    require(type(relative) is str and relative, 'expected relative input path')
    part = Path(relative)
    require(not part.is_absolute() and '..' not in part.parts,
            'input path must remain below root')
    path = (root / part).resolve(strict=True)
    require(path.is_relative_to(root), 'input path resolves outside root')
    require(path.is_file() and path.stat().st_size <= MAX_BYTES,
            'input is not a bounded regular file')
    return path


class Sources:
    """Verify every referenced byte against a supplied fixed manifest.

    The manifest is a reproducibility anchor, not a signature or permission grant.
    No input is imported as code, interpreted as a command or written back.
    """
    def __init__(self, root):
        self.root = Path(root).resolve(strict=True)
        self.checked = {}
        raw = contained(self.root, 'source-manifest.json').read_bytes()
        self.manifest_digest = digest(raw)
        manifest = json_value(raw)
        require(type(manifest) is dict and type(manifest.get('version')) is int and manifest['version'] == 1,
                'unsupported source manifest')
        require(type(manifest.get('files')) is list and 0 < len(manifest['files']) <= 256,
                'manifest needs a bounded list of files')
        self.entries = {}
        for entry in manifest['files']:
            require(type(entry) is dict, 'invalid source entry')
            name = entry['file']
            require(type(name) is str and bool(name), 'source name required')
            require(type(entry.get('bytes')) is int and 0 <= entry['bytes'] <= MAX_BYTES,
                    'invalid source byte count')
            require(type(entry.get('sha256')) is str and len(entry['sha256']) == 64
                    and all(c in '0123456789abcdef' for c in entry['sha256']),
                    'invalid source hash')
            require(name not in self.entries, 'duplicate source name')
            self.entries[name] = entry

    def read(self, name, selector=None):
        require(name in self.entries, 'source not in fixed manifest: ' + str(name))
        entry = self.entries[name]
        raw = contained(self.root, 'sources/' + name).read_bytes()
        require(len(raw) == entry['bytes'] and digest(raw) == entry['sha256'],
                'source bytes differ from manifest: ' + name)
        self.checked[name] = entry['sha256']
        if selector == 'text':
            return raw.decode('utf-8')
        value = json_value(raw)
        for key in selector or []:
            require(type(key) in (str, int) and type(key) is not bool,
                    'invalid JSON selector')
            try:
                value = value[key]
            except (KeyError, IndexError, TypeError) as exc:
                raise Invalid('selector outside source ' + name) from exc
        return value


def read_ref(sources, value):
    require(type(value) is dict and set(value) <= {'file', 'selector'}
            and 'file' in value, 'expected source reference')
    return sources.read(value['file'], value.get('selector'))


def target(sources, ref):
    value = read_ref(sources, ref)
    require(type(value) is dict, 'expected target object')
    if value.get('kind') == 'analysis_claim':
        text = read_ref(sources, value['source'])
        require(type(text) is str and type(value.get('quoted_text')) is str
                and value['quoted_text'] and value['quoted_text'] in text,
                'analysis annotation must quote exact bounded source text')
    else:
        require(value.get('kind') == 'lean_goal' and type(value.get('term')) is str
                and type(value.get('imports')) is list,
                'supported targets: saved lean_goal or source-bound analysis_claim')
    return value


def evidence(sources, ref):
    record = read_ref(sources, ref)
    if type(record) is str:
        return {'task_id': None, 'recorded_state': 'analysis-only',
                'recorded_current': None, 'acceptance_identity': None,
                'verifier_fingerprint': None, 'current_now': None,
                'status_authority': 'source text only; no formal acceptance',
                'input_record_sha256': digest(record.encode('utf-8'))}
    require(type(record) is dict, 'expected archived evidence object')
    result = record.get('result', record)
    require(type(result) is dict, 'expected archived evidence result')
    return {
        'task_id': record.get('task_id', record.get('id')),
        'recorded_state': record.get('state'),
        'recorded_current': record.get('current'),
        'acceptance_identity': result.get('acceptance_evidence_identity'),
        'verifier_fingerprint': result.get('verifier_fingerprint'),
        'current_now': None,
        'status_authority': 'archived reported result only; no fresh verification',
        'input_record_sha256': digest(canonical(record)),
    }


def cost_preview(items):
    """Keep observations, estimates and claimed bounds separate, including units."""
    result = []
    for item in items:
        require(type(item) is dict and item.get('kind') in
                ('measured', 'estimated', 'upper_bound', 'unknown'), 'invalid cost kind')
        require(type(item.get('unit')) is str and item['unit'], 'cost unit required')
        row = dict(item)
        amount = item.get('value')
        if item['kind'] == 'unknown':
            require(amount is None, 'unknown actual cost must not carry a number')
        else:
            require(type(amount) in (int, str) and type(amount) is not bool
                    and len(str(amount)) <= 128,
                    'cost must be an exact nonnegative rational')
            try:
                require(Fraction(amount) >= 0, 'negative cost')
            except (ValueError, ZeroDivisionError) as exc:
                raise Invalid('invalid cost rational') from exc
            if item['kind'] == 'upper_bound':
                require(type(item.get('basis')) is str and item['basis'],
                        'bound must identify its justification')
                row['bound_authority'] = 'supplied bound; not proved by this preview'
        result.append(row)
    return result


def execution_policy(policy):
    require(type(policy) is dict, 'execution policy must be explicit or empty')
    if not policy:
        return {'mode': 'unknown', 'authority': 'not refreshed'}
    continuous = policy.get('mode') == 'continuous-research'
    if continuous:
        require(policy.get('cumulative_limits_enforced') is False,
                'continuous policy conflicts with cumulative enforcement')
    limits = {}
    for key, amount in policy.get('cumulative_limits', {}).items():
        if amount is None:
            limits[key] = {'meaning': 'unbounded' if continuous else 'unknown', 'value': None}
        else:
            require(not continuous, 'continuous policy must use effective unbounded cumulative limits, not recorded old caps')
            require(type(amount) is int and amount >= 0, 'invalid execution ceiling')
            limits[key] = {'meaning': 'bounded', 'value': amount}
    return {'mode': policy.get('mode', 'unknown'), 'cumulative_limits': limits,
            'authority': 'supplied policy snapshot; executor must recheck'}


def preview(case, sources, fresh_context=None):
    require(type(case) is dict and type(case.get('version')) is int
            and case['version'] == 1, 'unsupported preview case')
    before, after = case['before'], case['after']
    require(type(before) is dict and type(after) is dict, 'snapshots required')
    old_goal = target(sources, before['target'])
    new_goal = target(sources, after['target'])
    old_record = evidence(sources, before['evidence'])
    new_record = evidence(sources, after['evidence'])
    recorded_goal = target(sources, after['evidence_target'])
    purpose_before, purpose_after = before.get('use', {}), after.get('use', {})
    require(type(purpose_before) is dict and type(purpose_after) is dict, 'uses must be objects')
    changed_facets = sorted(k for k in set(purpose_before) | set(purpose_after)
                            if canonical(purpose_before.get(k)) != canonical(purpose_after.get(k)))
    unknown_facets = [k for k in FACETS if k not in purpose_after or purpose_after[k] is None]
    deps_before, deps_after = before.get('dependencies', {}), after.get('dependencies', {})
    require(type(deps_before) is dict and type(deps_after) is dict, 'dependencies must be objects')
    changed_dependencies = sorted(k for k in set(deps_before) | set(deps_after)
                                  if deps_before.get(k) != deps_after.get(k))
    coverage = case.get('coverage', {})
    require(type(coverage) is dict, 'coverage must be an object')
    require(type(coverage.get('uncovered', [])) is list
            and all(type(x) is str for x in coverage.get('uncovered', [])),
            'uncovered must be a list of strings')
    unknowns = ['live certificate validity not refreshed',
                'target-to-receipt linkage supplied by archived audit, not re-proved here']
    unknowns += list(coverage.get('uncovered', []))
    unknowns += ['missing use facet: ' + k for k in unknown_facets]
    require(type(case.get('bridges', [])) is list, 'bridges must be a list')
    policy_changed = canonical(before.get('trust_policy')) != canonical(after.get('trust_policy'))
    goal_changed = canonical(old_goal) != canonical(new_goal)
    recorded_goal_matches = canonical(recorded_goal) == canonical(new_goal)
    if not recorded_goal_matches:
        relation = 'different-declared-evidence-target; bridge-or-new-proof-needed'
    elif changed_facets or changed_dependencies or policy_changed:
        relation = 'same-declared-evidence-target; changed-use-or-dependency-needs-review'
    else:
        relation = 'same-declared-evidence-target-in-listed-footprint'
    obligations = []
    if not recorded_goal_matches:
        obligations.append('Supply a checked bridge or the new target own evidence; different targets do not prove impossibility.')
    if case.get('bridges'):
        obligations.append('Bridge annotations are proposals only; check mappings, quantifiers, common witness, resources and trust separately.')
    if changed_facets:
        obligations.append('Review changed declared uses: ' + ', '.join(changed_facets))
    if changed_dependencies:
        obligations.append('Review changed dependency entries: ' + ', '.join(changed_dependencies))
    if policy_changed:
        obligations.append('Recognition under the new trust policy is not established by this preview.')
    if coverage.get('uncovered') or unknown_facets:
        obligations.append('Unlisted or unresolved dependencies remain unknown; no global no-impact conclusion.')
    guarantee = purpose_after.get('guarantee')
    guarantee_kind = guarantee.get('kind') if type(guarantee) is dict else None
    if guarantee_kind == 'eventual_fulfillment':
        obligations.append('Eventual fulfillment needs a defined delivery event and a progress argument under stated environment/fairness assumptions; per-round closure alone is insufficient.')
    elif guarantee_kind == 'finite_lifecycle_cost':
        obligations.append('Finite lifecycle cost needs a stated horizon and resource-specific aggregate bound; a per-round bound does not establish a finite infinite-horizon total.')
    obligations.append('Fresh current/head/integrity and actual authorization must be checked at execution or certification time.')
    context = case.get('context_at_preview', {})
    require(type(context) is dict, 'preview context must be an object')
    require(fresh_context is None or type(fresh_context) is dict, 'later context must be an object')
    context_basis = {k: context.get(k) for k in CONTEXT_KEYS}
    stale = fresh_context is not None and canonical(context_basis) != canonical(
        {k: fresh_context.get(k) for k in CONTEXT_KEYS})
    delegations = context.get('declared_delegations', [])
    require(type(delegations) is list and all(type(d) is dict for d in delegations),
            'invalid declared delegation list')
    def declared_delegation_matches(kind):
        return any(d.get('action') == kind
                   and d.get('target_sha256') == digest(canonical(new_goal))
                   and d.get('after_use_sha256') == digest(canonical(purpose_after))
                   and d.get('head') == context.get('head')
                   and d.get('authorization_epoch') == context.get('authorization_epoch')
                   and type(d.get('reference')) is str and bool(d['reference'])
                   for d in delegations)
    actions = []
    for kind in case.get('actions', []):
        require(kind in ACTIONS, 'unsupported action: ' + str(kind))
        if kind == 'claim_current_acceptance':
            route, why = 'BLOCK', 'Offline preview cannot grant or refresh mathematical acceptance.'
        elif stale:
            route, why = 'BLOCK', 'Preview basis changed; re-evaluate this action, not the research direction.'
        elif kind == 'replace_consumer':
            matched = declared_delegation_matches(kind)
            route = 'EXECUTE' if matched else 'DECIDE'
            why = ('A declared existing delegation is recorded; the executor must validate its exact scope and current authority.'
                   if matched else
                   'No existing delegation supplied for this substantive choice; check it before requesting a decision.')
        elif kind == 'retire_preserving_guarantee':
            route, why = 'PROBE', 'Stopping research is allowed; preserving a guarantee after retirement needs its own evidence.'
        elif kind == 'reuse_archival_record':
            route = 'EXECUTE' if relation == 'same-declared-evidence-target-in-listed-footprint' else 'PROBE'
            why = 'Reference an unchanged historical record only; current applicability is not granted.'
        elif kind == 'explore':
            route, why = 'PROBE', 'Unknown mathematics or cost does not forbid exploration within actual authorization.'
        else:
            route, why = 'EXECUTE', 'Candidate save only; no proof, authorization or consumer change is executed.'
        actions.append({'action': kind, 'suggested_route': route, 'reason': why,
                        'permission_granted': False, 'mathematical_acceptance': False})
    return {
        'case_id': case.get('id'), 'mode': 'read-only-offline-impact-preview',
        'basis': {'case_sha256': digest(canonical(case)), 'manifest_sha256': sources.manifest_digest,
                  'checked_input_bytes': dict(sorted(sources.checked.items())),
                  'context_sha256': digest(canonical(context_basis)), 'stale_against_supplied_context': stale},
        'historical_evidence': {'before': old_record, 'after': new_record,
                                'records_rewritten': False},
        'mathematical_impact': {'target_changed': goal_changed,
                                'declared_evidence_target_matches_proposed_target': recorded_goal_matches,
                                'changed_use_facets': changed_facets,
                                'changed_listed_dependencies': changed_dependencies,
                                'classification': relation,
                                'dependency_coverage': coverage,
                                'coverage_authority': 'declared footprint; not an extracted complete proof DAG'},
        'trust_impact': {'policy_snapshot_changed': policy_changed, 'current_recognition': 'not-refreshed'},
        'operational_impact': {'supplied_policy': execution_policy(after.get('execution_policy', {})),
                               'context_changed_since_preview': stale,
                               'no_action_executed': True},
        'cost_observations': cost_preview(case.get('costs', [])),
        'remaining_obligations': obligations, 'unknowns': sorted(set(unknowns)),
        'actions': actions, 'formal_acceptance_granted': False,
        'debt_settlement': False, 'guarantee_replacement': False,
        'limitations': ['No arbitrary mathematical implication or equivalence checking.',
                        'No live ledger/permission checks, resource reservation or deployment.',
                        'File integrity and exact target comparison do not verify a proof.',
                        'Human annotations and bridge claims never become certificates.'],
    }


def markdown(report):
    def cell(value):
        return str(value).replace('&', '&amp;').replace('<', '&lt;').replace('>', '&gt;').replace('|', '\\|').replace('\r', ' ').replace('\n', ' ')
    impact = report['mathematical_impact']
    lines = ['# Change impact preview: ' + cell(report['case_id']), '',
             '- Scope: read-only, offline; no formal acceptance or debt settlement.',
             '- Target changed: ' + str(impact['target_changed']),
             '- Use classification: ' + impact['classification'],
             '- Historical records retained; current validity is not refreshed.', '',
             '| Action | Suggested route | Reason |', '| --- | --- | --- |']
    for row in report['actions']:
        lines.append('| ' + cell(row['action']) + ' | ' + cell(row['suggested_route']) + ' | ' + cell(row['reason']) + ' |')
    lines += ['', '## Remaining obligations', ''] + ['- ' + cell(x) for x in report['remaining_obligations']]
    lines += ['', '## Unknown or uncovered', ''] + ['- ' + cell(x) for x in report['unknowns']]
    return '\n'.join(lines) + '\n'


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument('--root', type=Path, default=Path(__file__).resolve().parent)
    parser.add_argument('--case', required=True, help='relative case path below root')
    parser.add_argument('--context', help='optional supplied later context path below root')
    parser.add_argument('--format', choices=('json', 'markdown'), default='json')
    args = parser.parse_args()
    try:
        sources = Sources(args.root)
        case = json_value(contained(sources.root, args.case).read_bytes())
        context = json_value(contained(sources.root, args.context).read_bytes()) if args.context else None
        report = preview(case, sources, context)
    except (Invalid, KeyError, TypeError, OSError) as exc:
        print(json.dumps({'error': str(exc), 'formal_acceptance_granted': False,
                          'debt_settlement': False}, ensure_ascii=False))
        return 2
    print(markdown(report) if args.format == 'markdown' else
          json.dumps(report, ensure_ascii=False, indent=2), end='' if args.format == 'markdown' else '\n')
    return 0


if __name__ == '__main__':
    raise SystemExit(main())
