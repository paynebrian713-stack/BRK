"""Offline byte/interface audit. Does not execute Lean or refresh live current."""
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
    for row in manifest:
        b=(ROOT/row['path']).read_bytes();ck('immutable bytes '+row['path'],len(b)==row['bytes'] and sha(b)==row['sha256'])
        if row['path'].endswith('.json'):json.loads(b)
    ix=read('formal-index.json');pro=read('source-provenance.json')
    ck('two exact modules',[m['key'] for m in ix['modules']]==['R','C'])
    for key in ['R','C']:
        t=read(key+'/target.json');f=read(key+'/formal-readback.json');i=read(key+'/formal-index.json');s=txt(key+'/proof-body.txt');r=f['result']
        ck(key+' snapshot accepted only',f['state']=='verified-lemma' and f['current'] and r['acceptance_committed'])
        ck(key+' exact source and target identities',f['id']==i['task_id'] and f['candidate']['revision_hash']==i['revision_hash']==r['package_binding']['revision_hash'] and i['target_digest']==r['target_bundle_digest'])
        ck(key+' actual axioms',set(r['actual_axiom_dependencies'])=={'Classical.choice','Quot.sound','propext'}==set(i['actual_axiom_dependencies']))
        ck(key+' five actual exits',len(r['stages'])==5 and all(x['run']['exit_code']==0 for x in r['stages']))
        ck(key+' source goal and import limits',len(s.encode())<=65536 and len(t['term'].encode())<=32768 and len(t['imports'])<=8)
        ck(key+' exact source bytes',sha(s.encode())==i['source_sha256'] and len(s.encode())==i['source_bytes'] and len(t['term'].encode())==i['goal_bytes'])
        fr=txt(key+'/FrozenBase.lean');c=txt(key+'/Candidate.lean');m=re.search(r'let raw : String := ("(?:[^"\\]|\\.)*")',fr)
        ck(key+' exact actual frozen target',m is not None and json.loads(m.group(1))==t['term'])
        ck(key+' actual frozen imports',all(('import '+imp+'\n') in fr for imp in t['imports']))
        start=c.index(':= by\n')+len(':= by\n');end=c.index('\nend BRKWorkspace',start)
        ck(key+' exact actual candidate body',c[start:end].rstrip('\n')=='\n'.join('  '+x for x in s.splitlines()))
        ck(key+' generated source digest',sha(c.encode())==r['generated_source_sha256'])
        ck(key+' no admissions or execution',not re.search(r'\b(sorry|admit|axiom|unsafe|done)\b',s) and 'IO.' not in s and 'set_option' not in s)
        ck(key+' target exact split',t['term']==txt(key+'-stem.txt')+txt(key+'-output.txt'))
        ck(key+' exact prior complete output retained',read('predecessor-'+key+'-target.json')['term']==txt(key+'-stem.txt')+txt(key+'-old-output.txt') and ('('+txt(key+'-old-output.txt')+') ∧\n') in txt(key+'-output.txt'))
        ck(key+' literal all-radius bound','∀ r : ℝ,0≤r →\n3*k^2*sq (v r)≤n2 L^2 ∧' in t['term'] and 'n2 L/Real.sqrt 3 ∧' in t['term'])

        typ='ℝ' if key=='R' else 'ℂ'
        ck(key+' actual universal Schwartz and real k',t['term'].startswith('∀ v : SchwartzMap ℝ '+typ+',deriv v 0=0 → ∀ k : ℝ,\n'))
        ck(key+' actual first and second derivatives','let p : ℝ → '+typ+' := deriv v\nlet a : ℝ → '+typ+' := deriv p\n' in t['term'])
        ck(key+' actual radial measure','volume.restrict (Set.Ioi (0:ℝ))' in t['term'] and 'm0.withDensity (fun r => ENNReal.ofReal r)' in t['term'])
        ck(key+' actual square norm and full positive boundary','n2 L^2=n2 A^2+8*n2 G^2+2*k^2*sq (v 0)' in t['term'])
        ck(key+' output membership proved not assumed','MeasureTheory.MemLp L 2 radial ∧' in txt(key+'-output.txt') and 'MemLp' not in txt(key+'-stem.txt'))
        ck(key+' exact independent proposition scope',r['formal_scope']=='independent proposed mathematical proposition only; no existing consumer/debt replacement' and not f['debt_settlement'])
        ck(key+' frozen current integrity',f['validity']['context_current'] and f['validity']['package_and_target_current'] and f['validity']['evidence_integrity'])
        for ar in read(key+'/artifact-hash-checks.json'):
            if ar['bundle_path']:
                b=(ROOT/key/ar['bundle_path']).read_bytes();ck(key+' actual artifact '+ar['file'],len(b)==ar['bytes'] and sha(b)==ar['sha256'])
        log=txt(key+'/logs/formal/candidate-build.log')
        ck(key+' full successful build log','error:' not in log and 'error(' not in log)
    head='have REAL : ('+read('R/target.json')['term']+') := by\n'
    replay=head+'\n'.join(' '+line for line in txt('R/proof-body.txt').splitlines())+'\n'
    ck('C exact complete real proof replay',txt('C/proof-body.txt').startswith(replay+'intro v axis k\n'))
    ck('no Gaussian or compact support hypotheses',not pro['Gaussian_premise'] and not pro['compact_radial_support_premise'] and not pro['output_integrability_premise'])
    for field in ['general_real_Schwartz_frequency_kernel_formal','general_complex_Schwartz_frequency_kernel_formal','closed_R_replay_in_C','actual_weighted_integrability_and_radial_L2_formal','axis_sqrt2_formal','all_radius_sqrt3_trace_formal','all_radius_sqrt2_trace_formal','sqrt8_gradient_formal','all_real_frequencies_including_zero']:
        ck('finite scope paid '+field,ix[field] is True)
    for field in ['general_original_U_Fourier_bridge_formal','all_class_upper_bound_paid','whole_original_X_equivalence_formal','full_original_minimax_two_sided_formal','whole_paper_formal','NS_formal','absolute_C_with_PiQ_lower_bound','uniform_fixed_epsilon_energy']:
        ck('scope remains open '+field,ix[field] is False)
    ck('no new payment',ix['new_payment']==0)
    boundary=read('research-boundary-readback.json');state=boundary['state']
    ck('production five roots open',len(state['debts'])==5 and all(x['status']=='not-individually-certified' for x in state['debts']))
    ck('production consumers and payments untouched',state['consumers']==[] and state['payments']==[] and state['verified_results']==[])
    ck('same research head and contract',all(read(k+'/formal-readback.json')['head']==state['head'] for k in ['R','C']) and boundary['contract']['head']==boundary['frontier']['head']==state['head'])
    ex=read('execution-history.json');ats=ex['all_attempts']
    ck('all ten unique attempts retained',len(ats)==10 and len({a['id'] for a in ats})==10)
    ck('actual six explore two formal two prep',ex['counts']=={'explore':6,'formal':2,'diagnostic':0,'preparation':2})
    cpu=sum(st['record']['run']['user_cpu_seconds'] for at in ats for st in at['stages'] if st.get('record') and st['record'].get('run',{}).get('measurement_complete'))
    ck('completed stage CPU correctly summed',abs(cpu-ex['completed_stage_user_cpu_seconds'])<1e-8)
    ck('charged CPU correctly retained',abs(sum(a['charged_cpu'] for a in ats)-ex['charged_cpu_seconds'])<1e-8)
    ck('unknown costs not zeros',ex['model_tokens'] is None and ex['parent_cpu_seconds'] is None)
    ck('unchanged limits and no host Lean',ex['limits_unchanged'] and ex['host_lean_execution'] is False)
    for row in ex['source_log_records']:
        ck('history source '+row['revision'],sha((ROOT/row['source_path']).read_bytes())==row['source_sha256'])
        ck('history log '+row['task_id'],sha((ROOT/row['log_path']).read_bytes())==row['log_sha256'])
    failed=[x for x in ex['source_log_records'] if x['state']=='unverified']
    ck('four failed proofs retained',len(failed)==4 and all(not x['is_mathematical_counterexample'] for x in failed))
    ck('two preparations retained',len(ex['preparations'])==2 and all(p['state']=='goal-prepared' for p in ex['preparations']))
    audit=read('independent-audit.json')
    ck('independent exact diagnostics',audit['status']=='passed' and audit['exact_equalities']==112 and audit['specific_error_controls']==20 and audit['profile_frequency_cases']==18 and audit['all_radius_profile_cases']==18 and audit['numerical_point_diagnostics']==108 and not audit['reads_candidate_or_receipts'])
    ck('classical literature not originality claim',not read('literature-source-index.json')['exhaustive_novelty_search'] and not read('literature-source-index.json')['external_peer_review'])
    return {'passed':True,'check_count':len(checks),'checks':checks,'offline_only':True,'live_current_refreshed':False,'new_Lean_runs':0}
if __name__=='__main__':
    p=argparse.ArgumentParser();p.add_argument('--output');a=p.parse_args();out=verify()
    if a.output:Path(a.output).write_text(json.dumps(out,ensure_ascii=False,indent=2)+'\n',encoding='utf-8')
    print(json.dumps({k:v for k,v in out.items() if k!='checks'}))
