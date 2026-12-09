import fs from 'node:fs/promises';import dns from 'node:dns';
import {loadConfig} from 'file:///E:/cloudlab/cloudlab-mcp/dist/config.js';
import {loadToken} from 'file:///E:/cloudlab/cloudlab-mcp/dist/auth.js';
dns.setDefaultResultOrder('ipv4first');const root=new URL('./',import.meta.url),api=loadConfig().apiUrl;
const items=[['d820-4h','d820',4,'emulab.net'],['d430-4h','d430',4,'emulab.net'],
 ['d710-1h','d710',1,'emulab.net'],['d6515-4h','d6515',4,'utah.cloudlab.us']];
const result=await Promise.allSettled(items.map(async([label,nodetype,duration,site])=>{
 const body={project:'NYU-NetSec',nodetypes:{nodetypes:[{count:1,nodetype,urn:'urn:publicid:IDN+'+site+'+authority+cm'}]}};
 const r=await fetch(new URL('/resgroups/search?duration='+duration,api),{method:'POST',
  headers:{'X-Api-Token':loadToken(),Accept:'application/json','Content-Type':'application/json'},
  body:JSON.stringify(body),redirect:'error',signal:AbortSignal.timeout(30000)});
 const raw=await r.text();await fs.writeFile(new URL('slots-'+label+'-private.json',root),raw,{flag:'wx'});
 let value;try{value=JSON.parse(raw);}catch{value={not_json:true};}
 return {label,http_status:r.status,duration_hours:duration,request:body,result:value};
}));
const report={at:new Date().toISOString(),read_only_availability_queries:true,resources_or_reservations_created:false,
 results:result.map((x,i)=>x.status==='fulfilled'?x.value:{label:items[i][0],error:x.reason?.name})};
await fs.writeFile(new URL('slots-comparison.json',root),JSON.stringify(report,null,2)+'\n',{flag:'wx'});console.log(JSON.stringify(report));
