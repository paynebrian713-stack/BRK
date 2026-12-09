"""Read adapter boundaries; standard library only, no proof or production writes."""
from pathlib import Path
from types import SimpleNamespace
import argparse,copy,hashlib,inspect,json,shutil,tempfile,unittest
from unittest.mock import patch
from preview_records import InvalidPreview,PreviewRecords,install,sha,strict_json,validate_preview_arguments

ROOT=Path(__file__).resolve().parent
BUNDLE=ROOT.parent/'brk_change_impact_preview_20261209'/'package'
if not BUNDLE.is_dir():
    BUNDLE=ROOT.parent/'change-impact-preview-20261209'
REGISTRY=ROOT/'preview-registry.json'
PIN='3632a48255cf6ae8f0131b50c7e9a8021f965a0eef7baa4c52f568a504e12591'
ALLOWED={'BRK_DEMO','NS_INTERACTION_DEV_V01'}

class Tests(unittest.TestCase):
    @classmethod
    def setUpClass(cls):
        cls.records=PreviewRecords(BUNDLE,REGISTRY,PIN,ALLOWED)

    def test_catalog_research_scope(self):
        self.assertEqual(len(self.records.get('BRK_DEMO',0)['records']),14)
        self.assertEqual([r['record_id'] for r in self.records.get('NS_INTERACTION_DEV_V01',0)['records']],[2,3,11])

    def test_old_evidence_does_not_cover_joint_target(self):
        out=self.records.get('NS_INTERACTION_DEV_V01',2)
        self.assertTrue(out['report']['mathematical_impact']['target_changed'])
        self.assertFalse(out['report']['mathematical_impact']['declared_evidence_target_matches_proposed_target'])
        self.assertFalse(out['formal_acceptance_granted'])
        self.assertIsNone(out['current_now'])

    def test_own_historical_evidence_not_current_acceptance(self):
        out=self.records.get('NS_INTERACTION_DEV_V01',3)
        self.assertTrue(out['report']['mathematical_impact']['declared_evidence_target_matches_proposed_target'])
        self.assertFalse(out['permission_granted'])
        self.assertFalse(out['debt_settlement'])
        self.assertIsNone(out['current_now'])

    def test_all_registered_cases_run(self):
        for i in range(1,15):
            out=self.records.get('BRK_DEMO',i)
            self.assertFalse(out['formal_acceptance_granted'])
            self.assertFalse(out['debt_settlement'])
            self.assertTrue(out['read_only'])
            self.assertIn('report',out)

    def test_unknown_negative_and_wrong_types_rejected(self):
        for value in [-1,999,True,'2','../../secret',2.5,None]:
            with self.subTest(value=value),self.assertRaises(InvalidPreview):
                self.records.get('BRK_DEMO',value)

    def test_unauthorized_research_and_case_rejected(self):
        for r,i in [('OTHER',0),('../../secret',0),('NS_INTERACTION_DEV_V01',10)]:
            with self.subTest(research=r,record=i),self.assertRaises(InvalidPreview):
                self.records.get(r,i)

    def test_catalog_does_not_expose_mutable_registry(self):
        out=self.records.get('BRK_DEMO',0)
        out['records'][0]['label']='altered'
        self.assertNotEqual(self.records.get('BRK_DEMO',0)['records'][0]['label'],'altered')

    def test_results_equal_pinned_offline_engine(self):
        e=self.records.engine
        for i in [2,3,10,11,13,14]:
            case=e.json_value((BUNDLE/self.records.records[i]['file']).read_bytes())
            expected=e.preview(case,e.Sources(BUNDLE))
            self.assertEqual(self.records.get('BRK_DEMO',i)['report'],expected)

    def test_wrong_pin_fails_before_engine_execution(self):
        with patch('builtins.exec') as execute:
            with self.assertRaisesRegex(InvalidPreview,'registry pin'):
                PreviewRecords(BUNDLE,REGISTRY,'0'*64,ALLOWED)
            execute.assert_not_called()

    def test_bundle_tamper_rejected_at_startup(self):
        with tempfile.TemporaryDirectory() as folder:
            dest=Path(folder)/'bundle';shutil.copytree(BUNDLE,dest)
            (dest/'preview.py').write_bytes(b'raise RuntimeError("must not execute")\n')
            with self.assertRaisesRegex(InvalidPreview,'integrity mismatch'):
                PreviewRecords(dest,REGISTRY,PIN,ALLOWED)

    def test_case_tamper_after_startup_rejected(self):
        with tempfile.TemporaryDirectory() as folder:
            dest=Path(folder)/'bundle';shutil.copytree(BUNDLE,dest)
            rec=PreviewRecords(dest,REGISTRY,PIN,ALLOWED)
            (dest/rec.records[2]['file']).write_bytes(b'{}')
            with self.assertRaisesRegex(InvalidPreview,'integrity mismatch'):
                rec.get('BRK_DEMO',2)

    def test_registry_tamper_after_startup_rejected(self):
        with tempfile.TemporaryDirectory() as folder:
            dest=Path(folder)/'registry.json';dest.write_bytes(REGISTRY.read_bytes())
            rec=PreviewRecords(BUNDLE,dest,PIN,ALLOWED)
            dest.write_bytes(b'{}')
            with self.assertRaisesRegex(InvalidPreview,'registry changed'):
                rec.get('BRK_DEMO',0)

    def test_case_race_rejected_at_read(self):
        import preview_records
        original=preview_records.read_bounded
        path=(BUNDLE/self.records.records[2]['file']).resolve()
        # Manifest verification sees the original file, the later case read sees altered data.
        seen=[0]
        def changing(p):
            if p==path:
                seen[0]+=1
                if seen[0]>1:return b'{}'
            return original(p)
        with patch('preview_records.read_bounded',side_effect=changing):
            with self.assertRaisesRegex(InvalidPreview,'case changed during read'):
                self.records.get('BRK_DEMO',2)

    def test_json_numeric_and_duplicate_controls(self):
        for value in [b'{"a":1,"a":2}',b'1e999',b'NaN',b'9'*129]:
            with self.subTest(value=value[:20]),self.assertRaises(InvalidPreview):
                strict_json(value)

    def test_wrapper_preserves_contract_and_delegation(self):
        calls=[]
        def get_record(research_id:str,record_type:str,record_id:int=0)->dict:
            calls.append((research_id,record_type,record_id));return {'original':True}
        def capabilities(research_id:str)->dict:return {'original':True}
        tools=[]
        for i in range(33):
            name=['get_record','get_lean_capabilities','get_workspace_capabilities'][i] if i<3 else 'unchanged_'+str(i)
            tools.append(SimpleNamespace(name=name,fn=get_record if i==0 else capabilities,
                parameters={'original':i},description='unchanged '+name,
                annotations=SimpleNamespace(readOnlyHint=True)))
        async def call_tool(name,arguments):return {'original_dispatch':True}
        lowlevel=SimpleNamespace(instructions='original')
        def register(**kwargs):
            def decorator(fn):lowlevel.handler=fn;return fn
            return decorator
        lowlevel.call_tool=register
        server=SimpleNamespace(_tool_manager=SimpleNamespace(list_tools=lambda:tools),
                               _mcp_server=lowlevel,call_tool=call_tool)
        old=[(t.name,copy.deepcopy(t.parameters),t.description,inspect.signature(t.fn)) for t in tools]
        install(server,self.records,lambda scope,historical:{'scope':scope,'history_complete':False})
        self.assertEqual(old,[(t.name,t.parameters,t.description,inspect.signature(t.fn)) for t in tools])
        self.assertEqual(tools[0].fn('BRK_DEMO','contract'),{'original':True})
        self.assertEqual(calls,[('BRK_DEMO','contract',0)])
        out=tools[0].fn('BRK_DEMO','change_preview',2)
        self.assertEqual(len(calls),1)
        self.assertFalse(out['serving_recovery']['history_complete'])
        self.assertIn('readonly_change_preview',tools[1].fn('BRK_DEMO'))
        self.assertTrue(tools[1].fn('BRK_DEMO')['original'])
        with self.assertRaisesRegex(InvalidPreview,'already installed'):
            install(server,self.records)

    def test_raw_preview_guard_rejects_coercion_and_extra_fields(self):
        for value in [True,'2',2.0,{},-1]:
            with self.subTest(value=value),self.assertRaises(InvalidPreview):
                validate_preview_arguments('get_record',{'research_id':'BRK_DEMO',
                    'record_type':'change_preview','record_id':value})
        with self.assertRaisesRegex(InvalidPreview,'unexpected preview argument'):
            validate_preview_arguments('get_record',{'research_id':'BRK_DEMO',
                'record_type':'change_preview','record_id':2,'source':'arbitrary code'})
        validate_preview_arguments('get_record',{'research_id':'BRK_DEMO','record_type':'change_preview'})
        # Other tool subtypes retain the original SDK behavior.
        validate_preview_arguments('get_record',{'record_type':'contract','extra':'unchanged'})

if __name__=='__main__':unittest.main(verbosity=2)
