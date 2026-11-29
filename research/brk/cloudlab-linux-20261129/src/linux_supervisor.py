"""Trusted container init. Candidate has no write access to this program or metrics."""
import os,sys,json,time,signal,resource,ctypes,errno
from pathlib import Path

class ArgCmp(ctypes.Structure):
    _fields_=[('arg',ctypes.c_uint),('op',ctypes.c_uint),('datum_a',ctypes.c_uint64),('datum_b',ctypes.c_uint64)]

def restrict_child(uid,gid,cpu):
    os.setgroups([]);os.setgid(gid);os.setuid(uid)
    libc=ctypes.CDLL(None,use_errno=True)
    if libc.prctl(38,1,0,0,0)!=0:raise OSError(ctypes.get_errno(),'no_new_privs')
    resource.setrlimit(resource.RLIMIT_CORE,(0,0))
    # Total process CPU, including all threads. Hard cap is explicit in the Linux policy.
    limit=max(1,int(cpu+0.999));resource.setrlimit(resource.RLIMIT_CPU,(limit,limit))
    resource.setrlimit(resource.RLIMIT_FSIZE,(134217728,134217728))
    lib=ctypes.CDLL('libseccomp.so.2',use_errno=True)
    lib.seccomp_init.argtypes=[ctypes.c_uint32];lib.seccomp_init.restype=ctypes.c_void_p
    lib.seccomp_syscall_resolve_name.argtypes=[ctypes.c_char_p];lib.seccomp_syscall_resolve_name.restype=ctypes.c_int
    lib.seccomp_rule_add_array.argtypes=[ctypes.c_void_p,ctypes.c_uint32,ctypes.c_int,ctypes.c_uint,ctypes.POINTER(ArgCmp)]
    lib.seccomp_load.argtypes=[ctypes.c_void_p];lib.seccomp_release.argtypes=[ctypes.c_void_p]
    ctx=lib.seccomp_init(0x7fff0000)
    if not ctx:raise RuntimeError('seccomp init failed')
    def deny(name,code=errno.EPERM,cmp=None):
        num=lib.seccomp_syscall_resolve_name(name.encode())
        if num<0:return
        if lib.seccomp_rule_add_array(ctx,0x50000|code,num,1 if cmp else 0,ctypes.byref(cmp) if cmp else None):raise RuntimeError('seccomp rule failed: '+name)
    for name in ('fork','vfork','socket','socketpair','mount','umount2','unshare','setns','ptrace','bpf','perf_event_open','keyctl','add_key','request_key','process_vm_writev','userfaultfd','open_by_handle_at','pidfd_getfd','setsid','setpgid'):
        deny(name)
    deny('clone3',errno.ENOSYS)
    deny('clone',cmp=ArgCmp(0,7,0x10000,0)) # SCMP_CMP_MASKED_EQ: deny unless CLONE_THREAD
    if lib.seccomp_load(ctx):raise RuntimeError('seccomp load failed')
    lib.seccomp_release(ctx)

def main():
    req=json.loads(Path('/run/brk-request.json').read_text());started=time.monotonic()
    os.umask(0o077)
    Path('/run/brk-metrics').mkdir(mode=0o700,exist_ok=True)
    # Parent starts as container root with only SETUID/SETGID. The directory is initially
    # owned by root on the host (created by the operator), never by the candidate UID.
    os.chmod('/run/brk-metrics',0o700)
    pipe_read,pipe_write=os.pipe()
    pid=os.fork()
    if pid==0:
        try:
            os.close(pipe_read);os.setsid()
            restrict_child(req['uid'],req['gid'],req['cpu_seconds'])
            os.chdir(req['cwd'])
            status=Path('/proc/self/status').read_text()
            os.write(pipe_write,json.dumps({k:next((s.split(':',1)[1].strip() for s in status.splitlines() if s.startswith(k+':')),'missing') for k in ('Uid','Gid','CapEff','NoNewPrivs','Seccomp','NSpid')}).encode());os.close(pipe_write)
            os.execve(req['argv'][0],req['argv'],req['env'])
        except BaseException as e:
            print('trusted child launch failed: '+repr(e),file=sys.stderr,flush=True);os._exit(125)
    os.close(pipe_write);attestation=os.read(pipe_read,8192);os.close(pipe_read)
    timed_out=False;usage=None;status=None
    while True:
        got,status,usage=os.wait4(pid,os.WNOHANG)
        if got:break
        if time.monotonic()-started>req['seconds']:
            timed_out=True;os.killpg(pid,signal.SIGKILL);_,status,usage=os.wait4(pid,0);break
        time.sleep(.02)
    code=os.waitstatus_to_exitcode(status)
    metrics=dict(exit_code=code,timed_out=timed_out,wall_seconds=time.monotonic()-started,
        user_cpu_seconds=usage.ru_utime,kernel_cpu_seconds=usage.ru_stime,
        peak_memory_bytes=usage.ru_maxrss*1024,child_attestation=json.loads(attestation) if attestation else None,
        measurement_scope='trusted wait4 child rusage; seccomp denies subprocess creation; threads included; container init and broker CPU excluded',
        cpu_limit_basis='process total CPU (user plus kernel)',measurement_complete=bool(attestation))
    Path('/run/brk-metrics/result.json').write_text(json.dumps(metrics))
    return 0 if code==0 else min(255,128-code if code<0 else code)
if __name__=='__main__':sys.exit(main())
