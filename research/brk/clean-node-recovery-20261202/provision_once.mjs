// Operator only. Query before/after one POST; never repeat an ambiguous create automatically.
import fs from 'node:fs/promises';
import path from 'node:path';
import { pathToFileURL } from 'node:url';

const args=process.argv.slice(2);
function option(name,fallback){const n=args.indexOf(name);return n>=0?args[n+1]:fallback;}
const adapter=option('--adapter-root','E:/cloudlab/cloudlab-mcp');
const out=option('--out','outputs/brk-clean-node-request');
const name=option('--name','brk-dr-1202');
const queryOnly=args.includes('--query-only');
// CloudLab's backend enforces <=16 even though the served OpenAPI omits maxLength.
if(typeof name!=='string'||!/^[A-Za-z0-9][A-Za-z0-9_-]{1,15}$/.test(name))throw Error('Experiment name must be 2..16 ASCII letters/digits, hyphens or underscores');
if(args.includes('--validate-only')){console.log(JSON.stringify({valid:true,name,length:name.length}));process.exit(0);}
// A fixed, non-parameterized profile must use the no-arguments creation path.
const body={name,project:'NYU-NetSec',profile_name:'mn-linux-isolated-1129',profile_project:'NYU-NetSec',duration:4};
if(args.includes('--request-only')){console.log(JSON.stringify({valid:true,request:body}));process.exit(0);}
const {cloudlabRequest}=await import(pathToFileURL(path.resolve(adapter,'dist/api.js')).href);
await fs.mkdir(path.dirname(path.resolve(out)),{recursive:true});
await fs.mkdir(out); // A new output directory prevents overwriting a previous attempt.
async function list(label){
 const r=await cloudlabRequest('/experiments/');
 await fs.writeFile(path.join(out,label+'.json'),JSON.stringify(r,null,2));
 return (r.experiments??[]).filter(e=>e.name===name&&e.project==='NYU-NetSec');
}
const existing=await list('before-private');
if(existing.length>1)throw Error('Multiple matching experiments; manual reconciliation required');
if(existing.length||queryOnly){
 console.log(JSON.stringify({created:false,experiments:existing.map(e=>({id:e.id,status:e.status,name:e.name}))}));
}else{
 // Omitted bindings is distinct from an empty AnyObject in the server implementation.
 await fs.writeFile(path.join(out,'request.json'),JSON.stringify(body,null,2));
 let result,error;
 try{result=await cloudlabRequest('/experiments/','POST',body);}
 catch(e){error=String(e);await fs.writeFile(path.join(out,'create-error.log'),error);}
 if(result)await fs.writeFile(path.join(out,'response-private.json'),JSON.stringify(result,null,2));
 const after=await list('after-private');
 console.log(JSON.stringify({created:!!result,id:result?.id,status:result?.status,
   error:error?.slice(0,800),reconciled:after.map(e=>({id:e.id,name:e.name,status:e.status})),
   next:'read state by returned ID; on error query again before any explicit retry'}));
 if(error)process.exitCode=1;
}
