// One bounded replacement, only after confirming the prior allocation never got a node.
import fs from 'node:fs/promises';
import dns from 'node:dns';
import {loadConfig} from 'file:///E:/cloudlab/cloudlab-mcp/dist/config.js';
import {loadToken} from 'file:///E:/cloudlab/cloudlab-mcp/dist/auth.js';
dns.setDefaultResultOrder('ipv4first');
const root=new URL('./',import.meta.url),api=loadConfig().apiUrl;
const auth=JSON.parse(await fs.readFile(new URL('authorization.json',root),'utf8'));
if(Date.now()>=Date.parse(auth.valid_until_utc)||auth.max_concurrent_BRK_nodes!==1)throw Error('Authorization invalid');
const id='4a0fcdbf-9fd8-4d76-8861-af7b2f773196';
const headers={'X-Api-Token':loadToken(),Accept:'application/json'};
async function read(path){const r=await fetch(new URL(path,api),{headers,redirect:'error',signal:AbortSignal.timeout(20000)});const body=await r.text();return {status:r.status,body};}
const e=await read('/experiments/'+id),n=await read('/experiments/'+id+'/node/node0'),m=await read('/experiments/'+id+'/manifests');
const ex=JSON.parse(e.body);
if(e.status!==200||ex.name!=='brk-fix-1209'||ex.project!=='NYU-NetSec'||ex.status!=='failed'||n.status!==404||m.status!==200||JSON.stringify(JSON.parse(m.body))!=='{}')throw Error('Prior allocation is not confirmed empty and failed');
const marker={id,at:new Date().toISOString(),observed_status:ex.status,node_status:n.status,manifest:{},reason:'Failed before any node was assigned; preserve allocation records locally, retain evidence and release this empty failed experiment; no immediate replacement POST.'};
await fs.writeFile(new URL('failed-explicit-cleanup-attempt.json',root),JSON.stringify(marker,null,2)+'\n',{flag:'wx'});
let result;
try{const r=await fetch(new URL('/experiments/'+id,api),{method:'DELETE',headers,redirect:'error',signal:AbortSignal.timeout(45000)});const body=await r.text();await fs.writeFile(new URL('failed-explicit-cleanup-response-private.json',root),body);result={status:r.status,ok:r.ok};}catch(e){result={effect:'unknown',error:e.name};}
const after=await read('/experiments/'+id);
const report={...marker,response:result,post_get_status:after.status,no_second_allocation_yet:true};
await fs.writeFile(new URL('failed-explicit-cleanup-result.json',root),JSON.stringify(report,null,2)+'\n');
console.log(JSON.stringify(report));
if(after.status!==404)process.exitCode=2;
