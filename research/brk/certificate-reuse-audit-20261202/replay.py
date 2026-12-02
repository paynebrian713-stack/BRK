"""Recheck NS-129 exports and bounded reuse controls. Never run Lean or settle debt."""
import argparse
import hashlib
import importlib.metadata
import importlib.util
import json
import platform
import shutil
import subprocess
import sys
import time
from pathlib import Path

PACKAGE = Path('research/ns01/radial-stretch/lean/NS129-actual-inputs-20261201')


def digest(data):
    return hashlib.sha256(data).hexdigest()


def read(path):
    return json.loads(path.read_text(encoding='utf-8'))


def save(path, value):
    path.write_text(json.dumps(value, ensure_ascii=False, indent=2) + '\n', encoding='utf-8')


def require(value, message):
    if not value:
        raise RuntimeError(message)


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument('--repo', required=True, type=Path)
    parser.add_argument('--prior-repo', required=True, type=Path)
    parser.add_argument('--online-dir', type=Path)
    parser.add_argument('--output', required=True, type=Path)
    args = parser.parse_args()
    require(not sys.flags.optimize, 'Run without Python optimization; original checker uses assertions')
    require(sys.version_info >= (3, 11), 'Use Python 3.11+ for the original symbolic script')
    require(importlib.util.find_spec('sympy') is not None, 'SymPy is required for actual symbolic recomputation')
    repo, prior, output = args.repo.resolve(), args.prior_repo.resolve(), args.output.resolve()
    input_roots = [repo, prior] + ([args.online_dir.resolve()] if args.online_dir else [])
    require(all(not output.is_relative_to(root) for root in input_roots),
            'Output must be outside source snapshots to avoid recursive fixture copies')
    output.mkdir(parents=True, exist_ok=False)
    package = repo / PACKAGE
    started = time.perf_counter()
    checks, controls = [], []
    source_before = {}
    for root in [package, prior]:
        for f in root.rglob('*'):
            if f.is_file():
                source_before[str(f)] = digest(f.read_bytes())

    def check(name, value):
        require(value, name)
        checks.append({'name': name, 'passed': True})

    def run_export(name, leaf, prior_root, rejection=None):
        t0 = time.perf_counter()
        result = subprocess.run([sys.executable, str(leaf / 'verify-export.py'),
                                 '--prior-repo', str(prior_root)],
                                capture_output=True, encoding='utf-8')
        (output / (name + '.stdout.log')).write_text(result.stdout, encoding='utf-8')
        (output / (name + '.stderr.log')).write_text(result.stderr, encoding='utf-8')
        accepted = result.returncode == 0
        if rejection is None:
            check(name + ' accepted', accepted)
            report = json.loads(result.stdout)
            check(name + ' 143 checks', report['check_count'] == 143)
            check(name + ' no joint kernel acceptance', not report['inputs_and_record_theorem_jointly_kernel_accepted'])
        else:
            check(name + ' rejected for intended reason', not accepted and rejection in result.stderr)
        row = {'name': name, 'exit_code': result.returncode, 'expected_rejection': rejection,
               'wall_seconds': time.perf_counter() - t0,
               'stdout_sha256': digest(result.stdout.encode()),
               'stderr_sha256': digest(result.stderr.encode())}
        controls.append(row)

    manifest = read(package / 'artifact-manifest.json')
    for item in manifest['files']:
        data = (package / item['path']).read_bytes()
        check('manifest ' + item['path'], len(data) == item['bytes'] and digest(data) == item['sha256'])
    run_export('original-export', package, prior)

    if args.online_dir:
        online = args.online_dir.resolve()
        for part in ['B', 'S']:
            task = read(online / part / 'task.json')
            workspace = read(online / part / 'workspace.json')
            revision = read(online / part / 'revision.json')
            exported = read(package / part / 'formal-readback.json')['record']
            target = read(package / part / 'target.json')
            candidate = (package / part / 'Candidate.lean').read_bytes()
            check(part + ' current at captured read', task['state'] == 'verified-lemma' and task['current'])
            check(part + ' context and evidence at captured read', all(task['validity'][k] for k in
                  ['package_and_target_current', 'context_current', 'evidence_integrity']))
            check(part + ' frozen target equality', workspace['target'] == target)
            check(part + ' workspace and revision identity', task['candidate']['workspace_id'] == workspace['workspace_id'] == revision['workspace']
                  and task['candidate']['revision_hash'] == revision['hash'])
            check(part + ' accepted source hash', digest(candidate) == task['result']['generated_source_sha256'])
            wrapper = ('import FrozenBase\nnamespace BRKWorkspace\ntheorem candidate : BRKWorkspace.target := by\n'
                       + '\n'.join('  ' + line for line in revision['source'].splitlines()) + '\nend BRKWorkspace\n').encode()
            check(part + ' exact saved revision wrapper', wrapper == candidate)
            check(part + ' same exported candidate', exported['candidate'] == task['candidate'])
            attempts = read(online / part / 'attempts.json')['attempts']
            check(part + ' current attempt in durable listing', any(a['id'] == task['current_attempt'] for a in attempts))
            for key in ['task_id', 'head', 'contract']:
                check(part + ' same exported ' + key, exported[key] == task[key])
            for key in ['target_bundle_digest', 'acceptance_evidence_identity', 'verifier_fingerprint', 'acceptance_policy',
                        'proof_build_identity', 'proposition_identity', 'pure_proof_data_sha256', 'dependency_manifest_sha256']:
                check(part + ' same accepted ' + key, exported['result'][key] == task['result'][key])
            check(part + ' no root binding', task['result']['consumer_binding_status'] == 'not-established'
                  and not task['debt_settlement'])
            for name in ['Candidate.lean', 'FrozenBase.lean']:
                check(part + ' exact live artifact ' + name, (online / part / 'artifacts' / name).read_bytes()
                      == (package / part / name).read_bytes())
            history = read(package / 'history-compiler-logs.json')
            for stage in task['result']['stages']:
                label = stage['stage'] + '.log'
                data = (online / part / 'artifacts' / label).read_bytes()
                saved = next(x for x in history if x['task_id'] == task['task_id'] and x['index']['label'] == label)
                check(part + ' actual stage log ' + label, digest(data) == stage['log_sha256'] and data == saved['text'].encode())

    source_case = output / 'source-control'
    shutil.copytree(package, source_case)
    with (source_case / 'S/Candidate.lean').open('ab') as handle:
        handle.write(b'\n-- reuse audit negative control\n')
    run_export('changed-source', source_case, prior, 'S exact generated source')

    target_case = output / 'target-control'
    shutil.copytree(package, target_case)
    target = read(target_case / 'S/target.json')
    old = 'withDensity (fun r => ENNReal.ofReal r)'
    require(old in target['term'], 'Expected radial measure not found')
    target['term'] = target['term'].replace(old, 'withDensity (fun r => ENNReal.ofReal (r^2))', 1)
    save(target_case / 'S/target.json', target)
    run_export('changed-measure', target_case, prior, 'S exact frozen term')

    receipt_case = output / 'receipt-control'
    shutil.copytree(package, receipt_case)
    shutil.copyfile(receipt_case / 'S/formal-readback.json', receipt_case / 'B/formal-readback.json')
    run_export('wrong-current-receipt', receipt_case, prior, 'B exact generated source')

    prior_case = output / 'prior-control'
    shutil.copytree(prior, prior_case)
    require((repo / 'STATUS.md').read_bytes() != (prior / 'STATUS.md').read_bytes(), 'Version control needs distinct real revisions')
    shutil.copyfile(repo / 'STATUS.md', prior_case / 'STATUS.md')
    run_export('wrong-prior-version', package, prior_case, 'prior bytes STATUS.md')

    symbolic_dir = output / 'symbolic'
    symbolic_dir.mkdir()
    symbolic_script = symbolic_dir / 'independent-input-audit.py'
    shutil.copyfile(package / 'independent-input-audit.py', symbolic_script)
    t0 = time.perf_counter()
    symbolic = subprocess.run([sys.executable, str(symbolic_script)], capture_output=True, encoding='utf-8')
    (output / 'symbolic.stdout.log').write_text(symbolic.stdout, encoding='utf-8')
    (output / 'symbolic.stderr.log').write_text(symbolic.stderr, encoding='utf-8')
    check('symbolic script executed', symbolic.returncode == 0)
    symbolic_result = read(symbolic_dir / 'independent-input-audit.json')
    check('24 symbolic checks recomputed', symbolic_result['exact_check_count'] == 24 and all(x['passed'] for x in symbolic_result['checks']))
    check('symbolic script unchanged', symbolic_result['script_sha256'] == digest((package / 'independent-input-audit.py').read_bytes()))
    symbolic_wall = time.perf_counter() - t0
    for path, before in source_before.items():
        require(digest(Path(path).read_bytes()) == before, 'Original input changed: ' + path)
    check('original package and prior snapshot unchanged', True)
    result = {'method': 'retrospective export/reuse checks and illustrative mutations; not a Lean receipt',
              'checks': checks, 'check_count': len(checks), 'controls': controls,
              'symbolic_check_count': 24, 'symbolic_wall_seconds': symbolic_wall,
              'online_snapshot_compared': bool(args.online_dir),
              'snapshot_is_not_a_fresh_server_query_on_replay': True,
              'python_version': platform.python_version(),
              'sympy_version': importlib.metadata.version('sympy'),
              'mpmath_version': importlib.metadata.version('mpmath'),
              'wall_seconds': time.perf_counter() - started,
              'user_cpu_seconds': None, 'model_api_calls': 0, 'new_lean_runs': 0,
              'kernel_acceptance_changed': False, 'debt_settlement': False,
              'inputs_and_record_theorem_jointly_kernel_accepted': False}
    save(output / 'RESULTS.json', result)
    print(json.dumps({k: v for k, v in result.items() if k not in ['checks', 'controls']}, ensure_ascii=False))


if __name__ == '__main__':
    main()
