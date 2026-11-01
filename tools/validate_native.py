"""Run the reconstruction tests and preserve native inputs, outputs and hashes."""

import hashlib
import io
import json
import math
from pathlib import Path
import struct
import subprocess
import sys
import unittest
from unittest.mock import patch

root = Path(__file__).resolve().parents[1]
sys.path.insert(0, str(root))
suite = unittest.defaultTestLoader.discover(str(root / 'tests'))

oracle = root / 'analysis/native-oracle'
assert (oracle / 'oracle').is_file(), 'Run tools/build_native_oracle.py first'
original = subprocess.run
cases = []


def recorded(command, *args, **kwargs):
    executable = Path(command[0]) if isinstance(command, (list, tuple)) and command else None
    payload = kwargs.get('input')
    if executable is None or executable.name != 'oracle' or not isinstance(payload, bytes) or len(payload) != 100:
        return original(command, *args, **kwargs)
    operation, *values = struct.unpack('<I12d', payload)
    arguments = [str(Path(arg).relative_to(root)) if str(arg).startswith(str(root) + '/') else str(arg)
                 for arg in command[1:]]
    case = {'oracle': str(executable.relative_to(root)), 'operation': operation,
            'arguments': arguments, 'input_hex': payload.hex(),
            'inputs': [value if math.isfinite(value) else str(value) for value in values]}
    cases.append(case)
    try:
        result = original(command, *args, **kwargs)
    except subprocess.CalledProcessError as error:
        case['exit_code'] = error.returncode
        raise
    else:
        case['exit_code'] = result.returncode
        if len(result.stdout) == 80:
            outputs = struct.unpack('<10d', result.stdout)
            # Native exceptional-domain tests deliberately return NaNs; retain exact bits.
            case['outputs'] = [value if math.isfinite(value) else str(value) for value in outputs]
            case['output_hex'] = result.stdout.hex()
        return result


report = io.StringIO()
with patch.object(subprocess, 'run', recorded):
    result = unittest.TextTestRunner(stream=report, verbosity=2).run(suite)
paths = ['analysis/initial/extracted/Hornresp.exe',
         'analysis/native-oracle/image.bin', 'analysis/native-oracle/helpers.bin',
         'analysis/native-oracle/oracle', 'analysis/native-oracle/seh-patches.json',
         'analysis/native-oracle/prefix-stop.json',
         'analysis/native-oracle/group-delay-calls.json',
         'analysis/native-oracle/phase-pipeline-exits.json',
         'tools/build_native_oracle.py', 'tools/native_oracle.c',
         'tools/native_oracle_host.c', 'tools/validate_native.py']
paths += [str(p.relative_to(root)) for p in sorted(root.glob('hornresp*.py'))]
paths += [str(p.relative_to(root)) for p in sorted((root / 'tests').glob('test_*.py'))]
for fixture in sorted((root / 'analysis/recovery').iterdir()):
    if not (fixture / 'native/oracle').exists():
        continue
    paths += [str(p.relative_to(root)) for p in sorted(fixture.iterdir())
              if p.suffix in ('.c', '.py', '.inc')]
    paths += [str(p.relative_to(root)) for p in sorted((fixture / 'native').iterdir())
              if p.name == 'oracle' or p.suffix in ('.bin', '.json')]
by_oracle = {}
for case in cases:
    by_oracle[case['oracle']] = by_oracle.get(case['oracle'], 0) + 1
receipt = {'tests': result.testsRun, 'failures': len(result.failures),
           'errors': len(result.errors), 'skipped': len(result.skipped),
           'native_calls': len(cases), 'calls_by_oracle': by_oracle, 'cases': cases,
           'sha256': {p: hashlib.sha256((root / p).read_bytes()).hexdigest() for p in paths}}
(oracle / 'test-report.txt').write_text(report.getvalue())
(oracle / 'validation.json').write_text(json.dumps(receipt, indent=2, allow_nan=False) + '\n')
print(report.getvalue(), end='')
print(f'{len(cases)} native calls recorded')
sys.exit(0 if result.wasSuccessful() and not result.skipped and cases else 1)
