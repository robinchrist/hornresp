"""Repair proven VB6 call stack effects in an isolated, preanalyzed IDB.

Use IDA -a -A -S with this script. The original executable is never patched.
"""

import json
from pathlib import Path

import ida_auto
import ida_bytes
import ida_frame
import ida_funcs
import ida_hexrays
import ida_loader
import ida_nalt
import ida_pro
import ida_typeinf
import ida_ua
import idautils


root = Path(__file__).resolve().parents[1]
output = Path(ida_loader.get_path(ida_loader.PATH_TYPE_IDB)).parent
output.mkdir(exist_ok=True)
assert ida_nalt.retrieve_input_file_sha256().hex() == '7d0c1433bd672229b9f0c46ec110d9175afc62f2068a163a4c15ebd6ca1faee5'
# Stack cleanup is verified against the bundled runtime, not inferred from callers.
cleanup = {int(address, 16): count for address, count in json.loads(
    (root / 'analysis/initial/evidence/vb6-stack-cleanup.json').read_text()).items()}
types = [[r['address'], r['declaration']] for r in json.loads(
    (root / 'analysis/initial/evidence/vb6-base-types.json').read_text())]
types += [[r['address'], r['declaration']] for r in json.loads(
    (root / 'analysis/initial/evidence/vb6-extra-types.json').read_text())]
for address, declaration in types:
    tif = ida_typeinf.tinfo_t()
    named = declaration.replace('*)', '*helper)')
    assert ida_typeinf.parse_decl(tif, None, named + ';', ida_typeinf.PT_SIL), named
    assert ida_typeinf.apply_tinfo(int(address, 16), tif, ida_typeinf.TINFO_DEFINITE)
    assert ida_frame.set_purged(int(address, 16), cleanup[int(address, 16)], True)
# Saved EBX/EDI/ESI are not arguments; RET immediates and callers prove counts.
for address, count in [(0x1110ea0, 11), (0x11116a0, 12), (0x110f950, 12),
                       (0x1112b30, 12), (0x1117470, 10), (0x1114a80, 4),
                       (0x1114f20, 4), (0x11153c0, 4), (0x1115900, 8),
                       (0x1115e90, 8), (0x1116420, 8), (0x1116e00, 5)]:
    tif = ida_typeinf.tinfo_t()
    declaration = f'void __stdcall sub_{address:X}(' + ', '.join(f'void *p{i}' for i in range(1, count + 1)) + ');'
    assert ida_typeinf.parse_decl(tif, None, declaration, ida_typeinf.PT_SIL)
    assert ida_typeinf.apply_tinfo(address, tif, ida_typeinf.TINFO_DEFINITE)
    assert ida_frame.set_purged(address, count * 4, True)
# A type update alone can leave cumulative SP facts in callers unchanged.
prior_audit = root / 'analysis/vb6-callers/caller-audit.json'
boundary_file = root / 'analysis/initial/evidence/vb6-split-epilogues.json'
boundary_repairs = []
if boundary_file.exists():
    for row in json.loads(boundary_file.read_text()):
        start, old_end, new_end = (int(row[key], 16) for key in ('function', 'old_end', 'new_end'))
        function = ida_funcs.get_func(start)
        assert function and function.start_ea == start
        assert ida_bytes.get_bytes(old_end, new_end - old_end).hex() == row['tail_bytes']
        if function.end_ea == old_end:
            tail = ida_funcs.get_func(old_end)
            assert tail and tail.start_ea == old_end and tail.end_ea == new_end
            assert ida_funcs.get_func_name(old_end) == f'sub_{old_end:X}'
            assert ida_funcs.del_func(old_end)
            assert ida_funcs.set_func_end(start, new_end)
            boundary_repairs.append(row)
        else:
            assert function.end_ea == new_end
        assert ida_frame.set_purged(start, row['purged'], True)
(output / 'boundary-repairs.json').write_text(json.dumps(boundary_repairs, indent=2) + '\n')
affected = set()
if prior_audit.exists():
    affected = {int(row['function'], 16) for row in json.loads(prior_audit.read_text())['mismatches']}
    if (output / 'com-repairs.json').exists():
        affected.update(int(row['function'], 16) for row in json.loads((output / 'com-repairs.json').read_text()))
    for start in sorted(affected):
        ida_funcs.reanalyze_function(ida_funcs.get_func(start))
if ida_funcs.get_func(0xaee890):
    # VB6 cleanup RET precedes the real method epilogue; retain its RET 4.
    epilogue = ida_funcs.get_func(0xaf8083)
    if epilogue and epilogue.start_ea == 0xaf8083:
        assert epilogue.end_ea == 0xaf8098
        assert ida_funcs.get_func_name(0xaf8083) == 'sub_AF8083'
        assert ida_funcs.del_func(0xaf8083)
    if ida_funcs.get_func(0xaee890).end_ea != 0xaf8098:
        assert ida_funcs.set_func_end(0xaee890, 0xaf8098)
    tif = ida_typeinf.tinfo_t()
    assert ida_typeinf.parse_decl(tif, None, 'int __stdcall sub_AEE890(void *p1);', ida_typeinf.PT_SIL)
    assert ida_typeinf.apply_tinfo(0xaee890, tif, ida_typeinf.TINFO_DEFINITE)
    assert ida_frame.set_purged(0xaee890, 4, True)
    ida_funcs.reanalyze_function(ida_funcs.get_func(0xaee890))
ida_auto.auto_wait()
assert ida_hexrays.init_hexrays_plugin()
# The 105 KiB UI caller exceeded a bounded attempt with 256; retain explicit
# size-limit failures while repairing stack facts independently.
assert ida_hexrays.change_hexrays_config('MAX_FUNCSIZE=64')

targets = list(idautils.Functions(0x110f950, 0x111b4a0)) + [0x1134280, 0x1134390, 0x11344a0, 0x1134720]
if ida_funcs.get_func(0xaee890):
    targets.append(0xaee890)
receipts = []
for start in targets:
    function = ida_funcs.get_func(start)
    assert function is not None
    result = {'address': hex(start), 'calls': [], 'repairs': []}
    for ea in idautils.FuncItems(start):
        insn = ida_ua.insn_t()
        ida_ua.decode_insn(insn, ea)
        if insn.get_canon_mnem() != 'call':
            continue
        refs = list(idautils.DataRefsFrom(ea))
        before = ida_frame.get_spd(function, ea)
        after = ida_frame.get_spd(function, ea + insn.size)
        call = {'address': hex(ea), 'refs': [hex(r) for r in refs],
                'sp_before': before, 'sp_after': after}
        result['calls'].append(call)
        known = [r for r in refs if r in cleanup]
        if len(known) == 1 and after - before != cleanup[known[0]]:
            expected = cleanup[known[0]]
            assert ida_frame.add_user_stkpnt(ea + insn.size, expected)
            result['repairs'].append(dict(call, expected_cleanup=expected))
    ida_hexrays.mark_cfunc_dirty(start)
    failure = ida_hexrays.hexrays_failure_t()
    try:
        code = ida_hexrays.decompile(start, failure)
        assert code is not None, failure.desc()
        text = str(code)
        (output / f'{start:08x}.c').write_text(text + '\n')
        result['decompiled'] = True
        result['warning'] = 'bad sp value' in text or 'may be wrong' in text or any(w.id == 12 for w in code.get_warnings())
        result['register_argument_inference'] = '__usercall' in text.split('{', 1)[0]
        result['warnings'] = [{'address': hex(w.ea), 'id': w.id, 'text': w.text} for w in code.get_warnings()]
    except Exception as error:
        result.update(decompiled=False, error=str(error) or failure.desc(), error_address=hex(failure.errea))
    receipts.append(result)
    (output / 'receipts.json').write_text(json.dumps(receipts, indent=2) + '\n')
# Audit every analyzed native caller before applying proven cleanup repairs.
audit = {'functions': 0, 'known_helper_calls': 0, 'mismatches': []}
for start in idautils.Functions(0x4aee50):
    function = ida_funcs.get_func(start)
    audit['functions'] += 1
    for ea in idautils.FuncItems(start):
        insn = ida_ua.insn_t()
        ida_ua.decode_insn(insn, ea)
        if insn.get_canon_mnem() != 'call':
            continue
        known = [r for r in idautils.DataRefsFrom(ea) if r in cleanup]
        if len(known) != 1:
            continue
        audit['known_helper_calls'] += 1
        before = ida_frame.get_spd(function, ea)
        after = ida_frame.get_spd(function, ea + insn.size)
        expected = cleanup[known[0]]
        if after - before != expected:
            audit['mismatches'].append({'function': hex(start), 'call': hex(ea),
                                        'helper': hex(known[0]), 'sp_before': before,
                                        'sp_after': after, 'expected_cleanup': expected})
(output / 'caller-audit.json').write_text(json.dumps(audit, indent=2) + '\n')
# Reanalysis above did not clear these persisted call-site adjustments. Apply
# only stack effects proved from the runtime, then check each affected caller.
repairs_path = output / 'caller-repairs.json'
caller_repairs = json.loads(repairs_path.read_text()) if repairs_path.exists() else []
new_targets = set()
for row in audit['mismatches']:
    ea = int(row['call'], 16)
    insn = ida_ua.insn_t()
    ida_ua.decode_insn(insn, ea)
    assert ida_frame.add_user_stkpnt(ea + insn.size, row['expected_cleanup'])
    function = ida_funcs.get_func(int(row['function'], 16))
    delta = ida_frame.get_spd(function, ea + insn.size) - ida_frame.get_spd(function, ea)
    assert delta == row['expected_cleanup']
    caller_repairs.append(dict(row, corrected_cleanup=delta))
    new_targets.add(int(row['function'], 16))
repairs_path.write_text(json.dumps(caller_repairs, indent=2) + '\n')
results_path = output / 'caller-results.json'
previous_results = json.loads(results_path.read_text()) if results_path.exists() else []
caller_results = {int(row['address'], 16): row for row in previous_results}
new_targets.update(int(row['function'], 16) for row in caller_repairs if int(row['function'], 16) not in caller_results)
new_targets.update(start for start, row in caller_results.items() if not row.get('decompiled') or row.get('warning'))
new_targets.update(affected - caller_results.keys())
new_targets.update(int(row['function'], 16) for row in boundary_repairs)
ida_loader.save_database(ida_loader.get_path(ida_loader.PATH_TYPE_IDB), 0)
for start in sorted(new_targets, key=lambda ea: ida_funcs.get_func(ea).end_ea - ea):
    result = {'address': hex(start)}
    ida_hexrays.mark_cfunc_dirty(start)
    failure = ida_hexrays.hexrays_failure_t()
    try:
        code = ida_hexrays.decompile(start, failure)
        assert code is not None, failure.desc()
        text = str(code)
        (output / f'{start:08x}.c').write_text(text + '\n')
        result.update(decompiled=True, warning='bad sp value' in text or 'may be wrong' in text
                      or any(w.id == 12 for w in code.get_warnings()))
        result['warnings'] = [{'address': hex(w.ea), 'id': w.id, 'text': w.text} for w in code.get_warnings()]
    except Exception as error:
        result.update(decompiled=False, error=str(error) or failure.desc(), error_address=hex(failure.errea))
    caller_results[start] = result
    results_path.write_text(json.dumps(list(caller_results.values()), indent=2) + '\n')
ida_loader.save_database(ida_loader.get_path(ida_loader.PATH_TYPE_IDB), 0)
passed = all(r.get('decompiled') and not r.get('warning') and not r.get('register_argument_inference') for r in receipts)
passed = passed and all(r.get('decompiled') and not r.get('warning') for r in caller_results.values())
ida_pro.qexit(0 if passed else 2)
