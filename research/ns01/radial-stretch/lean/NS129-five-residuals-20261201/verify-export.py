"""Read-only verification of the published source package; does not execute Lean."""
from pathlib import Path,PurePosixPath
import argparse,hashlib,json,re
ap=argparse.ArgumentParser();ap.add_argument('--directory',type=Path,default=Path(__file__).resolve().parent);ap.add_argument('--prior',type=Path);ap.add_argument('--require-prior',action='store_true');args=ap.parse_args()
p=args.directory.resolve();read=lambda n:json.loads((p/n).read_text(encoding='utf-8'))
sha=lambda b:hashlib.sha256(b).hexdigest()
meta=read('provenance.json');repo=p.parents[len(PurePosixPath(meta['directory']).parts)-1]
for x in read('artifact-manifest.json')['files']:
 raw=(repo/x['path']).read_bytes();assert len(raw)==x['bytes'] and sha(raw)==x['sha256'],x['path']
 assert hashlib.sha1(b'blob '+str(len(raw)).encode()+b'\0'+raw).hexdigest()==x['git_blob_sha1'],x['path']
canon=lambda x:re.sub(r'\s+','',x)
def let(src,name):
 lines=src.splitlines()
 for i,x in enumerate(lines):
  if re.match(r'\s*let '+re.escape(name)+r'(?=\s|:)',x):
   n=len(x)-len(x.lstrip());out=[x.strip()]
   for z in lines[i+1:]:
    if z.strip() and len(z)-len(z.lstrip())<=n:break
    out.append(z.strip())
   return '\n'.join(out)
 raise ValueError(name)
targets={};sources={};checks={}
for k in ['A','B','C','D1','D2']:
 t=read(k+'/target.json');r=read(k+'/formal-readback.json')['record'];c=(p/k/'Candidate.lean').read_text(encoding='utf-8');f=(p/k/'FrozenBase.lean').read_text(encoding='utf-8')
 assert r['state']=='verified-lemma' and r['current'] and r['result']['acceptance_committed']
 assert len(r['result']['stages'])==5 and all(x['run']['exit_code']==0 for x in r['result']['stages'])
 assert set(r['result']['actual_axiom_dependencies'])=={'propext','Classical.choice','Quot.sound'}
 prefix='import FrozenBase\nnamespace BRKWorkspace\ntheorem candidate : BRKWorkspace.target := by\n';suffix='end BRKWorkspace\n'
 assert c.startswith(prefix) and c.endswith(suffix)
 raw=c[len(prefix):-len(suffix)];assert all(x.startswith('  ') for x in raw.splitlines())
 body=''.join(x[2:]+'\n' for x in raw.splitlines())
 checks[k+'_exact_saved_body']=sha(body.encode())==meta['proof_body_sha256'][k]
 checks[k+'_exact_frozen_target']=t['term'] in f
 targets[k]=t['term'];sources[k]=c
full=read('unaccepted-original-target.json')['term'];common=full.split('(∀ r z : ℝ, G',1)[0]
checks['A_preserves_full_original_definition_and_quantifier_prefix']=targets['A'].startswith(common)
for name in ['A','B','H','Vs','Ds','l','Al','v']:checks['A_B_'+name]=canon(let(targets['A'],name))==canon(let(targets['B'],name))
for k in ['D1','D2','C']:checks['A_'+k+'_radial']=canon(let(targets['A'],'radial'))==canon(let(targets[k],'radial'))
checks['A_C_mu']=canon(let(targets['A'],'mu'))==canon(let(targets['C'],'mu'))
for k in ['D1','D2']:
 checks['A_'+k+'_cutoff_Hyp']=canon(let(sources['A'],'Hyp'))==canon(let(targets[k],'Hyp'))
 checks['D1_'+k+'_radial_definitions']=all(canon(let(targets['D1'],n))==canon(let(targets[k],n)) for n in ['ff','gg','ee'])
for old,new in [('ff','f'),('gg','g'),('ee','e')]:
 b=canon(let(targets['D1'],old).split(':=',1)[1]).replace('funchidr=>','funr=>').replace('chi','χ').replace('ggχd','g').replace('ffχd','f').replace('(g)','g')
 checks['actual_'+new+'_equals_radial_'+old]=b==canon(let(targets['A'],new).split(':=',1)[1])
prior=args.prior or repo/meta['prior_source_repo_path']
if prior.exists():
 raw=prior.read_bytes();assert sha(raw)==meta['prior_source_sha256']
 for name in ['N','q','Y','y']:checks['prior_Schwartz_'+name]=canon(let(raw.decode(),name))==canon(let(sources['A'],name))
elif args.require_prior:raise FileNotFoundError(prior)
assert all(checks.values()),[k for k,v in checks.items() if not v]
print(json.dumps({'all_manifest_bytes_matched':True,'definition_checks':len(checks),'all_passed':True,'prior_checked':prior.exists(),'single_conjunction_accepted':False,'lean_executed':False}))
