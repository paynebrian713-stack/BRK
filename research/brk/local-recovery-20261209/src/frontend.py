"""Short-lived tunnel stdio bridge; no verifier, SDK grant or secret leaves this process."""
import sys
from pathlib import Path
sys.path.insert(0,'C:\\Users\\lvtao\\Documents\\Codex\\2026-11-27\\referenced-chatgpt-conversation-this-is-an\\outputs\\brk_rollout_m5_20261128')
import common
common.DATA=Path('E:\\brk-local-1209\\data')
from common import config
import asyncio,httpx,os
for key in list(os.environ):
    if any(x in key.upper() for x in ('API_KEY','TOKEN','SECRET','PASSWORD')):os.environ.pop(key,None)
from mcp import ClientSession
from mcp.client.streamable_http import streamable_http_client
from mcp.server import Server
from mcp.server.stdio import stdio_server
async def main():
    d=config()
    async with httpx.AsyncClient(headers={'Authorization':'Bearer '+d['token']},timeout=60,trust_env=False) as http:
      async with streamable_http_client(d['url'],http_client=http) as (r,w,_):
        async with ClientSession(r,w) as client:
          initialized=await client.initialize();tools=(await client.list_tools()).tools;allowed={t.name for t in tools}
          if len(allowed)!=33:raise RuntimeError('broker tool catalog differs from reviewed 33-tool deployment')
          server=Server('BRK research ledger with controlled Lean workspaces',instructions=initialized.instructions)
          @server.list_tools()
          async def list_tools():return tools
          @server.call_tool()
          async def call_tool(name,arguments):
              if name not in allowed:raise ValueError('unknown BRK tool')
              return await client.call_tool(name,arguments)
          async with stdio_server() as (r,w):await server.run(r,w,server.create_initialization_options())
if __name__=='__main__':asyncio.run(main())
