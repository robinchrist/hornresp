"""Repair evidenced single-this VB6 object calls in the isolated COM snapshot."""
import json
from pathlib import Path
import ida_auto, ida_bytes, ida_frame, ida_funcs, ida_hexrays, ida_loader, ida_nalt
import ida_pro, ida_typeinf, ida_ua

assert ida_nalt.retrieve_input_file_sha256().hex() == '7d0c1433bd672229b9f0c46ec110d9175afc62f2068a163a4c15ebd6ca1faee5'
output = Path(ida_loader.get_path(ida_loader.PATH_TYPE_IDB)).parent
# Each sequence pushes only this. The first is IUnknown::AddRef; the other
# two are VB6 object methods, with callee cleanup and no caller ESP adjustment.
sites = [(0x7fa320, 0x7fa31a, '568975088b0eff5104'),
         (0xd5b314, 0xd5b311, '8b1656ff92e40b0000'),
         (0xd76c2f, 0xd76c2c, '8b0656ff90e40b0000')]
additional = output / 'object-method-candidates.json'
if additional.exists():
 for row in json.loads(additional.read_text()):
  proof=bytes.fromhex(row['proof_bytes'])
  assert ida_bytes.get_bytes(int(row['proof_address'],16),len(proof))==proof
  sites.append((int(row['call'],16),int(row['call'],16),row['bytes']))
tif = ida_typeinf.tinfo_t()
assert ida_typeinf.parse_decl(tif, None, 'unsigned int (__stdcall *method)(void *this_object);', ida_typeinf.PT_SIL)
repairs=[]
for start in [0xd57e10, 0xd74a60, 0x7ff6c0]:
 # Both real epilogues return EAX and end in RET 4. Saved registers are locals.
 function = ida_funcs.get_func(start)
 # 7FF6C0 pushes the return-continuation address 800020; its separate tail
 # ends at 80003F. Retain that boundary and its external data references.
 end = 0x80003f if start == 0x7ff6c0 else function.end_ea
 assert ida_bytes.get_bytes(end - 3, 3) == b'\xc2\x04\x00'
 method_type = ida_typeinf.tinfo_t()
 assert ida_typeinf.parse_decl(method_type, None,
     f'int __stdcall sub_{start:X}(void *this_object);', ida_typeinf.PT_SIL)
 assert ida_typeinf.apply_tinfo(start, method_type, ida_typeinf.TINFO_DEFINITE)
 assert ida_frame.set_purged(start, 4, True)
for ea, begin, expected in sites:
 assert ida_bytes.get_bytes(begin, len(bytes.fromhex(expected))).hex() == expected
 f=ida_funcs.get_func(ea); i=ida_ua.insn_t();ida_ua.decode_insn(i,ea)
 old=ida_frame.get_spd(f,ea+i.size)-ida_frame.get_spd(f,ea)
 assert ida_nalt.set_op_tinfo(ea, 0, tif)
 assert ida_frame.add_user_stkpnt(ea+i.size,4)
 new=ida_frame.get_spd(f,ea+i.size)-ida_frame.get_spd(f,ea)
 assert new == 4
 repairs.append(dict(call=hex(ea),function=hex(f.start_ea),before_cleanup=old,after_cleanup=new,bytes=expected))
(output/'com-repairs.json').write_text(json.dumps(repairs,indent=2)+'\n')
targets=sorted({ida_funcs.get_func(ea).start_ea for ea,_,_ in sites} | {0x7ff6c0})
for start in targets:
 function=ida_funcs.get_func(start)
 function.flags &= ~(ida_funcs.FUNC_SP_READY | ida_funcs.FUNC_PROLOG_OK)
 assert ida_funcs.update_func(function)
 ida_funcs.reanalyze_function(function)
ida_auto.auto_wait()
assert ida_hexrays.init_hexrays_plugin()
results=[]
for start in targets:
 ida_hexrays.mark_cfunc_dirty(start)
 failure=ida_hexrays.hexrays_failure_t()
 code=ida_hexrays.decompile(start,failure)
 row=dict(function=hex(start),decompiled=bool(code),error=None if code else failure.desc())
 if code:
  (output/f'{start:08x}.c').write_text(str(code)+'\n')
  row['warnings']=[dict(address=hex(w.ea),id=w.id,text=w.text) for w in code.get_warnings()]
 results.append(row)
 (output/'com-results.json').write_text(json.dumps(results,indent=2)+'\n')
ida_loader.save_database(ida_loader.get_path(ida_loader.PATH_TYPE_IDB),0)
ida_pro.qexit(0 if all(r['decompiled'] and not any(w['id'] in [12,38] for w in r.get('warnings',[])) for r in results) else 2)
