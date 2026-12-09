import fs from 'node:fs/promises';import dns from 'node:dns';import crypto from 'node:crypto';
import {loadConfig} from 'file:///E:/cloudlab/cloudlab-mcp/dist/config.js';
import {loadToken} from 'file:///E:/cloudlab/cloudlab-mcp/dist/auth.js';
dns.setDefaultResultOrder('ipv4first');const root=new URL('./',import.meta.url),api=loadConfig().apiUrl;
const headers={'X-Api-Token':loadToken(),Accept:'application/json'};
const paths=[['reservation','/resgroups/223a857c-2227-4ad1-a608-7fa4c32d5f48'],
 ['experiments','/experiments/?project=NYU-NetSec'],['original-profile','/profiles/791f3529-1c84-4b51-80c7-3cf41f7f4bb0']];
const rows=await Promise.allSettled(paths.map(async([name,path])=>{
 const r=await fetch(new URL(path,api),{headers,redirect:'error',signal:AbortSignal.timeout(20000)});
 const raw=await r.text();await fs.writeFile(new URL('final-'+name+'-private.json',root),raw,{flag:'wx'});
 const row={name,http_status:r.status};if(!r.ok)return row;
 const d=JSON.parse(raw);
 if(name==='reservation'){
  row.id=d.id;row.start_at=d.start_at;row.expires_at=d.expires_at;row.nodetypes=d.nodetypes;
  const entries=d.nodetypes?.nodetypes??[];
  row.approved=entries.length===1&&entries.every(x=>x.approved_at&&!x.error&&!x.canceled_at&&!x.deleted_at);
 }
 if(name==='experiments')row.BRK=(d.experiments??[]).filter(x=>/^brk[-_]/i.test(x.name)).map(x=>({id:x.id,name:x.name,status:x.status}));
 if(name==='original-profile'){
  row.version=d.current_version?.id;
  row.rspec_sha256=crypto.createHash('sha256').update(d.current_version?.rspec??'').digest('hex');
  row.original_pin_matches=row.version==='c02c29f0-840c-4b92-9ad0-9f4d9257ea5b'&&row.rspec_sha256==='ddc8fca2ab53220ec2ffe8a843b09eb8724cd3c2b265e8fe3ce78a94db4ca420';
 }
 return row;
}));
const report={at:new Date().toISOString(),read_only:true,results:rows.map((x,i)=>x.status==='fulfilled'?x.value:{name:paths[i][0],error:x.reason?.name})};
await fs.writeFile(new URL('final-provider-readback.json',root),JSON.stringify(report,null,2)+'\n',{flag:'wx'});console.log(JSON.stringify(report));
