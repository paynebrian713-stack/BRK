import fs from 'node:fs/promises';
import crypto from 'node:crypto';
import dns from 'node:dns';
import {loadConfig} from 'file:///E:/cloudlab/cloudlab-mcp/dist/config.js';
import {loadToken} from 'file:///E:/cloudlab/cloudlab-mcp/dist/auth.js';
dns.setDefaultResultOrder('ipv4first');
const root=new URL('./',import.meta.url),api=new URL(loadConfig().apiUrl);
const save=(name,v)=>fs.writeFile(new URL(name+'.json',root),JSON.stringify(v,null,2)+'\n',{flag:'wx'});
const read=async name=>JSON.parse(await fs.readFile(new URL(name,root),'utf8'));
const hash=raw=>crypto.createHash('sha256').update(raw).digest('hex');
for(const name of ['profile-create-attempt','profile-create-attempt.json','allocation-attempt','allocation-attempt.json']){
 try{await fs.access(new URL(name,root));}catch(e){if(e.code==='ENOENT')continue;throw e;}
 throw Error('Existing operation marker: inspect and reconcile; no automatic POST replay');
}
const auth=await read('authorization.json'),plan=await read('plan.json');
if(Date.now()>=Date.parse(auth.valid_until_utc)||auth.max_concurrent_BRK_nodes!==1||plan.node_count!==1||plan.initial_lease_hours!==4||plan.project!=='NYU-NetSec'||plan.experiment_name.length>16)throw Error('Authorization or fixed plan mismatch');
const headers={'X-Api-Token':loadToken(),Accept:'application/json'};
async function get(path,label){
 const r=await fetch(new URL(path,api),{headers,redirect:'error',signal:AbortSignal.timeout(20000)});
 const raw=await r.text();await fs.writeFile(new URL(label+'-private.json',root),raw,{flag:'wx'});
 if(!r.ok)throw Error('GET failed '+r.status);return JSON.parse(raw);
}
async function post(path,body,label){
 await save(label+'-attempt',{at:new Date().toISOString(),request:body,sha256:hash(JSON.stringify(body)),authorization_end:auth.valid_until_utc});
 try{
  const r=await fetch(new URL(path,api),{method:'POST',headers:{...headers,'Content-Type':'application/json'},body:JSON.stringify(body),redirect:'error',signal:AbortSignal.timeout(60000)});
  const raw=await r.text();await fs.writeFile(new URL(label+'-response-private.json',root),raw,{flag:'wx'});
  const value={http_status:r.status,ok:r.ok};try{const d=JSON.parse(raw);for(const k of ['id','status','name','error','expires_at'])if(k in d)value[k]=d[k];}catch{}
  await save(label+'-response-summary',value);return value;
 }catch(e){const value={effect:'unknown',error_type:e.name};await save(label+'-response-summary',value);return value;}
}
const before=await get('/experiments/?project=NYU-NetSec','experiments-before');
if(!Array.isArray(before.experiments)||before.experiments.some(x=>/^brk[-_]/i.test(x.name)))throw Error('Existing BRK allocation requires inspection');
const profiles=await get('/profiles/?project=NYU-NetSec','profiles-before');
if(!Array.isArray(profiles.profiles)||profiles.profiles.some(x=>x.name===plan.profile_name))throw Error('Profile name collision; no overwrite');
const source=await fs.readFile(new URL('profile.py',root),'utf8');
if(hash(source)!==plan.script_sha256)throw Error('Profile source changed');
const profileResponse=await post('/profiles/',{name:plan.profile_name,project:plan.project,script:source,description:'BRK single-node explicit-aggregate recovery allocation; unchanged Ubuntu 24.04 and proof policy, no startup commands.'},'profile-create');
const profileList=await get('/profiles/?project=NYU-NetSec','profiles-after');
const matches=profileList.profiles.filter(x=>x.name===plan.profile_name&&x.project===plan.project);
if(matches.length!==1){await save('allocation-result',{profileResponse,profile_matches:matches.length,no_experiment_POST:true});throw Error('No unique profile after single POST');}
const profile=await get('/profiles/'+matches[0].id,'profile-fixed');
const v=profile.current_version,rspec=v?.rspec??'';
if(profile.name!==plan.profile_name||v.parameters!==null||(rspec.match(/<node\b/g)??[]).length!==1||
 !rspec.includes('component_manager_id="'+plan.aggregate+'"')||!rspec.includes('<hardware_type name="d710"')||
 !rspec.includes('emulab-ops//UBUNTU24-64-STD')||/routable_control_ip|<execute\b|<install\b|<link\b/.test(rspec))throw Error('Unexpected generated resource configuration');
await save('profile-identity',{id:profile.id,version:v.id,rspec_sha256:hash(rspec),script_sha256:hash(source),single_node:true,aggregate:plan.aggregate,hardware:plan.hardware,no_startup_commands:true});
const request={name:plan.experiment_name,project:plan.project,profile_name:plan.profile_name,profile_project:plan.project,duration:plan.initial_lease_hours};
const response=await post('/experiments/',request,'allocation');
const after=await get('/experiments/?project=NYU-NetSec','experiments-after');
const found=after.experiments.filter(x=>x.name===plan.experiment_name&&x.project===plan.project);
const result={response,reconciliation:{matches:found.map(x=>({id:x.id,name:x.name,status:x.status,expires_at:x.expires_at})),unrelated_experiments_untouched:true},one_POST_only:true,profile_POSTs:1,lease_hours_requested:4,authorization_expires:auth.valid_until_utc};
await save('allocation-result',result);console.log(JSON.stringify(result));
if(found.length!==1)process.exitCode=1;
