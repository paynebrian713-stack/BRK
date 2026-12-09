"""Reproduce actual bad-byte subprocess output and test deployed decoding/redaction."""
from pathlib import Path
import argparse,ast,hashlib,json,re,subprocess,sys
HERE=Path(__file__).resolve().parent
parser=argparse.ArgumentParser(description=__doc__)
parser.add_argument('--launcher',type=Path,default=HERE.parent/'brk_local_recovery_20261209'/'launch_tunnel.py')
parser.add_argument('--output',type=Path,default=HERE)
args=parser.parse_args();ROOT=args.output;ROOT.mkdir(parents=True,exist_ok=True)
tree=ast.parse(args.launcher.read_text(encoding='utf-8'))
calls=[n for n in ast.walk(tree) if isinstance(n,ast.Call) and isinstance(n.func,ast.Attribute) and isinstance(n.func.value,ast.Name) and n.func.value.id=='subprocess' and n.func.attr in ('run','Popen')]
options=[]
for call in calls:
 values={k.arg:ast.literal_eval(k.value) for k in call.keywords if k.arg in ('text','encoding','errors')}
 assert values=={'text':True,'encoding':'utf-8','errors':'backslashreplace'};options.append(values)
safe=next(n for n in ast.walk(tree) if isinstance(n,ast.FunctionDef) and n.name=='safe')
dummy='synthetic-secret-for-redaction-only'
namespace={'key':dummy,'re':re};exec(compile(ast.Module(body=[safe],type_ignores=[]),'<actual deployed redactor>','exec'),namespace)
redact=namespace['safe'];fixture=ROOT/'emit_mixed_log.py'
fixture.write_bytes(b"import sys\nsys.stdout.buffer.write('valid Chinese: \\u4e2d\\u6587\\n'.encode('utf-8'));sys.stdout.buffer.flush()\nsys.stderr.buffer.write(b'invalid: \\xb3\\xff synthetic-secret-for-redaction-only sk-test-only-placeholder\\n');sys.stderr.buffer.flush()\nsys.stdout.buffer.write(b'after-invalid-still-alive\\n');sys.stdout.buffer.flush()\n")
argv=[sys.executable,str(fixture)];old_failed=False
strict=subprocess.Popen(argv,stdout=subprocess.PIPE,stderr=subprocess.STDOUT,text=True,encoding='utf-8')
try:
 list(strict.stdout)
except UnicodeDecodeError:
 old_failed=True
finally:
 strict.stdout.close();strict.wait(timeout=5)
assert old_failed
result=subprocess.run(argv,capture_output=True,**options[0],check=True);doctor=redact(result.stdout+result.stderr)
process=subprocess.Popen(argv,stdout=subprocess.PIPE,stderr=subprocess.STDOUT,**options[1])
lines=[redact(line) for line in process.stdout];assert process.wait(timeout=5)==0;stream=''.join(lines)
for text in (doctor,stream):
 assert 'after-invalid-still-alive' in text and '\\xb3' in text and '\\xff' in text and '\u4e2d\u6587' in text
 assert dummy not in text and 'sk-test-only-placeholder' not in text and '[REDACTED]' in text
(ROOT/'mixed-log-output.txt').write_bytes(stream.encode('utf-8'))
report={'passed':True,'original_strict_UTF8_failure_reproduced':True,'actual_deployed_doctor_and_stream_options_checked':len(options),'doctor_keeps_output_after_invalid_bytes':True,'stream_keeps_output_after_invalid_bytes':True,'valid_UTF8_preserved':True,'invalid_bytes_retained_as_backslash_escapes':True,'actual_deployed_credential_redaction_passed':True,'new_Lean_runs':0,'real_keys_in_test':False}
(ROOT/'logging-test.json').write_bytes((json.dumps(report,indent=2)+'\n').encode());print(json.dumps(report))
