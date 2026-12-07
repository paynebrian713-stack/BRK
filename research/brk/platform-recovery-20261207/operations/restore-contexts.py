"""Operator-only restoration of frozen contexts into one historical checkpoint.

No application module is imported, no Lean process is executed, and SQLite is
opened mode=ro. Only checkpoint-data/context-cache and a unique operator report
directory below checkpoint-data are written. Existing cache entries must match
exactly; they are never replaced. A failed staging directory is retained.
"""
from pathlib import Path
import ast
import ctypes
import datetime
import errno
import fcntl
import hashlib
import json
import os
import re
import sqlite3
import stat
import sys
import time
import uuid


DATA = Path('/local/brk/experiments/platform-recovery-20261207/checkpoint-data')
SOURCE = Path('/local/brk/src')
SDK = Path('/local/brk/sdk')
EXPECTED_DB = '4f767c88f8079665b80f8f8e08d50dd13246421d4d88ee3da47a1bc81e903f16'
EXPECTED_POLICY = '991f365cef211423c1d4d1a6f21281358d0646241e38c7eae8b4176fc1594381'
EXPECTED_VERIFIER = '59d26762d47874d37361928f7ffd61ba7753fa1138efa104a34abdada76d4256'
EXPECTED_TOOLCHAIN = {'lean': '4.36.0', 'mathlib_commit': 'fc4f59e577feb1a4956671bc04ac18aaaf8cd842'}
T_WORKSPACE = 'ws_bedaf9ceea7c405785b0fd680506ab3b'
EXPECTED_T_KEY = '09b433b7a19d23b5c4703f262c0826f9856fcab2cc75933b6fb8da1bc769de9d'
EXPECTED_T_MARKER = '7a905e97ac845a75d1a19895e188a2ad11821ce310e06ea7e8f4b1a165852b91'
CORE_PATHS = (
    'brk_arch_m5_20261128/linux_engine.py', 'brk_arch_m5_20261128/workspaces.py',
    'brk_arch_m5_20261128/m5_verifier.py', 'brk_arch_m5_20261128/runner.py',
    'brk_arch_m5_20261128/linux_supervisor.py', 'brk_arch_m3_20261128/m3_engine.py',
    'brk_arch_m3_20261128/ledger.py', 'brk_arch_m2_20261128/m2_engine.py',
    'brk_arch_m2_20261128/m2_registry.py', 'brk_arch_m2_20261128/algebra_target.py',
    'brk_arch_m1_20261128/engine.py', 'brk_arch_m1_20261128/registry.py',
    'brk_lean_gateway/algebra.py',
)
CONTAINMENT = ('linux_supervisor.py', 'runner.py', 'GoalInspector.lean',
               'ProofData.lean', 'RawDeclarations.lean', 'KernelGate.lean')
LIMITS = {'total_wall': 240, 'total_user_cpu': 180, 'stage_wall': 90,
          'stage_user_cpu': 60, 'stage_memory_mb': 8192, 'untrusted_processes': 1,
          'pids_including_threads': 128,
          'cpu_limit_basis': 'total CPU (stricter than user-only)'}


class CheckFailed(Exception):
    """Only fixed, non-source diagnostic strings are raised to the report."""


def require(condition, message):
    if not condition:
        raise CheckFailed(message)


def canonical(value):
    return json.dumps(value, sort_keys=True, separators=(',', ':'),
                      ensure_ascii=False, allow_nan=False).encode()


def sha(raw):
    return hashlib.sha256(raw).hexdigest()


def plain_directory(path):
    require(path.is_absolute(), 'absolute-directory-required')
    require(path.resolve(strict=True) == path, 'linked-directory-boundary-rejected')
    require(stat.S_ISDIR(path.lstat().st_mode), 'directory-required')


def read_regular(path, boundary, maximum=134217728):
    """Reject links at every component, hard links, special files and races."""
    require(path.is_relative_to(boundary), 'file-outside-fixed-boundary')
    parent = path.parent
    while parent != boundary:
        require(not parent.is_symlink(), 'linked-parent-rejected')
        parent = parent.parent
    require(not boundary.is_symlink(), 'linked-boundary-rejected')
    fd = os.open(path, os.O_RDONLY | os.O_NOFOLLOW)
    try:
        before = os.fstat(fd)
        require(stat.S_ISREG(before.st_mode) and before.st_nlink == 1,
                'regular-private-file-required')
        require(before.st_size <= maximum, 'file-size-bound-exceeded')
        with os.fdopen(os.dup(fd), 'rb') as stream:
            data = stream.read(maximum + 1)
        after = os.fstat(fd)
        require(len(data) <= maximum, 'file-size-bound-exceeded')
        require((before.st_dev, before.st_ino, before.st_size, before.st_mtime_ns) ==
                (after.st_dev, after.st_ino, after.st_size, after.st_mtime_ns),
                'file-changed-during-read')
        require(len(data) == before.st_size, 'file-length-changed-during-read')
        return data
    finally:
        os.close(fd)


def literal_assignments(raw, wanted):
    """Read reviewed constants through AST; never import or execute source."""
    known = {}
    def value(node):
        if isinstance(node, ast.Name):
            return known[node.id]
        if isinstance(node, ast.Dict):
            return {value(k): value(v) for k, v in zip(node.keys, node.values)}
        return ast.literal_eval(node)
    for node in ast.parse(raw).body:
        if isinstance(node, ast.Assign) and len(node.targets) == 1:
            target = node.targets[0]
            if isinstance(target, ast.Name) and target.id in wanted:
                known[target.id] = value(node.value)
    require(set(wanted) <= set(known), 'reviewed-source-constants-missing')
    return known


def static_policy():
    plain_directory(SOURCE)
    plain_directory(SDK)
    root = SOURCE / 'brk_arch_m5_20261128'
    verifier_raw = read_regular(root / 'm5_verifier.py', SOURCE)
    constants = literal_assignments(verifier_raw, {'POLICY', 'AXIOMS'})
    registry = literal_assignments(read_regular(SOURCE / 'brk_arch_m1_20261128/registry.py', SOURCE),
                                   {'PIN', 'TOOLCHAIN'})
    require(registry['TOOLCHAIN'] == EXPECTED_TOOLCHAIN, 'toolchain-constant-mismatch')
    require(constants['POLICY'] == 'm5-linux-container-frozen-workspace-v1', 'policy-name-mismatch')
    require(constants['AXIOMS'] == {'propext', 'Classical.choice', 'Quot.sound'}, 'axiom-policy-mismatch')
    dependency = read_regular(SOURCE / 'brk_v02/analysis_case/lake-manifest.json', SOURCE)
    packages = [p for p in json.loads(dependency)['packages'] if p['name'] == 'mathlib']
    require(len(packages) == 1 and packages[0]['rev'] == EXPECTED_TOOLCHAIN['mathlib_commit'],
            'dependency-manifest-mathlib-pin-mismatch')
    installed_head = read_regular(SDK / 'mathlib/.git/HEAD', SDK, maximum=4096).decode().strip()
    require(installed_head == EXPECTED_TOOLCHAIN['mathlib_commit'],
            'installed-mathlib-detached-head-mismatch')
    # The reviewed SDK deliberately has a lean -> lean-4.36.0-linux symlink.
    # Resolve it inside SDK, then reject links below the resolved tool path.
    tools = {}
    for name in ('lean', 'leanchecker'):
        binary = (SDK / 'lean/bin' / name).resolve(strict=True)
        require(binary.is_relative_to(SDK), 'tool-binary-outside-sdk')
        tools[name] = sha(read_regular(binary, SDK, maximum=268435456))
    policy = sha(canonical({
        'policy': constants['POLICY'], 'tools': tools,
        'dependency_manifest': sha(dependency),
        'audit_source': sha(read_regular(root / 'KernelGate.lean', SOURCE)),
        'verifier': sha(verifier_raw), 'toolchain': registry['TOOLCHAIN'],
        'axioms': sorted(constants['AXIOMS']), 'limits': LIMITS,
        'containment': {n: sha(read_regular(root / n, SOURCE)) for n in CONTAINMENT},
    }))
    require(policy == EXPECTED_POLICY, 'static-acceptance-policy-mismatch')
    image = read_regular(root / 'container-image.txt', SOURCE).decode().strip()
    require(re.fullmatch(r'sha256:[a-f0-9]{64}', image) is not None, 'invalid-pinned-image-id')
    fingerprint = sha(canonical({'policy': policy, 'image': image,
        'code': {p: sha(read_regular(SOURCE / p, SOURCE)) for p in CORE_PATHS}}))
    require(fingerprint == EXPECTED_VERIFIER, 'static-proof-verifier-fingerprint-mismatch')
    saved = json.loads(read_regular(DATA / 'linux-policy.json', DATA))
    require(saved['acceptance_policy_id'] == policy and saved['verifier_fingerprint'] == fingerprint,
            'checkpoint-policy-mismatch')
    require(saved['image'] == image, 'checkpoint-image-id-mismatch')
    return {'acceptance_policy_id': policy, 'verifier_fingerprint': fingerprint,
            'image_id': image, 'method': 'static hashes; no application imports or processes',
            'installed_mathlib_detached_head': installed_head,
            'docker_image_presence_and_isolation_probes_checked_here': False}


def plans_from_database():
    plans, total = [], 0
    db = DATA / 'tasks.db'
    require(not (db.stat().st_mode & 0o222), 'checkpoint-task-db-must-remain-read-only')
    for suffix in ('-journal', '-wal', '-shm'):
        require(not (DATA / ('tasks.db' + suffix)).exists(), 'sqlite-sidecar-present-review-first')
    before = sha(read_regular(db, DATA))
    require(before == EXPECTED_DB, 'checkpoint-task-db-hash-mismatch')
    connection = sqlite3.connect(db.as_uri() + '?mode=ro', uri=True)
    connection.row_factory = sqlite3.Row
    try:
        connection.execute('PRAGMA query_only=ON')
        connection.execute('BEGIN')
        require(connection.execute('PRAGMA integrity_check').fetchone()[0] == 'ok', 'sqlite-integrity-failed')
        rows = connection.execute('SELECT w.id AS workspace,w.prepare_task,t.state AS task_state,'
            't.current_attempt,a.state AS attempt_state,a.result FROM m5_workspaces w '
            'LEFT JOIN m3_tasks t ON w.prepare_task=t.id '
            'LEFT JOIN m3_attempts a ON t.current_attempt=a.id').fetchall()
        require(len(rows) == 134, 'unexpected-checkpoint-workspace-count')
        for row in rows:
            if row['task_state'] != 'goal-prepared':
                continue
            require(row['attempt_state'] == 'goal-prepared', 'preparation-attempt-state-mismatch')
            aid = row['current_attempt']
            require(re.fullmatch(r'attempt_[a-f0-9]{32}', aid) is not None, 'invalid-preparation-attempt-id')
            result = json.loads(row['result'])
            require(result['verifier_fingerprint'] == EXPECTED_VERIFIER and
                    result['acceptance_policy_id'] == EXPECTED_POLICY, 'preparation-policy-mismatch')
            target = result['package_binding']['target_digest']
            require(re.fullmatch(r'[a-f0-9]{64}', target) is not None, 'invalid-target-digest')
            pin = result['prepared_context']
            require(pin['directory'] == '/local/brk/data/artifacts/' + aid + '/frozen',
                    'unexpected-original-context-location')
            require(set(pin['files']) == {'FrozenBase.lean', 'FrozenBase.olean', 'Statements.lean', 'Statements.olean'},
                    'unexpected-frozen-context-file-set')
            origin = DATA / 'artifacts' / aid / 'frozen'
            records = {r['path']: dict(r) for r in connection.execute(
                'SELECT path,size,sha256 FROM m3_artifacts WHERE attempt=?', (aid,))}
            payloads, hashes = {}, {}
            for name in sorted(set(pin['files']) | {'complete.json'}):
                require(Path(name).name == name and name not in ('.', '..'), 'unsafe-context-file-name')
                rec = records.get('frozen/' + name)
                require(rec is not None, 'frozen-file-absent-from-artifact-index')
                payload = read_regular(origin / name, DATA, maximum=67108864)
                digest = sha(payload)
                require(len(payload) == rec['size'] and digest == rec['sha256'], 'frozen-artifact-bytes-mismatch')
                require(result['artifacts'].get('frozen/' + name) == digest, 'preparation-receipt-artifact-mismatch')
                if name != 'complete.json':
                    require(pin['files'][name] == digest, 'frozen-pin-file-hash-mismatch')
                payloads[name], hashes[name] = payload, digest
                total += len(payload)
                require(total <= 268435456, 'aggregate-context-byte-bound-exceeded')
            marker = json.loads(payloads['complete.json'])
            require(marker['files'] == pin['files'] and marker['target_bundle_digest'] == target,
                    'original-complete-marker-mismatch')
            key = sha(canonical({'target': target, 'policy': EXPECTED_POLICY}))
            if row['workspace'] == T_WORKSPACE:
                require(key == EXPECTED_T_KEY and hashes['complete.json'] == EXPECTED_T_MARKER,
                        'T-frozen-context-binding-mismatch')
            plans.append({'key': key, 'payloads': payloads, 'hashes': hashes,
                          'is_T': row['workspace'] == T_WORKSPACE})
        require(len(plans) == 112 and len({p['key'] for p in plans}) == 112,
                'unexpected-prepared-context-count-or-key-collision')
        require(sum(p['is_T'] for p in plans) == 1, 'T-prepared-context-missing')
    finally:
        connection.close()
    require(sha(read_regular(db, DATA)) == before, 'task-db-changed-during-preflight')
    return plans, total


def verify_cache(directory, plan):
    plain_directory(directory)
    require({p.name for p in directory.iterdir()} == set(plan['payloads']),
            'existing-cache-file-set-mismatch')
    for name in plan['payloads']:
        require(sha(read_regular(directory / name, DATA, maximum=67108864)) == plan['hashes'][name],
                'existing-cache-file-hash-mismatch')


def rename_without_replacement(source, target):
    # Ubuntu's renameat2(RENAME_NOREPLACE) is atomic and refuses an existing
    # destination, including an empty directory. No os.rename fallback is used.
    libc = ctypes.CDLL(None, use_errno=True)
    function = getattr(libc, 'renameat2', None)
    require(function is not None, 'atomic-no-replace-rename-unavailable')
    function.argtypes = [ctypes.c_int, ctypes.c_char_p, ctypes.c_int, ctypes.c_char_p, ctypes.c_uint]
    function.restype = ctypes.c_int
    result = function(-100, os.fsencode(source), -100, os.fsencode(target), 1)
    if result:
        error = ctypes.get_errno()
        if error == errno.EEXIST:
            raise CheckFailed('cache-destination-appeared-staging-retained')
        raise CheckFailed('atomic-no-replace-rename-failed-errno-' + str(error))


def sync_directory(path):
    fd = os.open(path, os.O_RDONLY | os.O_DIRECTORY | os.O_NOFOLLOW)
    try:
        os.fsync(fd)
    finally:
        os.close(fd)


def main():
    require(len(sys.argv) == 1, 'this-operator-has-no-path-or-policy-overrides')
    os.umask(0o077)
    started = time.monotonic()
    plain_directory(DATA)
    report_root = DATA / 'context-restore-operator-runs'
    if not report_root.exists():
        report_root.mkdir(mode=0o700)
    plain_directory(report_root)
    run_id = datetime.datetime.now(datetime.timezone.utc).strftime('%Y%m%dT%H%M%SZ') + '-' + uuid.uuid4().hex
    run_dir = report_root / run_id
    run_dir.mkdir(mode=0o700)
    report = {'passed': False, 'target_data_directory': str(DATA), 'gateway_created': False,
              'worker_started': False, 'lean_executed': False, 'database_modified': False,
              'original_receipts_modified': False, 'original_absolute_origins_modified': False,
              'production_history_complete': False, 'cache_actions': []}
    lock_fd = None
    def save():
        report['wall_seconds'] = time.monotonic() - started
        temporary = run_dir / 'report.json.tmp'
        with temporary.open('wb') as stream:
            stream.write(canonical(report) + b'\n')
            stream.flush()
            os.fsync(stream.fileno())
        temporary.replace(run_dir / 'report.json')
        sync_directory(run_dir)
    try:
        report['static_policy'] = static_policy()
        plans, total = plans_from_database()
        report.update(prepared_contexts=112, unprepared_workspaces_unchanged=22,
                      context_files=560, context_bytes=total, task_db_sha256_before=EXPECTED_DB)
        save()
        cache = DATA / 'context-cache'
        if not cache.exists():
            cache.mkdir(mode=0o700)
        plain_directory(cache)
        lock = cache / '.operator-restore.lock'
        lock_fd = os.open(lock, os.O_RDWR | os.O_CREAT | os.O_NOFOLLOW, 0o600)
        info = os.fstat(lock_fd)
        require(stat.S_ISREG(info.st_mode) and info.st_nlink == 1, 'unsafe-operator-lock-file')
        try:
            fcntl.flock(lock_fd, fcntl.LOCK_EX | fcntl.LOCK_NB)
        except BlockingIOError:
            raise CheckFailed('another-context-restore-operator-is-running')
        # Validate every existing destination before making the first cache copy.
        for plan in plans:
            destination = cache / plan['key']
            if destination.exists() or destination.is_symlink():
                verify_cache(destination, plan)
        for plan in plans:
            destination = cache / plan['key']
            if destination.exists() or destination.is_symlink():
                verify_cache(destination, plan)
                action = 'existing-exact-cache-preserved'
            else:
                staging = cache / ('.operator-staging-' + plan['key'] + '-' + uuid.uuid4().hex)
                staging.mkdir(mode=0o700)
                report['active_staging_directory'] = str(staging)
                save()
                for name, payload in plan['payloads'].items():
                    fd = os.open(staging / name, os.O_WRONLY | os.O_CREAT | os.O_EXCL | os.O_NOFOLLOW, 0o400)
                    with os.fdopen(fd, 'wb') as stream:
                        stream.write(payload)
                        stream.flush()
                        os.fsync(stream.fileno())
                verify_cache(staging, plan)
                sync_directory(staging)
                rename_without_replacement(staging, destination)
                sync_directory(cache)
                report.pop('active_staging_directory', None)
                verify_cache(destination, plan)
                action = 'restored-from-original-frozen-artifacts'
            report['cache_actions'].append({'cache_key': plan['key'], 'action': action})
            if plan['is_T']:
                report['T'] = {'cache_key': plan['key'], 'files_verified': 5,
                               'original_marker_sha256': EXPECTED_T_MARKER, 'action': action}
            save()
        for plan in plans:
            verify_cache(cache / plan['key'], plan)
        after = sha(read_regular(DATA / 'tasks.db', DATA))
        require(after == EXPECTED_DB, 'task-db-changed-during-context-restoration')
        report.update(passed=True, verified_cache_contexts=112,
                      task_db_sha256_after=after, original_task_db_bytes_unchanged=True)
    except Exception as error:
        report['failure_type'] = type(error).__name__
        report['failure'] = str(error) if isinstance(error, CheckFailed) else 'operator-failed-details-withheld-to-avoid-source-output'
        report['failure_materials_retained'] = True
        try:
            report['task_db_sha256_after'] = sha(read_regular(DATA / 'tasks.db', DATA))
            report['original_task_db_bytes_unchanged'] = report['task_db_sha256_after'] == EXPECTED_DB
        except Exception:
            report['original_task_db_bytes_unchanged'] = None
    finally:
        try:
            save()
        except Exception as error:
            report['passed'] = False
            report['report_save_failure_type'] = type(error).__name__
            report['failure_materials_retained'] = True
        if lock_fd is not None:
            os.close(lock_fd)
    print(json.dumps({k:v for k,v in report.items() if k!='cache_actions'}, indent=2))
    print(json.dumps({'operator_report': str(run_dir / 'report.json'),
                      'completed_context_actions': len(report['cache_actions'])}))
    return 0 if report['passed'] else 1


if __name__ == '__main__':
    try:
        raise SystemExit(main())
    except CheckFailed as error:
        print(json.dumps({'passed': False, 'failure': str(error),
                          'failure_before_report_directory': True}))
        raise SystemExit(1)
    except Exception as error:
        print(json.dumps({'passed': False, 'failure_type': type(error).__name__,
                          'failure': 'operator-stopped-no-raw-source-diagnostics',
                          'failure_materials_retained': True}))
        raise SystemExit(1)
