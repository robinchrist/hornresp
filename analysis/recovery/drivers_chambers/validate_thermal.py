"""Focused thermal-preparation gate; leave the 24/7066 checkpoint untouched."""
from datetime import datetime, timezone
import hashlib
import json
from pathlib import Path
import sys
import unittest

ROOT = Path(__file__).resolve().parents[3]
OUT = Path(__file__).resolve().parent
sys.path[:0] = [str(ROOT), str(ROOT / 'tests')]
import test_drivers_native as tests

calls = []
original = tests.native_driver


def recorded(operation, values):
    entry = {'operation': operation, 'input': values}
    calls.append(entry)
    try:
        entry['output'] = original(operation, values)
        return entry['output']
    except Exception as error:
        entry['error'] = repr(error)
        raise


tests.native_driver = recorded
suite = unittest.TestSuite(unittest.defaultTestLoader.loadTestsFromTestCase(cls)
                           for cls in (tests.ThermalPreparationTests, tests.ThermalNativeTests))
result = unittest.TextTestRunner(verbosity=2).run(suite)
paths = [ROOT / 'analysis/initial/extracted/Hornresp.exe', ROOT / 'hornresp_drivers.py',
         ROOT / 'tests/test_drivers_native.py', ROOT / 'tools/native_oracle_host.c',
         *(OUT / name for name in ('validate_thermal.py', 'thermal-preparation.asm', '10d8070.asm',
                                  'prepare_oracle.py', 'build_native_oracle.py', 'native_oracle.c',
                                  'native/image.bin', 'native/helpers.bin', 'native/oracle'))]
receipt = {
    'time_utc': datetime.now(timezone.utc).isoformat(),
    'complete': result.wasSuccessful() and not result.skipped,
    'tests': result.testsRun, 'native_calls': len(calls), 'skipped': result.skipped,
    'failures': [(str(test), detail) for test, detail in result.failures + result.errors],
    'scope': 'Thermal multiplier, mode flags, and original main Re/R0 product before rtcRound',
    'limitations': 'Supplied empty-input comparison; numeric runtime stubs; no VB rounding or UI parity',
    'rel_tol': 2e-12, 'abs_tol': 2e-14,
    'hashes': {str(path.relative_to(ROOT)): hashlib.sha256(path.read_bytes()).hexdigest() for path in paths},
    'calls': calls,
}
(OUT / 'thermal-validation.json').write_text(json.dumps(receipt, indent=2) + '\n')
print(f"{len(calls)} focused original-x86 calls; complete={receipt['complete']}")
sys.exit(not receipt['complete'])
