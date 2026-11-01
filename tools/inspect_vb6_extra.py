"""Record IDA ownership around the separately verified frameless procedures."""
import json
from pathlib import Path
import ida_funcs,ida_loader,ida_pro,idautils
root=Path(__file__).resolve().parents[1];out=Path(ida_loader.get_path(ida_loader.PATH_TYPE_IDB)).parent
rows=[]
for r in json.loads((root/'analysis/initial/evidence/vb6-extra-procedures.json').read_text()):
 s,e=int(r['function'],16),int(r['end'],16);f=ida_funcs.get_func(s)
 rows.append(dict(r,owner=dict(start=hex(f.start_ea),end=hex(f.end_ea),name=ida_funcs.get_func_name(f.start_ea)) if f else None,
                  interior=[dict(start=hex(a),end=hex(ida_funcs.get_func(a).end_ea),name=ida_funcs.get_func_name(a)) for a in idautils.Functions(s+1,e) if a!=s]))
(out/'extra-boundary-audit.json').write_text(json.dumps(rows,indent=2)+'\n');ida_pro.qexit(0)
