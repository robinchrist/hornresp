"""Rank verified procedure spans by arithmetic instructions and numeric helpers.

This is a discovery index, not a claim that a procedure's equations are recovered.
"""
import collections,json
from pathlib import Path
from capstone import Cs,CS_ARCH_X86,CS_MODE_32
from capstone.x86_const import X86_OP_IMM,X86_OP_MEM
root=Path(__file__).resolve().parents[1]
b=(root/'analysis/initial/extracted/Hornresp.exe').read_bytes()
md=Cs(CS_ARCH_X86,CS_MODE_32);md.detail=True
helpers={0x4011a0:'multiply',0x401270:'add',0x401004:'subtract',0x4011c0:'divide',0x4010d0:'power',0x401248:'real_power',0x40113c:'absolute_value',0x401064:'sign'}
rows=[]
for row in json.loads((root/'analysis/initial/evidence/vb6-function-boundaries.json').read_text())['functions']:
 s,e=int(row['function'],16),int(row['end'],16);counts=collections.Counter();native=[]
 for i in md.disasm(b[s-0x400000:e-0x400000],s):
  if i.mnemonic.startswith(('fadd','fsub','fmul','fdiv','fsqrt','fyl2x','fsin','fcos','fpatan','fptan','f2xm1','frndint','fscale','fabs')):counts['x87_arithmetic']+=1
  if i.mnemonic=='call' and i.operands:
   op=i.operands[0]
   if op.type==X86_OP_MEM and not op.mem.base and not op.mem.index and op.mem.disp in helpers:counts[helpers[op.mem.disp]]+=1
   elif op.type==X86_OP_IMM and 0x110f950<=op.imm<0x111b4a0:native.append(dict(call=hex(i.address),target=hex(op.imm)))
 if counts or native:rows.append(dict(function=hex(s),end=hex(e),counts=dict(counts),known_numerical_calls=native,score=sum(counts.values())+len(native)))
rows.sort(key=lambda r:r['score'],reverse=True)
(root/'analysis/formula-candidates.json').write_text(json.dumps(dict(note='Heuristic ranking of byte-verified spans; register-loaded helpers are not counted here.',functions=rows),indent=2)+'\n')
print(f'{len(rows)} procedures contain arithmetic evidence')
