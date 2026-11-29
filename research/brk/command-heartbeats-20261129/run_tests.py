from pathlib import Path
import json,os,subprocess,sys,time
HERE=Path(__file__).resolve().parent;OUT=Path(os.environ['BRK_RUNTIME_OUTPUTS'])
rows=[]
for name,path,count in [('compile-budget',HERE/'test_compile_budget.py',8),
 ('continuous',OUT/'brk_continuous_execution_20261129/test_continuous.py',19),
 ('capped-regression',OUT/'brk_continuous_execution_20261129/test_capped_regression.py',18)]:
    start=time.monotonic();r=subprocess.run([sys.executable,str(path)],capture_output=True,text=True,timeout=60)
    (HERE/(name+'-tests.log')).write_text(r.stdout+r.stderr,encoding='utf-8')
    rows.append(dict(suite=name,tests=count,exit_code=r.returncode,wall_seconds=time.monotonic()-start))
    if r.returncode:raise RuntimeError(name+' failed; inspect saved log')
(HERE/'tests.json').write_text(json.dumps(dict(passed=True,total_tests=45,suites=rows),indent=2),encoding='utf-8')
print(json.dumps(dict(passed=True,total_tests=45,suites=rows)))
