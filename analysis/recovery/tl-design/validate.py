"""Run only the bounded transmission-line qualification and preserve raw packets."""
import hashlib
import io
import json
from pathlib import Path
import struct
import subprocess
import sys
import unittest
from unittest.mock import patch

root = Path(__file__).resolve().parents[3]
sys.path[:0] = [str(root/'tests'), str(root)]
import test_tl_design

original = subprocess.run
cases = []
def recorded(command, *args, **kwargs):
    payload = kwargs.get('input')
    if isinstance(command,(list,tuple)) and Path(command[0]).name=='oracle' and isinstance(payload,bytes) and len(payload)==100:
        operation,*inputs=struct.unpack('<I12d',payload)
        case={'oracle':str(Path(command[0]).relative_to(root)), 'operation':operation,
              'inputs':inputs,'input_hex':payload.hex()}
        cases.append(case)
        result=original(command,*args,**kwargs)
        case.update(exit_code=result.returncode, output_hex=result.stdout.hex())
        if len(result.stdout)==80:
            case['outputs']=struct.unpack('<10d',result.stdout)
        return result
    return original(command,*args,**kwargs)

report=io.StringIO()
with patch.object(subprocess,'run',recorded):
    result=unittest.TextTestRunner(stream=report,verbosity=2).run(
        unittest.defaultTestLoader.loadTestsFromModule(test_tl_design))
folder=Path(__file__).resolve().parent
paths=[root/'hornresp_tl_design.py',root/'tests/test_tl_design.py',
       root/'analysis/initial/extracted/Hornresp.exe',
       root/'analysis/recovery/design-tools/build.py',
       root/'analysis/recovery/profiles/native_oracle.c',
       root/'analysis/recovery/profiles/native_oracle_host.c']
paths += [folder/'HANDOFF.md', folder/'source-evidence.json']
paths += list(folder.glob('*.py')) + list((folder/'native').glob('*'))
paths += [p for sub in ('formatting','acoustics') for p in (folder/sub).rglob('*') if p.is_file()]
paths += [root/'analysis/recovery/topologies'/part for part in ('build_native.py','native_oracle.c','native_oracle_host.c')]
paths += [folder/'native_oracle.c',folder/'mjk2006-tables.json']
paths += [root/f'hornresp_{part}.py' for part in
          ('design','drivers','driver_conversion','math','profiles','radiation','rounding','segments','special','topologies')]
paths += [root/'analysis/recovery/runtime-rounding/native'/part for part in ('oracle','vb-image.bin','helpers.bin','oa2k.dll.image.bin')]
paths += [root/'analysis/recovery/runtime-formatting'/part for part in ('build.py','native_oracle.c','native_host.c')]
counts={}
for case in cases:
    counts[case['oracle']]=counts.get(case['oracle'],0)+1
receipt={'tests':result.testsRun,'failures':len(result.failures),'errors':len(result.errors),
         'skipped':len(result.skipped),'native_calls':len(cases),'calls_by_oracle':counts,
         'cases':cases,'sha256':{str(p.relative_to(root)):hashlib.sha256(p.read_bytes()).hexdigest()
                               for p in sorted(set(paths)) if p.is_file()}}
(folder/'validation.json').write_text(json.dumps(receipt,indent=2,allow_nan=False)+'\n')
(folder/'test-report.txt').write_text(report.getvalue())
print(report.getvalue(),end='')
print(f'{len(cases)} original-x86 calls recorded')
sys.exit(0 if result.wasSuccessful() and not result.skipped else 1)
