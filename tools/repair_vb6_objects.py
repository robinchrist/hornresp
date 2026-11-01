"""Repair exact VB6 object prologues/epilogues, then decompile every affected function.

Run after repair_vb6_analysis.py and repair_com_calls.py on an isolated snapshot.
Only analysis metadata changes; bytes and ambiguous shared entry points are preserved.
"""
import json
from pathlib import Path
import ida_auto, ida_bytes, ida_frame, ida_funcs, ida_hexrays, ida_loader
import ida_nalt, ida_pro, ida_typeinf, idc

root = Path(__file__).resolve().parents[1]
out = Path(ida_loader.get_path(ida_loader.PATH_TYPE_IDB)).parent
assert ida_nalt.retrieve_input_file_sha256().hex() == '7d0c1433bd672229b9f0c46ec110d9175afc62f2068a163a4c15ebd6ca1faee5'
audit = json.loads((root/'analysis/vb6-boundaries/global-abi-audit.json').read_text())
alternate='--alternate-only' in idc.ARGV
prefix='alternate' if alternate else 'object'
if alternate:
 audit={'addref_calls':json.loads((root/'analysis/initial/evidence/vb6-alternate-prologues.json').read_text()),'split_epilogues':[]}
repairs = {'boundaries': [], 'shared_tails_preserved': [], 'signatures': [], 'calls': []}
for row in audit['split_epilogues']:
 start, old_end, new_end = (int(row[k],16) for k in ['function','old_end','new_end'])
 if any(not start <= int(x['from_ea'],16) < old_end for x in row['incoming']):
  repairs['shared_tails_preserved'].append(row)
  continue
 f=ida_funcs.get_func(start)
 assert f and f.start_ea==start
 assert ida_bytes.get_bytes(old_end,new_end-old_end).hex()==row['tail_bytes']
 if f.end_ea==old_end:
  tail=ida_funcs.get_func(old_end)
  assert tail and tail.start_ea==old_end and tail.end_ea==new_end
  assert ida_funcs.get_func_name(old_end)==f'sub_{old_end:X}'
  assert ida_funcs.del_func(old_end)
  assert ida_funcs.set_func_end(start,new_end)
 else:
  assert f.end_ea==new_end
 assert ida_frame.set_purged(start,row['purged'],True)
 repairs['boundaries'].append(row)

call_type=ida_typeinf.tinfo_t()
assert ida_typeinf.parse_decl(call_type,None,'unsigned int (__stdcall *method)(void *this_object);',ida_typeinf.PT_SIL)
def repair_call(ea,kind):
 f=ida_funcs.get_func(ea)
 before=ida_frame.get_spd(f,ea+3)-ida_frame.get_spd(f,ea)
 assert ida_nalt.set_op_tinfo(ea,0,call_type)
 assert ida_frame.add_user_stkpnt(ea+3,4)
 repairs['calls'].append(dict(function=hex(f.start_ea),call=hex(ea),kind=kind,before_cleanup=before,expected_cleanup=4))

targets=set()
for row in audit['addref_calls']:
 start,ea=int(row['function'],16),int(row['call'],16)
 if 'proof_bytes' in row:
  assert ida_bytes.get_bytes(start,len(bytes.fromhex(row['proof_bytes']))).hex()==row['proof_bytes']
 else:
  assert ida_bytes.get_bytes(ea-6,9).hex()==row['bytes']
 f=ida_funcs.get_func(start)
 assert f and f.start_ea==start
 targets.add(start)
 repair_call(ea,'IUnknown::AddRef')
 raw=ida_bytes.get_bytes(f.end_ea-31,31)
 if (raw and raw.startswith(bytes.fromhex('8b4508508b'))
     and raw[7:9] in [bytes.fromhex('5108'),bytes.fromhex('5208')]
     and raw[9:29]==bytes.fromhex('8b45fc8b4dec5f5e64890d000000005b8be55dc2')):
  purged=int.from_bytes(raw[-2:],'little')
  assert purged>0 and purged%4==0 and purged<=64
  # Opaque stack slots preserve the proven ABI; argument semantics are not yet known.
  declaration=f'int __stdcall sub_{start:X}(void *this_object'+''.join(f', unsigned int raw_slot_{i}' for i in range(1,purged//4))+');'
  t=ida_typeinf.tinfo_t()
  assert ida_typeinf.parse_decl(t,None,declaration,ida_typeinf.PT_SIL)
  assert ida_typeinf.apply_tinfo(start,t,ida_typeinf.TINFO_DEFINITE)
  assert ida_frame.set_purged(start,purged,True)
  repairs['signatures'].append(dict(function=hex(start),purged=purged,declaration=declaration))
  repair_call(f.end_ea-25,'IUnknown::Release')
 f.flags &= ~(ida_funcs.FUNC_SP_READY | ida_funcs.FUNC_PROLOG_OK)
 assert ida_funcs.update_func(f)
 ida_funcs.reanalyze_function(f)
ida_auto.auto_wait()
for row in repairs['calls']:
 ea=int(row['call'],16);f=ida_funcs.get_func(ea)
 row['after_cleanup']=ida_frame.get_spd(f,ea+3)-ida_frame.get_spd(f,ea)
 assert row['after_cleanup']==4,row
(out/f'{prefix}-repairs.json').write_text(json.dumps(repairs,indent=2)+'\n')
ida_loader.save_database(ida_loader.get_path(ida_loader.PATH_TYPE_IDB),0)
assert ida_hexrays.init_hexrays_plugin()
# shortcut: functions above 64 KiB retain explicit size failures; validate them separately.
assert ida_hexrays.change_hexrays_config('MAX_FUNCSIZE=64')
results=[]
for start in sorted(targets,key=lambda ea:ida_funcs.get_func(ea).end_ea-ea):
 ida_hexrays.mark_cfunc_dirty(start)
 fail=ida_hexrays.hexrays_failure_t()
 row={'function':hex(start),'size':ida_funcs.get_func(start).end_ea-start}
 try:
  code=ida_hexrays.decompile(start,fail)
  assert code is not None,fail.desc()
  text=str(code)
  (out/f'{start:08x}.c').write_text(text+'\n')
  row.update(decompiled=True,warnings=[dict(address=hex(w.ea),id=w.id,text=w.text) for w in code.get_warnings()],
             register_argument_inference='__user' in text.split('{',1)[0])
 except Exception as error:
  row.update(decompiled=False,error=str(error) or fail.desc(),error_address=hex(fail.errea))
 results.append(row)
 (out/f'{prefix}-results.json').write_text(json.dumps(results,indent=2)+'\n')
ida_loader.save_database(ida_loader.get_path(ida_loader.PATH_TYPE_IDB),0)
ida_pro.qexit(0 if all(r.get('decompiled') and not any(w['id'] in [12,38] for w in r.get('warnings',[])) for r in results) else 2)
