"""Restore complete SEH-framed VB6 procedures from byte-verified boundaries.

Only isolated IDA analysis metadata changes. Interior labels and all bytes stay.
The original inventory and every replaced automatic function boundary are saved.
"""
import bisect,hashlib,json
from pathlib import Path
import ida_auto,ida_bytes,ida_frame,ida_funcs,ida_loader,ida_nalt,ida_pro
import ida_typeinf,ida_ua,idautils
root=Path(__file__).resolve().parents[1]
out=Path(ida_loader.get_path(ida_loader.PATH_TYPE_IDB)).parent
assert ida_nalt.retrieve_input_file_sha256().hex()=='7d0c1433bd672229b9f0c46ec110d9175afc62f2068a163a4c15ebd6ca1faee5'
for row in json.loads((root/'analysis/initial/evidence/vb6-extra-types.json').read_text()):
 t=ida_typeinf.tinfo_t();decl=row['declaration'].replace('*)','*helper)')+';'
 assert ida_typeinf.parse_decl(t,None,decl,ida_typeinf.PT_SIL)
 assert ida_typeinf.apply_tinfo(int(row['address'],16),t,ida_typeinf.TINFO_DEFINITE)
 assert ida_frame.set_purged(int(row['address'],16),row['purged'],True)
rows=json.loads((root/'analysis/initial/evidence/vb6-function-boundaries.json').read_text())['functions']
objects={int(r['function'],16):r for r in json.loads((root/'analysis/initial/evidence/vb6-all-object-prologues.json').read_text())}
starts=[int(r['function'],16) for r in rows]
removed=[]
# Preflight the complete map before changing any existing function definitions.
for row in rows:
 s,e=int(row['function'],16),int(row['end'],16)
 assert hashlib.sha256(ida_bytes.get_bytes(s,e-s)).hexdigest()==row['body_sha256']
 if s in objects:
  assert row['purged']>=4 and row['purged']%4==0
  raw=ida_bytes.get_bytes(e-25,3)
  assert raw[0]==0xff and 0x50<=raw[1]<=0x57 and raw[2]==8,(hex(s),raw.hex())
for s in idautils.Functions(0x4aee50):
 index=bisect.bisect_right(starts,s)-1
 if index<0 or s==starts[index] or s>=int(rows[index]['end'],16):continue
 f=ida_funcs.get_func(s);name=ida_funcs.get_func_name(s)
 assert name==f'sub_{s:X}' or name.startswith('nullsub_'),(hex(s),name)
 removed.append(dict(function=hex(s),end=hex(f.end_ea),name=name,parent=hex(starts[index]),
                     references=[dict(from_ea=hex(x.frm),type=x.type) for x in idautils.XrefsTo(s)]))
for row in removed:assert ida_funcs.del_func(int(row['function'],16))
changes=[]
for row in rows:
 s,e=int(row['function'],16),int(row['end'],16);f=ida_funcs.get_func(s)
 old_end=f.end_ea if f else None
 if f:
  assert f.start_ea==s,(hex(s),hex(f.start_ea))
  if f.end_ea!=e:assert ida_funcs.set_func_end(s,e)
 else:
  assert ida_ua.create_insn(s)>0 or ida_bytes.is_code(ida_bytes.get_flags(s))
  assert ida_funcs.add_func(s,e)
  f=ida_funcs.get_func(s)
 assert ida_frame.set_purged(s,row['purged'],True)
 if old_end!=e:changes.append(dict(function=hex(s),old_end=hex(old_end) if old_end else None,end=hex(e)))
 f.flags &= ~(ida_funcs.FUNC_SP_READY|ida_funcs.FUNC_PROLOG_OK)
 assert ida_funcs.update_func(f)
 ida_funcs.reanalyze_function(f)
(out/'map-progress.json').write_text(json.dumps(dict(stage='boundaries_applied',functions=len(rows),removed=len(removed)))+'\n')
method=ida_typeinf.tinfo_t()
assert ida_typeinf.parse_decl(method,None,'unsigned int (__stdcall *method)(void *this_object);',ida_typeinf.PT_SIL)
calls=[]
for row in rows:
 s,e=int(row['function'],16),int(row['end'],16);f=ida_funcs.get_func(s)
 if s in objects:
  obj=objects[s];proof=bytes.fromhex(obj['proof_bytes'])
  assert ida_bytes.get_bytes(s,len(proof))==proof
  declaration=f'int __stdcall sub_{s:X}(void *this_object'+''.join(f', unsigned int raw_slot_{i}' for i in range(1,row['purged']//4))+');'
  t=ida_typeinf.tinfo_t();assert ida_typeinf.parse_decl(t,None,declaration,ida_typeinf.PT_SIL)
  assert ida_typeinf.apply_tinfo(s,t,ida_typeinf.TINFO_DEFINITE)
  assert ida_frame.set_purged(s,row['purged'],True)
  for ea,kind in [(int(obj['call'],16),'AddRef'),(e-25,'Release')]:
   assert ida_ua.create_insn(ea)>0 or ida_bytes.is_code(ida_bytes.get_flags(ea))
   assert ida_nalt.set_op_tinfo(ea,0,method)
   assert ida_frame.add_user_stkpnt(ea+3,4)
   calls.append(dict(function=hex(s),call=hex(ea),expected_cleanup=4,kind=kind))
 if 'stack_probe' in row:
  p=row['stack_probe'];ea=int(p['call'],16);raw=bytes.fromhex(p['bytes'])
  assert ida_bytes.get_bytes(ea-5,len(raw))==raw
  assert ida_frame.add_user_stkpnt(ea+5,-p['allocation'])
  calls.append(dict(function=hex(s),call=hex(ea),expected_cleanup=-p['allocation'],kind='stack_probe'))
 f.flags &= ~(ida_funcs.FUNC_SP_READY|ida_funcs.FUNC_PROLOG_OK)
 assert ida_funcs.update_func(f);ida_funcs.reanalyze_function(f)
(out/'map-progress.json').write_text(json.dumps(dict(stage='reanalysis',functions=len(rows),calls=len(calls)))+'\n')
ida_auto.auto_wait()
(out/'map-repairs.json').write_text(json.dumps(dict(functions=len(rows),object_functions=len(objects),boundaries=changes,removed_interior_definitions=removed,calls=calls),indent=2)+'\n')
ida_loader.save_database(ida_loader.get_path(ida_loader.PATH_TYPE_IDB),0)
ida_pro.qexit(0)
