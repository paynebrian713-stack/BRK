import fs from 'node:fs/promises';import dns from 'node:dns';
import {loadConfig} from 'file:///E:/cloudlab/cloudlab-mcp/dist/config.js';
import {loadToken} from 'file:///E:/cloudlab/cloudlab-mcp/dist/auth.js';
dns.setDefaultResultOrder('ipv4first');
const r=await fetch(new URL('/resgroups/223a857c-2227-4ad1-a608-7fa4c32d5f48',loadConfig().apiUrl),{headers:{'X-Api-Token':loadToken(),Accept:'application/json'},redirect:'error',signal:AbortSignal.timeout(20000)});
if(!r.ok)throw new Error('CloudLab reservation read failed: HTTP '+r.status);
const d=await r.json(),entries=d.nodetypes?.nodetypes??[];
console.log(JSON.stringify({at:new Date().toISOString(),http_status:r.status,id:d.id,start_at:d.start_at,expires_at:d.expires_at,approved:entries.length===1&&entries.every(x=>x.approved_at&&!x.error&&!x.canceled_at&&!x.deleted_at),cloud_service_deployed:false}));
