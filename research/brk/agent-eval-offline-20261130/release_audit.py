"""Evidence-scoped offline acceptance. No model, shell, server or mutable ledger."""
from pathlib import Path
import hashlib
import json
import migration


def digest(value):
    return hashlib.sha256(json.dumps(value, sort_keys=True, separators=(',', ':')).encode()).hexdigest()


def assess(scope, run_id, version, required, facts, previous=()):
    """Only the domain adapter admits facts; untrusted previous rows cannot upgrade them."""
    if not required or len(required) != len(set(required)):
        raise ValueError('A nonempty unique mandatory criterion set is required')
    criteria = [migration.Criterion(name, 'validated-native-' + name + '-v1', name) for name in required]
    witnesses = {}
    for name in required:
        fact = facts.get(name, {})
        value = fact.get('value')
        if value is not None:
            if type(value) is not bool or not fact.get('dependency_sha256'):
                raise ValueError('Facts require Boolean values and validated dependencies')
            witnesses[name] = migration.Witness(fact['dependency_sha256'], value)
    admitted, rejected = [], []
    identities = {c.identity: c for c in criteria}
    for row in previous:
        if (row.get('scope'), row.get('run_id')) != (scope, run_id):
            continue
        c = identities.get(row.get('criterion_sha256'))
        w = witnesses.get(c.required_source) if c else None
        if not w or row.get('witness_sha256') != w.fingerprint:
            continue
        expected = 'pass' if w.value == c.expected else 'fail'
        if row.get('result') != expected:
            rejected.append({'criterion': c.name, 'reason': 'previous_result_conflicts_with_validated_fact'})
        else:
            admitted.append(row)
    result = migration.plan(scope, run_id, version, criteria, witnesses, previous=admitted)
    result['rejected_previous'] = rejected
    result['facts'] = facts
    result['unresolved_reasons'] = {name: facts.get(name, {}).get('reason', 'missing_evidence')
                                    for name in required if name not in witnesses}
    return result


def direct_decision(required, facts):
    """Strong non-BRK baseline using precisely the same admitted observations."""
    if not required:
        raise ValueError('No declared mandatory criteria')
    values = [facts.get(name, {}).get('value') for name in required]
    if any(value is False for value in values):
        return 'fail'
    return 'hold' if any(value is None for value in values) else 'pass'


def audit_release(saved_root, frame_path, policy_path, *, evidence_roots=(), previous=None):
    """Read authentic native records; create a sidecar rather than rewriting them."""
    if evidence_roots:
        raise ValueError('External self-asserted receipts are not admitted by this finite adapter')
    from tau2_adapter import audit_saved
    return audit_saved(Path(saved_root), Path(frame_path), Path(policy_path), previous=previous)
