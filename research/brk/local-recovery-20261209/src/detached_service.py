"""Fixed service entrypoints launched by the desktop shell, outside tool process jobs."""
from pathlib import Path
import json,os,runpy,sys,time,traceback
ROOT=Path(__file__).resolve().parent;DATA=Path('E:\\brk-local-1209\\data')
component=sys.argv[1] if len(sys.argv)==2 else None
if component not in ('broker','tunnel'):raise ValueError('fixed service component required')
with (DATA/(component+'.stdout.log')).open('a',encoding='utf-8',buffering=1) as out,(DATA/(component+'.stderr.log')).open('a',encoding='utf-8',buffering=1) as err:
    sys.stdout=out;sys.stderr=err
    try:
        import win32api,win32job,win32com.client
        inside=win32job.IsProcessInJob(win32api.GetCurrentProcess(),None)
        service=win32com.client.Dispatch('WbemScripting.SWbemLocator').ConnectServer('.','root\\cimv2')
        process=service.Get('Win32_Process.Handle="'+str(os.getpid())+'"')
        parent=service.Get('Win32_Process.Handle="'+str(process.ParentProcessId)+'"')
        ancestors=[];ancestor=parent
        for _ in range(5):
            ancestors.append(dict(name=ancestor.Name,pid=ancestor.ProcessId))
            if ancestor.Name.lower() not in ('python.exe','pythonw.exe'):break
            ancestor=service.Get('Win32_Process.Handle="'+str(ancestor.ParentProcessId)+'"')
        independent=any(p['name'].lower()=='wmiprvse.exe' for p in ancestors)
        flags=win32job.QueryInformationJobObject(None,win32job.JobObjectExtendedLimitInformation)['BasicLimitInformation']['LimitFlags'] if inside else 0
        (DATA/(component+'-lifecycle.json')).write_text(json.dumps(dict(pid=os.getpid(),started=time.time(),
            launcher='local Win32_Process.Create; hidden pythonw',parent_process=parent.Name,parent_pid=process.ParentProcessId,
            session_id=process.SessionId,ancestors=ancestors,in_any_job=inside,job_limit_flags=flags,
            independent_service_parent=independent,in_launcher_job=inside and not independent)),encoding='utf-8')
        if inside and not independent:raise RuntimeError('service still belongs to a tool launcher; refuse session-bound broker')
        os.chdir(ROOT)
        script=ROOT/('local_server.py' if component=='broker' else 'launch_tunnel.py')
        sys.argv=[str(script)];runpy.run_path(str(script),run_name='__main__')
    except BaseException:
        traceback.print_exc(file=err);raise
