"""One local Task Scheduler run; uses logged-in owner, no password storage."""
from pathlib import Path
import json,subprocess
import win32com.client
ROOT=Path(__file__).resolve().parent;PYTHON=ROOT.parent/'brk_preview_mcp_20261209/test-env/Scripts/pythonw.exe'
NAME='BRK-local-to-cloud-check-20261211'
service=win32com.client.Dispatch('Schedule.Service');service.Connect();folder=service.GetFolder('\\')
try:
 existing=folder.GetTask(NAME)
except Exception:existing=None
if existing is not None:raise RuntimeError('Scheduled check already exists; inspect before replacing')
task=service.NewTask(0);task.RegistrationInfo.Description='Check the Dec 11 BRK reservation and keep local service until remote restoration and independent acceptance pass. This check does not itself perform migration.'
task.Principal.LogonType=3;task.Principal.RunLevel=0
task.Settings.Enabled=True;task.Settings.StartWhenAvailable=True;task.Settings.DisallowStartIfOnBatteries=False;task.Settings.StopIfGoingOnBatteries=False;task.Settings.ExecutionTimeLimit='PT5M'
trigger=task.Triggers.Create(1);trigger.StartBoundary='2026-12-11T01:05:00+08:00';trigger.Enabled=True
action=task.Actions.Create(0);action.Path=str(PYTHON);action.Arguments=subprocess.list2cmdline([str(ROOT/'cutover_preflight.py')]);action.WorkingDirectory=str(ROOT)
registered=folder.RegisterTaskDefinition(NAME,task,2,None,None,3)
readback=folder.GetTask(NAME);definition=readback.Definition
report={'created':True,'task_name':NAME,'enabled':bool(readback.Enabled),'start_boundary':definition.Triggers.Item(1).StartBoundary,'action_path':definition.Actions.Item(1).Path,'logon_type':definition.Principal.LogonType,'start_when_available':bool(definition.Settings.StartWhenAvailable),'automatic_cutover':False,'requires_logged_in_owner_and_powered_computer':True}
assert report['enabled'] and report['logon_type']==3 and report['action_path']==str(PYTHON)
(ROOT/'scheduled-cutover-check.json').write_bytes((json.dumps(report,indent=2)+'\n').encode());print(json.dumps(report))
