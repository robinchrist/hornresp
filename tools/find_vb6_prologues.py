"""Prove AddRef prologues by tracing the this argument, with or without tagging."""
import hashlib,json,sys
from pathlib import Path
from capstone import Cs,CS_ARCH_X86,CS_MODE_32
from capstone.x86_const import X86_OP_REG,X86_OP_MEM,X86_OP_IMM
root=Path(__file__).resolve().parents[1]
data=(root/'analysis/initial/extracted/Hornresp.exe').read_bytes()
assert hashlib.sha256(data).hexdigest()=='7d0c1433bd672229b9f0c46ec110d9175afc62f2068a163a4c15ebd6ca1faee5'
known={int(r['function'],16) for r in json.loads((root/'analysis/vb6-boundaries/global-abi-audit.json').read_text())['addref_calls']}
known.update(int(r['function'],16) for r in json.loads((root/'analysis/initial/evidence/vb6-unoptimized-prologues.json').read_text()))
full='--all' in sys.argv
inventory=json.loads((root/'analysis/ida-export/inventory.json').read_text())
if full:
 known=set()
 inventory=[dict(address=r['function'],end=r['end']) for r in json.loads((root/'analysis/initial/evidence/vb6-function-boundaries.json').read_text())['functions']]
md=Cs(CS_ARCH_X86,CS_MODE_32);md.detail=True
rows=[]
for r in inventory:
 start,end=int(r['address'],16),int(r['end'],16)
 if start in known or start<0x4aee50:continue
 raw=data[start-0x400000:min(start+160,end)-0x400000]
 if not raw.startswith(b'\x55\x8b\xec') or bytes.fromhex('6886714100') not in raw:continue
 regs={};pushed=None;masked=False
 for insn in md.disasm(raw,start):
  ops=insn.operands;m=insn.mnemonic
  if m=='mov' and len(ops)==2 and ops[0].type==X86_OP_REG:
   dest=md.reg_name(ops[0].reg);source=ops[1];value=None
   if source.type==X86_OP_REG:value=regs.get(md.reg_name(source.reg))
   elif source.type==X86_OP_MEM and not source.mem.index:
    base=md.reg_name(source.mem.base)
    if base=='ebp' and source.mem.disp==8:value='this'
    elif regs.get(base)=='this' and source.mem.disp==0:value='vtable'
   regs[dest]=value
  elif m=='and' and len(ops)==2 and ops[0].type==X86_OP_REG and ops[1].type==X86_OP_IMM:
   reg=md.reg_name(ops[0].reg);full={'al':'eax','cl':'ecx','dl':'edx','bl':'ebx'}.get(reg,reg)
   if regs.get(full)=='this' and ops[1].imm in [0xfe,0xfffffffe,-2]:masked=True
   else:regs[full]=None
  elif m=='push':pushed=regs.get(md.reg_name(ops[0].reg)) if ops[0].type==X86_OP_REG else None
  elif m=='call':
   op=ops[0]
   if op.type==X86_OP_MEM and not op.mem.index and op.mem.disp==4 and regs.get(md.reg_name(op.mem.base))=='vtable' and pushed=='this':
    rows.append(dict(function=hex(start),call=hex(insn.address),masked_this=masked,proof_bytes=data[start-0x400000:insn.address+insn.size-0x400000].hex()))
    break
   for reg in ['eax','ecx','edx']:regs[reg]=None
   pushed=None
  elif ops and ops[0].type==X86_OP_REG and m not in ['cmp','test']:
   regs[md.reg_name(ops[0].reg)]=None
(root/'analysis/initial/evidence'/('vb6-all-object-prologues.json' if full else 'vb6-alternate-prologues.json')).write_text(json.dumps(rows,indent=2)+'\n')
print(f'{len(rows)} byte-verified AddRef prologues')
