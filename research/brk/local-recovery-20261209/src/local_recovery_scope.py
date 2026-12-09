"""Operations-only MCP boundary for an explicitly incomplete recovery branch.

The reviewed source, verifier, compiler and ledgers are composed unchanged.
Only the copied branch-data may be opened for writes by the original Gateway.
No startup ID discovery, historical replay, receipt rewriting or cost import.
"""
from contextlib import contextmanager
from decimal import Decimal
from functools import wraps
from pathlib import Path
import copy
import hashlib
import importlib.util
import inspect
import json
import os
import re
import sqlite3
import stat
import sys


SOURCE = Path('/local/brk/src')
BRANCH_DATA = Path('/local/brk/experiments/platform-recovery-20261207/branch-data')
PREFIX = 'recovery-local-20261209-'
EXPECTED = {
    'verifier_fingerprint': '59d26762d47874d37361928f7ffd61ba7753fa1138efa104a34abdada76d4256',
    'acceptance_policy_id': '991f365cef211423c1d4d1a6f21281358d0646241e38c7eae8b4176fc1594381',
    'execution_policy_fingerprint': '04bca636edb36278f7748a9480826e5349ad2e2f512cfd6fdeacf85b253b6250',
    'compiler_policy_fingerprint': '2a76e9856b45e6fdf07dc5ed566467e52c1ba508b205614f31cf074c17fee0f6',
}
DATABASES = {'tasks.db', 'research.sqlite3', 'legacy.sqlite3'}
WRITES = {'create_lean_workspace', 'save_lean_revision', 'run_lean_revision',
          'retry_lean_task', 'submit_lean_task'}
CAPABILITIES = {'get_lean_capabilities', 'get_workspace_capabilities'}
TASK_READS = {'get_lean_task', 'get_lean_attempts', 'read_lean_artifact',
              'get_lean_execution_budget'}
WORKSPACE_READS = {'get_lean_workspace', 'get_lean_revision'}
TASK_TOOLS = TASK_READS | {'find_lean_tasks'} | WORKSPACE_READS | WRITES | CAPABILITIES


def require(condition, message):
    if not condition:
        raise RuntimeError(message)


def canonical(value):
    return json.dumps(value, sort_keys=True, separators=(',', ':'),
                      ensure_ascii=False, allow_nan=False).encode('utf-8')


def sha(raw):
    return hashlib.sha256(raw).hexdigest()


def read(path):
    return json.loads(Path(path).read_bytes())


def quote(name):
    require(type(name) is str and re.fullmatch(r'[A-Za-z_][A-Za-z0-9_]*', name),
            'invalid baseline SQL identifier')
    return '"' + name + '"'


@contextmanager
def readonly(path):
    path = Path(path).resolve(strict=True)
    connection = sqlite3.connect(path.as_uri() + '?mode=ro', uri=True, timeout=10)
    connection.row_factory = sqlite3.Row
    try:
        connection.execute('PRAGMA query_only=ON')
        connection.execute('BEGIN')
        yield connection
    finally:
        connection.close()


def file_in_data(data, name):
    path = Path(name)
    if not path.is_absolute():
        path = data / path
    path = path.resolve(strict=True)
    require(path.is_relative_to(data), 'recovery metadata file outside branch-data')
    return path


def usage(connection, research):
    row = connection.execute('''SELECT count(*),
        COALESCE(sum(a.charged_cpu),0),COALESCE(sum(a.charged_wall),0),
        COALESCE(sum(CASE WHEN a.measurement_complete=0 THEN 1 ELSE 0 END),0),
        COALESCE(sum(CASE WHEN a.charged_cpu IS NULL THEN 1 ELSE 0 END),0)
        FROM m3_attempts a JOIN m3_tasks t ON a.task=t.id WHERE t.research=?''',
        (research,)).fetchone()
    return dict(research_id=research, attempts=row[0], charged_cpu=row[1],
                charged_wall=row[2], incomplete_measurements=row[3],
                attempts_without_charged_cpu=row[4])


def baseline_usages(metadata):
    value = metadata['baseline_usage']
    if type(value) is list:
        return value
    if 'research_id' in value:
        return [value]
    return list(value.values())


def validate_baseline(data, metadata, rows):
    """Read-only before Gateway creation; also safe after construction/recovery.

    rows uses {databases: {filename: {tables: {name: {columns, primary_key,
    rows: [{pk: [...], sha256: ...}]}}}}}. A row digest covers the ordered
    columns as a canonical JSON array; BLOBs become {__bytes_hex__: hex}.
    """
    require(set(rows['databases']) == DATABASES, 'all three baseline databases required')
    workspaces = set(metadata['baseline_workspace_ids'])
    tasks = set(metadata['baseline_task_ids'])
    require(len(workspaces) == len(metadata['baseline_workspace_ids']) == 136,
            'explicit 136-workspace recovery baseline required')
    require(len(tasks) == len(metadata['baseline_task_ids']) == 910,
            'explicit 900 modern plus 10 legacy task baseline required')
    require(not any(r.startswith(PREFIX) for r in metadata['baseline_workspace_requests']),
            'recovery request namespace collides with baseline')
    actual_tasks, protected_tasks, protected_workspaces = set(), set(), set()
    for filename, database in rows['databases'].items():
        path = data / filename
        require(path.resolve(strict=True).parent == data and not path.is_symlink()
                and stat.S_ISREG(path.stat().st_mode) and path.stat().st_nlink == 1,
                'branch database must be a private regular copy: ' + filename)
        with readonly(data / filename) as connection:
            require(connection.execute('PRAGMA quick_check').fetchone()[0] == 'ok',
                    'recovery SQLite integrity check failed: ' + filename)
            tables = database['tables']
            required = ({'m3_tasks', 'm3_attempts', 'm3_stages', 'm3_artifacts',
                         'm3_retries', 'm3_declarations', 'm5_workspaces', 'm5_revisions'}
                        if filename == 'tasks.db' else
                        {'research'} if filename == 'research.sqlite3' else {'tasks'})
            require(required <= set(tables), 'protected baseline tables missing')
            for table, description in tables.items():
                columns, keys = description['columns'], description['primary_key']
                actual_columns = [r['name'] for r in connection.execute(
                    'PRAGMA table_info(' + quote(table) + ')')]
                require(actual_columns == columns and keys, 'baseline columns changed')
                require(set(keys) <= set(columns) | {'__rowid__'}, 'invalid baseline primary key')
                expected = {canonical(r['pk']): r['sha256'] for r in description['rows']}
                require(len(expected) == len(description['rows']), 'duplicate baseline key')
                prefix = 'rowid AS "__rowid__",' if '__rowid__' in keys else ''
                observed = set()
                for row in connection.execute('SELECT ' + prefix + '* FROM ' + quote(table)):
                    key = canonical([row[k] for k in keys])
                    if key not in expected:
                        require(filename == 'tasks.db', 'read-only snapshot row set changed')
                        continue
                    observed.add(key)
                    values = [({'__bytes_hex__': v.hex()} if isinstance(v, bytes) else v)
                              for v in (row[col] for col in columns)]
                    require(sha(canonical(values)) == expected[key],
                            'protected historical row changed: ' + filename + '/' + table)
                    if filename == 'tasks.db' and table == 'm3_tasks':
                        protected_tasks.add(row['id'])
                    if filename == 'tasks.db' and table == 'm5_workspaces':
                        protected_workspaces.add(row['id'])
                require(observed == set(expected), 'protected historical row missing')
            if filename == 'research.sqlite3':
                contexts = metadata['research_contexts']
                records = connection.execute('SELECT id,head,contract_key,revision FROM research').fetchall()
                require({r['id'] for r in records} == set(contexts), 'research exposure changed')
                for row in records:
                    require((row['head'], row['contract_key'], row['revision']) ==
                            (contexts[row['id']]['head'], contexts[row['id']]['contract'],
                             contexts[row['id']]['revision']), 'preserved research context changed')
            if filename == 'legacy.sqlite3':
                old = connection.execute('SELECT id,state FROM tasks').fetchall()
                actual_tasks.update(r['id'] for r in old)
                require(not any(r['state'] in ('queued', 'running') for r in old),
                        'legacy baseline queue must be empty')
            if filename == 'tasks.db':
                workspace_rows = connection.execute(
                    'SELECT id,research,request,prepare_task FROM m5_workspaces').fetchall()
                new_workspaces = {r['id']: r for r in workspace_rows if r['id'] not in workspaces}
                require(all(w['request'].startswith(PREFIX) for w in new_workspaces.values()),
                        'non-baseline workspace outside recovery request namespace')
                require({w['request'] for w in workspace_rows if w['id'] in workspaces} ==
                        set(metadata['baseline_workspace_requests']), 'baseline workspace request set changed')
                records = connection.execute('SELECT id,research,request,state,candidate FROM m3_tasks').fetchall()
                for task in records:
                    if task['id'] in tasks:
                        continue
                    candidate = json.loads(task['candidate'])
                    workspace = new_workspaces.get(candidate.get('workspace_id'))
                    require(candidate.get('kind') == 'workspace_revision' and workspace is not None
                            and workspace['research'] == task['research'] == candidate.get('research_id'),
                            'non-baseline task outside recovery workspace scope')
                    preparation = (workspace['prepare_task'] == task['id'] and candidate.get('mode') == 'prepare'
                                   and task['request'] == 'm5p_' + workspace['id'][3:])
                    require(task['request'].startswith(PREFIX) or preparation,
                            'non-baseline task outside recovery request namespace')
                actual_tasks.update(r['id'] for r in records if r['id'] in tasks)
                require(not any(r['id'] in tasks and r['state'] in ('queued', 'running')
                                for r in records), 'historical queue must be empty')
                attempts = connection.execute("SELECT a.id,a.task FROM m3_attempts a WHERE a.state='running' OR "
                    "(a.state='interrupted-unverified' AND NOT EXISTS "
                    '(SELECT 1 FROM m3_artifacts x WHERE x.attempt=a.id))').fetchall()
                require(not any(a['task'] in tasks and (data / 'artifacts' / a['id']).is_dir()
                                for a in attempts), 'old attempt could be changed by artifact recovery')
                require(not connection.execute("SELECT 1 FROM m3_attempts a JOIN m3_tasks t ON a.task=t.id "
                    "WHERE a.state='running' AND t.id IN (" + ','.join('?' for _ in tasks) + ')',
                    tuple(tasks)).fetchone(), 'historical running attempt must be absent')
                for before in baseline_usages(metadata):
                    now = usage(connection, before['research_id'])
                    require(now['attempts'] >= before['attempts'] and
                            now['incomplete_measurements'] >= before['incomplete_measurements'] and
                            all(Decimal(str(now[k])) + Decimal('0.000001') >= Decimal(str(before[k]))
                                for k in ('charged_cpu', 'charged_wall')),
                            'historical usage or incomplete measurement count decreased')
    require(actual_tasks == tasks and protected_tasks <= tasks and len(protected_tasks) == 900,
            'explicit task baseline differs from protected snapshot rows')
    require(protected_workspaces == workspaces, 'explicit workspace baseline differs from protected rows')


def load_metadata(data):
    metadata = read(data / 'recovery-branch.json')
    require(metadata['schema_version'] == 1 and metadata['branch_id'].startswith(PREFIX),
            'unsupported recovery branch metadata')
    require(metadata['request_prefix'] == PREFIX and metadata['history_complete'] is False,
            'explicit incomplete recovery scope required')
    manifest = file_in_data(data, metadata['snapshot_manifest_file'])
    require(sha(manifest.read_bytes()) == metadata['snapshot_manifest_sha256'],
            'snapshot manifest binding mismatch')
    baseline = file_in_data(data, metadata['baseline_rows_file'])
    raw = baseline.read_bytes()
    require(sha(raw) == metadata['baseline_rows_sha256'], 'baseline row digest file binding mismatch')
    rows = json.loads(raw)
    validate_baseline(data, metadata, rows)
    return metadata, rows


class RecoveryScope:
    def __init__(self, data, metadata, gateway, invalid):
        self.data, self.document, self.g, self.Invalid = data, metadata, gateway, invalid
        self.workspaces = frozenset(metadata['baseline_workspace_ids'])
        self.tasks = frozenset(metadata['baseline_task_ids'])

    def request(self, request):
        if type(request) is not str or not request.startswith(PREFIX):
            raise self.Invalid('new writes require request_id prefix ' + PREFIX +
                               '; historical requests must not be replayed')

    def owned_workspace(self, research, workspace):
        if workspace in self.workspaces:
            raise self.Invalid('historical workspace is read-only; create_lean_workspace for this recovery branch')
        record = self.g.workspaces.get(research, workspace)
        if not record['request'].startswith(PREFIX):
            raise self.Invalid('workspace was not created in this recovery branch')
        return record

    def owned_task(self, research, task):
        if task in self.tasks:
            raise self.Invalid('historical task cannot be retried; create_lean_workspace for this recovery branch')
        record = self.g.ledger.task(research, task)  # Unknown IDs fail closed in the original ledger.
        candidate = json.loads(record['candidate'])
        if candidate.get('kind') != 'workspace_revision' or candidate.get('research_id') != research:
            raise self.Invalid('task does not belong to a recovery branch workspace')
        workspace = self.owned_workspace(research, candidate['workspace_id'])
        preparation = (task == workspace['prepare_task'] and candidate.get('mode') == 'prepare'
                       and record['request'] == 'm5p_' + workspace['id'][3:])
        if not preparation and not record['request'].startswith(PREFIX):
            raise self.Invalid('task request does not belong to this recovery branch')
        return record

    def metadata(self, scope, historical=None):
        doc = self.document
        return dict(mode='recovery-branch', branch_id=doc['branch_id'],
            request_prefix=PREFIX, history_complete=False, data_scope=scope,
            snapshot=doc['snapshot'], snapshot_manifest_sha256=doc['snapshot_manifest_sha256'],
            baseline_workspaces=len(self.workspaces), baseline_tasks=len(self.tasks),
            historical=historical, original_service_history_restored=False,
            consequential_consumer_changes='not-established', automatic_debt_settlement=False,
            lifetime_usage_complete=False, lifetime_charged_cpu=None,
            known_T_history_cpu_seconds='182.633019',
            known_external_T_cpu_seconds='31.340226',
            external_measurement_is_not_a_server_row=True,
            unknown_later_global_tail=True,
            old_measurement_incomplete='retained in original ledger; not reset or completed',
            known_external_attempts=copy.deepcopy(doc['known_external_attempts']),
            unknown_requests=copy.deepcopy(doc['unknown_requests']))

    def annotate_task(self, record):
        out = dict(record)
        task = out.get('task_id', out.get('id'))
        old = task in self.tasks
        if old:
            out.update(recorded_state=out.get('state'), recorded_current=out.get('current'),
                       current=False, current_under_active_policy=False, historical=True,
                       current_scope='historical-snapshot-only')
            if out.get('state') == 'verified-lemma':
                out['state'] = 'historical-verified-lemma'
        out['recovery'] = self.metadata('historical-snapshot-only' if old else 'new-recovery-branch-only', old)
        return out

    def accounting(self, research):
        with readonly(self.data / 'tasks.db') as connection:
            now = usage(connection, research)
        external = [x for x in self.document['known_external_attempts'] if x['research_id'] == research]
        outside = sum((Decimal(str(x['charged_cpu'])) for x in external), Decimal(0))
        return dict(sql_recorded_usage=now, known_external_charged_cpu=str(outside),
            known_recorded_charged_cpu_lower_bound=str(Decimal(str(now['charged_cpu'])) + outside),
            lower_bound_scope='preserved/current SQL recorded charges plus known external charges; not full lifecycle',
            baseline_usage=copy.deepcopy(self.document['baseline_usage']),
            total_lifecycle_charged_cpu=None, total_lifecycle_actual_cpu=None,
            history_complete=False, external_cost_inserted_into_ledger=False,
            incomplete_measurements_remain_incomplete=True)

    def decorate(self, name, result, arguments):
        require(type(result) is dict, 'original tool result must remain a structured object')
        out = dict(result)
        if name == 'get_lean_task':
            return self.annotate_task(out)
        if name == 'find_lean_tasks':
            out['tasks'] = [self.annotate_task(item) for item in out['tasks']]
        task = arguments.get('task_id')
        workspace = arguments.get('workspace_id')
        historical = (task in self.tasks if task is not None else
                      workspace in self.workspaces if workspace is not None else None)
        if name in WRITES:
            scope, historical = 'new-recovery-branch-only', False
        elif name in CAPABILITIES:
            scope = 'recovery-branch-capabilities'
        elif name not in TASK_TOOLS:
            scope, historical = 'historical-snapshot-only', True
            out['current_scope'] = 'preserved-snapshot-only; full original history is unavailable'
        elif name == 'find_lean_tasks':
            scope = 'preserved-snapshot-and-new-recovery-branch'
        else:
            scope = 'historical-snapshot-only' if historical else 'new-recovery-branch-only'
        if name in WORKSPACE_READS:
            out['read_only'] = bool(historical)
            if historical and 'context_current' in out:
                out['recorded_context_current'] = out['context_current']
                out['context_current'] = False
        if name in WRITES:
            out['current_scope'] = 'new-recovery-branch-only; kernel current semantics retained'
        out['recovery'] = self.metadata(scope, historical)
        if name == 'get_lean_execution_budget':
            out['recovery_accounting'] = self.accounting(arguments['research_id'])
        return out


def wrap_tool(name, original, scope, execution, compiler):
    signature = inspect.signature(original)

    @wraps(original)
    def wrapped(*args, **kwargs):
        bound = signature.bind(*args, **kwargs)
        bound.apply_defaults()
        arguments = bound.arguments
        if name in WRITES:
            scope.request(arguments['request_id'])
            research = arguments['research_id']
            if name == 'submit_lean_task':
                raise scope.Invalid('direct submission is disabled during recovery; use create_lean_workspace, '
                                    'save_lean_revision and run_lean_revision with new recovery request IDs')
            if name in {'save_lean_revision', 'run_lean_revision'}:
                scope.owned_workspace(research, arguments['workspace_id'])
            if name == 'retry_lean_task':
                scope.owned_task(research, arguments['task_id'])
        result = original(*args, **kwargs)
        if name in CAPABILITIES:
            result = compiler.describe_result(execution.capabilities(dict(result,
                deployment='recovery-branch', persistent_broker=True,
                stage='controlled recovery branch; historical gap preserved; independent kernel acceptance',
                policy_migration='original reviewed Windows proof core; Linux receipts historical; original service history incomplete'),
                arguments['research_id']))
        if name == 'get_lean_execution_budget':
            result = compiler.describe_result(execution.budget(result, arguments['research_id']))
        return scope.decorate(name, result, arguments)

    return wrapped


def build_recovery_server(module, broker, store, gateway, metadata, data, execution, compiler):
    scope = RecoveryScope(data, metadata, gateway, broker.Invalid)
    server = module.build(store, broker.Router(gateway), broker.ALLOWED)
    tools = list(server._tool_manager.list_tools())
    require(len(tools) == 33, 'original 33-tool contract required')
    expected_writes = {t.name for t in tools if not t.annotations.readOnlyHint}
    require(expected_writes == WRITES, 'unreviewed tool write capability')
    for tool in tools:
        before = copy.deepcopy((tool.parameters, tool.description, tool.annotations))
        original = tool.fn
        tool.fn = wrap_tool(tool.name, original, scope, execution, compiler)
        require(inspect.signature(tool.fn) == inspect.signature(original), 'tool signature changed')
        require((tool.parameters, tool.description, tool.annotations) == before,
                'original input schema, description or annotations changed')
    require(len(server._tool_manager.list_tools()) == 33, 'tool count changed')
    server._mcp_server.instructions += (
        ' This service is recovery-branch only. Original service history is incomplete. '
        'Baseline tasks and workspaces are read-only historical records; original receipts and '
        'artifacts remain unchanged. Snapshot core evidence applies only to its preserved scope. '
        'New formal acceptance applies only to this recovery branch. All writes require request_id '
        'prefix recovery-local-20261209-. Start new work with create_lean_workspace. '
        'Usage is retained; missing historical cost remains unknown. No debt is automatically settled.')
    return server, scope


def load_module(name, path):
    spec = importlib.util.spec_from_file_location(name, path)
    module = importlib.util.module_from_spec(spec)
    spec.loader.exec_module(module)
    return module


def main():
    require('BRK_DATA' in os.environ, 'explicit BRK_DATA recovery branch required')
    data = Path(os.environ['BRK_DATA']).resolve(strict=True)
    require(data == BRANCH_DATA and not BRANCH_DATA.is_symlink(), 'only explicit copied branch-data is writable')
    metadata, baseline = load_metadata(data)  # All databases remain mode=ro until this passes.
    for key in list(os.environ):
        if any(word in key.upper() for word in ('API_KEY', 'TOKEN', 'SECRET', 'PASSWORD')):
            os.environ.pop(key, None)
    roots = ['brk_arch_m5_20261128', 'brk_arch_m3_20261128', 'brk_arch_m2_20261128',
             'brk_arch_m1_20261128', 'brk_v02', 'brk_lean_gateway', 'brk_rollout_m5_20261128']
    sys.path[:0] = [str(SOURCE / p) for p in roots]
    broker = load_module('reviewed_linux_broker', SOURCE / roots[0] / 'broker.py')
    require(broker.DATA.resolve() == data and broker.OUT.resolve() == SOURCE,
            'original broker path binding differs from recovery configuration')
    require(set(metadata['research_contexts']) == set(broker.ALLOWED), 'research allowlist changed')
    store, gateway = broker.make_gateway()
    try:
        deployment = read(data / 'linux-policy.json')
        require(gateway.fingerprint == deployment['verifier_fingerprint'] == EXPECTED['verifier_fingerprint'],
                'proof verifier fingerprint changed')
        require(gateway.verifier.policy_id == deployment['acceptance_policy_id'] == EXPECTED['acceptance_policy_id'],
                'acceptance policy changed')
        execution = broker.execution_install(gateway, read(data / 'execution-profile-linux.json'), broker.ALLOWED, broker.OUT)
        compiler = broker.compiler_install(gateway, read(data / 'compiler-profile-linux.json'), broker.ALLOWED, broker.OUT)
        require(execution.fingerprint == EXPECTED['execution_policy_fingerprint'] and
                compiler.fingerprint == EXPECTED['compiler_policy_fingerprint'], 'execution or compiler policy changed')
        module = load_module('reviewed_linux_m5_tools', broker.ROOT / 'server.py')
        server, scope = build_recovery_server(module, broker, store, gateway, metadata, data, execution, compiler)
        validate_baseline(data, metadata, baseline)
        server.settings.stateless_http = True
        server.settings.json_response = True
        app, holder = server.streamable_http_app(), {}
        from starlette.responses import JSONResponse
        from starlette.routing import Route
        import uvicorn

        async def health(request):
            return JSONResponse(dict(ready=True, mode='recovery-branch', history_complete=False,
                original_service_history_restored=False, tools=33,
                fingerprint=gateway.fingerprint,
                execution_policy_fingerprint=execution.fingerprint,
                compiler_policy_fingerprint=compiler.fingerprint,
                baseline_workspaces=len(scope.workspaces), baseline_tasks=len(scope.tasks),
                branch_id=metadata['branch_id'], snapshot_manifest_sha256=metadata['snapshot_manifest_sha256'],
                fingerprints=EXPECTED, operations_adapter_sha256=sha(Path(__file__).read_bytes()),
                recovery=scope.metadata('recovery-branch-health')))

        async def stop(request):
            holder['server'].should_exit = True
            return JSONResponse(dict(stopping=True, recovery=scope.metadata('recovery-branch-health')))

        app.routes.extend([Route('/health', health), Route('/admin/stop', stop, methods=['POST'])])
        service = uvicorn.Server(uvicorn.Config(broker.Authenticate(app,
            read(data / 'client.json')['token'], read(data / 'admin.json')['token']),
            host='127.0.0.1', port=18763, access_log=False, log_level='warning',
            timeout_graceful_shutdown=300))
        holder['server'] = service
        gateway.start()
        validate_baseline(data, metadata, baseline)
        service.run()
    finally:
        gateway.close()


if __name__ == '__main__':
    main()
