"""Run only the direct-radiator Lined caller qualification and preserve raw packets."""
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
import test_direct_radiator_lining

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
        unittest.defaultTestLoader.loadTestsFromModule(test_direct_radiator_lining))
folder=Path(__file__).resolve().parent
paths=[root/'hornresp_direct_radiators.py',root/'tests/test_direct_radiator_lining.py',
       root/'analysis/initial/extracted/Hornresp.exe',
       root/'analysis/recovery/topologies/build_native.py',
       root/'analysis/recovery/topologies/native_oracle.c',
       root/'analysis/recovery/topologies/native_oracle_host.c']
paths += [folder/'HANDOFF.md', folder/'source-evidence.json']
paths += list(folder.glob('*.py')) + list((folder/'native').glob('*'))
paths += [folder/'native_oracle.c',root/'hornresp_chambers.py']
paths += [root/f'hornresp_{part}.py' for part in
          ('directivity','drivers','math','radiation','rounding','segments','special','topologies')]
paths += [root/'analysis/native-oracle'/part for part in ('oracle','image.bin','helpers.bin')]
paths += [root/'analysis/recovery/drivers_chambers/native'/part for part in ('oracle','image.bin','helpers.bin')]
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
