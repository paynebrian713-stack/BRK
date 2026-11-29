"""Prepare a reviewable, bounded compiler-execution change without altering the running service."""
from pathlib import Path
import ast, difflib, json, os, sys
HERE=Path(__file__).resolve().parent
OUT=Path(os.environ['BRK_RUNTIME_OUTPUTS']).resolve()
sys.path[:0]=[str(HERE),str(OUT/'brk_rollout_m5_20261128')]
from common import *
from compile_budget import CompileBudget
import control

def main():
    baseline=HERE/'baseline';baseline.mkdir(exist_ok=True)
    old=(ROOT/'broker.py').read_bytes()
    if (baseline/'broker.py').exists():
        assert (baseline/'broker.py').read_bytes()==old,'baseline differs from running source'
        if (HERE/'prepared.json').exists():assert not read(HERE/'prepared.json').get('deployed'), 'already deployed'
    else:(baseline/'broker.py').write_bytes(old)
    source=old.decode('utf-8').replace('\r\n','\n')
    source=source.replace('from continuous_execution import install as install_execution_profile',
        'from continuous_execution import install as install_execution_profile\nfrom compile_budget import install as install_compile_budget')
    anchor='        execution=install_execution_profile(g,document,ALLOWED,OUT)\n'
    assert source.count(anchor)==1
    source=source.replace(anchor,anchor+'''        compile_document=read(DATA/'compiler-profile.json')
        assert compile_document['sha256']==deployment['compiler_profile_sha256'],'compiler profile differs from reviewed deployment'
        assert deployment['compiler_components']['compile_budget.py']==digest((ROOT/'compile_budget.py').read_bytes()),'unreviewed compiler execution adapter'
        compiler_execution=install_compile_budget(g,compile_document,ALLOWED,OUT)
''')
    source=source.replace('return execution.capabilities(result,research_id)',
        'return compiler_execution.describe_result(execution.capabilities(result,research_id))')
    source=source.replace('return execution.budget(old_budget(research_id,task_id),research_id)',
        'return compiler_execution.describe_result(execution.budget(old_budget(research_id,task_id),research_id))')
    source=source.replace('return execution.capabilities(old_workspace_cap(research_id),research_id)',
        'return compiler_execution.describe_result(execution.capabilities(old_workspace_cap(research_id),research_id))')
    assert source.count('compiler_execution.describe_result(')==3
    source=source.replace('execution_policy_fingerprint=execution.fingerprint))',
        'execution_policy_fingerprint=execution.fingerprint,compiler_policy_fingerprint=compiler_execution.fingerprint))')
    ast.parse(source)
    updated=source.replace('\n','\r\n').encode('utf-8') if b'\r\n' in old else source.encode('utf-8')
    (HERE/'broker.updated.py').write_bytes(updated)
    (HERE/'broker.patch').write_text(''.join(difflib.unified_diff(old.decode().replace('\r\n','\n').splitlines(True),source.splitlines(True),
        fromfile='a/broker.py',tofile='b/broker.py')),encoding='utf-8')
    previous=read(DATA/'execution-profile.json')
    for rel,h in previous['payload']['sources'].items():assert digest((OUT/rel).read_bytes())==h
    p=dict(schema_version=1,mode='candidate-command-heartbeats-v1',max_heartbeats=2000000,
        research_ids=ALLOWED,proof_verifier_fingerprint=expected_fingerprint(),
        core_sources=previous['payload']['sources'],
        authorized_by='2026-11-29: user continued the finite NS128 P03 command-level compile-budget repair')
    document=dict(payload=p,sha256=digest(canonical(p)))
    policy=CompileBudget(document)
    save(HERE/'compiler-profile.json',document)
    save(HERE/'prepared.json',dict(broker_before_sha256=digest(old),broker_after_sha256=digest(updated),
        adapter_sha256=digest((HERE/'compile_budget.py').read_bytes()),
        compiler_policy_fingerprint=policy.fingerprint,proof_verifier_fingerprint=expected_fingerprint(),
        core_sources=p['core_sources'],health=control.health(),deployed=False))
    print(json.dumps(dict(prepared=True,compiler_policy_fingerprint=policy.fingerprint,
        proof_verifier_fingerprint=expected_fingerprint(),core_files_unchanged=len(p['core_sources']))))
if __name__=='__main__':main()
