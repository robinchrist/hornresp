"""IDA batch diagnostic: pass function addresses after this script's -S path."""

import json
from pathlib import Path

import ida_hexrays
import ida_loader
import ida_pro
import idc

assert ida_hexrays.init_hexrays_plugin()
results = []
for argument in idc.ARGV[1:]:
    address = int(argument, 0)
    failure = ida_hexrays.hexrays_failure_t()
    code = ida_hexrays.decompile(address, failure)
    results.append({'function': hex(address), 'error': None if code else failure.desc(),
                    'warnings': [{'address': hex(w.ea), 'id': w.id, 'text': w.text}
                                 for w in code.get_warnings()] if code else []})
output = Path(ida_loader.get_path(ida_loader.PATH_TYPE_IDB)).parent / 'warning-details.json'
output.write_text(json.dumps(results, indent=2) + '\n')
ida_pro.qexit(0)
