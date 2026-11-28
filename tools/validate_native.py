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
    if executable is None or executable.name != 'oracle' or not isinstance(payload, bytes):
        return original(command, *args, **kwargs)
    if len(payload) < 4:
        return original(command, *args, **kwargs)
    operation, = struct.unpack_from('<I', payload)
    streamed = len(payload) > 512 or executable.parent.parent.name == 'time-domain'
    header = payload[:100] if streamed else payload
    # Record mixed-layout packets verbatim. Their trailing flags are not doubles.
    values = (struct.unpack_from(f'<{(len(header)-4)//8}d', header, 4)
              if len(header) % 8 == 4 else ())
    arguments = [str(Path(arg).relative_to(root)) if str(arg).startswith(str(root) + '/') else str(arg)
                 for arg in command[1:]]
    case = {'oracle': str(executable.relative_to(root)), 'operation': operation,
            'arguments': arguments, 'input_hex': header.hex(),
            'inputs': [value if math.isfinite(value) else str(value) for value in values]}
    if streamed:
        case['input_bytes'] = len(payload)
        case['input_sha256'] = hashlib.sha256(payload).hexdigest()
    cases.append(case)
    try:
        result = original(command, *args, **kwargs)
    except subprocess.CalledProcessError as error:
        case['exit_code'] = error.returncode
        raise
    else:
        case['exit_code'] = result.returncode
        text_output = executable.parent.parent == root / 'analysis/recovery/chart-export' or (
            executable.parent.parent == root / 'analysis/recovery/geometry-tools/formatting')
        if len(result.stdout) == 80 and not text_output:
            outputs = struct.unpack('<10d', result.stdout)
            # Native exceptional-domain tests deliberately return NaNs; retain exact bits.
            case['outputs'] = [value if math.isfinite(value) else str(value) for value in outputs]
            case['output_hex'] = result.stdout.hex()
        else:
            case['output_bytes'] = len(result.stdout)
            case['output_sha256'] = hashlib.sha256(result.stdout).hexdigest()
            if len(result.stdout) <= 1024:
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
         'tools/native_oracle_host.c', 'tools/validate_native.py',
         'analysis/recovery/design-tools/alignment-tables.json']
paths += [str(p.relative_to(root)) for p in sorted(root.glob('hornresp*.py'))]
paths += [str(p.relative_to(root)) for p in sorted((root / 'tests').glob('test_*.py'))]
for pattern in ('dat/prepare_legacy.py', 'dat/native-*.*', 'dat/native-migrations/*.dat',
                'dat/examples/*.txt', 'dat/examples/*.dat', 'record-exchange/native-*.*',
                'room-gain/native-*.tsv', 'chart-export/native-*.txt', 'multiple-entry/native-*.*'):
    paths.extend(str(p.relative_to(root)) for p in sorted((root / 'analysis/recovery').glob(pattern)))
for fixture in sorted((root / 'analysis/recovery').iterdir()):
    if not (fixture / 'native/image.bin').is_file() and not (fixture / 'native/oracle').is_file():
        continue
    paths += [str(p.relative_to(root)) for p in sorted(fixture.iterdir())
              if p.suffix in ('.c', '.py', '.inc')
              and p != root / 'analysis/recovery/wavefront/native_oracle.c']
    for native in sorted(fixture.rglob('native*')):
        # Some forms share the runtime host but supply their own private image.
        if not (native / 'image.bin').is_file() and not (native / 'oracle').is_file():
            continue
        if native.parent != fixture:
            paths += [str(p.relative_to(root)) for p in sorted(native.parent.iterdir())
                      if p.suffix in ('.c', '.py', '.inc')]
        paths += [str(p.relative_to(root)) for p in sorted(native.iterdir())
                  if p.suffix in ('.json', '.c', '.h', '.inc', '.ld')]
# Include the actual mapped image and helper paths even for a nested fixture
# or a host binary shared between several forms.
invoked_files = {arg for case in cases for arg in (case['oracle'], *case['arguments'])}
paths.extend(sorted(p for p in invoked_files if (root / p).is_file() and p not in paths))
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
