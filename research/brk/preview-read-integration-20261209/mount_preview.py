"""Operator entry point: attach the read adapter without rewriting the base broker.

Only reviewed host code is loaded. This command is not exposed as an MCP tool.
The base broker still performs its original data, history, policy and OS checks.
"""
from pathlib import Path
from functools import wraps
import argparse,hashlib,types
from preview_records import PreviewRecords,require

REGISTRY_SHA256='3632a48255cf6ae8f0131b50c7e9a8021f965a0eef7baa4c52f568a504e12591'
ALLOWED=('BRK_DEMO','OCCUPATION_ANALYSIS_V01','NS_INTERACTION_DEV_V01')

def attach(base,records):
    from preview_records import install
    require(not getattr(base,'_readonly_preview_attached',False),'preview already attached to base')
    original=base.build_recovery_server
    @wraps(original)
    def build(module,broker,store,gateway,metadata,data,execution,compiler):
        require(frozenset(broker.ALLOWED)==records.allowed,'preview/base research scopes differ')
        server,scope=original(module,broker,store,gateway,metadata,data,execution,compiler)
        install(server,records,scope.metadata)
        return server,scope
    base.build_recovery_server=build
    base._readonly_preview_attached=True

def main():
    p=argparse.ArgumentParser(description=__doc__)
    p.add_argument('--base-broker',type=Path,required=True)
    p.add_argument('--expected-broker-sha256',required=True)
    p.add_argument('--bundle',type=Path,required=True)
    a=p.parse_args()
    path=a.base_broker.resolve(strict=True)
    raw=path.read_bytes()
    require(hashlib.sha256(raw).hexdigest()==a.expected_broker_sha256,
            'base recovery broker pin mismatch')
    records=PreviewRecords(a.bundle,Path(__file__).with_name('preview-registry.json'),REGISTRY_SHA256,ALLOWED)
    base=types.ModuleType('reviewed_recovery_broker_with_read_preview')
    base.__file__=str(path)
    exec(compile(raw,str(path),'exec'),base.__dict__)
    attach(base,records)
    base.main()

if __name__=='__main__':main()
