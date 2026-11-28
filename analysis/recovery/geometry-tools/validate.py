"""Run the geometry integration gate and save its original-packet receipt."""

from hashlib import sha256
import json
from pathlib import Path
import sys
import unittest

HERE = Path(__file__).resolve().parent
ROOT = HERE.parents[2]
sys.path[:0] = [str(ROOT / 'tests'), str(ROOT)]
import test_geometry_tools

result = unittest.TextTestRunner(verbosity=2).run(unittest.defaultTestLoader.loadTestsFromModule(test_geometry_tools))
paths = (
    'hornresp_geometry_tools.py', 'hornresp_geometry.py', 'hornresp_profiles.py', 'hornresp_chambers.py',
    'hornresp_design.py', 'hornresp_rounding.py', 'tests/test_geometry_tools.py',
    'analysis/initial/extracted/Hornresp.exe', 'analysis/initial/extracted/Hornresp.hlp',
    'analysis/recovery/topologies/build_native.py', 'analysis/recovery/topologies/native_oracle.c',
    'analysis/recovery/topologies/native_oracle_host.c',
    'analysis/recovery/runtime-formatting/build.py', 'analysis/recovery/runtime-formatting/native_oracle.c',
    'analysis/recovery/runtime-formatting/native_host.c', 'analysis/initial/extracted/Msvbvm60.dll',
    'analysis/runtime/kb924053/members/oa2k.dll', 'hornresp_driver_conversion.py',
    *(str((HERE / name).relative_to(ROOT)) for name in
      ('build_native.py', 'native_oracle.c', 'construction_fixture.inc',
       'native/oracle', 'native/image.bin', 'native/helpers.bin',
       'formatting/build.py', 'formatting/print_fixture.inc',
       'formatting/native/oracle', 'formatting/native/helpers.bin',
       'formatting/native/horn-image.bin', 'formatting/native/vb-image.bin',
       'formatting/native/oa2k.image.bin')),
)
receipt = dict(tests=result.testsRun, failures=len(result.failures), errors=len(result.errors),
    skipped=len(result.skipped), native_calls=len(test_geometry_tools.CALLS), cases=test_geometry_tools.CALLS,
    sha256={name: sha256((ROOT / name).read_bytes()).hexdigest() for name in paths})
(HERE / 'validation.json').write_text(json.dumps(receipt, indent=2, allow_nan=False) + '\n')
print(f'{len(test_geometry_tools.CALLS)} original x86 calls recorded')
sys.exit(not result.wasSuccessful() or bool(result.skipped))
