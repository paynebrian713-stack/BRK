import hashlib
import json
import os
import shutil
import subprocess
import sys
from pathlib import Path

ROOT = Path(__file__).resolve().parent
PROJECT = ROOT.parent / 'brk_v02' / 'analysis_case'
MATHLIB = PROJECT / '.lake' / 'packages' / 'mathlib'
PIN = 'fc4f59e577feb1a4956671bc04ac18aaaf8cd842'
TOOLCHAIN = 'leanprover/lean4:v4.36.0'

def run(args, cwd=PROJECT):
    result = subprocess.run(args, cwd=cwd, capture_output=True, text=True, encoding='utf-8')
    if result.returncode:
        raise RuntimeError(result.stderr)
    return result.stdout.strip()

def describe(path):
    return {'exists': path.is_file(), 'bytes': path.stat().st_size if path.is_file() else None,
            'sha256': hashlib.sha256(path.read_bytes()).hexdigest() if path.is_file() else None}

def snapshot():
    manifest = json.loads((PROJECT / 'lake-manifest.json').read_text(encoding='utf-8'))
    entry = next(x for x in manifest['packages'] if x['name'] == 'mathlib')
    head = run(['git', '-C', str(MATHLIB), 'rev-parse', 'HEAD'])
    toolchain = (PROJECT / 'lean-toolchain').read_text(encoding='utf-8').strip()
    assert head == entry['rev'] == PIN
    assert toolchain == TOOLCHAIN
    lean = Path(os.environ['USERPROFILE']) / '.elan/toolchains/leanprover--lean4---v4.36.0/bin/lean.exe'
    modules = ['Mathlib.Analysis.SpecialFunctions.Gaussian.GaussianIntegral',
               'Mathlib.MeasureTheory.Function.L2Space',
               'Mathlib.Analysis.InnerProductSpace.Projection.Basic']
    state = {'project': str(PROJECT.resolve()), 'mathlib_head': head, 'manifest_mathlib_rev': entry['rev'],
             'lean_toolchain': toolchain, 'lean_version': run([str(lean), '--version']),
             'manifest': describe(PROJECT / 'lake-manifest.json'),
             'toolchain_file': describe(PROJECT / 'lean-toolchain'),
             'lakefile': describe(PROJECT / 'lakefile.lean'),
             'lakefile_toml': describe(PROJECT / 'lakefile.toml'),
             'mathlib_manifest': describe(MATHLIB / 'lake-manifest.json'),
             'mathlib_tracked_status': run(['git', '-C', str(MATHLIB), 'status', '--porcelain', '--untracked-files=no']),
             'disk_free_bytes': shutil.disk_usage(PROJECT).free, 'modules': {}}
    for module in modules:
        relative = Path(*module.split('.'))
        state['modules'][module] = {
            'source': describe(MATHLIB / relative.with_suffix('.lean')),
            'olean': describe(MATHLIB / '.lake/build/lib/lean' / relative.with_suffix('.olean'))}
    return state

if __name__ == '__main__':
    label = sys.argv[1]
    assert label in ('before', 'after')
    state = snapshot()
    if label == 'after':
        previous = json.loads((ROOT / 'before.json').read_text(encoding='utf-8'))
        for key in ['mathlib_head', 'manifest_mathlib_rev', 'lean_toolchain', 'lean_version',
                    'manifest', 'toolchain_file', 'lakefile', 'lakefile_toml', 'mathlib_manifest', 'mathlib_tracked_status']:
            assert state[key] == previous[key], key
        for name, row in state['modules'].items():
            assert row['source'] == previous['modules'][name]['source'], name
            assert row['olean']['exists'], name
            if previous['modules'][name]['olean']['exists']:
                assert row['olean'] == previous['modules'][name]['olean'], name
        state['frozen_versions_sources_existing_leaf_modules_unchanged'] = True
    (ROOT / (label + '.json')).write_text(json.dumps(state, ensure_ascii=False, indent=2), encoding='utf-8')
    print(json.dumps(state, ensure_ascii=False))
