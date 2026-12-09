// Actual rejection control; trap fetch so this test cannot allocate resources.
import fs from 'node:fs/promises';
const root=new URL('./',import.meta.url);let calls=0,error=null;
const original=globalThis.fetch;
globalThis.fetch=async()=>{calls++;throw Error('Test prohibits network access');};
try{await import(new URL('allocate-explicit-once.mjs',root));}
catch(e){error=e.message;}
finally{globalThis.fetch=original;}
const result={passed:calls===0&&error==='Existing operation marker: inspect and reconcile; no automatic POST replay',
 fetch_calls:calls,observed_error:error,resource_requests_sent:false,scope:'Existing local operation markers; no model API or Lean'};
await fs.writeFile(new URL('allocator-replay-control.json',root),JSON.stringify(result,null,2)+'\n',{flag:'wx'});
console.log(JSON.stringify(result));if(!result.passed)process.exitCode=1;
