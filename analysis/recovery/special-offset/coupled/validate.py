"""Record coupled-front test results and original x86 request/response pairs."""

from hashlib import sha256
import json
from pathlib import Path
import sys
import unittest

HERE = Path(__file__).resolve().parent
ROOT = HERE.parents[3]
sys.path[:0] = [str(ROOT / 'tests'), str(ROOT)]
import test_special_offset_coupled

result = unittest.TextTestRunner(verbosity=2).run(
    unittest.defaultTestLoader.loadTestsFromModule(test_special_offset_coupled)
)
calls = test_special_offset_coupled.CALLS
paths = (
    ROOT / 'hornresp_special_offset_coupled.py',
    ROOT / 'hornresp_special_offset.py',
    ROOT / 'tests/test_special_offset_coupled.py',
    ROOT / 'analysis/initial/extracted/Hornresp.exe',
    ROOT / 'analysis/recovery/topologies/build_native.py',
    ROOT / 'analysis/recovery/topologies/native_oracle_host.c',
    HERE.parent / 'native_oracle.c',
    HERE.parent / 'source-evidence.json',
    HERE / 'build_native.py',
    HERE / 'native/image.bin',
    HERE / 'native/helpers.bin',
    HERE / 'native/oracle',
)
receipt = dict(
    tests=result.testsRun, failures=len(result.failures), errors=len(result.errors),
    skipped=len(result.skipped), native_calls=len(calls), cases=calls,
    sha256={str(path.relative_to(ROOT)): sha256(path.read_bytes()).hexdigest() for path in paths},
)
(HERE / 'validation.json').write_text(json.dumps(receipt, indent=2, allow_nan=False) + '\n')
print(f'{len(calls)} original x86 calls recorded')
sys.exit(not result.wasSuccessful() or bool(result.skipped))
