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
    ck('three finite modules',[m['key'] for m in ix['modules']]==['R','M','C'])
    for k in ['R','M','C']:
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
    common=txt('M-stem.txt');rt=txt('R-conclusion-term.txt');rd=txt('risk-definitions.txt');mo=txt('M-output.txt')
    io=txt('predecessor-I-output.txt');xo=txt('predecessor-X-output.txt');ao=txt('predecessor-A-output.txt')
    ck('R exact whole conclusion',read('R/target.json')['term']==rt==txt('R-stem.txt')+txt('R-output.txt'))
    ck('M all exact antecedents and definitions',read('M/target.json')['term']=='('+rt+') →\n'+common+rd+'('+io+') →\n('+xo+') →\n('+ao+') →\n'+mo)
    ck('whole physical definitions retained',common==txt('original-field-stem.txt')+txt('physical-definitions.txt'))
    paths={'I':'NS129-original-X-inclusion-20261206/I','E':'NS129-original-X-inclusion-20261206/E','X':'NS129-X-record-image-20261206/X','A':'NS129-translated-X-20261206/A'}
    for row in pred:
        k=row['key'];f=row['task'];w=row['workspace'];rv=row['revision'];t=read('predecessors/'+k+'/target.json')
        ck('old '+k+' current snapshot',f['state']=='verified-lemma' and f['current'])
        ck('old '+k+' exact actual target',t==w['target'])
        ck('old '+k+' source identities',rv['hash']==f['candidate']['revision_hash']==w['latest_revision'])
        out=txt('predecessor-'+k+'-output.txt')
        ck('old '+k+' full output retained',t['term'].endswith(out+(')' if k in ['X','A'] else '')))
        ck('old '+k+' identical original profile stem',txt('original-field-stem.txt') in t['term'])
        p=next(x for x in pro['source_files'] if x['path'].endswith('/'+paths[k]+'/Candidate.lean'))
        ck('old '+k+' original generated source',p['sha256']==f['result']['generated_source_sha256'])
        ck('old '+k+' head retained',f['head']==read('research-boundary-readback.json')['state']['head'])
    ck('old I complete local E antecedent retained','('+txt('predecessor-E-output.txt')+') →' in read('predecessors/I/target.json')['term'])
    ck('original arbitrary predictors retained',ix['all_arbitrary_real_predictors_retained'] and ix['actual_XP_record_image_preserved'])
    ck('actual global upper premise not paid',ix['actual_global_upper_bound_premise_paid'] is False)
    for field in ['whole_original_X_equivalence_formal','general_Cartesian_Lebesgue_normalization_bridge_formal','unconditional_combined_replay','full_original_minimax_two_sided_formal','whole_paper_formal','NS_formal','absolute_C_with_PiQ_lower_bound','uniform_fixed_epsilon_energy']:
        ck('scope remains open '+field,ix[field] is False)
    ck('no payment',ix['new_payment']==0)
    state=read('research-boundary-readback.json')['state']
    ck('production five roots open',len(state['debts'])==5 and all(x['status']=='not-individually-certified' for x in state['debts']))
    ck('production consumers/payments untouched',state['consumers']==[] and state['payments']==[] and state['verified_results']==[])
    ex=read('execution-history.json');ats=ex['all_attempts']
    ck('all 11 unique attempts retained',len(ats)==11 and len({a['id'] for a in ats})==11)
    ck('actual five explore three formal three prep',ex['counts']=={'explore':5,'formal':3,'diagnostic':0,'preparation':3})
    cpu=sum(st['record']['run']['user_cpu_seconds'] for at in ats for st in at['stages'] if st.get('record') and st['record'].get('run',{}).get('measurement_complete'))
    ck('completed child CPU correctly summed',abs(cpu-ex['completed_stage_user_cpu_seconds'])<1e-8)
    ck('charged CPU correctly retained',abs(sum(a['charged_cpu'] for a in ats)-ex['charged_cpu_seconds'])<1e-8)
    ck('unknown costs not zeros',ex['model_tokens'] is None and ex['parent_cpu_seconds'] is None)
    ck('limits and host Lean boundary',ex['limits_unchanged'] and ex['host_lean_execution'] is False)
    for r in ex['source_log_records']:
        ck('history source '+r['revision'],sha((ROOT/r['source_path']).read_bytes())==r['source_sha256'])
        ck('history log '+r['task_id'],sha((ROOT/r['log_path']).read_bytes())==r['log_sha256'])
    failed=[x for x in ex['source_log_records'] if x['state']=='unverified']
    ck('two failed proof attempts retained',len(failed)==2)
    ck('three successful preparations retained',len(ex['preparations'])==3 and all(p['state']=='goal-prepared' for p in ex['preparations']))
    audit=read('independent-audit.json')
    ck('independent diagnostics correctly scoped',audit['all_passed'] and audit['exact_identities']==12 and audit['negative_controls']==12 and audit['scalar_clipping_cases']==1407 and audit['finite_three_consumer_models']==9 and audit['rational_report_cases']==3033)
    return {'passed':True,'check_count':len(checks),'checks':checks,'offline_only':True,'live_current_refreshed':False,'new_Lean_runs':0}
if __name__=='__main__':
    p=argparse.ArgumentParser();p.add_argument('--output');a=p.parse_args();out=verify()
    if a.output:Path(a.output).write_text(json.dumps(out,ensure_ascii=False,indent=2)+'\n',encoding='utf-8')
    print(json.dumps({k:v for k,v in out.items() if k!='checks'}))
