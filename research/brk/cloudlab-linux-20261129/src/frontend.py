"""Short-lived tunnel stdio bridge to authenticated Linux loopback MCP."""
from pathlib import Path
import os,json,asyncio,httpx
for key in list(os.environ):
    if any(x in key.upper() for x in ('API_KEY','TOKEN','SECRET','PASSWORD')):os.environ.pop(key,None)
from mcp import ClientSession
from mcp.client.streamable_http import streamable_http_client
from mcp.server import Server
from mcp.server.stdio import stdio_server
async def main():
    d=json.loads((Path(os.environ.get('BRK_DATA','/local/brk/data'))/'client.json').read_text())
    if d['url']!='http://127.0.0.1:18763/mcp':raise RuntimeError('unexpected broker endpoint')
    async with httpx.AsyncClient(headers={'Authorization':'Bearer '+d['token']},timeout=60,trust_env=False) as http:
      async with streamable_http_client(d['url'],http_client=http) as (r,w,_):
       async with ClientSession(r,w) as client:
        init=await client.initialize();tools=(await client.list_tools()).tools;allowed={t.name for t in tools}
        if len(allowed)!=33:raise RuntimeError('existing 33 tool contract changed')
        server=Server('BRK research ledger with controlled Lean workspaces',instructions=init.instructions)
        @server.list_tools()
        async def list_tools():return tools
        @server.call_tool()
        async def call_tool(name,arguments):
            if name not in allowed:raise ValueError('unknown BRK tool')
            return await client.call_tool(name,arguments)
        async with stdio_server() as (r,w):await server.run(r,w,server.create_initialization_options())
if __name__=='__main__':asyncio.run(main())
