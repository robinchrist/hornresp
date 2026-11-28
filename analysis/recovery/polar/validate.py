"""Run the original-x86 aperture comparisons and record reproducible evidence."""

import hashlib
import io
import json
from pathlib import Path
import sys
import unittest

HERE = Path(__file__).resolve().parent
ROOT = HERE.parents[2]
sys.path[:0] = [str(ROOT), str(ROOT/'tests')]
import test_polar_kernels
import test_polar_binding

report = io.StringIO()
suite = unittest.TestSuite(unittest.defaultTestLoader.loadTestsFromModule(module)
                           for module in (test_polar_kernels, test_polar_binding))
result = unittest.TextTestRunner(stream=report, verbosity=2).run(suite)
c_sources = ROOT/'analysis/vb6-current/pass-6'
paths = [
    *(HERE/name for name in ('HANDOFF.md', 'build_native.py', 'native_oracle.c', 'validate.py')),
    *(ROOT/name for name in ('hornresp_directivity.py', 'hornresp_math.py', 'hornresp_special.py',
                             'hornresp_profiles.py', 'hornresp_profile_losses.py', 'hornresp_direct_radiators.py',
                             'tests/test_polar_kernels.py', 'tests/test_polar_binding.py',
                             'analysis/initial/extracted/Hornresp.exe')),
    *(HERE.parent/'topologies'/name for name in
      ('build_native.py', 'native_oracle.c', 'native_oracle_host.c')),
    *HERE.joinpath('native').glob('*'),
    *(c_sources/f'{address:08x}.c' for address in
      (0x817ef0, 0x83ea90, 0x8a5e60, 0x8d2bf0, 0x909df0, 0x992590, 0x9ba6a0, 0xc26380, 0xc2fcd0, 0xca4c00,
       0xc22f70, 0xc33bf0, 0xc66a70, 0xc67020, 0x10b2d60, 0x10cac90, 0x10ccf20, 0x10cea80, 0x10cfdc0,
       0x10d29f0, 0x10d3bf0, 0x10d5190, 0x10d6110, 0x10e3100, 0x10f5d80,
       0x110d270, 0x111b4a0, 0x111b8f0, 0x10c7fa0)),
    c_sources.parent/'pass-3/00c617e0.c',
]
receipt = dict(tests=result.testsRun, failures=len(result.failures), errors=len(result.errors),
               skipped=len(result.skipped), native_calls=len(test_polar_kernels.CALLS),
               cases=test_polar_kernels.CALLS,
               sha256={str(path.relative_to(ROOT)): hashlib.sha256(path.read_bytes()).hexdigest()
                       for path in sorted(set(paths))})
(HERE/'validation.json').write_text(json.dumps(receipt, indent=2, allow_nan=False)+'\n')
(HERE/'test-report.txt').write_text(report.getvalue())
print(report.getvalue(), end='')
print(f'{receipt["native_calls"]} original-x86 calls recorded')
sys.exit(0 if result.wasSuccessful() and not result.skipped else 1)
