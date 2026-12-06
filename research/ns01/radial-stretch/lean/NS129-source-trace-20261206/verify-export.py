"""Offline integrity/recovery audit only. Does not compile Lean or establish T."""
import argparse,hashlib,json,re,os
from pathlib import Path
ap=argparse.ArgumentParser();ap.add_argument('--output',default='verification.json');a=ap.parse_args()
root=Path(__file__).resolve().parent
if os.name=='nt' and not str(root).startswith('\\\\?\\'):root=Path('\\\\?\\'+str(root))
def read(p):return json.loads((root/p).read_bytes())
def txt(p):return (root/p).read_bytes().decode()
def sha(b):return hashlib.sha256(b).hexdigest()
checks=[]
def ck(n,b):
 if not b:raise AssertionError(n)
 checks.append(n)
manifest=read('manifest.json')['files'];ck('unique manifest paths',len(manifest)==len({x['path'] for x in manifest}))
for x in manifest:
 b=(root/x['path']).read_bytes();ck('immutable bytes '+x['path'],len(b)==x['bytes'] and sha(b)==x['sha256'])
ix=read('candidate-index.json');q=read('T-target.json');body=txt('T-proof-body.txt')
ck('new T explicitly unaccepted',ix['new_T_formally_accepted'] is False and ix['latest_local_source_saved_and_executed'] is False)
ck('publication current not pretended',ix['publication_BRK_current_refreshed'] is False)
ck('exact candidate source and goal',sha(body.encode())==ix['source_sha256'] and sha(q['term'].encode())==ix['target_sha256'] and txt('T-stem.txt')==q['term'])
ck('unchanged actual source caps',len(body.encode())==ix['source_bytes']<=65536 and len(q['term'].encode())==ix['goal_bytes']<=32768 and len(q['imports'])==ix['imports']==8)
ck('no source admissions or host commands',re.search(r'\b(sorry|admit|axiom|unsafe)\b',body) is None and 'set_option' not in body and 'IO.' not in body)
expected=''
for k in ['S','O','R','F']:
 goal=txt('replay-'+k+'-conclusion-term.txt');proof=txt('replay-'+k+'-proof-body.txt')
 expected+='have full'+k+' : ('+goal+') := by\n'+'\n'.join(' '+x for x in proof.splitlines())+'\n'
 if k in ['S','O']:ck('full exact predecessor target '+k,goal==read('predecessors/'+k+'/target.json')['term'])
ck('complete candidate composition bytes',body==expected+txt('T-suffix.txt'))
ck('R is explicit conditional internal source-budget lemma','MeasureTheory.MemLp L 2 radial →' in txt('R-conclusion-term.txt') and txt('R-conclusion-term.txt')==txt('replay-R-conclusion-term.txt'))
ck('R actual norm-domination API','mL.of_le' in txt('R-proof-body.txt') and "mL.mono'" not in txt('R-proof-body.txt'))
ck('no outer budget hypothesis',q['term'].startswith('∀ U : SchwartzMap (ℝ×ℝ) ℂ,(∀ z : ℝ,fderiv ℝ U (0,z) (1,0)=0) →') and 'MemLp' not in q['term'][:q['term'].index('∃ (rows q H')])
ck('actual derivative consumer output','deriv (rows r) z=Z1 (r,z)' in q['term'] and '3*nz (fun z : ℝ => Z1 (r,z))^2≤n2 HP^2' in q['term'])
ck('correct classical source axis output','HP (0,z)=4*R2 (0,z)+Z2 (0,z)' in q['term'])
ck('positive-radius operator output and all nonnegative section radii','0<r → ∀ xi : ℝ,HS (r,xi)=' in q['term'] and '∀ r : ℝ,0≤r →' in q['term'])
ck('internal source budget paid by actual same-source spectral slices','Integrable.prod_left_ae' in body and 'mh.congr same.symm' in body and 'fullR (q xi) (qAxis xi) (omega xi) mLc r hr' in body)
ck('a.e. frequencies not silently all frequencies','have per : ∀ᵐ xi : ℝ' in txt('T-suffix.txt'))
ck('old/classical rows matched only on positive radius','have rowSame (r : ℝ) (hr : 0<r)' in txt('T-suffix.txt'))
prep=read('preparation/task.json');ck('goal prepared is not proof',prep['state']=='goal-prepared' and prep['result']['mathematical_certificate'] is False)
frozen=False
for x in read('preparation/artifact-index.json'):
 if x['path']:
  b=(root/x['path']).read_bytes();ck('actual preparation artifact '+x['path'],len(b)==x['bytes'] and sha(b)==x['sha256'])
  m=re.search(r'let raw : String := ("(?:[^"\\]|\\.)*")',b.decode()) if x['label']=='FrozenBase.lean' else None
  frozen |= bool(m and json.loads(m.group(1))==q['term'])
ck('actual frozen preparation term matches',frozen)
sn=read('predecessor-acquisition-snapshots.json');ck('acquisition not publication current',sn['current_at_acquisition'] is True and sn['publication_current_unknown'] is True and len(sn['tasks'])==5)
provenance=read('source-provenance.json')['source_files']
for row in sn['tasks']:
 k=row['key'];t=row['task'];p=read('predecessors/'+k+'/formal-index.json')
 ck('actual predecessor acquisition binding '+k,t['state']=='verified-lemma' and t['current'] and t['id']==p['task_id'] and t['candidate']['revision_hash']==p['revision_hash'] and t['result']['target_bundle_digest']==p['target_digest'])
 ck('actual predecessor five stages '+k,len(t['result']['stages'])==5 and all(x['run']['exit_code']==0 for x in t['result']['stages']))
 ck('actual predecessor standard axioms '+k,set(t['result']['actual_axiom_dependencies'])=={'Classical.choice','Quot.sound','propext'})
 for n in ['target.json','formal-index.json']:
  orig=next(x for x in provenance if x['path'].endswith('/'+k+'/'+n));ck('original predecessor bytes '+k+'/'+n,sha((root/'predecessors'/k/n).read_bytes())==orig['sha256'])
 if k in ['S','O']:
  orig=next(x for x in provenance if x['path'].endswith('/'+k+'/proof-body.txt'));ck('original complete replay bytes '+k,sha(txt('replay-'+k+'-proof-body.txt').encode())==orig['sha256'])
h=read('execution-history.json');ats=h['all_confirmed_attempts'];rec=h['source_log_records']
ck('exact four confirmed attempts',len(ats)==len({x['id'] for x in ats})==4)
ck('actual statuses and no formal invented',h['counts']=={'preparation':1,'explore_confirmed':3,'formal':0,'diagnostic_explore_confirmed':2,'resource_limit':2} and [x['state'] for x in rec]==['resource-limit','resource-limit','unverified'])
ck('actual two deliberate diagnostics',[x['diagnostic_only'] for x in rec]==[False,True,True])
for x in rec:
 ck('actual history source '+str(x['version']),sha((root/x['source_path']).read_bytes())==x['source_sha256'])
 ck('actual history log '+str(x['version']),sha((root/x['log_path']).read_bytes())==x['log_sha256'])
ck('actual compile error retained','Application type mismatch' in txt(rec[-1]['log_path']))
cpu=sum(st['record']['run']['user_cpu_seconds'] for at in ats for st in at['stages'] if st.get('record') and st['record'].get('run',{}).get('measurement_complete'))
ck('known completed CPU exact',abs(cpu-h['measured_completed_user_cpu_seconds'])<1e-8 and abs(sum(x['charged_cpu'] for x in ats)-h['charged_cpu_seconds'])<1e-8)
ck('unknown costs honest',h['parent_cpu_seconds'] is None and h['model_tokens'] is None and h['unknown_attempts']==[x['id'] for x in ats if not x['measurement_complete']])
recovery=read('recovery.json');ck('unknown save has no invented result',recovery['save_effect'] is None and recovery['save_response']=='UNAVAILABLE/connection timeout' and sha((root/recovery['save_source_path']).read_bytes())==recovery['save_source_sha256'])
ck('recover expected parent before mutation',recovery['save_expected_parent']==rec[-1]['revision']==recovery['last_confirmed_revision'])
audit=read('independent-audit.json');ck('actual original-function audit',audit['passed'] and audit['reads_Lean_or_receipts'] is False and len(audit['exact_equalities'])==65 and len(audit['negative_controls'])==15 and len(audit['same_U_sections'])==4)
ck('finite diagnostics separately labeled',len(audit['finite_trace_diagnostics'])==16 and len(audit['geometric_diagnostics'])==27 and all(x['evidence']=='finite numerical diagnostic only' for x in audit['finite_trace_diagnostics']))
ck('no root/whole-paper/originality upgrade',all(ix[k] is False for k in ['original_3D_identification_paid','full_P02_W_upper_minimax_chain_paid','whole_paper_formal','NS_formal','external_peer_review','originality_confirmed']) and ix['new_production_payment']==0)
out={'passed':True,'check_count':len(checks),'checks':checks,'offline_integrity_only':True,'formal_acceptance_checked':False,'live_current_refreshed':False,'new_Lean_runs':0}
Path(a.output).write_text(json.dumps(out,ensure_ascii=False,indent=2)+'\n',encoding='utf-8');print(json.dumps({k:v for k,v in out.items() if k!='checks'}))
