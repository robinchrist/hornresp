"""Focused normal-vented output gate; preserve earlier component checkpoints."""
from datetime import datetime, timezone
import hashlib
import json
from pathlib import Path
import sys
import unittest

ROOT = Path(__file__).resolve().parents[3]
OUT = Path(__file__).resolve().parent
sys.path[:0] = [str(ROOT), str(ROOT / 'tests')]
import test_drivers_native as oracle
import test_chambers

calls = []
original = oracle.native_driver


def recorded(operation, values):
    entry = {'operation': operation, 'input': values}
    calls.append(entry)
    try:
        entry['output'] = original(operation, values)
        return entry['output']
    except Exception as error:
        entry['error'] = repr(error)
        raise


oracle.native_driver = recorded
suite = unittest.defaultTestLoader.loadTestsFromTestCase(test_chambers.VentedRearNativeTests)
result = unittest.TextTestRunner(verbosity=2).run(suite)
paths = [ROOT / path for path in ('analysis/initial/extracted/Hornresp.exe', 'hornresp_drivers.py',
         'hornresp_chambers.py', 'hornresp_math.py', 'hornresp_radiation.py', 'hornresp_segments.py',
         'hornresp_special.py', 'tests/test_drivers_native.py', 'tests/test_chambers.py',
         'tools/native_oracle_host.c')]
paths += [OUT / path for path in ('validate_vented.py', '10b3460.asm', '10fca10.asm',
          'prepare_oracle.py', 'build_native_oracle.py', 'native_oracle.c',
          'native/image.bin', 'native/helpers.bin', 'native/oracle')]
receipt = {
    'time_utc': datetime.now(timezone.utc).isoformat(),
    'complete': result.wasSuccessful() and not result.skipped,
    'tests': result.testsRun, 'native_calls': len(calls), 'skipped': result.skipped,
    'failures': [(str(test), detail) for test, detail in result.failures + result.errors],
    'scope': 'Normal vented chamber-to-port-mouth Q/P and front/rear/combined pressure compositions',
    'limitations': 'Prepared acoustic input boundary; no UI dispatch, end-correction rounding, PR/DBR/ABC or app parity',
    'rel_tol': 2e-12, 'abs_tol': 2e-14,
    'hashes': {str(path.relative_to(ROOT)): hashlib.sha256(path.read_bytes()).hexdigest() for path in paths},
    'calls': calls,
}
(OUT / 'vented-validation.json').write_text(json.dumps(receipt, indent=2) + '\n')
print(f"{len(calls)} focused original-x86 calls; complete={receipt['complete']}")
sys.exit(not receipt['complete'])
