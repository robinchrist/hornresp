"""Save the scoped time-domain native verification receipt."""

from hashlib import sha256
import json
from pathlib import Path
import sys
import unittest

HERE = Path(__file__).resolve().parent
ROOT = HERE.parents[2]
sys.path[:0] = [str(ROOT / 'tests'), str(ROOT)]
import test_time_domain
import test_filter_wizard_charts
import test_filter_wizard_impulse
import test_phase_charts

result = unittest.TextTestRunner(verbosity=2).run(
    unittest.TestSuite(unittest.defaultTestLoader.loadTestsFromModule(module) for module in
                       (test_time_domain, test_filter_wizard_impulse, test_filter_wizard_charts,
                        test_phase_charts))
)
paths = (
    'hornresp.py', 'hornresp_time_domain.py', 'hornresp_rounding.py', 'hornresp_phase.py',
    'hornresp_filters.py', 'hornresp_filter_settings.py', 'tests/test_filter_wizard_impulse.py',
    'tests/test_filter_wizard_charts.py',
    'hornresp_phase_charts.py', 'hornresp_phase_processing.py', 'hornresp_charts.py',
    'tests/test_phase_charts.py',
    'tests/test_time_domain.py', 'analysis/initial/extracted/Hornresp.exe',
    'analysis/initial/extracted/Hornresp.hlp',
    'analysis/recovery/topologies/build_native.py',
    'analysis/recovery/topologies/native_oracle.c',
    'analysis/recovery/topologies/native_oracle_host.c',
    *(str((HERE / name).relative_to(ROOT)) for name in
      ('build_native.py', 'native_oracle.c', 'native/oracle', 'native/image.bin', 'native/helpers.bin')),
)
receipt = dict(
    tests=result.testsRun, failures=len(result.failures), errors=len(result.errors),
    skipped=len(result.skipped), native_calls=len(test_time_domain.CALLS), cases=test_time_domain.CALLS,
    sha256={name: sha256((ROOT / name).read_bytes()).hexdigest() for name in paths},
)
(HERE / 'validation.json').write_text(json.dumps(receipt, indent=2, allow_nan=False) + '\n')
print(f'{len(test_time_domain.CALLS)} original x86 calls recorded')
sys.exit(not result.wasSuccessful() or bool(result.skipped))
