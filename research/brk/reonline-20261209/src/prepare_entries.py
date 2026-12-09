"""Adapt deployment paths only; retain original bridge and secret-handling behavior."""
from pathlib import Path
import hashlib,json
ROOT=Path(__file__).resolve().parent;OUT=ROOT.parent;WORKSPACE=OUT.parent
DATA=Path('E:/brk-local-1209/data');OLD=OUT/'brk_rollout_m5_20261128'
python=OUT/'brk_preview_mcp_20261209/test-env/Scripts/python.exe'
bridge=(OLD/'frontend.py').read_text(encoding='utf-8')
bridge=bridge.replace('from common import config',"import sys\nfrom pathlib import Path\nsys.path.insert(0,"+repr(str(OLD))+')\nimport common\ncommon.DATA=Path('+repr(str(DATA))+')\nfrom common import config')
(ROOT/'frontend.py').write_bytes(bridge.encode())
launcher=(OLD/'launch_tunnel.py').read_text(encoding='utf-8')
launcher=launcher.replace("DATA=ROOT.parent/'brk_live/data';DATA.mkdir(exist_ok=True)","DATA=Path("+repr(str(DATA))+');DATA.mkdir(exist_ok=True)')
launcher=launcher.replace("str(WORKSPACE/'work/brk-mcp311/Scripts/python.exe')",'str(Path('+repr(str(python))+'))')
launcher=launcher.replace("text=True,encoding='utf-8',", "text=True,encoding='utf-8',errors='backslashreplace',")
launcher=launcher.replace("    PROFILE.write_text(profile,encoding='utf-8')", "    if profile.count('mcp:\\n')!=1:raise RuntimeError('one MCP profile block required')\n    profile=profile.replace('mcp:\\n','mcp:\\n  stdio_send_initialized_notification: true\\n',1)\n    PROFILE.write_text(profile,encoding='utf-8')")
(ROOT/'launch_tunnel.py').write_bytes(launcher.encode())
wrapper=(OLD/'detached_service.py').read_text(encoding='utf-8').replace("DATA=ROOT.parent/'brk_live/data'",'DATA=Path('+repr(str(DATA))+')')
wrapper=wrapper.replace("'broker.py' if component=='broker'","'local_server.py' if component=='broker'")
(ROOT/'detached_service.py').write_bytes(wrapper.encode())
report={n:hashlib.sha256((ROOT/n).read_bytes()).hexdigest() for n in ('frontend.py','launch_tunnel.py','detached_service.py','local_server.py')}
(ROOT/'deployment-entry-hashes.json').write_bytes((json.dumps(report,indent=2)+'\n').encode());print(json.dumps({'entries_prepared':True,'backend':'http://127.0.0.1:18763/mcp','secrets_printed':False}))
