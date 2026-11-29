from pathlib import Path
import ast, copy, json, os, sys, tempfile, unittest
from types import SimpleNamespace
HERE = Path(__file__).resolve().parent
OUT = Path(os.environ['BRK_RUNTIME_OUTPUTS']).resolve()
sys.path[:0] = [str(HERE), str(OUT/'brk_rollout_m5_20261128')]
import common
from continuous_execution import CORE_PATHS
from compile_budget import *

def document():
    p = dict(schema_version=1, mode='candidate-command-heartbeats-v1', max_heartbeats=2000000,
        research_ids=['NS'], proof_verifier_fingerprint='0'*64,
        core_sources={x:'0'*64 for x in CORE_PATHS}, authorized_by='test fixture only')
    return dict(payload=p, sha256=digest(canonical(p)))

class FakeRunner:
    def run(self, stage, args, cwd, env, log, **limits):
        self.call = (stage, args, cwd, env, log, limits)
        return dict(exit_code=0, user_cpu_seconds=1, timed_out=False, resource_limited=False)

class Tests(unittest.TestCase):
    def test_broker_changes_only_compiler_hooks(self):
        class Strip(ast.NodeTransformer):
            def visit_ImportFrom(self,node):
                return None if node.module=='compile_budget' else self.generic_visit(node)
            def visit_Assign(self,node):
                if any(isinstance(t,ast.Name) and t.id in ('compile_document','compiler_execution') for t in node.targets):return None
                return self.generic_visit(node)
            def visit_Assert(self,node):
                if any(x in ast.unparse(node.test) for x in ('compiler_profile_sha256','compiler_components')):return None
                return self.generic_visit(node)
            def visit_Call(self,node):
                node=self.generic_visit(node)
                if isinstance(node.func,ast.Attribute) and isinstance(node.func.value,ast.Name) and node.func.value.id=='compiler_execution' and node.func.attr=='describe_result':return node.args[0]
                node.keywords=[k for k in node.keywords if k.arg!='compiler_policy_fingerprint']
                return node
        old=ast.parse((HERE/'baseline/broker.py').read_text(encoding='utf-8'))
        new=Strip().visit(ast.parse((HERE/'broker.updated.py').read_text(encoding='utf-8')))
        self.assertEqual(ast.dump(old,include_attributes=False),ast.dump(new,include_attributes=False))
    def test_finite_budget_validation(self):
        for value in [0, -1, None, True, 2000001, 1.5]:
            d=document();d['payload']['max_heartbeats']=value;d['sha256']=digest(canonical(d['payload']))
            with self.subTest(value=value), self.assertRaises(Invalid): CompileBudget(d)
        self.assertEqual(CompileBudget(document()).payload['max_heartbeats'], 2000000)
    def test_integrity_and_unknown_fields(self):
        d=document();d['payload']['max_heartbeats']=500000
        with self.assertRaises(Invalid):CompileBudget(d)
        d=document();d['payload']['extra']=True;d['sha256']=digest(canonical(d['payload']))
        with self.assertRaises(Invalid):CompileBudget(d)
    def test_policy_identity_binds_limit_and_source(self):
        d=document();a=CompileBudget(d).fingerprint
        d['payload']['max_heartbeats']=500000;d['sha256']=digest(canonical(d['payload']))
        self.assertNotEqual(a,CompileBudget(d).fingerprint)
    def test_candidate_only_and_os_limits_preserved(self):
        inner=FakeRunner();p=CompileBudget(document());r=CompileBudgetRunner(inner,p)
        args=[Path('lean.exe'),'--root=x','-o',Path('Candidate.olean'),Path('Candidate.lean')]
        limits=dict(seconds=90,memory_mb=8192,cpu_seconds=60)
        result=r.run('candidate-build',args,'cwd',{'LEAN_PATH':'frozen'},'log',**limits)
        self.assertEqual(args[1],'--root=x')
        self.assertEqual(inner.call[1],[args[0],'-DmaxHeartbeats=2000000',*args[1:]])
        self.assertEqual(inner.call[-1],limits)
        self.assertEqual(result['compiler_execution_policy']['fingerprint'],p.fingerprint)
    def test_all_non_candidate_stages_are_unchanged(self):
        inner=FakeRunner();r=CompileBudgetRunner(inner,CompileBudget(document()))
        for name in ['frozen-base-build','candidate-kernel-recheck','candidate-data-extract-untrusted',
                     'independent-environment-audit','trusted-artifact-kernel-recheck','kernel-goal-data-check']:
            args=[Path('leanchecker.exe'),'--verbose','Candidate']
            result=r.run(name,args,'cwd',{},'log',seconds=90,memory_mb=8192,cpu_seconds=60)
            self.assertEqual(inner.call[1],args);self.assertNotIn('compiler_execution_policy',result)
    def test_unexpected_or_conflicting_commands_rejected(self):
        r=CompileBudgetRunner(FakeRunner(),CompileBudget(document()))
        for args in [['python.exe','Candidate.lean'],['lean.exe','Other.lean'],
                     ['lean.exe','-DmaxHeartbeats=0','Candidate.lean']]:
            with self.assertRaises(Invalid):r.run('candidate-build',args,'cwd',{},'log')
    def test_install_checks_scope_identity_and_core(self):
        with tempfile.TemporaryDirectory() as tmp:
            root=Path(tmp);d=document()
            for path in CORE_PATHS:
                p=root/path;p.parent.mkdir(parents=True,exist_ok=True);p.write_text('test fixture')
                d['payload']['core_sources'][path]=digest(p.read_bytes())
            d['sha256']=digest(canonical(d['payload']))
            g=SimpleNamespace(fingerprint='0'*64,verifier=SimpleNamespace(runner=FakeRunner()))
            with self.assertRaises(Invalid):install(g,d,['OTHER'],root)
            g.fingerprint='1'*64
            with self.assertRaises(Invalid):install(g,d,['NS'],root)
            g.fingerprint='0'*64;(root/CORE_PATHS[0]).write_text('changed')
            with self.assertRaises(Invalid):install(g,d,['NS'],root)
            (root/CORE_PATHS[0]).write_text('test fixture');install(g,d,['NS'],root)
            with self.assertRaises(Invalid):install(g,d,['NS'],root)

if __name__=='__main__':unittest.main()
