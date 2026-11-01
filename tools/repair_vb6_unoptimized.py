"""Restore the byte-verified alternate VB6 prologue and its true return epilogue."""
import json
from pathlib import Path
import ida_auto,ida_bytes,ida_frame,ida_funcs,ida_hexrays,ida_loader,ida_nalt
import ida_pro,ida_typeinf,ida_ua,idautils,idc
root=Path(__file__).resolve().parents[1]
out=Path(ida_loader.get_path(ida_loader.PATH_TYPE_IDB)).parent
assert ida_nalt.retrieve_input_file_sha256().hex()=='7d0c1433bd672229b9f0c46ec110d9175afc62f2068a163a4c15ebd6ca1faee5'
rows=json.loads((root/'analysis/initial/evidence/vb6-unoptimized-prologues.json').read_text())
method=ida_typeinf.tinfo_t()
assert ida_typeinf.parse_decl(method,None,'unsigned int (__stdcall *method)(void *this_object);',ida_typeinf.PT_SIL)
repairs=[]
for row in rows:
 start,end,tail=(int(row[k],16) for k in ['function','new_end','epilogue'])
 for address,raw in [(int(row['prologue_address'],16),row['prologue_bytes']),(tail,row['tail_bytes'])]:
  assert ida_bytes.get_bytes(address,len(bytes.fromhex(raw))).hex()==raw
 assert not [ea for ea in idautils.Functions(start+1,tail) if ea != start]
 ep=ida_funcs.get_func(tail)
 if ep and ep.start_ea==tail:
  assert ep.end_ea==end and ida_funcs.get_func_name(tail)==f'sub_{tail:X}'
  assert ida_funcs.del_func(tail)
 f=ida_funcs.get_func(start)
 created=f is None
 if created:
  assert ida_ua.create_insn(start)>0 or ida_bytes.is_code(ida_bytes.get_flags(start))
  assert ida_funcs.add_func(start,end)
  f=ida_funcs.get_func(start)
 else:
  assert f.start_ea==start and f.end_ea in [tail,end]
  if f.end_ea!=end:assert ida_funcs.set_func_end(start,end)
 declaration=f'int __stdcall sub_{start:X}(void *this_object'+''.join(f', unsigned int raw_slot_{i}' for i in range(1,row['purged']//4))+');'
 t=ida_typeinf.tinfo_t();assert ida_typeinf.parse_decl(t,None,declaration,ida_typeinf.PT_SIL)
 assert ida_typeinf.apply_tinfo(start,t,ida_typeinf.TINFO_DEFINITE)
 assert ida_frame.set_purged(start,row['purged'],True)
 calls=[]
 for ea in [int(row['call'],16),tail+9]:
  i=ida_ua.insn_t();assert ida_ua.decode_insn(i,ea) and i.get_canon_mnem()=='call' and i.size==3
  before=ida_frame.get_spd(f,ea+3)-ida_frame.get_spd(f,ea)
  assert ida_nalt.set_op_tinfo(ea,0,method)
  assert ida_frame.add_user_stkpnt(ea+3,4)
  calls.append(dict(address=hex(ea),before_cleanup=before,expected_cleanup=4))
 probe=int(row['stack_probe'],16);raw=bytes.fromhex(row['probe_bytes'])
 assert ida_bytes.get_bytes(probe-5,len(raw))==raw
 before=ida_frame.get_spd(f,probe+5)-ida_frame.get_spd(f,probe)
 # The bundled __vbaChkstk moves the return address and subtracts EAX bytes.
 assert ida_frame.add_user_stkpnt(probe+5,-row['stack_allocation'])
 f.flags &= ~(ida_funcs.FUNC_SP_READY|ida_funcs.FUNC_PROLOG_OK)
 assert ida_funcs.update_func(f);ida_funcs.reanalyze_function(f)
 repairs.append(dict(row,created_function=created,calls=calls,probe_previous_effect=before))
ida_auto.auto_wait()
(out/'unoptimized-repairs.json').write_text(json.dumps(repairs,indent=2)+'\n')
ida_loader.save_database(ida_loader.get_path(ida_loader.PATH_TYPE_IDB),0)
if '--metadata-only' in idc.ARGV:ida_pro.qexit(0)
assert ida_hexrays.init_hexrays_plugin()
assert ida_hexrays.change_hexrays_config('MAX_FUNCSIZE=256')
targets={int(r['function'],16) for r in rows}|{0x8281f0,0x1042020,0x7ce7a0}
results=[]
for start in sorted(targets,key=lambda a:ida_funcs.get_func(a).end_ea-a):
 (out/'large-progress.json').write_text(json.dumps(dict(current=hex(start),completed=len(results),total=len(targets)))+'\n')
 ida_hexrays.mark_cfunc_dirty(start);failure=ida_hexrays.hexrays_failure_t();r={'function':hex(start)}
 try:
  code=ida_hexrays.decompile(start,failure);assert code is not None,failure.desc();text=str(code)
  (out/f'{start:08x}.c').write_text(text+'\n')
  r.update(decompiled=True,warnings=[dict(address=hex(w.ea),id=w.id,text=w.text) for w in code.get_warnings()],register_argument_inference='__user' in text.split('{',1)[0])
 except Exception as error:r.update(decompiled=False,error=str(error) or failure.desc(),error_address=hex(failure.errea))
 results.append(r);(out/'unoptimized-results.json').write_text(json.dumps(results,indent=2)+'\n')
ida_loader.save_database(ida_loader.get_path(ida_loader.PATH_TYPE_IDB),0)
ida_pro.qexit(0 if all(r.get('decompiled') and not any(w['id'] in [12,38] for w in r.get('warnings',[])) for r in results) else 2)
