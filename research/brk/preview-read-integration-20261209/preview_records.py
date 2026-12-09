"""Read-only adapter for the existing get_record schema; no ledger mutation.

Only operator-pinned Python is loaded. Callers select immutable registered inputs
by integer ID; no user-provided code, source paths, targets or policies are run.
"""
import copy
import hashlib
import inspect
import json
import math
import types
from functools import wraps
from pathlib import Path

LIMIT = 4 * 1024 * 1024
CAPABILITIES = {'get_lean_capabilities', 'get_workspace_capabilities'}


class InvalidPreview(ValueError):
    pass


def require(ok, message):
    if not ok:
        raise InvalidPreview(message)


def sha(raw):
    return hashlib.sha256(raw).hexdigest()


def strict_json(raw):
    require(len(raw) <= LIMIT, 'preview JSON exceeds bound')

    def pairs(items):
        out = {}
        for key, value in items:
            require(key not in out, 'duplicate JSON field')
            out[key] = value
        return out

    def number(value):
        require(len(value) <= 128, 'oversized JSON number')
        out = float(value)
        require(math.isfinite(out), 'nonfinite JSON number')
        return out

    def integer(value):
        require(len(value) <= 128, 'oversized JSON integer')
        return int(value)

    def constant(value):
        raise InvalidPreview('nonfinite JSON constant')

    try:
        return json.loads(raw, object_pairs_hook=pairs, parse_float=number,
                          parse_int=integer, parse_constant=constant)
    except (ValueError, UnicodeError, RecursionError) as exc:
        raise InvalidPreview('invalid preview JSON') from exc


def read_bounded(path):
    require(path.is_file() and path.stat().st_size <= LIMIT, 'unavailable bounded preview file')
    # Reading LIMIT+1 prevents a concurrently enlarged file from bypassing the cap.
    with path.open('rb') as stream:
        raw = stream.read(LIMIT + 1)
    require(len(raw) <= LIMIT, 'preview file exceeds bound')
    return raw


def below(root, name):
    require(type(name) is str and name, 'missing relative preview path')
    part = Path(name)
    require(not part.is_absolute() and '..' not in part.parts, 'preview path outside bundle')
    path = (root / part).resolve(strict=True)
    require(path.is_relative_to(root), 'preview path outside bundle')
    return path


class PreviewRecords:
    def __init__(self, bundle, registry, expected_registry_sha256, allowed_research):
        self.bundle = Path(bundle).resolve(strict=True)
        self.registry_path = Path(registry).resolve(strict=True)
        self.allowed = frozenset(allowed_research)
        registry_raw = read_bounded(self.registry_path)
        require(sha(registry_raw) == expected_registry_sha256, 'preview registry pin mismatch')
        self.registry_sha256 = expected_registry_sha256
        self.registry = strict_json(registry_raw)
        r = self.registry
        require(type(r) is dict and set(r) == {'schema_version', 'bundle_commit',
                'bundle_checksums_sha256', 'records'} and type(r['schema_version']) is int
                and r['schema_version'] == 1,
                'unsupported preview registry')
        require(type(r['records']) is list and 0 < len(r['records']) <= 32,
                'invalid preview record list')
        self.records = {}
        for row in r['records']:
            require(type(row) is dict and set(row) == {'id', 'file', 'research_ids', 'label'},
                    'unsupported preview registration')
            require(type(row['id']) is int and row['id'] > 0 and row['id'] not in self.records,
                    'invalid or duplicate preview ID')
            require(type(row['research_ids']) is list and row['research_ids'] and
                    all(type(x) is str and x in self.allowed for x in row['research_ids']),
                    'preview registration outside research allowlist')
            require(type(row['label']) is str and len(row['label']) <= 256,
                    'invalid preview label')
            self.records[row['id']] = row
        # Check the complete, sealed bundle BEFORE compiling its reviewed code.
        self.verify_bundle()
        raw = read_bounded(below(self.bundle, 'preview.py'))
        require(sha(raw) == self.checksums['files']['preview.py']['sha256'],
                'preview engine pin mismatch')
        self.engine = types.ModuleType('brk_pinned_readonly_preview')
        self.engine.__file__ = str(self.bundle / 'preview.py')
        exec(compile(raw, self.engine.__file__, 'exec'), self.engine.__dict__)
        for row in self.records.values():
            require(row['file'] in self.checksums['files'] and row['file'].startswith('cases/'),
                    'preview case not in pinned bundle')

    def verify_bundle(self):
        require(sha(read_bounded(self.registry_path)) == self.registry_sha256,
                'preview registry changed since startup')
        raw = read_bounded(below(self.bundle, 'checksums.json'))
        require(sha(raw) == self.registry['bundle_checksums_sha256'],
                'preview bundle manifest pin mismatch')
        checksums = strict_json(raw)
        require(type(checksums) is dict and type(checksums.get('version')) is int
                and checksums.get('version') == 1 and
                type(checksums.get('files')) is dict and 0 < len(checksums['files']) <= 128,
                'unsupported preview checksums')
        require('preview.py' in checksums['files'] and 'source-manifest.json' in checksums['files'],
                'preview engine or source manifest not pinned')
        total = 0
        for name, entry in checksums['files'].items():
            raw = read_bounded(below(self.bundle, name))
            require(type(entry) is dict and type(entry.get('bytes')) is int and
                    len(raw) == entry['bytes'] and sha(raw) == entry.get('sha256'),
                    'preview bundle integrity mismatch: ' + name)
            total += len(raw)
            require(total <= 16 * 1024 * 1024, 'preview bundle exceeds total bound')
        self.checksums = checksums

    def capability(self):
        return {'record_type': 'change_preview', 'catalog_record_id': 0,
                'integration_policy': 'readonly-preview-records-v1',
                'adapter_sha256': sha(Path(__file__).read_bytes()),
                'registry_sha256': self.registry_sha256,
                'bundle_checksums_sha256': self.registry['bundle_checksums_sha256'],
                'input_mode': 'registered immutable cases only',
                'new_tool_or_write_endpoint': False,
                'mathematical_acceptance': False, 'permission_granted': False,
                'debt_settlement': False}

    def get(self, research_id, record_id):
        require(type(research_id) is str and research_id in self.allowed,
                'research is not allowed')
        require(type(record_id) is int and record_id >= 0, 'invalid preview record ID')
        self.verify_bundle()
        common = dict(research_id=research_id, record_type='change_preview', read_only=True,
                      formal_acceptance_granted=False, permission_granted=False,
                      debt_settlement=False, current_now=None,
                      registry_sha256=self.registry_sha256,
                      bundle_checksums_sha256=self.registry['bundle_checksums_sha256'],
                      bundle_commit=self.registry['bundle_commit'],
                      scope='registered archived inputs; not live proof or authorization checking')
        if record_id == 0:
            return dict(common, capability=self.capability(), records=[
                {'record_id': row['id'], 'label': row['label']}
                for row in self.records.values() if research_id in row['research_ids']])
        row = self.records.get(record_id)
        require(row is not None and research_id in row['research_ids'],
                'preview record not registered for this research')
        sources = self.engine.Sources(self.bundle)
        require(sources.manifest_digest == self.checksums['files']['source-manifest.json']['sha256'],
                'preview source manifest changed during read')
        raw = read_bounded(below(self.bundle, row['file']))
        require(sha(raw) == self.checksums['files'][row['file']]['sha256'],
                'preview case changed during read')
        case = self.engine.json_value(raw)
        result = self.engine.preview(case, sources)
        # Kernel and permission state are never inferred from a preview.
        require(result['formal_acceptance_granted'] is False and result['debt_settlement'] is False,
                'preview crossed acceptance boundary')
        return dict(common, record_id=record_id, label=row['label'],
                    input_case_sha256=self.checksums['files'][row['file']]['sha256'], report=result)


def validate_preview_arguments(name, arguments):
    """Check raw preview inputs BEFORE the SDK discards/coerces extra arguments.

    Existing record types and the other 32 tools keep their original binding.
    """
    if name != 'get_record' or arguments.get('record_type') != 'change_preview':
        return
    require(set(arguments) <= {'research_id', 'record_type', 'record_id'},
            'unexpected preview argument; only research_id, record_type and record_id are accepted')
    require(type(arguments.get('research_id')) is str, 'invalid preview research ID')
    record_id = arguments.get('record_id', 0)
    require(type(record_id) is int and record_id >= 0, 'invalid preview record ID')


def install(server, records, recovery_metadata=None):
    """Preserve original MCP names, parameter schemas, descriptions and annotations."""
    tools = list(server._tool_manager.list_tools())
    require(len(tools) == 33 and any(t.name == 'get_record' for t in tools),
            'expected existing 33-tool server')
    require(not getattr(server, '_brk_change_preview_installed', False),
            'preview adapter already installed')
    require(callable(getattr(server, 'call_tool', None)) and
            callable(getattr(server._mcp_server, 'call_tool', None)),
            'expected original FastMCP call dispatcher')
    selected = [t for t in tools if t.name == 'get_record' or t.name in CAPABILITIES]
    require(all(t.annotations.readOnlyHint for t in selected), 'preview requires readonly tools')
    for tool in selected:
        old = tool.fn
        signature = inspect.signature(old)
        contract = copy.deepcopy((tool.parameters, tool.description, tool.annotations))

        def build(name, original, original_signature):
            @wraps(original)
            def wrapped(*args, **kwargs):
                bound = original_signature.bind(*args, **kwargs)
                bound.apply_defaults()
                inputs = bound.arguments
                if name == 'get_record' and inputs['record_type'] == 'change_preview':
                    out = records.get(inputs['research_id'], inputs['record_id'])
                    if recovery_metadata is not None:
                        out['serving_recovery'] = recovery_metadata('archived-preview-inputs-only', True)
                    return out
                out = original(*args, **kwargs)
                if name in CAPABILITIES:
                    out = dict(out, readonly_change_preview=records.capability())
                return out
            return wrapped

        tool.fn = build(tool.name, old, signature)
        require(inspect.signature(tool.fn) == signature and
                (tool.parameters, tool.description, tool.annotations) == contract,
                'original MCP contract changed')
    # FastMCP 1.30 normally ignores extra fields and converts numeric strings.
    # Preserve all original schemas and old behavior; constrain only the new
    # preview subtype before that conversion. No raw source can be swallowed as
    # though it had been reviewed. The original result normalization stays active.
    original_call = server.call_tool

    @wraps(original_call)
    async def checked_call(name, arguments):
        validate_preview_arguments(name, arguments)
        return await original_call(name, arguments)

    server._mcp_server.call_tool(validate_input=False)(checked_call)
    server._mcp_server.instructions += (
        ' Read-only change-impact preview: use get_record with record_type=change_preview, '
        'record_id=0 for the registered-input catalog, then a listed ID. '
        'This reads archived inputs, grants no permissions or acceptance, and never settles debt. '
        'It does not accept arbitrary cases, paths or code, and does not refresh certificate validity.')
    server._brk_change_preview_installed = True
    require(len(server._tool_manager.list_tools()) == 33, 'MCP tool count changed')
