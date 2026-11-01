"""Bounded chamber binding gate; leaves historical driver receipts untouched."""
from datetime import datetime, timezone
import hashlib
import io
import json
from pathlib import Path
import struct
import subprocess
import sys
import unittest
from unittest.mock import patch

ROOT = Path(__file__).resolve().parents[3]
OUT = Path(__file__).resolve().parent
sys.path[:0] = [str(ROOT), str(ROOT/'tests')]
paths = ['analysis/initial/extracted/Hornresp.exe', 'hornresp_chambers.py',
         'hornresp_drivers.py', 'hornresp_math.py', 'hornresp_radiation.py',
         'hornresp_segments.py', 'hornresp_special.py', 'tests/test_chambers.py',
         'tests/test_drivers_native.py', 'tools/native_oracle_host.c',
         'analysis/recovery/drivers_chambers/native_oracle.c',
         'analysis/recovery/drivers_chambers/build_native_oracle.py',
         'analysis/recovery/drivers_chambers/native/image.bin',
         'analysis/recovery/drivers_chambers/native/helpers.bin',
         'analysis/recovery/drivers_chambers/native/oracle',
         'analysis/recovery/drivers_chambers/10d8070.asm',
         'analysis/recovery/drivers_chambers/10b3460.asm',
         'analysis/vb6-current/pass-6/010d8070.c',
         'analysis/vb6-current/pass-6/010b3460.c',
         'analysis/vb6-current/pass-6/0079a390.c',
         'analysis/vb6-current/pass-6/00909df0.c',
         'analysis/recovery/chamber-binding/validate.py',
         'analysis/recovery/chamber-binding/HANDOFF.md']
hashes = {p:hashlib.sha256((ROOT/p).read_bytes()).hexdigest() for p in paths}
run = subprocess.run
calls = []


def recorded(*args, **kwargs):
    result = run(*args, **kwargs)
    if args and str(args[0][0]).endswith('/drivers_chambers/native/oracle'):
        packet = kwargs['input']
        operation, *values = struct.unpack('<I12d', packet)
        calls.append({'operation':operation, 'input':values, 'input_hex':packet.hex(),
                      'returncode':result.returncode, 'output_hex':result.stdout.hex(),
                      'output':list(struct.unpack('<10d',result.stdout))})
    return result


suite = unittest.defaultTestLoader.loadTestsFromNames([
    'test_chambers.NormalRearBindingTests', 'test_chambers.VentedRearNativeTests',
    'test_chambers.ChamberTests'])
stream = io.StringIO()
with patch('subprocess.run', recorded):
    result = unittest.TextTestRunner(stream=stream, verbosity=2).run(suite)
report = stream.getvalue()
(OUT/'test-report.txt').write_text(report)
assert all(hashlib.sha256((ROOT/p).read_bytes()).hexdigest()==h for p,h in hashes.items())
receipt = dict(time_utc=datetime.now(timezone.utc).isoformat(),
               command='python analysis/recovery/chamber-binding/validate.py',
               complete=result.wasSuccessful() and not result.skipped,
               tests=result.testsRun, native_calls=len(calls), skipped=result.skipped,
               failures=[(str(test), detail) for test, detail in result.failures+result.errors],
               scope='Ordinary rear chamber load/output binding, sealed Lined preparation and PR face/power composition',
               limitations=['Original arithmetic with bounded numerical VB6 stubs; no UI or Windows execution.',
                            'Lined setup and frequency block are separately executed prepared-boundary compositions.',
                            'Port correction supplied already selected/rounded; tube-pole x87/libm parity excluded.',
                            'PR radiation-only pressure is derived, while returned face pressure includes mechanical impedance.'],
               rel_tol=2e-12, abs_tol=2e-14, hashes=hashes, calls=calls)
(OUT/'validation.json').write_text(json.dumps(receipt,indent=2)+'\n')
print(report)
print(f'{len(calls)} original-x86 calls; complete={receipt["complete"]}')
sys.exit(not receipt['complete'])
