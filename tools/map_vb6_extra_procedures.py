"""Follow native calls outside the SEH inventory; retain every return and tail call."""
import json,bisect,hashlib
from pathlib import Path
from capstone import *
root=Path(__file__).resolve().parents[1];b=(root/'analysis/initial/extracted/Hornresp.exe').read_bytes();md=Cs(CS_ARCH_X86,CS_MODE_32)
assert hashlib.sha256(b).hexdigest()=='7d0c1433bd672229b9f0c46ec110d9175afc62f2068a163a4c15ebd6ca1faee5'
bounds=json.load(open(root/'analysis/initial/evidence/vb6-function-boundaries.json'))['functions'];ranges=sorted((int(x['function'],16),int(x['end'],16)) for x in bounds);starts=[x[0] for x in ranges]
def existing(a):
 i=bisect.bisect_right(starts,a)-1
 return i>=0 and a<ranges[i][1]
metadata=json.load(open(root/'analysis/initial/evidence/vb6-objects.json'))
targets={int(r['target'],16) for r in metadata['unresolved']}
targets.update(int(r['function'],16) for o in metadata['objects'] for r in o.get('functions',[]) if not existing(int(r['function'],16)))
for s,e in ranges:
 for a,size,m,op in md.disasm_lite(b[s-0x400000:e-0x400000],s):
  if m=='call' and op.startswith('0x'):
   t=int(op,16)
   if 0x4b35e0<=t<0x1187000 and not existing(t):targets.add(t)
print('targets',len(targets),[hex(t) for t in sorted(targets)],flush=True)
results=[];pending=list(sorted(targets));seen=set()
while pending:
 start=pending.pop(0)
 if start in seen:continue
 seen.add(start);todo=[start];insns={};returns=[];unsupported=[];tails=[]
 while todo:
  a=todo.pop()
  if a in insns:continue
  if a in starts:
   target=next(r for r in bounds if int(r['function'],16)==a)
   tails.append(dict(target=hex(a),purged=target['purged']));continue
  if not 0x4b35e0<=a<0x1187000 or existing(a):unsupported.append(hex(a));continue
  seq=list(md.disasm_lite(b[a-0x400000:a-0x400000+15],a,count=1))
  if not seq:unsupported.append(hex(a));continue
  _,n,m,op=seq[0];insns[a]=(n,m,op)
  if m=='ret':returns.append((a,int(op,0) if op else 0));continue
  if m=='jmp' or m.startswith('j') or m.startswith('loop'):
   if not op.startswith('0x'):unsupported.append(hex(a));continue
   todo.append(int(op,16))
   if m=='jmp':continue
  elif m=='call' and op.startswith('0x'):
   t=int(op,16)
   if 0x4b35e0<=t<0x1187000 and not existing(t) and t not in seen:pending.append(t)
  elif m in ('int3','hlt','ud2'):unsupported.append(hex(a));continue
  todo.append(a+n)
  assert len(insns)<200000
 end=max(a+v[0] for a,v in insns.items());purges=set(x[1] for x in returns)|{r['purged'] for r in tails}
 # Tail calls are valid cleanup evidence only with no stack-changing instructions.
 if tails and any(m in ('push','pop','enter','leave') or 'esp' in op for _,m,op in insns.values()):unsupported.append('tail_call_stack_not_proven')
 if tails:
  native_cleanup={int(r['function'],16):r['purged'] for r in bounds}
  for _,m,op in insns.values():
   if m=='call' and (not op.startswith('0x') or native_cleanup.get(int(op,16))!=0):unsupported.append('tail_call_callee_cleanup_not_proven')
 results.append(dict(function=hex(start),end=hex(end),instructions=len(insns),returns=[dict(address=hex(a),purged=p) for a,p in returns],tail_calls=tails,unsupported=unsupported,purged=next(iter(purges)) if len(purges)==1 else None,body_sha256=hashlib.sha256(b[start-0x400000:end-0x400000]).hexdigest()))
p=root/'analysis/initial/evidence/vb6-extra-procedures.json';p.write_text(json.dumps(results,indent=2)+'\n');print([(r['function'],r['purged'],len(r['unsupported'])) for r in results])
