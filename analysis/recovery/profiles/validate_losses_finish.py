"""Source/input/output receipt for the retained Par failures and normal caller."""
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
names = ['test_special', 'test_filled_horns'] + ['test_profiles_acoustic.AcousticProfileTests.' + name for name in (
    'test_material_preparation_cancellation_inputs', 'test_joined_partial_material_propagation',
    'test_normal_entered_tal_binding', 'test_normal_filling_physical_placement',
    'test_normal_parabolic_entered_tal_binding', 'test_material_boundaries')]
names += ['test_native_oracle.NativeOracleTests.' + name for name in (
    'test_bessel_series_asymptotics_and_branches', 'test_parabolic_coefficients_and_fallbacks',
    'test_propagation_array_prefix')]
suite = unittest.defaultTestLoader.loadTestsFromNames(names)
paths = [ROOT / name for name in ('hornresp_math.py', 'hornresp_special.py', 'hornresp_losses.py',
    'hornresp_segments.py', 'hornresp_profile_losses.py', 'hornresp_topologies.py',
    'tests/test_special.py', 'tests/test_filled_horns.py',
    'tests/test_profiles_acoustic.py', 'tests/test_native_oracle.py',
    'analysis/initial/extracted/Hornresp.exe')]
paths += [HERE / name for name in ('native_oracle.c', 'fixture.inc', 'native_oracle_host.c',
    'build_native_oracle.py', 'validate_losses_finish.py', 'native/oracle', 'native/image.bin',
    'native/helpers.bin', 'native/seh-patches.json')]
paths += [ROOT / 'analysis/vb6-current/pass-6' / name for name in (
    '00aee890.c', '00c05fb0.c', '01112b30.c', '01117470.c', '01165810.c', '011667f0.c')]
calls = []
original_run = subprocess.run


def digest(path):
    return hashlib.sha256(path.read_bytes()).hexdigest()


def recorded_run(command, *args, **kwargs):
    result = original_run(command, *args, **kwargs)
    packet = kwargs.get('input', b'')
    if len(packet) == 100 and Path(command[0]).name == 'oracle':
        for name in command[:3]:
            path = Path(name).resolve()
            if path not in paths:
                paths.append(path)
                hashes[str(path.relative_to(ROOT))] = digest(path)
        operation, *inputs = struct.unpack('<I12d', packet)
        calls.append({'oracle': str(Path(command[0]).relative_to(ROOT)),
            'operation': operation, 'inputs': inputs, 'input_hex': packet.hex(),
            'input_sha256': hashlib.sha256(packet).hexdigest(), 'returncode': result.returncode,
            'output_hex': result.stdout.hex(), 'output_sha256': hashlib.sha256(result.stdout).hexdigest(),
            'outputs': list(struct.unpack('<10d', result.stdout)) if len(result.stdout) == 80 else None,
            'stderr': result.stderr.decode(errors='replace')})
    return result


hashes = {str(path.relative_to(ROOT)): digest(path) for path in paths}
started = time.monotonic()
subprocess.run = recorded_run
try:
    result = unittest.TextTestRunner(verbosity=2).run(suite)
finally:
    subprocess.run = original_run
unchanged = all(digest(ROOT / name) == value for name, value in hashes.items())
success = result.wasSuccessful() and not result.skipped and unchanged and len(calls) > 360
receipt = {'scope': 'Retained lossy Par comparisons, exact cancellation-input primitives, '
    'original normal Con/Exp/Par entered-Tal callers and existing primitive branch/fallback tests. '
    'No full Windows/VB6 runtime, driver application or chart qualification.',
    'success': success, 'tests': result.testsRun, 'skipped': len(result.skipped),
    'native_calls': len(calls), 'elapsed_seconds': time.monotonic() - started,
    'failures': [(str(test), detail) for test, detail in result.failures + result.errors],
    'source_and_binary_hashes_match_after_test': unchanged, 'sha256': hashes,
    'selected_tests': names, 'calls': calls}
(HERE / 'losses-finish-validation.json').write_text(json.dumps(receipt, indent=2) + '\n')
raise SystemExit(0 if success else 1)
