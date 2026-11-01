"""Retrace and decompile all byte-verified VB6 procedures, retaining failures."""
import hashlib,json,time
from pathlib import Path
import ida_auto,ida_frame,ida_funcs,ida_hexrays,ida_loader,ida_nalt,ida_pro,ida_ua
root=Path(__file__).resolve().parents[1]
out=Path(ida_loader.get_path(ida_loader.PATH_TYPE_IDB)).parent
assert ida_nalt.retrieve_input_file_sha256().hex()=='7d0c1433bd672229b9f0c46ec110d9175afc62f2068a163a4c15ebd6ca1faee5'
rows=json.loads((root/'analysis/initial/evidence/vb6-function-boundaries.json').read_text())['functions']
known={}
for row in json.loads((root/'analysis/vb6-validated/com-repairs.json').read_text()):known[int(row['call'],16)]=4
for row in json.loads((out/'map-repairs.json').read_text())['calls']:known[int(row['call'],16)]=row['expected_cleanup']
for row in json.loads((out/'helper-call-audit.json').read_text()):known[int(row['call'],16)]=row['expected_cleanup']
by_function={}
for ea,delta in known.items():
 f=ida_funcs.get_func(ea)
 assert f is not None,hex(ea)
 by_function.setdefault(f.start_ea,[]).append((ea,delta))
receipts=[]
(out/'full-progress.json').write_text(json.dumps(dict(stage='retrace',completed=0,total=len(rows)))+'\n')
for row in rows:
 start,end=int(row['function'],16),int(row['end'],16);f=ida_funcs.get_func(start)
 assert f and f.start_ea==start and f.end_ea==end
 points=ida_frame.stkpnts_t();assert ida_frame.get_func_stkpnts(points,start)
 previous=[(p.ea,p.spd) for p in points]
 receipts.append(dict(function=hex(start),previous_points=len(previous),
                      previous_points_sha256=hashlib.sha256(json.dumps(previous).encode()).hexdigest(),
                      proven_calls=len(by_function.get(start,[]))))
 for ea,_ in previous:assert ida_frame.del_func_stkpnt(start,ea)
 for ea,delta in by_function.get(start,[]):
  i=ida_ua.insn_t();assert ida_ua.decode_insn(i,ea)
  assert ida_frame.add_user_stkpnt(ea+i.size,delta)
 assert ida_frame.set_purged(start,row['purged'],True)
 f.flags &= ~(ida_funcs.FUNC_SP_READY|ida_funcs.FUNC_PROLOG_OK)
 assert ida_funcs.update_func(f);ida_funcs.reanalyze_function(f)
(out/'full-progress.json').write_text(json.dumps(dict(stage='stack_reanalysis',completed=len(receipts),total=len(rows)))+'\n')
ida_auto.auto_wait()
# Check every retained call fact after reanalysis, before using pseudocode.
for ea,delta in known.items():
 f=ida_funcs.get_func(ea);i=ida_ua.insn_t();assert ida_ua.decode_insn(i,ea)
 actual=ida_frame.get_spd(f,ea+i.size)-ida_frame.get_spd(f,ea)
 assert actual==delta,(hex(ea),actual,delta)
(out/'full-retrace.json').write_text(json.dumps(receipts,indent=2)+'\n')
ida_loader.save_database(ida_loader.get_path(ida_loader.PATH_TYPE_IDB),0)
assert ida_hexrays.init_hexrays_plugin()
assert ida_hexrays.change_hexrays_config('MAX_FUNCSIZE=256')
results=[]
with (out/'full-results.jsonl').open('w') as journal:
 for row in sorted(rows,key=lambda r:int(r['end'],16)-int(r['function'],16)):
  start=int(row['function'],16)
  (out/'full-progress.json').write_text(json.dumps(dict(stage='decompile',current=hex(start),completed=len(results),total=len(rows),started_at=time.time()))+'\n')
  ida_hexrays.mark_cfunc_dirty(start);failure=ida_hexrays.hexrays_failure_t();r={'function':hex(start)}
  try:
   code=ida_hexrays.decompile(start,failure);assert code is not None,failure.desc();text=str(code)
   (out/f'{start:08x}.c').write_text(text+'\n')
   r.update(decompiled=True,warnings=[dict(address=hex(w.ea),id=w.id,text=w.text) for w in code.get_warnings()],register_argument_inference='__user' in text.split('{',1)[0])
  except Exception as error:r.update(decompiled=False,error=str(error) or failure.desc(),error_address=hex(failure.errea))
  results.append(r);journal.write(json.dumps(r)+'\n');journal.flush()
(out/'full-results.json').write_text(json.dumps(results,indent=2)+'\n')
(out/'full-progress.json').write_text(json.dumps(dict(stage='finished',completed=len(results),total=len(rows)))+'\n')
ida_loader.save_database(ida_loader.get_path(ida_loader.PATH_TYPE_IDB),0)
ida_pro.qexit(0 if all(r.get('decompiled') and not any(w['id'] in [12,38] for w in r.get('warnings',[])) for r in results) else 2)
