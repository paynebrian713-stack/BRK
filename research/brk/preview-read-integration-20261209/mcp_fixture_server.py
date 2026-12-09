"""Actual existing M5 registration over stdio, with a disposable read-test store.

No Gateway is constructed; no worker, Lean, container or production DB is opened.
The non-executing backend is explicitly a fixture, not a verifier substitute.
"""
from pathlib import Path
import argparse,asyncio,hashlib,importlib.util,json,os,sys
from types import SimpleNamespace
sys.dont_write_bytecode=True

def main():
    p=argparse.ArgumentParser()
    p.add_argument('--runtime-source',type=Path,required=True)
    p.add_argument('--bundle',type=Path,required=True)
    p.add_argument('--output',type=Path,required=True)
    p.add_argument('--recovery-broker',type=Path)
    a=p.parse_args();runtime=a.runtime_source.resolve(strict=True);out=a.output.resolve(strict=True)
    allowed=['BRK_DEMO','NS_INTERACTION_DEV_V01']
    paths=['brk_arch_m5_20261128','brk_arch_m3_20261128','brk_arch_m2_20261128',
           'brk_arch_m1_20261128','brk_v02','brk_lean_gateway']
    sys.path[:0]=[str(runtime/name) for name in paths]
    from brk_mcp.storage import Store
    from brk import ResearchKernel,Rejected
    from preview_records import PreviewRecords,install
    core=runtime/'brk_v02'
    store=Store(out/'fixture.sqlite3')
    for research in allowed:
        kernel=ResearchKernel(json.loads((core/'examples/contract.json').read_text(encoding='utf-8')))
        store.install_snapshot(research,kernel.snapshot())

    class NoProofBackend:
        compiler=SimpleNamespace(capabilities=lambda:{'test_fixture':True,'Lean_execution':False})
        ledger=SimpleNamespace(config={'test_fixture':True})
        fingerprint='test-fixture-no-verifier'
        isolation_available=False
        isolation_reason='read-transport fixture; no execution backend'
        def guard(self,research):
            if research not in allowed:raise Rejected('research not exposed by this server')
            return store.research(research)
        def __getattr__(self,name):
            raise RuntimeError('No execution or proof backend in this read-only test: '+name)

    spec=importlib.util.spec_from_file_location('frozen_m5_read_test',runtime/paths[0]/'server.py')
    module=importlib.util.module_from_spec(spec);spec.loader.exec_module(module)
    server=module.build(store,NoProofBackend(),allowed)
    original=[t.model_dump(mode='json') for t in asyncio.run(server.list_tools())]
    (out/'original-tools.json').write_text(json.dumps(original,indent=2)+'\n',encoding='utf-8')
    records=PreviewRecords(a.bundle,Path(__file__).with_name('preview-registry.json'),
        '3632a48255cf6ae8f0131b50c7e9a8021f965a0eef7baa4c52f568a504e12591',allowed)
    if a.recovery_broker:
        # Actual reviewed recovery wrapper, with explicit empty test baselines.
        # No main(), make_gateway(), worker or host verifier is called.
        from mount_preview import attach
        path=a.recovery_broker.resolve(strict=True)
        expected='b7668d28efd8785f253e5a1a1eaf595b077f64ebc6cebe20655938d0c0ac4af8'
        if hashlib.sha256(path.read_bytes()).hexdigest()!=expected:raise RuntimeError('Recovery wrapper pin differs')
        spec=importlib.util.spec_from_file_location('frozen_recovery_read_test',path)
        base=importlib.util.module_from_spec(spec);spec.loader.exec_module(base)
        metadata={'branch_id':'explicit-empty-fixture','snapshot':'not-a-real-snapshot',
            'snapshot_manifest_sha256':'not-a-real-manifest','baseline_workspace_ids':[],
            'baseline_task_ids':[],'known_external_attempts':[],'unknown_requests':[]}
        broker=SimpleNamespace(ALLOWED=allowed,Invalid=Rejected,Router=lambda g:g)
        execution=SimpleNamespace(capabilities=lambda result,research:result)
        compiler=SimpleNamespace(describe_result=lambda result:result)
        original_server,scope=base.build_recovery_server(module,broker,store,NoProofBackend(),
            metadata,out,execution,compiler)
        original=[t.model_dump(mode='json') for t in asyncio.run(original_server.list_tools())]
        (out/'original-tools.json').write_text(json.dumps(original,indent=2)+'\n',encoding='utf-8')
        attach(base,records)
        server,scope=base.build_recovery_server(module,broker,store,NoProofBackend(),
            metadata,out,execution,compiler)
        (out/'recovery-wrapper-identity.json').write_text(json.dumps({'sha256':expected,
            'original_recovery_build_called':True,'actual_history_baseline_tested':False,
            'main_or_verifier_run':False},indent=2)+'\n')
    else:
        install(server,records,lambda scope,historical:{'mode':'test-fixture',
            'history_complete':False,'data_scope':scope,'historical':historical})
    # Checkpoint setup writes before measuring the strictly read-only call window.
    with store.connect() as conn:conn.execute('PRAGMA wal_checkpoint(TRUNCATE)')
    names=['fixture.sqlite3','fixture.sqlite3-wal']
    before={name:hashlib.sha256((out/name).read_bytes()).hexdigest() if (out/name).exists() else None for name in names}
    (out/'db-before.json').write_text(json.dumps(before,indent=2)+'\n')
    inventory={}
    for name in [paths[0]+'/server.py',paths[1]+'/server.py','brk_v02/brk_mcp/server.py','brk_v02/brk_mcp/storage.py',
                 'brk_v02/examples/contract.json']:
        inventory[name]=hashlib.sha256((runtime/name).read_bytes()).hexdigest()
    (out/'runtime-source-identities.json').write_text(json.dumps(inventory,indent=2)+'\n')
    server.run(transport='stdio')

if __name__=='__main__':main()
