"""Offline byte and target checks. Does not execute Lean or refresh current evidence."""
from pathlib import Path
import argparse,hashlib,json,re,textwrap,os

ap=argparse.ArgumentParser(); ap.add_argument('--repo',type=Path); ap.add_argument('--output',type=Path); a=ap.parse_args()
p=Path(__file__).resolve().parent
if os.name=='nt' and not str(p).startswith('\\\\?\\'):p=Path('\\\\?\\'+str(p))
def read(n):return json.loads((p/n).read_bytes())
checks=[]
def ck(n,b):assert b,n; checks.append({'name':n,'passed':True})
for row in read('manifest.json')['files']:
 b=(p/row['path']).read_bytes(); ck('bundle '+row['path'],len(b)==row['bytes'] and hashlib.sha256(b).hexdigest()==row['sha256'])
t=read('target.json'); f=(p/'FrozenBase.lean').read_text('utf-8'); m=re.search(r'let raw : String := ("(?:[^"\\]|\\.)*")',f)
ck('exact frozen goal',m is not None and json.loads(m.group(1))==t['term'])
c=(p/'Candidate.lean').read_text('utf-8'); body=(p/'proof-body.txt').read_text('utf-8'); s=c.index(':= by\n')+len(':= by\n'); e=c.index('\nend BRKWorkspace',s)
ck('exact generated proof wrapper',c[s:e].rstrip('\n')=='\n'.join('  '+line for line in body.splitlines()))
tr=read('formal-readback.json'); r=tr['result']; idx=read('formal-index.json')
ck('dated accepted record',tr['state']=='verified-lemma' and tr['current'] is True and r['acceptance_committed'] is True)
ck('exact live locator snapshot',idx['task_id']==tr['task_id'] and idx['revision_hash']==r['package_binding']['revision_hash'])
ck('actual axioms',set(r['actual_axiom_dependencies'])=={'Classical.choice','Quot.sound','propext'})
ck('five stages exit zero',len(r['stages'])==5 and all(x['run']['exit_code']==0 for x in r['stages']))
ck('no production binding',r['consumer_binding_status']=='not-established' and not r['debt_settlement'])
ck('actual generated source hash',hashlib.sha256((p/'Candidate.lean').read_bytes()).hexdigest()==r['generated_source_sha256'])
prov=read('source-provenance.json'); ck('exact submitted body',hashlib.sha256((p/'proof-body.txt').read_bytes()).hexdigest()==prov['accepted_submitted_source']['sha256'])
ck('source within unchanged byte bound',len((p/'proof-body.txt').read_bytes())<=65536)
ck('cutoff includes signed bounds',all(x in t['term'] for x in ['|chi r| ≤ C0','|deriv chi r| ≤ C1','deriv (gg chi d)','r*ff chi d r','Real.log 4+3/2']))
for row in read('artifact-hash-checks.json'):
 if row.get('bundle_path'): ck('exact artifact '+row['file'],hashlib.sha256((p/row['bundle_path']).read_bytes()).hexdigest()==row['sha256'])
history=read('execution-history.json'); ts=history['tasks']; ck('ten real task records',len(ts)==10)
ck('only radial formal accepted',sum(x['state']=='verified-lemma' for x in ts)==1)
ck('four resource failures retained',sum(x['state']=='resource-limit' for x in ts)==4)
ck('three compiler failures retained',sum(x['state']=='unverified' for x in ts)==3)
ck('cost sum',abs(sum(x['result']['measured_user_cpu_seconds'] for x in ts)-history['measured_user_cpu_seconds'])<1e-8)
ck('symbolic checks',read('independent-audit.json')['count']==30 and all(x['result']=='exact-zero' for x in read('independent-audit.json')['checks']))
if a.repo:
 repo=a.repo.resolve()
 if os.name=='nt' and not str(repo).startswith('\\\\?\\'):repo=Path('\\\\?\\'+str(repo))
 for row in prov['sources']:
  b=(repo/row['public']).read_bytes(); g=hashlib.sha1(b'blob '+str(len(b)).encode()+b'\0'+b).hexdigest(); ck('pinned prior '+row['public'],g==row['git_blob'])
out={'passed':True,'check_count':len(checks),'checks':checks,'kind':'offline source/export check','new_lean_runs':0,'fresh_online_current_check':False,'limitations':['Saved current status is dated; refresh the live task before reuse.','This does not certify complete j/h, positive denominator, static minimax, dynamics, or root obligations.']}
if a.output:a.output.write_text(json.dumps(out,ensure_ascii=False,indent=2)+'\n',encoding='utf-8',newline='\n')
print(json.dumps({'passed':True,'checks':len(checks),'new_lean_runs':0}))
