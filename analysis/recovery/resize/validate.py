"""Record Resize arithmetic, native field writes and actual VB/OLE formatting."""
import hashlib
import io
import json
from pathlib import Path
import struct
import subprocess
import sys
import unittest
from unittest.mock import patch

ROOT = Path(__file__).resolve().parents[3]
HERE = Path(__file__).resolve().parent
sys.path[:0] = [str(ROOT / 'tests'), str(ROOT)]
import test_resize

original = subprocess.run
cases = []
def recorded(command, *args, **kwargs):
    payload = kwargs.get('input')
    if not isinstance(command, (list, tuple)) or Path(command[0]).name != 'oracle' or not isinstance(payload, bytes) or len(payload) != 100:
        return original(command, *args, **kwargs)
    case = {'oracle': str(Path(command[0]).relative_to(ROOT)), 'input_hex': payload.hex()}
    cases.append(case)
    try:
        result = original(command, *args, **kwargs)
    except subprocess.CalledProcessError as error:
        case['exit_code'] = error.returncode
        raise
    case.update(exit_code=result.returncode, output_hex=result.stdout.hex())
    return result

report = io.StringIO()
with patch.object(subprocess, 'run', recorded):
    result = unittest.TextTestRunner(stream=report, verbosity=2).run(
        unittest.defaultTestLoader.loadTestsFromModule(test_resize))
paths = list(HERE.glob('*.py')) + list(HERE.glob('*.c')) + list(HERE.glob('*.md'))
paths += [p for directory in ('native', 'native-format') for p in (HERE / directory).iterdir() if p.is_file()]
paths += [ROOT / p for p in ('hornresp_resize.py','hornresp_rounding.py','hornresp_driver_conversion.py',
    'hornresp_math.py','tests/test_resize.py','tools/native_oracle.c','tools/native_oracle_host.c',
    'analysis/initial/extracted/Hornresp.exe','analysis/initial/extracted/Msvbvm60.dll',
    'analysis/runtime/kb924053/members/oa2k.dll','analysis/recovery/runtime-formatting/native_oracle.c',
    'analysis/recovery/runtime-formatting/native_host.c','analysis/recovery/runtime-formatting/native/profile_support.inc',
    'analysis/recovery/runtime-formatting/native/fixture.inc','analysis/recovery/runtime-formatting/native/imports.inc')]
receipt = dict(tests=result.testsRun, failures=len(result.failures), errors=len(result.errors),
    skipped=len(result.skipped), native_calls=len(cases), cases=cases,
    sha256={str(p.relative_to(ROOT)):hashlib.sha256(p.read_bytes()).hexdigest() for p in sorted(set(paths))})
(HERE / 'validation.json').write_text(json.dumps(receipt, indent=2) + '\n')
(HERE / 'test-report.txt').write_text(report.getvalue())
print(report.getvalue(), end='')
print(f'{len(cases)} original-x86 calls recorded')
sys.exit(0 if result.wasSuccessful() and not result.skipped else 1)
