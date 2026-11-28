"""Save the original iteration and raster receipts and validate the portable editor."""
import hashlib
import io
import json
from pathlib import Path
import sys
import unittest

HERE = Path(__file__).resolve().parent
ROOT = HERE.parents[2]
sys.path[:0] = [str(ROOT),str(ROOT/'tests')]
import test_wavefront
import test_wavefront_presets
import test_wavefront_record
import test_wavefront_view

suite = unittest.TestSuite(unittest.defaultTestLoader.loadTestsFromModule(module)
                           for module in (test_wavefront,test_wavefront_view,test_wavefront_presets,
                                          test_wavefront_record))
report = io.StringIO()
result = unittest.TextTestRunner(stream=report,verbosity=2).run(suite)
exports = ROOT/'analysis/vb6-current/pass-6'
paths = [
    *(HERE/name for name in ('HANDOFF.md','build_native.py','fixture.c','generate_presets.py',
                             'presets_fixture.c','record_fixture.c','validate.py')),
    *(HERE/'native').glob('*'),
    *(HERE.parent/'topologies'/name for name in ('build_native.py','native_oracle.c','native_oracle_host.c')),
    *(ROOT/name for name in ('hornresp_wavefront.py','hornresp_wavefront_view.py',
                             'hornresp_wavefront_preset_data.py','hornresp_wavefront_record.py',
                             'tests/test_wavefront.py','tests/test_wavefront_view.py',
                             'tests/test_wavefront_presets.py','tests/test_wavefront_record.py',
                             'analysis/initial/extracted/Hornresp.exe','analysis/initial/extracted/Hornresp.hlp')),
    *(exports/f'{address:08x}.c' for address in
      (0x858080,0x92ff90,0xfd06d0,0xfd0a10,0x10049e0,0x1004eb0,0x100b830,0x1010eb0,0x1011b90,
       0x1012740,0x101a9e0,0x101b1b0,0x101e0c0,0x101e5c0,0x101f3d0,0x101fa90,
       0x1020640,0x1021010,0x1021a60,0x1022820,0x10240d0,0x1025660,0x1026950,0x1027460,
       0x1027fe0,0x1028ef0,0x10295b0,0x102bdf0,0x102d2d0,0x102e390,0x102ec60,0x10c7fa0,0x10f2fc0)),
]
calls = test_wavefront.CALLS + test_wavefront_presets.CALLS + test_wavefront_record.CALLS
receipt = dict(tests=result.testsRun,failures=len(result.failures),errors=len(result.errors),
               skipped=len(result.skipped),native_calls=len(calls),cases=calls,
               sha256={str(path.relative_to(ROOT)):hashlib.sha256(path.read_bytes()).hexdigest()
                       for path in sorted(set(paths))})
(HERE/'validation.json').write_text(json.dumps(receipt,indent=2,allow_nan=False)+'\n')
(HERE/'test-report.txt').write_text(report.getvalue())
print(report.getvalue(),end='')
print(f'{receipt["native_calls"]} original frmWavefront x86 calls recorded')
sys.exit(0 if result.wasSuccessful() and not result.skipped else 1)
