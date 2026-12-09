// One reservation for the observed available slot, within the existing user authority.
import fs from 'node:fs/promises';import crypto from 'node:crypto';import dns from 'node:dns';
import {loadConfig} from 'file:///E:/cloudlab/cloudlab-mcp/dist/config.js';
import {loadToken} from 'file:///E:/cloudlab/cloudlab-mcp/dist/auth.js';
dns.setDefaultResultOrder('ipv4first');const root=new URL('./',import.meta.url),api=loadConfig().apiUrl;
const auth=JSON.parse(await fs.readFile(new URL('authorization.json',root),'utf8'));
const search=JSON.parse(await fs.readFile(new URL('scheduling-summary.json',root),'utf8'));
const slot=search.results.find(x=>x.name==='availability-search'&&x.http_status===200)?.value;
if(!slot||Date.now()>=Date.parse(auth.valid_until_utc)||Date.parse(slot.start_at)<=Date.now()||Date.parse(slot.expires_at)>Date.parse(auth.valid_until_utc)||Date.parse(slot.expires_at)-Date.parse(slot.start_at)!==4*3600000||auth.max_concurrent_BRK_nodes!==1)throw Error('Slot or authorization mismatch');
const reason='BRK-PREVIEW-RECOVERY-20261209: one-node controlled verification service recovery, frozen Lean 4.36.0/mathlib and independent acceptance retained; no production mathematics or other experiments changed.';
const body={project:'NYU-NetSec',reason,start_at:slot.start_at,expires_at:slot.expires_at,
 nodetypes:{nodetypes:[{count:1,nodetype:'d710',urn:'urn:publicid:IDN+emulab.net+authority+cm'}]}};
const headers={'X-Api-Token':loadToken(),Accept:'application/json'};
async function read(label){
 const r=await fetch(new URL('/resgroups/',api),{headers,redirect:'error',signal:AbortSignal.timeout(20000)});
 const raw=await r.text();await fs.writeFile(new URL(label+'-private.json',root),raw,{flag:'wx'});
 if(!r.ok)throw Error('Reservation list failed');return JSON.parse(raw);
}
const before=await read('reservation-before-create');
if(!Array.isArray(before.resgroups)||before.resgroups.some(x=>x.project==='NYU-NetSec'&&x.reason?.startsWith('BRK-PREVIEW-RECOVERY-20261209')))throw Error('Existing BRK reservation; inspect before any new request');
const marker={at:new Date().toISOString(),request:body,authorization_end:auth.valid_until_utc,
 sha256:crypto.createHash('sha256').update(JSON.stringify(body)).digest('hex'),one_POST_only:true};
await fs.writeFile(new URL('reservation-create-attempt.json',root),JSON.stringify(marker,null,2)+'\n',{flag:'wx'});
let response;
try{
 const r=await fetch(new URL('/resgroups/',api),{method:'POST',headers:{...headers,'Content-Type':'application/json'},
  body:JSON.stringify(body),redirect:'error',signal:AbortSignal.timeout(45000)});
 const raw=await r.text();await fs.writeFile(new URL('reservation-create-response-private.json',root),raw,{flag:'wx'});
 response={http_status:r.status,ok:r.ok};try{const value=JSON.parse(raw);for(const key of ['id','error','detail'])if(key in value)response[key]=value[key];}catch{}
}catch(e){response={effect:'unknown',error_type:e.name};}
const after=await read('reservation-after-create');
const matches=after.resgroups.filter(x=>x.project==='NYU-NetSec'&&x.reason===reason);
const records=matches.map(x=>({id:x.id,project:x.project,start_at:x.start_at,expires_at:x.expires_at,
 nodetypes:x.nodetypes,reason:x.reason}));
const otherUnchanged=JSON.stringify(before.resgroups.filter(x=>x.reason!==reason))===JSON.stringify(after.resgroups.filter(x=>x.reason!==reason));
const result={response,records,matching_groups:records.length,other_reservations_unchanged:otherUnchanged,
 one_POST_only:true,new_experiment_scheduled:false,server_started:false,authorization_end:auth.valid_until_utc};
await fs.writeFile(new URL('reservation-create-result.json',root),JSON.stringify(result,null,2)+'\n',{flag:'wx'});
console.log(JSON.stringify(result));
