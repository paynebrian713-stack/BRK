"""Audit an existing saved root using the same frozen, finite lab contract."""
import argparse
from pathlib import Path
import network_guard
network_guard.install()
from run_audit import configure, validate_sources


def main():
    p=argparse.ArgumentParser(description=__doc__)
    p.add_argument('--source',type=Path,required=True)
    p.add_argument('--saved-root',type=Path,required=True)
    p.add_argument('--policy',type=Path,default=Path(__file__).with_name('freeze.json'))
    p.add_argument('--previous',type=Path)
    args=p.parse_args()
    args.source=args.source.resolve()
    args.saved_root=args.saved_root.resolve()
    validate_sources(args.source)
    configure(args.source)
    network_guard.block_models()
    import json
    from release_audit import audit_release
    result=audit_release(args.saved_root,args.saved_root/'benchmark-frame.json',args.policy,
                         previous=json.loads(args.previous.read_text()) if args.previous else None)
    print(json.dumps({'release_audit':str(args.saved_root/'release-audit.json'),
                      'passed_trials':result['brk']['passed_trials'],
                      'production_release_approved':False}))


if __name__=='__main__':
    main()
