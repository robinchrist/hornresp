"""Check boundaries, ABIs and call facts in a copy; IDA may rewrite it on exit."""
import hashlib,json
from pathlib import Path
import ida_bytes,ida_frame,ida_funcs,ida_loader,ida_nalt,ida_pro,ida_typeinf,ida_ua
root=Path(__file__).resolve().parents[1]
out=Path(ida_loader.get_path(ida_loader.PATH_TYPE_IDB)).parent
assert ida_nalt.retrieve_input_file_sha256().hex()=='7d0c1433bd672229b9f0c46ec110d9175afc62f2068a163a4c15ebd6ca1faee5'
bounds=json.loads((root/'analysis/initial/evidence/vb6-function-boundaries.json').read_text())['functions']
extra=json.loads((root/'analysis/initial/evidence/vb6-extra-procedures.json').read_text())
assert all(not r['unsupported'] and r['purged'] is not None for r in extra)
bounds.extend(extra)
known={};conflicts=[]
def retain(ea,delta):
 if ea in known and known[ea]!=delta:conflicts.append(dict(call=hex(ea),first=known[ea],second=delta))
 known[ea]=delta
for name in ['map-repairs.json','helper-call-audit.json','stack-solver-calls.json','stack-solver-helper-calls.json']:
 rows=json.loads((out/name).read_text())
 if isinstance(rows,dict):rows=rows['calls']
 for r in rows:retain(int(r['call'],16),r['expected_cleanup'])
for r in json.loads((root/'analysis/vb6-validated/com-repairs.json').read_text()):retain(int(r['call'],16),4)
ends={int(r['function'],16):int(r['end'],16) for r in bounds}
for r in json.loads((root/'analysis/initial/evidence/vb6-all-object-prologues.json').read_text()):
 retain(int(r['call'],16),4);retain(ends[int(r['function'],16)]-25,4)
# Later focused repairs are explicit facts, not inferred from decompiler output.
if (out/'extra-call-repairs.json').exists():
 for r in json.loads((out/'extra-call-repairs.json').read_text()):retain(int(r['call'],16),r['expected_cleanup'])
problems=[]
for r in bounds:
 start,end=int(r['function'],16),int(r['end'],16);f=ida_funcs.get_func(start)
 if not f or f.start_ea!=start or f.end_ea!=end:
  problems.append(dict(function=hex(start),reason='boundary'))
  continue
 if hashlib.sha256(ida_bytes.get_bytes(start,end-start)).hexdigest()!=r['body_sha256']:
  problems.append(dict(function=hex(start),reason='bytes_changed'))
 t=ida_typeinf.tinfo_t();d=ida_typeinf.func_type_data_t()
 if not ida_nalt.get_tinfo(t,start) or not t.get_func_details(d):
  problems.append(dict(function=hex(start),reason='missing_prototype'))
 elif '__stdcall' not in str(t) or sum((a.type.get_size()+3)//4*4 for a in d)!=r['purged']:
  problems.append(dict(function=hex(start),reason='native_abi',prototype=str(t),expected_cleanup=r['purged']))
for r in json.loads((root/'analysis/initial/evidence/vb6-native-prototypes.json').read_text()):
 ea=int(r['function'],16);actual=ida_typeinf.tinfo_t();expected=ida_typeinf.tinfo_t()
 assert ida_typeinf.parse_decl(expected,None,r['declaration'],ida_typeinf.PT_SIL)
 if not ida_nalt.get_tinfo(actual,ea) or str(actual)!=str(expected):problems.append(dict(function=hex(ea),reason='specific_prototype',expected=str(expected),actual=str(actual)))
runtime_types=json.loads((root/'analysis/initial/evidence/vb6-base-types.json').read_text())+json.loads((root/'analysis/initial/evidence/vb6-extra-types.json').read_text())
assert len(runtime_types)==91 and len({r['address'] for r in runtime_types})==91
for r in runtime_types:
 ea=int(r['address'],16);actual=ida_typeinf.tinfo_t();expected=ida_typeinf.tinfo_t()
 assert ida_typeinf.parse_decl(expected,None,r['declaration'].replace('*)','*helper)')+';',ida_typeinf.PT_SIL)
 if not ida_nalt.get_tinfo(actual,ea) or str(actual)!=str(expected):problems.append(dict(function=hex(ea),reason='runtime_prototype',expected=str(expected),actual=str(actual)))
for r in json.loads((root/'analysis/initial/evidence/vb6-api-thunks.json').read_text()):
 ea=int(r['function'],16);actual=ida_typeinf.tinfo_t();expected=ida_typeinf.tinfo_t()
 assert ida_typeinf.parse_decl(expected,None,r['declaration'],ida_typeinf.PT_SIL)
 if not ida_nalt.get_tinfo(actual,ea) or str(actual)!=str(expected):problems.append(dict(function=hex(ea),reason='dll_prototype',expected=str(expected),actual=str(actual)))
 if ida_bytes.get_bytes(ea,len(bytes.fromhex(r['instruction'])))!=bytes.fromhex(r['instruction']):problems.append(dict(function=hex(ea),reason='dll_thunk_bytes'))
for ea,expected in known.items():
 f=ida_funcs.get_func(ea);i=ida_ua.insn_t()
 if not f or not ida_ua.decode_insn(i,ea) or i.get_canon_mnem()!='call':
  problems.append(dict(call=hex(ea),reason='missing_call'));continue
 actual=ida_frame.get_spd(f,ea+i.size)-ida_frame.get_spd(f,ea)
 if actual!=expected:problems.append(dict(call=hex(ea),function=hex(f.start_ea),reason='stack_effect',expected=expected,actual=actual))
results=json.loads((out/'full-results.json').read_text())
observed={int(r['function'],16) for r in results}
failures=[dict(function=r['function'],error=r.get('error'),warnings=[w for w in r.get('warnings',[]) if w['id'] in [12,38]])
          for r in results if not r.get('decompiled') or any(w['id'] in [12,38] for w in r.get('warnings',[]))]
receipt=dict(functions=len(bounds),decompilation_results=len(results),complete_inventory=observed==set(ends),
             verified_call_facts=len(known),conflicts=conflicts,problems=problems,decompilation_failures=failures,
             database_sha256=hashlib.sha256(Path(ida_loader.get_path(ida_loader.PATH_TYPE_IDB)).read_bytes()).hexdigest(),
             scope='Static IDA analysis; does not validate all formulas or full application behavior')
receipt['passed']=receipt['complete_inventory'] and not conflicts and not problems and not failures
(out/'validation.json').write_text(json.dumps(receipt,indent=2)+'\n')
ida_pro.qexit(0 if receipt['passed'] else 2)
