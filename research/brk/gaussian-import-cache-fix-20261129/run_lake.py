import json
import os
import subprocess
import sys
import time
from pathlib import Path

ROOT = Path(__file__).resolve().parent
PROJECT = ROOT.parent / 'brk_v02' / 'analysis_case'
LAKE = Path(os.environ['USERPROFILE']) / '.elan/bin/lake.exe'
MODULES = ['Mathlib.Analysis.SpecialFunctions.Gaussian.GaussianIntegral',
           'Mathlib.MeasureTheory.Function.L2Space']
mode = sys.argv[1]
assert mode in ('cache', 'build')
args = [str(LAKE)] + (['exe', 'cache', 'get'] if mode == 'cache' else ['build']) + MODULES
started = time.monotonic()
with (ROOT / (mode + '.log')).open('w', encoding='utf-8') as log:
    result = subprocess.run(args, cwd=PROJECT, stdout=log, stderr=subprocess.STDOUT)
record = {'cwd': str(PROJECT.resolve()), 'argv': args, 'exit_code': result.returncode,
          'wall_seconds': time.monotonic() - started, 'cpu_seconds': None,
          'only_named_modules_and_transitive_dependencies': True, 'lake_update_invoked': False}
(ROOT / (mode + '-result.json')).write_text(json.dumps(record, indent=2), encoding='utf-8')
print(json.dumps(record), flush=True)
raise SystemExit(result.returncode)
