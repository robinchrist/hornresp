"""Check proven VB6 helper stack effects, including local register-loaded calls.

Register identities are propagated only within a basic block. Unsupported
instructions invalidate them; no indirect target is guessed across a branch.
"""
import json
from pathlib import Path
import ida_auto, ida_bytes, ida_frame, ida_funcs, ida_gdl, ida_hexrays, ida_idp
import ida_loader, ida_nalt, ida_pro, ida_typeinf, ida_ua, idautils, idc

root=Path(__file__).resolve().parents[1]
out=Path(ida_loader.get_path(ida_loader.PATH_TYPE_IDB)).parent
checking='--check-only' in idc.ARGV
assert ida_nalt.retrieve_input_file_sha256().hex()=='7d0c1433bd672229b9f0c46ec110d9175afc62f2068a163a4c15ebd6ca1faee5'
cleanup={int(k,16):v for k,v in json.loads((root/'analysis/initial/evidence/vb6-stack-cleanup.json').read_text()).items()}
registers={name:ida_idp.str2reg(name) for name in ['eax','ecx','edx']}
assert min(registers.values())>=0
calls=[]; changed=set()
for start in idautils.Functions(0x4aee50):
 f=ida_funcs.get_func(start)
 for block in ida_gdl.FlowChart(f):
  known={}
  for ea in idautils.Heads(block.start_ea,block.end_ea):
   insn=ida_ua.insn_t()
   if not ida_ua.decode_insn(insn,ea):known.clear();continue
   m=insn.get_canon_mnem()
   if m=='call':
    direct=[r for r in idautils.DataRefsFrom(ea) if r in cleanup]
    helper=direct[0] if len(direct)==1 else known.get(insn.Op1.reg) if insn.Op1.type==ida_ua.o_reg else None
    if helper is not None:
     delta=ida_frame.get_spd(f,ea+insn.size)-ida_frame.get_spd(f,ea)
     row=dict(function=hex(start),call=hex(ea),helper=hex(helper),via='import' if direct else 'register',
              before_cleanup=delta,expected_cleanup=cleanup[helper],instruction=ida_bytes.get_bytes(ea,insn.size).hex())
     if not direct and not checking:
      t=ida_typeinf.tinfo_t()
      assert ida_nalt.get_tinfo(t,helper)
      assert ida_nalt.set_op_tinfo(ea,0,t)
     if delta!=cleanup[helper]:
      if not checking:
       assert ida_frame.add_user_stkpnt(ea+insn.size,cleanup[helper])
      changed.add(start)
     row['after_cleanup']=ida_frame.get_spd(f,ea+insn.size)-ida_frame.get_spd(f,ea)
     if not checking:
      assert row['after_cleanup']==cleanup[helper]
     calls.append(row)
    for reg in registers.values():known.pop(reg,None)
    continue
   source=None
   if m=='mov' and insn.Op1.type==ida_ua.o_reg:
    if insn.Op2.type==ida_ua.o_mem and insn.Op2.addr in cleanup:source=insn.Op2.addr
    elif insn.Op2.type==ida_ua.o_reg:source=known.get(insn.Op2.reg)
   # Explicit register writes cover these instructions; other instructions may
   # have implicit writes and conservatively discard all propagated identities.
   if m not in ['mov','lea','push','pop','add','sub','and','or','xor','cmp','test','nop','inc','dec','xchg'] and not m.startswith('j'):
    known.clear()
   feature=insn.get_canon_feature()
   for index in range(6):
    operand=insn.ops[index]
    if feature & getattr(ida_idp,f'CF_CHG{index+1}') and operand.type==ida_ua.o_reg:
     known.pop(operand.reg,None)
   if source is not None:known[insn.Op1.reg]=source
(out/('helper-call-check.json' if checking else 'helper-call-audit.json')).write_text(json.dumps(calls,indent=2)+'\n')
if checking:
 ida_pro.qexit(2 if changed else 0)
repair_path=out/'helper-repairs.json'
repairs=json.loads(repair_path.read_text()) if repair_path.exists() else []
repairs.extend(r for r in calls if r['before_cleanup']!=r['expected_cleanup'])
repair_path.write_text(json.dumps(repairs,indent=2)+'\n')
changed.update(int(r['function'],16) for r in repairs)
ida_loader.save_database(ida_loader.get_path(ida_loader.PATH_TYPE_IDB),0)
if '--audit-only' in idc.ARGV:
 ida_pro.qexit(0)
assert ida_hexrays.init_hexrays_plugin()
assert ida_hexrays.change_hexrays_config('MAX_FUNCSIZE=64')
previous=json.loads((out/'object-results.json').read_text())
changed.update(int(r['function'],16) for r in previous if any(w['id'] in [12,38] for w in r.get('warnings',[])))
for start in changed:
 function=ida_funcs.get_func(start)
 function.flags &= ~(ida_funcs.FUNC_SP_READY | ida_funcs.FUNC_PROLOG_OK)
 assert ida_funcs.update_func(function)
 ida_funcs.reanalyze_function(function)
ida_auto.auto_wait()
results=[]
for start in sorted(changed,key=lambda a:ida_funcs.get_func(a).end_ea-a):
 ida_hexrays.mark_cfunc_dirty(start)
 failure=ida_hexrays.hexrays_failure_t()
 row={'function':hex(start)}
 try:
  code=ida_hexrays.decompile(start,failure)
  assert code is not None,failure.desc()
  text=str(code)
  (out/f'{start:08x}.c').write_text(text+'\n')
  row.update(decompiled=True,warnings=[dict(address=hex(w.ea),id=w.id,text=w.text) for w in code.get_warnings()],
             register_argument_inference='__user' in text.split('{',1)[0])
 except Exception as error:row.update(decompiled=False,error=str(error) or failure.desc(),error_address=hex(failure.errea))
 results.append(row)
 (out/'helper-results.json').write_text(json.dumps(results,indent=2)+'\n')
ida_loader.save_database(ida_loader.get_path(ida_loader.PATH_TYPE_IDB),0)
ida_pro.qexit(0 if all(r.get('decompiled') and not any(w['id'] in [12,38] for w in r.get('warnings',[])) for r in results) else 2)
