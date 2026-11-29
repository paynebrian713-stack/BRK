"""Finite command-level elaboration budget; all proof gates and OS limits delegate unchanged."""
from pathlib import Path
from registry import canonical, digest, Invalid

FIELDS = {'schema_version', 'mode', 'max_heartbeats', 'research_ids',
          'proof_verifier_fingerprint', 'core_sources', 'authorized_by'}

class CompileBudget:
    def __init__(self, document):
        if type(document) is not dict or set(document) != {'payload', 'sha256'}:
            raise Invalid('invalid compiler profile envelope')
        p = document['payload']
        if type(p) is not dict or set(p) != FIELDS or digest(canonical(p)) != document['sha256']:
            raise Invalid('compiler profile integrity mismatch')
        if type(p['schema_version']) is not int or p['schema_version'] != 1 or p['mode'] != 'candidate-command-heartbeats-v1':
            raise Invalid('unsupported compiler execution policy')
        if type(p['max_heartbeats']) is not int or not 200000 <= p['max_heartbeats'] <= 2000000:
            raise Invalid('compiler heartbeat budget must be finite and bounded')
        ids = p['research_ids']
        if type(ids) is not list or not ids or any(type(x) is not str for x in ids) or len(set(ids)) != len(ids):
            raise Invalid('explicit compiler research scope required')
        if type(p['authorized_by']) is not str or not 1 <= len(p['authorized_by']) <= 1000:
            raise Invalid('compiler execution authorization required')
        from continuous_execution import CORE_PATHS
        if type(p['core_sources']) is not dict or set(p['core_sources']) != set(CORE_PATHS):
            raise Invalid('reviewed core source hashes required')
        for h in [p['proof_verifier_fingerprint'], *p['core_sources'].values()]:
            if type(h) is not str or len(h) != 64 or any(c not in '0123456789abcdef' for c in h):
                raise Invalid('invalid compiler binding hash')
        self.document, self.payload = document, p
        self.fingerprint = digest(canonical(dict(profile=document,
            adapter_sha256=digest(Path(__file__).read_bytes()))))

    def describe_result(self, result):
        return dict(result, compiler_execution_policy=dict(mode=self.payload['mode'],
            fingerprint=self.fingerprint, candidate_max_heartbeats=self.payload['max_heartbeats'],
            applied_stage='candidate-build', kernel_rechecks_modified=False,
            os_limits_modified=False, proof_verifier_fingerprint=self.payload['proof_verifier_fingerprint']))

class CompileBudgetRunner:
    def __init__(self, inner, profile):
        self.inner, self.profile = inner, profile
    def __getattr__(self, name):
        return getattr(self.inner, name)
    def run(self, stage, args, cwd, env, log_path, **limits):
        command = list(args)
        selected = stage == 'candidate-build'
        if selected:
            if (not command or Path(command[0]).name.lower() != 'lean.exe'
                    or Path(command[-1]).name != 'Candidate.lean'
                    or any(str(x).startswith('-DmaxHeartbeats') for x in command[1:])):
                raise Invalid('unexpected candidate compilation command')
            command.insert(1, '-DmaxHeartbeats=' + str(self.profile.payload['max_heartbeats']))
        result = self.inner.run(stage, command, cwd, env, log_path, **limits)
        if selected:
            result = dict(result, compiler_execution_policy=dict(
                fingerprint=self.profile.fingerprint,
                max_heartbeats=self.profile.payload['max_heartbeats'],
                command_option=command[1], os_limits_delegated_unchanged=True))
        return result

def install(gateway, document, allowed, outputs):
    profile = CompileBudget(document)
    # One verifier instance serves these IDs; do not silently apply a subset policy globally.
    if set(profile.payload['research_ids']) != set(allowed):
        raise Invalid('compiler policy must match the existing service allowlist')
    if profile.payload['proof_verifier_fingerprint'] != gateway.fingerprint:
        raise Invalid('compiler profile targets another proof verifier')
    for relative, expected in profile.payload['core_sources'].items():
        if digest((Path(outputs) / relative).read_bytes()) != expected:
            raise Invalid('mathematical core changed: ' + relative)
    if isinstance(gateway.verifier.runner, CompileBudgetRunner):
        raise Invalid('compiler execution adapter already installed')
    gateway.verifier.runner = CompileBudgetRunner(gateway.verifier.runner, profile)
    return profile
