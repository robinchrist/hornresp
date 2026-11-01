"""Rebuild stale stack points in an isolated copy, retaining proven call effects."""
import json
from pathlib import Path
import ida_auto,ida_frame,ida_funcs,ida_hexrays,ida_loader,ida_pro,ida_ua,idc
root=Path(__file__).resolve().parents[1]
out=Path(ida_loader.get_path(ida_loader.PATH_TYPE_IDB)).parent
known={}
for folder,name in [('vb6-objects','object-repairs'),('vb6-validated','com-repairs')]:
 data=json.loads((root/'analysis'/folder/(name+'.json')).read_text())
 rows=data['calls'] if isinstance(data,dict) else data
 for r in rows:known[int(r['call'],16)]=4
for row in json.loads((root/'analysis/vb6-validated/helper-call-audit.json').read_text()):known[int(row['call'],16)]=row['expected_cleanup']
targets=[int(x,0) for x in idc.ARGV[1:]]
receipts=[]
for start in targets:
 f=ida_funcs.get_func(start)
 points=ida_frame.stkpnts_t();assert ida_frame.get_func_stkpnts(points,start)
 saved=[dict(address=hex(p.ea),spd=p.spd) for p in points]
 for p in list(saved):assert ida_frame.del_func_stkpnt(start,int(p['address'],16))
 for ea,delta in known.items():
  if f.start_ea<=ea<f.end_ea:
   i=ida_ua.insn_t();assert ida_ua.decode_insn(i,ea)
   assert ida_frame.add_user_stkpnt(ea+i.size,delta)
 f.flags &= ~(ida_funcs.FUNC_SP_READY | ida_funcs.FUNC_PROLOG_OK)
 assert ida_funcs.update_func(f)
 ida_funcs.reanalyze_function(f)
 receipts.append(dict(function=hex(start),previous_points=saved))
ida_auto.auto_wait()
assert ida_hexrays.init_hexrays_plugin()
for row in receipts:
 start=int(row['function'],16);ida_hexrays.mark_cfunc_dirty(start)
 fail=ida_hexrays.hexrays_failure_t();code=ida_hexrays.decompile(start,fail)
 row.update(decompiled=bool(code),error=None if code else fail.desc())
 if code:
  (out/f'{start:08x}.c').write_text(str(code)+'\n')
  row['warnings']=[dict(address=hex(w.ea),id=w.id,text=w.text) for w in code.get_warnings()]
(out/'retrace-results.json').write_text(json.dumps(receipts,indent=2)+'\n')
ida_loader.save_database(ida_loader.get_path(ida_loader.PATH_TYPE_IDB),0)
ida_pro.qexit(0)
