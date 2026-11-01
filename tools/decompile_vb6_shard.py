"""Fresh decompilation of an explicit address list in an isolated DB copy."""
import hashlib,json,time
from pathlib import Path
import ida_hexrays,ida_loader,ida_nalt,ida_pro

out=Path(ida_loader.get_path(ida_loader.PATH_TYPE_IDB)).parent
assert ida_nalt.retrieve_input_file_sha256().hex()=='7d0c1433bd672229b9f0c46ec110d9175afc62f2068a163a4c15ebd6ca1faee5'
manifest=json.loads((out/'targets.json').read_text())
assert hashlib.sha256(Path(ida_loader.get_path(ida_loader.PATH_TYPE_IDB)).read_bytes()).hexdigest()==manifest['database_sha256']
assert len(manifest['functions'])==len(set(manifest['functions']))
assert ida_hexrays.init_hexrays_plugin()
assert ida_hexrays.change_hexrays_config('MAX_FUNCSIZE=256')
results=[]
with (out/'results.jsonl').open('x') as journal:
 for address in manifest['functions']:
  start=int(address,16)
  (out/'progress.json').write_text(json.dumps(dict(current=address,completed=len(results),total=len(manifest['functions']),started_at=time.time()))+'\n')
  ida_hexrays.mark_cfunc_dirty(start);failure=ida_hexrays.hexrays_failure_t();row=dict(function=address)
  try:
   code=ida_hexrays.decompile(start,failure);assert code is not None,failure.desc()
   (out/f'{start:08x}.c').write_text(str(code)+'\n')
   row.update(decompiled=True,warnings=[dict(address=hex(w.ea),id=w.id,text=w.text) for w in code.get_warnings()])
  except Exception as error:row.update(decompiled=False,error=str(error) or failure.desc(),error_address=hex(failure.errea))
  results.append(row);journal.write(json.dumps(row)+'\n');journal.flush()
(out/'results.json').write_text(json.dumps(results,indent=2)+'\n')
(out/'progress.json').write_text(json.dumps(dict(stage='finished',completed=len(results),total=len(manifest['functions'])))+'\n')
# Only open copies: IDA can rewrite its container on exit without an explicit save.
ida_pro.qexit(0 if all(r.get('decompiled') and not any(w['id'] in (12,38) for w in r.get('warnings',[])) for r in results) else 2)
