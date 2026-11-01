"""Record original frmCalcDriver arithmetic with explicit runtime boundaries."""
import hashlib
import json
from pathlib import Path
import struct
import subprocess
import sys
import time
import unittest

ROOT = Path(__file__).resolve().parents[3]
HERE = Path(__file__).resolve().parent
sys.path[:0] = [str(ROOT / 'tests'), str(ROOT)]
suite = unittest.defaultTestLoader.loadTestsFromName('test_driver_conversion')
paths = [ROOT / name for name in ('hornresp_driver_conversion.py', 'hornresp_rounding.py', 'hornresp_radiation.py',
    'hornresp_special.py', 'hornresp_math.py', 'tests/test_driver_conversion.py',
    'analysis/initial/extracted/Hornresp.exe', 'analysis/initial/evidence/driver-calculator.asm',
    'analysis/vb6-current/pass-6/005cfda0.c', 'analysis/vb6-current/pass-6/005d1130.c')]
formatting=ROOT / 'analysis/recovery/runtime-formatting'
paths += [formatting/name for name in ('build.py','native_oracle.c','native_host.c','validate.py',
    'native/manifest.json','native/profile_support.inc','native/fixture.inc','native/oracle',
    'native/vb-image.bin','native/oa2k.image.bin','native/horn-image.bin','native/helpers.bin')]
paths += [ROOT/'analysis/runtime/kb924053/members/oa2k.dll', ROOT/'analysis/initial/extracted/Msvbvm60.dll']
paths += [HERE / name for name in ('native_oracle.c', 'fixture.inc', 'native_oracle_host.c',
    'build_native_oracle.py', 'validate_driver_conversion.py', 'native/oracle', 'native/image.bin',
    'native/helpers.bin', 'native/seh-patches.json')]
hashes = {str(path.relative_to(ROOT)): hashlib.sha256(path.read_bytes()).hexdigest() for path in paths}
calls = []
original_run = subprocess.run


def recorded_run(command, *args, **kwargs):
    result = original_run(command, *args, **kwargs)
    if Path(command[0]) in (HERE / 'native/oracle', formatting/'native/oracle'):
        packet = kwargs['input']
        operation, *inputs = struct.unpack('<I12d', packet)
        calls.append({'oracle':str(Path(command[0]).relative_to(ROOT)),
            'operation': operation, 'inputs': inputs, 'input_hex': packet.hex(),
            'input_sha256': hashlib.sha256(packet).hexdigest(), 'returncode': result.returncode,
            'output_hex': result.stdout.hex(), 'output_sha256': hashlib.sha256(result.stdout).hexdigest(),
            'outputs': list(struct.unpack('<10d', result.stdout)) if len(result.stdout) == 80 else None,
            'stderr': result.stderr.decode(errors='replace')})
    return result


started = time.monotonic()
subprocess.run = recorded_run
try:
    result = unittest.TextTestRunner(verbosity=2).run(suite)
finally:
    subprocess.run = original_run
unchanged = all(hashlib.sha256((ROOT / name).read_bytes()).hexdigest() == value
                for name, value in hashes.items())
success = result.wasSuccessful() and not result.skipped and unchanged and len(calls) == 48
receipt = {'scope': 'Prepared numeric boundaries plus original5CFDA0/5D1130 numeric-field '
    'composition with actual suppliedVB/OLEAUT2.40.4531.0 science formatting, coercion and '
    'decimal rounding, under prepared enUS/deDE numeric locale and single-thread heap/TLS. '
    'No full Windows/UI or other OLEAUT formatter-version qualification.',
    'success': success, 'tests': result.testsRun, 'skipped': len(result.skipped),
    'native_calls': len(calls), 'elapsed_seconds': time.monotonic() - started,
    'tolerance': {'relative': 2e-12, 'absolute': 2e-14},
    'failures': [(str(test), detail) for test, detail in result.failures + result.errors],
    'source_and_binary_hashes_match_after_test': unchanged, 'sha256': hashes, 'calls': calls}
(HERE / 'driver-conversion-validation.json').write_text(json.dumps(receipt, indent=2) + '\n')
raise SystemExit(0 if success else 1)
