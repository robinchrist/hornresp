"""Focused normal Con/Exp Tal binding receipt; no historical grids are rerun."""
import hashlib
import importlib.util
import json
from pathlib import Path
import struct
import subprocess
import sys
import unittest

ROOT = Path(__file__).resolve().parents[3]
HERE = Path(__file__).resolve().parent
sys.path.insert(0, str(ROOT))
spec = importlib.util.spec_from_file_location('normal_filling_tests', ROOT/'tests/test_profiles_acoustic.py')
module = importlib.util.module_from_spec(spec)
spec.loader.exec_module(module)
suite = unittest.TestSuite(module.AcousticProfileTests(name) for name in (
    'test_normal_entered_tal_binding', 'test_normal_filling_physical_placement'))
original_run = subprocess.run
calls = []


def recorded_run(command, *args, **kwargs):
    result = original_run(command, *args, **kwargs)
    if Path(command[0]) == HERE/'native/oracle':
        operation, *inputs = struct.unpack('<I12d', kwargs['input'])
        calls.append({'operation': operation, 'inputs': inputs, 'returncode': result.returncode,
                      'outputs': list(struct.unpack('<10d', result.stdout)) if result.returncode == 0 else None,
                      'stderr': result.stderr.decode(errors='replace')})
    return result


subprocess.run = recorded_run
try:
    result = unittest.TextTestRunner(verbosity=2).run(suite)
finally:
    subprocess.run = original_run
paths = [ROOT/p for p in ('hornresp_profile_losses.py', 'hornresp_losses.py', 'hornresp_segments.py',
                          'hornresp_math.py', 'hornresp_radiation.py', 'tests/test_profiles_acoustic.py')]
paths += [HERE/p for p in ('native_oracle.c', 'fixture.inc', 'native_oracle_host.c',
                           'build_native_oracle.py', 'validate_normal_filling.py',
                           'native/image.bin', 'native/helpers.bin', 'native/oracle', 'native/seh-patches.json')]
paths += [ROOT/'analysis/initial/extracted/Hornresp.exe']
source = ROOT/'analysis/vb6-current/pass-6/fresh-check-20261101T045317Z'
paths += [next(source.glob('worker-*/'+name)) for name in
          ('00d7b130.c', '00e761c0.c', '00df99b0.c', '00dd2f30.c', '00dd5830.c',
           '01165810.c', '011667f0.c', '00da86d0.c')]
success = result.wasSuccessful() and not result.skipped and len(calls) == 12
receipt = {'scope': 'Bounded numeric-string/control fixture: entered integer Tal key handler D7B130, actual E761C0 segment1 preparation, complete DD2F30 finite normal load, original11667F0 forward helper. Not Windows UI or full driver application.',
           'success': success, 'tests': result.testsRun, 'skipped': len(result.skipped),
           'native_calls': len(calls), 'failures': [(str(t), detail) for t, detail in result.failures+result.errors],
           'tolerance': {'relative': 3e-11, 'absolute': 2e-13},
           'sha256': {str(p.relative_to(ROOT)): hashlib.sha256(p.read_bytes()).hexdigest() for p in paths},
           'calls': calls}
(HERE/'normal-filling-validation.json').write_text(json.dumps(receipt, indent=2)+'\n')
raise SystemExit(0 if success else 1)
