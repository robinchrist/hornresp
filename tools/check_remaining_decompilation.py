"""Decompile remaining identified native routines; retain every failure/warning."""
import json
from pathlib import Path
import ida_funcs,ida_hexrays,ida_loader,ida_pro,idautils
root=Path(__file__).resolve().parents[1]
out=Path(ida_loader.get_path(ida_loader.PATH_TYPE_IDB)).parent
checked=json.loads((root/'analysis/vb6-validated/validation.json').read_text())['functions']
known={int(r.get('function',r.get('address')),16) for r in checked}
# The alternate prologue and newly defined functions have their own running check.
known.update(int(r['function'],16) for r in json.loads((root/'analysis/initial/evidence/vb6-unoptimized-prologues.json').read_text()))
targets=[s for s in idautils.Functions(0x4aee50) if s not in known]
(out/'inventory.json').write_text(json.dumps([dict(function=hex(s),end=hex(ida_funcs.get_func(s).end_ea),size=ida_funcs.get_func(s).end_ea-s) for s in targets],indent=2)+'\n')
assert ida_hexrays.init_hexrays_plugin()
assert ida_hexrays.change_hexrays_config('MAX_FUNCSIZE=256')
results=[]
for start in sorted(targets,key=lambda s:ida_funcs.get_func(s).end_ea-s):
 (out/'progress.json').write_text(json.dumps(dict(current=hex(start),completed=len(results),total=len(targets)))+'\n')
 fail=ida_hexrays.hexrays_failure_t();r={'function':hex(start)}
 try:
  code=ida_hexrays.decompile(start,fail);assert code is not None,fail.desc();text=str(code)
  (out/f'{start:08x}.c').write_text(text+'\n')
  r.update(decompiled=True,warnings=[dict(address=hex(w.ea),id=w.id,text=w.text) for w in code.get_warnings()],register_argument_inference='__user' in text.split('{',1)[0])
 except Exception as error:r.update(decompiled=False,error=str(error) or fail.desc(),error_address=hex(fail.errea))
 results.append(r);(out/'results.json').write_text(json.dumps(results,indent=2)+'\n')
ida_pro.qexit(0 if all(r.get('decompiled') and not any(w['id'] in [12,38] for w in r.get('warnings',[])) for r in results) else 2)
