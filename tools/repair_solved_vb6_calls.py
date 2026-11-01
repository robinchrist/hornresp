"""Apply byte-checked, uniquely solved object-call ABIs; recheck affected code."""
import hashlib,json,time
from pathlib import Path
import ida_auto,ida_bytes,ida_frame,ida_funcs,ida_hexrays,ida_loader,ida_nalt
import ida_pro,ida_typeinf,ida_ua,ida_name,idautils,idc
root=Path(__file__).resolve().parents[1]
out=Path(ida_loader.get_path(ida_loader.PATH_TYPE_IDB)).parent
assert ida_nalt.retrieve_input_file_sha256().hex()=='7d0c1433bd672229b9f0c46ec110d9175afc62f2068a163a4c15ebd6ca1faee5'
bounds={int(r['function'],16):r for r in json.loads((root/'analysis/initial/evidence/vb6-function-boundaries.json').read_text())['functions']}
extra=json.loads((root/'analysis/initial/evidence/vb6-extra-procedures.json').read_text())
assert all(not r['unsupported'] and r['purged'] is not None for r in extra)
bounds.update({int(r['function'],16):r for r in extra})
for row in extra:
 start,end=int(row['function'],16),int(row['end'],16)
 assert hashlib.sha256(ida_bytes.get_bytes(start,end-start)).hexdigest()==row['body_sha256']
 f=ida_funcs.get_func(start)
 if not f:
  assert ida_ua.create_insn(start)>0 or ida_bytes.is_code(ida_bytes.get_flags(start))
  assert ida_funcs.add_func(start,end)
 else:
  assert f.start_ea==start and not [ea for ea in idautils.Functions(start+1,end) if ea!=start]
  if f.end_ea!=end:assert ida_funcs.set_func_end(start,end)
objects=json.loads((out/'stack-solver-calls.json').read_text())
helpers=json.loads((out/'stack-solver-helper-calls.json').read_text())
for obj in json.loads((root/'analysis/initial/evidence/vb6-all-object-prologues.json').read_text()):
 start=int(obj['function'],16);end=int(bounds[start]['end'],16)
 proof=bytes.fromhex(obj['proof_bytes'])
 assert ida_bytes.get_bytes(start,len(proof))==proof
 for ea,slot in [(int(obj['call'],16),4),(end-25,8)]:
  raw=ida_bytes.get_bytes(ea,3)
  assert raw[0]==0xff and 0x50<=raw[1]<=0x57 and raw[2]==slot
  objects.append(dict(function=hex(start),call=hex(ea),instruction=raw.hex(),expected_cleanup=4,kind='AddRef' if slot==4 else 'Release'))
changed=set();abi_repairs=[]
# Preserve correct stack prototypes and return types; remove invented register arguments.
for start,row in bounds.items():
 old=ida_typeinf.tinfo_t();old_data=ida_typeinf.func_type_data_t()
 has_old=ida_nalt.get_tinfo(old,start) and old.get_func_details(old_data)
 size=sum((arg.type.get_size()+3)//4*4 for arg in old_data) if has_old else -1
 if has_old and '__stdcall' in str(old) and size==row['purged']:
  continue
 assert row['purged']%4==0
 t=ida_typeinf.tinfo_t()
 args=', '.join(f'unsigned int raw_slot_{j}' for j in range(row['purged']//4)) or 'void'
 assert ida_typeinf.parse_decl(t,None,f'unsigned int __stdcall sub_{start:X}({args});',ida_typeinf.PT_SIL)
 if has_old:
  data=ida_typeinf.func_type_data_t();assert t.get_func_details(data)
  data.rettype=old_data.rettype;data.retloc=ida_typeinf.argloc_t()
  assert t.create_func(data)
 assert ida_typeinf.apply_tinfo(start,t,ida_typeinf.TINFO_DEFINITE)
 assert ida_frame.set_purged(start,row['purged'],True)
 abi_repairs.append(dict(function=hex(start),before=str(old),after=str(t),native_ret_cleanup=row['purged']))
 changed.add(start)
 for ea in idautils.CodeRefsTo(start,False):
  f=ida_funcs.get_func(ea)
  if f and f.start_ea in bounds:changed.add(f.start_ea)
(out/'solver-function-abis.json').write_text(json.dumps(abi_repairs,indent=2)+'\n')
specific=[]
for row in json.loads((root/'analysis/initial/evidence/vb6-native-prototypes.json').read_text()):
 start=int(row['function'],16);assert bounds[start]['body_sha256']==row['body_sha256']
 t=ida_typeinf.tinfo_t();assert ida_typeinf.parse_decl(t,None,row['declaration'],ida_typeinf.PT_SIL)
 old=ida_typeinf.tinfo_t()
 if ida_nalt.get_tinfo(old,start) and str(old)==str(t):continue
 assert ida_typeinf.apply_tinfo(start,t,ida_typeinf.TINFO_DEFINITE)
 specific.append(dict(row,before=str(old)));changed.add(start)
 for ea in idautils.CodeRefsTo(start,False):
  f=ida_funcs.get_func(ea)
  if f and f.start_ea in bounds:changed.add(f.start_ea)
(out/'specific-prototypes.json').write_text(json.dumps(specific,indent=2)+'\n')
extra=json.loads((root/'analysis/initial/evidence/vb6-extra-types.json').read_text())
additional_calls=[]
for row in extra:
 t=ida_typeinf.tinfo_t()
 assert ida_typeinf.parse_decl(t,None,row['declaration'].replace('*)','*helper)')+';',ida_typeinf.PT_SIL)
 old=ida_typeinf.tinfo_t();different=not ida_nalt.get_tinfo(old,int(row['address'],16)) or str(old)!=str(t)
 if different:
  assert ida_typeinf.apply_tinfo(int(row['address'],16),t,ida_typeinf.TINFO_DEFINITE)
  assert ida_frame.set_purged(int(row['address'],16),row['purged'],True)
 # Native x87 callers use direct jump thunks as well as the import pointer.
 for alias in idautils.DataRefsTo(int(row['address'],16)):
  if ida_bytes.get_bytes(alias,6)!=b'\xff\x25'+int(row['address'],16).to_bytes(4,'little'):continue
  function_type=t.get_pointed_object();prior=ida_typeinf.tinfo_t()
  alias_changed=not ida_nalt.get_tinfo(prior,alias) or str(prior)!=str(function_type)
  if alias_changed:
   assert ida_typeinf.apply_tinfo(alias,function_type,ida_typeinf.TINFO_DEFINITE)
   assert ida_frame.set_purged(alias,row['purged'],True)
  for call in idautils.CodeRefsTo(alias,False):
   f=ida_funcs.get_func(call);i=ida_ua.insn_t()
   if not f or f.start_ea not in bounds or not ida_ua.decode_insn(i,call) or i.get_canon_mnem()!='call':continue
   before=ida_frame.get_spd(f,call+i.size)-ida_frame.get_spd(f,call)
   previous=ida_typeinf.tinfo_t();same=ida_nalt.get_op_tinfo(previous,call,0) and str(previous)==str(t)
   if alias_changed or before!=row['purged'] or not same:changed.add(f.start_ea)
   if not same:assert ida_nalt.set_op_tinfo(call,0,t)
   if before!=row['purged']:assert ida_frame.add_user_stkpnt(call+i.size,row['purged'])
   additional_calls.append(dict(function=hex(f.start_ea),call=hex(call),expected_cleanup=row['purged'],kind='runtime_thunk',target=hex(alias)))
 if not different:continue
 for xref in idautils.XrefsTo(int(row['address'],16)):
  f=ida_funcs.get_func(xref.frm)
  if f and f.start_ea in bounds:changed.add(f.start_ea)
(out/'solver-extra-types.json').write_text(json.dumps(extra,indent=2)+'\n')
api_repairs=[]
for row in json.loads((root/'analysis/initial/evidence/vb6-api-thunks.json').read_text()):
 ea=int(row['function'],16);raw=bytes.fromhex(row['instruction'])
 assert ida_bytes.get_bytes(ea,len(raw))==raw
 assert ida_bytes.get_bytes(int(row['descriptor'],16),24)==bytes.fromhex(row['descriptor_bytes'])
 t=ida_typeinf.tinfo_t();assert ida_typeinf.parse_decl(t,None,row['declaration'],ida_typeinf.PT_SIL)
 old=ida_typeinf.tinfo_t();different=not ida_nalt.get_tinfo(old,ea) or str(old)!=str(t)
 if different:
  assert ida_typeinf.apply_tinfo(ea,t,ida_typeinf.TINFO_DEFINITE)
  assert ida_frame.set_purged(ea,row['expected_cleanup'],True)
 if ida_funcs.get_func_name(ea)==f'sub_{ea:X}':
  assert ida_name.set_name(ea,'api_'+row['name'],ida_name.SN_CHECK)
 pointer=ida_typeinf.tinfo_t();assert pointer.create_ptr(t)
 cached=ida_typeinf.tinfo_t()
 if not ida_nalt.get_tinfo(cached,int(row['cache'],16)) or str(cached)!=str(pointer):
  assert ida_typeinf.apply_tinfo(int(row['cache'],16),pointer,ida_typeinf.TINFO_DEFINITE)
 for call in idautils.CodeRefsTo(ea,False):
  f=ida_funcs.get_func(call);i=ida_ua.insn_t()
  if not f or f.start_ea not in bounds or not ida_ua.decode_insn(i,call) or i.get_canon_mnem()!='call':continue
  before=ida_frame.get_spd(f,call+i.size)-ida_frame.get_spd(f,call)
  previous=ida_typeinf.tinfo_t();same=ida_nalt.get_op_tinfo(previous,call,0) and str(previous)==str(pointer)
  if different or before!=row['expected_cleanup'] or not same:changed.add(f.start_ea)
  if not same:assert ida_nalt.set_op_tinfo(call,0,pointer)
  if before!=row['expected_cleanup']:assert ida_frame.add_user_stkpnt(call+i.size,row['expected_cleanup'])
  additional_calls.append(dict(function=hex(f.start_ea),call=hex(call),expected_cleanup=row['expected_cleanup'],kind='dll_thunk',target=hex(ea)))
 api_repairs.append(dict(row,before=str(old)))
(out/'api-repairs.json').write_text(json.dumps(api_repairs,indent=2)+'\n')
extra_path=out/'extra-call-repairs.json'
prior=json.loads(extra_path.read_text()) if extra_path.exists() else []
by_call={r['call']:r for r in prior}
for row in additional_calls:
 assert row['call'] not in by_call or by_call[row['call']]['expected_cleanup']==row['expected_cleanup']
 by_call[row['call']]=row
extra_path.write_text(json.dumps(list(by_call.values()),indent=2)+'\n')
# Check all function bodies once before applying any call-site type.
for start in {int(r['function'],16) for r in objects+helpers}:
 row=bounds[start];end=int(row['end'],16)
 assert hashlib.sha256(ida_bytes.get_bytes(start,end-start)).hexdigest()==row['body_sha256']
repairs=[]
for row in objects+helpers:
 ea=int(row['call'],16);raw=bytes.fromhex(row['instruction'])
 assert ida_bytes.get_bytes(ea,len(raw))==raw
 f=ida_funcs.get_func(ea);assert f and f.start_ea==int(row['function'],16)
 delta=row['expected_cleanup'];old=ida_frame.get_spd(f,ea+len(raw))-ida_frame.get_spd(f,ea)
 t=ida_typeinf.tinfo_t()
 if 'helper' in row:
  assert ida_nalt.get_tinfo(t,int(row['helper'],16))
 else:
  assert delta>=4 and delta%4==0
  declaration='unsigned int (__stdcall *method)(void *this_object'+''.join(f', unsigned int raw_slot_{j}' for j in range(1,delta//4))+');'
  assert ida_typeinf.parse_decl(t,None,declaration,ida_typeinf.PT_SIL)
 previous=ida_typeinf.tinfo_t()
 has_operand_type=ida_nalt.get_op_tinfo(previous,ea,0)
 same=has_operand_type and str(previous)==str(t)
 if 'helper' in row:
  instruction=ida_ua.insn_t();assert ida_ua.decode_insn(instruction,ea)
  if not has_operand_type and instruction.Op1.type==ida_ua.o_mem and instruction.Op1.addr==int(row['helper'],16):
   same=True
 if old!=delta or not same:
  changed.add(f.start_ea)
  assert ida_nalt.set_op_tinfo(ea,0,t)
  assert ida_frame.add_user_stkpnt(ea+len(raw),delta)
  repairs.append(dict(row,before_cleanup=old,type_changed=not same))
(out/'solver-repairs.json').write_text(json.dumps(repairs,indent=2)+'\n')
for start in changed:
 f=ida_funcs.get_func(start);f.flags &= ~(ida_funcs.FUNC_SP_READY|ida_funcs.FUNC_PROLOG_OK)
 assert ida_funcs.update_func(f);ida_funcs.reanalyze_function(f)
(out/'solver-progress.json').write_text(json.dumps(dict(stage='reanalysis',functions=len(changed),calls=len(repairs)))+'\n')
ida_auto.auto_wait()
for row in objects+helpers:
 ea=int(row['call'],16);f=ida_funcs.get_func(ea);size=len(bytes.fromhex(row['instruction']))
 assert ida_frame.get_spd(f,ea+size)-ida_frame.get_spd(f,ea)==row['expected_cleanup'],hex(ea)
ida_loader.save_database(ida_loader.get_path(ida_loader.PATH_TYPE_IDB),0)
if '--repair-only' in idc.ARGV:
 (out/'solver-progress.json').write_text(json.dumps(dict(stage='repaired_pending_fresh_decompilation',functions=len(changed),calls=len(repairs)))+'\n')
 ida_pro.qexit(0)
assert ida_hexrays.init_hexrays_plugin();assert ida_hexrays.change_hexrays_config('MAX_FUNCSIZE=256')
if (out/'full-results.json').exists():previous=json.loads((out/'full-results.json').read_text())
elif (out/'resume-results.json').exists():previous=json.loads((out/'resume-results.json').read_text())
else:previous=[json.loads(line) for line in (out/'baseline-results.jsonl').read_text().splitlines()]
changed.update(set(bounds)-{int(r['function'],16) for r in previous})
changed.update(int(r['function'],16) for r in previous if not r.get('decompiled') or any(w['id'] in [12,38] for w in r.get('warnings',[])))
results=[]
with (out/'solver-results.jsonl').open('w') as journal:
 for start in sorted(changed,key=lambda s:int(bounds[s]['end'],16)-s):
  (out/'solver-progress.json').write_text(json.dumps(dict(stage='decompile',current=hex(start),completed=len(results),total=len(changed),started_at=time.time()))+'\n')
  ida_hexrays.mark_cfunc_dirty(start);failure=ida_hexrays.hexrays_failure_t();r={'function':hex(start)}
  try:
   code=ida_hexrays.decompile(start,failure);assert code is not None,failure.desc()
   (out/f'{start:08x}.c').write_text(str(code)+'\n')
   r.update(decompiled=True,warnings=[dict(address=hex(w.ea),id=w.id,text=w.text) for w in code.get_warnings()])
  except Exception as error:r.update(decompiled=False,error=str(error) or failure.desc(),error_address=hex(failure.errea))
  results.append(r);journal.write(json.dumps(r)+'\n');journal.flush()
(out/'solver-results.json').write_text(json.dumps(results,indent=2)+'\n')
latest={r['function']:r for r in previous}
latest.update({r['function']:r for r in results})
assert {int(s,16) for s in latest}==set(bounds)
(out/'full-results.json').write_text(json.dumps(list(latest.values()),indent=2)+'\n')
(out/'solver-progress.json').write_text(json.dumps(dict(stage='finished',completed=len(results),total=len(changed)))+'\n')
ida_loader.save_database(ida_loader.get_path(ida_loader.PATH_TYPE_IDB),0)
ida_pro.qexit(0 if all(r.get('decompiled') and not any(w['id'] in [12,38] for w in r.get('warnings',[])) for r in latest.values()) else 2)
