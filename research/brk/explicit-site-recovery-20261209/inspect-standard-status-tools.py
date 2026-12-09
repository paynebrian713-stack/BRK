"""Inspect documented operator entry points and standard public-CA filenames only."""
from pathlib import Path
import subprocess
root=Path(__file__).resolve().parent
cfg='C:/Users/lvtao/Documents/Codex/2026-11-29/referenced-chatgpt-conversation-this-is-an/outputs/ns129-source-trace-resume-20261206/ssh-config-project'
script='''from pathlib import Path
import json,os
names=['/usr/testbed/bin/manage_instance','/usr/testbed/sbin/manage_instance',
 '/usr/testbed/bin/experimentStatus','/usr/testbed/bin/script_wrapper.py',
 '/etc/emulab/emulab.pem','/etc/ssl/emulab.pem']
names += [str(Path.home()/'.ssl'/n) for n in ('cacert.pem','ca.pem','emulab-cacert.pem')]
print(json.dumps({'read_only':True,'paths':[{'path':name,'exists':Path(name).exists(),
 'readable':os.access(name,os.R_OK),'executable':os.access(name,os.X_OK)} for name in names]}))
'''
r=subprocess.run(['ssh','-F',cfg,'-o','BatchMode=yes','-o','KexAlgorithms=curve25519-sha256',
 '-o','ConnectTimeout=12','brk-project-store','/usr/local/bin/python3.9','-'],input=script.encode(),capture_output=True,timeout=35)
(root/'standard-status-tools.stdout.json').write_bytes(r.stdout);(root/'standard-status-tools.stderr.log').write_bytes(r.stderr)
print(r.stdout.decode());print({'exit_code':r.returncode})
