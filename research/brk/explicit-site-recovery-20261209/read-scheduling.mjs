// Read-only availability search; never POST a reservation or modify another experiment.
import fs from 'node:fs/promises';import dns from 'node:dns';
import {loadConfig} from 'file:///E:/cloudlab/cloudlab-mcp/dist/config.js';
import {loadToken} from 'file:///E:/cloudlab/cloudlab-mcp/dist/auth.js';
dns.setDefaultResultOrder('ipv4first');const root=new URL('./',import.meta.url),api=loadConfig().apiUrl;
const headers={'X-Api-Token':loadToken(),Accept:'application/json'};
const request={project:'NYU-NetSec',nodetypes:{nodetypes:[{count:1,nodetype:'d710',urn:'urn:publicid:IDN+emulab.net+authority+cm'}]}};
await fs.writeFile(new URL('availability-search-request.json',root),JSON.stringify({query_duration_hours:4,request,read_only_search:true},null,2)+'\n',{flag:'wx'});
const calls=[['reservation-list','/resgroups/?project=NYU-NetSec','GET'],['availability-search','/resgroups/search?duration=4','POST']];
const results=await Promise.allSettled(calls.map(async([name,path,method])=>{
 const r=await fetch(new URL(path,api),{method,headers:method==='POST'?{...headers,'Content-Type':'application/json'}:headers,
  body:method==='POST'?JSON.stringify(request):undefined,redirect:'error',signal:AbortSignal.timeout(30000)});
 const raw=await r.text();await fs.writeFile(new URL(name+'-private.json',root),raw,{flag:'wx'});
 const result={name,http_status:r.status,bytes:raw.length};
 try{const d=JSON.parse(raw);result.keys=Object.keys(d);if(name==='availability-search')result.value=d;}catch{}
 return result;
}));
const report={at:new Date().toISOString(),reservation_created:false,results:results.map((x,i)=>x.status==='fulfilled'?x.value:{name:calls[i][0],error:x.reason?.name})};
await fs.writeFile(new URL('scheduling-summary.json',root),JSON.stringify(report,null,2)+'\n',{flag:'wx'});console.log(JSON.stringify(report));
