"""Run the driver front volume tests and save the original packet receipt."""

from hashlib import sha256
import json
from pathlib import Path
import sys
import unittest

HERE = Path(__file__).resolve().parent
ROOT = HERE.parents[2]
sys.path[:0] = [str(ROOT / 'tests'), str(ROOT)]
import test_driver_front_volume

result = unittest.TextTestRunner(verbosity=2).run(
    unittest.defaultTestLoader.loadTestsFromModule(test_driver_front_volume))
paths = (
    'hornresp_driver_front_volume.py', 'tests/test_driver_front_volume.py',
    'analysis/initial/extracted/Hornresp.exe', 'analysis/initial/extracted/Hornresp.hlp',
    'analysis/recovery/topologies/build_native.py', 'analysis/recovery/topologies/native_oracle.c',
    'analysis/recovery/topologies/native_oracle_host.c',
    *(str((HERE / name).relative_to(ROOT)) for name in
      ('build_native.py', 'native_oracle.c', 'native/oracle', 'native/image.bin', 'native/helpers.bin')),
)
calls = test_driver_front_volume.CALLS
receipt = dict(tests=result.testsRun, failures=len(result.failures), errors=len(result.errors),
               skipped=len(result.skipped), native_calls=len(calls), cases=calls,
               sha256={name: sha256((ROOT / name).read_bytes()).hexdigest() for name in paths})
(HERE / 'validation.json').write_text(json.dumps(receipt, indent=2, allow_nan=False) + '\n')
print(f'{len(calls)} original x86 calls recorded')
sys.exit(not result.wasSuccessful() or bool(result.skipped))
