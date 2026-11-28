"""Record this enclosure fixture's focused source-bound validation, separately."""
import hashlib
import io
import json
from pathlib import Path
import sys
import time
import unittest

ROOT = Path(__file__).resolve().parents[3]
HERE = Path(__file__).resolve().parent
sys.path[:0] = [str(ROOT/'tests'), str(ROOT)]
import test_enclosures
import test_calculator_enclosures

output = io.StringIO()
start = time.monotonic()
suite = unittest.TestSuite(unittest.defaultTestLoader.loadTestsFromModule(module)
                           for module in (test_enclosures, test_calculator_enclosures))
result = unittest.TextTestRunner(stream=output, verbosity=2).run(suite)
paths = ['hornresp.py', 'hornresp_enclosures.py', 'hornresp_drivers.py', 'hornresp_derived.py',
    'tests/test_enclosures.py', 'tests/test_calculator_enclosures.py',
    'hornresp_chambers.py', 'hornresp_segments.py', 'hornresp_topologies.py',
    'hornresp_math.py', 'hornresp_radiation.py', 'hornresp_special.py',
    'analysis/initial/extracted/Hornresp.exe',
    'analysis/recovery/enclosures/native_oracle.c',
    'analysis/recovery/enclosures/native_radiation.c',
    'analysis/recovery/enclosures/build_native.py',
    'analysis/recovery/enclosures/native/host.c',
    'analysis/recovery/enclosures/native/flow-layouts.h',
    'analysis/recovery/enclosures/native/patches.json',
    'analysis/recovery/enclosures/native/oracle',
    'analysis/recovery/enclosures/native/image.bin',
    'analysis/recovery/enclosures/native/helpers.bin',
    'analysis/recovery/enclosures/native/radiation.bin']
paths += [f'analysis/vb6-current/pass-6/{stem}.c' for stem in (
    '00584440','00585ec0','00588ae0','0058bc80','0058fe70','00594ab0',
    '00597ea0','0059c1c0','005a1730','005b6530','005b9380','005bd590',
    '005c8e50','005c9140','005c9250','005c9380','005c94b0','005c95e0',
    '004d87e0','00517250','00526510','0052fe80','005c1160','00a1dac0','01134990')]
receipt = dict(tests=result.testsRun, failures=len(result.failures), errors=len(result.errors),
    skipped=len(result.skipped), success=result.wasSuccessful(), elapsed_seconds=time.monotonic()-start,
    original_x86_calls=len(test_enclosures.CALLS), calls=test_enclosures.CALLS,
    boundary='Original frmBandPass dispatcher with both injected and original driver sources; BP4 native watts, impedance, power and SPL; native mouth flows and air resistance for selected outlets; independent BP6P and ABC radiation tails. Windows form preparation and runtime are outside the fixture.',
    sha256={path:hashlib.sha256((ROOT/path).read_bytes()).hexdigest() for path in paths})
(HERE/'validation.json').write_text(json.dumps(receipt, indent=2)+'\n')
(HERE/'validation.txt').write_text(output.getvalue())
print(output.getvalue(), end='')
print(f'{len(test_enclosures.CALLS)} original-x86 enclosure calls')
raise SystemExit(not result.wasSuccessful())
