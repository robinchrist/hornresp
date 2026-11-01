"""Run with IDA -A -S against an isolated copy of the saved Hornresp database.

Writes raw pseudocode with explicit failures; this is not recovered Python.
"""

import json
from pathlib import Path

import ida_auto
import ida_funcs
import ida_hexrays
import ida_nalt
import ida_pro
import idautils


root = Path(__file__).resolve().parents[1]
output = root / 'analysis' / 'ida-export'
output.mkdir(exist_ok=True)
assert ida_nalt.retrieve_input_file_sha256().hex() == '7d0c1433bd672229b9f0c46ec110d9175afc62f2068a163a4c15ebd6ca1faee5'
ida_auto.auto_wait()
ready = ida_hexrays.init_hexrays_plugin()
functions = list(idautils.Functions())
(output / 'inventory.json').write_text(json.dumps([
    {'address': hex(ea), 'name': ida_funcs.get_func_name(ea),
     'end': hex(ida_funcs.get_func(ea).end_ea)} for ea in functions
], indent=2) + '\n')
assert len(functions) > 1000, 'Unexpectedly incomplete analysis'

with (output / 'results.jsonl').open('x') as ledger:
    for ea in functions:
        if ea < 0x4aee50:
            continue  # VB metadata and import stubs precede native procedures.
        result = {'address': hex(ea), 'name': ida_funcs.get_func_name(ea)}
        try:
            if not ready:
                raise RuntimeError('Hex-Rays unavailable')
            code = ida_hexrays.decompile(ea)
            if code is None:
                raise RuntimeError('No pseudocode returned')
            text = str(code)
            destination = output / f'{ea:08x}.c'
            with destination.open('x') as stream:
                stream.write(text + '\n')
            result.update(status='raw_pseudocode', file=destination.name,
                          warning='bad sp value' in text or 'may be wrong' in text)
        except Exception as error:
            result.update(status='failed', error=str(error))
        ledger.write(json.dumps(result) + '\n')
        ledger.flush()
(output / 'COMPLETE').write_text('Export loop finished; inspect failures and warnings in results.jsonl.\n')
ida_pro.qexit(0)
