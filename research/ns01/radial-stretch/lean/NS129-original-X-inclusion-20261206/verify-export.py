"""Offline byte/interface audit only: never executes Lean or refreshes current."""
from pathlib import Path
import json,hashlib,re,argparse,os
ROOT=Path(__file__).resolve().parent
if os.name=='nt' and not str(ROOT).startswith('\\\\?\\'):ROOT=Path('\\\\?\\'+str(ROOT))
def read(p):return json.loads((ROOT/p).read_bytes().decode())
def txt(p):return (ROOT/p).read_bytes().decode()
def sha(b):return hashlib.sha256(b).hexdigest()
checks=[]
def ck(n,b):
    if not b:raise AssertionError(n)
    checks.append(n)
def verify():
    manifest=read('manifest.json')['files']
    ck('unique manifest paths',len({x['path'] for x in manifest})==len(manifest))
    for r in manifest:
        b=(ROOT/r['path']).read_bytes();ck('immutable bytes '+r['path'],len(b)==r['bytes'] and sha(b)==r['sha256'])
        if r['path'].endswith('.json'):json.loads(b)
    ix=read('formal-index.json');pred=read('predecessor-current-evidence.json');pro=read('source-provenance.json')
    ck('two finite modules',[m['key'] for m in ix['modules']]==['E','I'])
    for k in ['E','I']:
        t=read(k+'/target.json');f=read(k+'/formal-readback.json');i=read(k+'/formal-index.json');s=txt(k+'/proof-body.txt');r=f['result']
        ck(k+' snapshot accepted only',f['state']=='verified-lemma' and f['current'] and r['acceptance_committed'])
        ck(k+' exact identities',f['id']==i['task_id'] and f['candidate']['revision_hash']==i['revision_hash']==r['package_binding']['revision_hash'])
        ck(k+' actual axioms',set(r['actual_axiom_dependencies'])=={'Classical.choice','Quot.sound','propext'}==set(i['actual_axiom_dependencies']))
        ck(k+' five actual exits',len(r['stages'])==5 and all(x['run']['exit_code']==0 for x in r['stages']))
        ck(k+' source/goal/import limits',len(s.encode())<=65536 and len(t['term'].encode())<=32768 and len(t['imports'])<=8)
        ck(k+' source bytes',sha(s.encode())==i['source_sha256'] and len(s.encode())==i['source_bytes'] and len(t['term'].encode())==i['goal_bytes'])
        fr=txt(k+'/FrozenBase.lean');c=txt(k+'/Candidate.lean');m=re.search(r'let raw : String := ("(?:[^"\\]|\\.)*")',fr)
        ck(k+' exact frozen raw target',m is not None and json.loads(m.group(1))==t['term'])
        ck(k+' all trusted imports',all(('import '+imp+'\n') in fr for imp in t['imports']))
        a=c.index(':= by\n')+len(':= by\n');z=c.index('\nend BRKWorkspace',a)
        ck(k+' exact candidate proof body',c[a:z].rstrip('\n')=='\n'.join('  '+x for x in s.splitlines()))
        ck(k+' generated source hash',sha(c.encode())==r['generated_source_sha256'])
        ck(k+' no admissions or execution',not re.search(r'\b(sorry|admit|axiom|unsafe|done)\b',s) and 'IO.' not in s and 'set_option' not in s)
        for ar in read(k+'/artifact-hash-checks.json'):
            if ar['bundle_path']:
                b=(ROOT/k/ar['bundle_path']).read_bytes();ck(k+' actual artifact '+ar['file'],len(b)==ar['bytes'] and sha(b)==ar['sha256'])
        log=txt(k+'/logs/formal/candidate-build.log')
        ck(k+' complete successful build log','error:' not in log and 'error(' not in log)
    stem=txt('old-stem.txt');pd=txt('physical-definitions.txt');eo=txt('E-output.txt');io=txt('I-output.txt')
    ck('E literal statement',read('E/target.json')['term']==stem+pd+eo)
    ck('I exact complete E antecedent at identical definitions',read('I/target.json')['term']==stem+pd+'('+eo+') →\n'+io)
    ck('I complete old X output embedded','('+txt('predecessor-X-output.txt')+') →' in io)
    ck('I complete old A output embedded','('+txt('predecessor-A-output.txt')+') →' in io)
    for row in pred:
        k=row['key'];f=row['task'];w=row['workspace'];rv=row['revision'];t=read('predecessors/'+k+'/target.json')
        ck('old '+k+' current snapshot',f['state']=='verified-lemma' and f['current'])
        ck('old '+k+' exact actual target',t==w['target'])
        ck('old '+k+' source identities',rv['hash']==f['candidate']['revision_hash']==w['latest_revision'])
        label='X' if k=='X' else 'A'
        ck('old '+k+' full output retained',t['term'].endswith(txt('predecessor-'+label+'-output.txt')+')'))
        ck('old '+k+' identical fixed-parameter stem',stem in t['term'])
        p=next(x for x in pro['source_files'] if x['path'].endswith('/'+('NS129-X-record-image-20261206/X' if k=='X' else 'NS129-translated-X-20261206/A')+'/Candidate.lean'))
        ck('old '+k+' original generated source',p['sha256']==f['result']['generated_source_sha256'])
        ck('old '+k+' head retained',f['head']==read('research-boundary-readback.json')['state']['head'])
    for field in ['parameter_field_map_injective_claimed','whole_original_X_equivalence_formal','general_Cartesian_Lebesgue_normalization_bridge_formal','unconditional_combined_replay','full_original_minimax_inf_sup_formal','all_three_minimax_formal','whole_paper_formal','NS_formal','absolute_C_with_PiQ_lower_bound','uniform_fixed_epsilon_energy']:
        ck('scope remains open '+field,ix[field] is False)
    ck('no payment',ix['new_payment']==0)
    state=read('research-boundary-readback.json')['state']
    ck('production five roots open',len(state['debts'])==5 and all(x['status']=='not-individually-certified' for x in state['debts']))
    ck('production consumers/payments untouched',state['consumers']==[] and state['payments']==[] and state['verified_results']==[])
    ex=read('execution-history.json');ats=ex['all_attempts']
    ck('all 10 unique attempts retained',len(ats)==10 and len({a['id'] for a in ats})==10)
    ck('actual five explore two formal three prep',ex['counts']=={'explore':5,'formal':2,'diagnostic':0,'preparation':3})
    cpu=sum(st['record']['run']['user_cpu_seconds'] for at in ats for st in at['stages'] if st.get('record') and st['record'].get('run',{}).get('measurement_complete'))
    ck('completed child CPU correctly summed',abs(cpu-ex['completed_stage_user_cpu_seconds'])<1e-8)
    ck('charged CPU correctly retained',abs(sum(a['charged_cpu'] for a in ats)-ex['charged_cpu_seconds'])<1e-8)
    ck('unknown costs not zeros',ex['model_tokens'] is None and ex['parent_cpu_seconds'] is None)
    ck('limits and host Lean boundary',ex['limits_unchanged'] and ex['host_lean_execution'] is False)
    for r in ex['source_log_records']:
        ck('history source '+r['revision'],sha((ROOT/r['source_path']).read_bytes())==r['source_sha256'])
        ck('history log '+r['task_id'],sha((ROOT/r['log_path']).read_bytes())==r['log_sha256'])
    failed=[x for x in ex['source_log_records'] if x['state']=='unverified']
    ck('three failed proof attempts retained',len(failed)==3)
    ck('failed first preparation retained',next(p for p in ex['preparations'] if p['key']=='I-v1')['state']=='unverified')
    ck('failed raw target preserved',read('I-target-v1.json')['term']!=read('I/target.json')['term'])
    audit=read('independent-audit.json')
    ck('independent diagnostics correctly scoped',audit['all_passed'] and audit['exact_identities']==25 and audit['negative_controls']==12 and audit['finite_rational_report_cases']==625)
    return {'passed':True,'check_count':len(checks),'checks':checks,'offline_only':True,'live_current_refreshed':False,'new_Lean_runs':0}
if __name__=='__main__':
    p=argparse.ArgumentParser();p.add_argument('--output');a=p.parse_args();out=verify()
    if a.output:Path(a.output).write_text(json.dumps(out,ensure_ascii=False,indent=2)+'\n',encoding='utf-8')
    print(json.dumps({k:v for k,v in out.items() if k!='checks'}))
