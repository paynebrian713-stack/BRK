"""Check exact whitespace and local-name compaction, without executing Lean."""
from pathlib import Path
import json,re,os
p=Path(__file__).resolve().parent
if os.name=='nt' and not str(p).startswith('\\\\?\\'):p=Path('\\\\?\\'+str(p))
def indent(s,n=2):return ''.join(' '*n+x+'\n' for x in s.splitlines())
s=(p/'proof-readable.txt').read_bytes().decode()
# One-space proof indentation preserves every two-space tactic block. Parenthesized
# term continuations may stay at column zero, as in the original accepted source.
lines=[]
for x in s.splitlines():
    if not x.strip():continue
    n=len(x)-len(x.lstrip(' '))
    content=x.lstrip(' ')
    if content.startswith('· '):
        lines.append(' '*(n//2)+'·')
        lines.append(' '*(n//2+1)+content[2:])
    else:
        lines.append(' '*(n//2)+content)
z='\n'.join(lines)
z=z.replace(' : ',':').replace(' := ',':=')
z=z.replace(' => ', '=>')
z=re.sub(r' *, *',',',z)
z=re.sub(r'([(\[]) +',r'\1',z)
z=re.sub(r' +([)\]])',r'\1',z)
z=re.sub(r'(?<=\w) *([+*/^=<>]) *(?=[\w(])',r'\1',z)
names=['bb_compact_memLp','bb_compact_sq','bb_compact_bound','bb_scaled_div_sq',
       'bb_rf_scaled_point','bb_log_weighted','bb_g_abs_le_inv','bb_rg_budget',
       'cc_f_bound','denominator_pos','primitive_derivative','integrand_continuous',
       'integral_endpoints','integral_formula','remainder_bounds']
for i,name in enumerate(names):
    z=re.sub(r'\b'+name+r'\b','lxa'+str(i),z)
localnames=sorted(set(re.findall(r'\b(?:have|let) ([A-Za-z_][A-Za-z_0-9]{3,})\b',z)))
renames={}
def code(n):
    digits='0123456789abcdefghijklmnopqrstuvwxyz'
    return digits[n] if n<36 else code(n//36)+digits[n%36]
for i,name in enumerate(localnames):
    renames[name]='Z'+code(i)
    z=re.sub(r'\b'+name+r'\b',renames[name],z)
for i,name in enumerate(['rho','chi','gamma','sigma']):
    fresh='X'+str(i)
    assert not re.search(r'\b'+fresh+r'\b',z)
    renames[name]=fresh
    z=re.sub(r'\b'+name+r'\b',fresh,z)
assert renames==json.loads((p/'local-name-map.json').read_bytes())
compact='set_option linter.unusedSimpArgs false in set_option linter.unnecessarySimpa false in\n'+indent(z,1)
assert 'sorry' not in compact and 'IO.' not in compact
assert len(compact.encode())<=65536,len(compact.encode())
assert compact.encode()==(p/'proof-body.txt').read_bytes()
print(json.dumps({'passed':True,'exact_compaction':True,'new_lean_runs':0}))
