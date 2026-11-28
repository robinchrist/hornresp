"""Run the focused native and calculator binding tests and preserve the calls."""
import hashlib
import json
from pathlib import Path
import subprocess
import sys
import unittest
from unittest.mock import patch

HERE = Path(__file__).resolve().parent
ROOT = HERE.parents[2]
RUNTIME = HERE.parent / 'hypex-design/native'
ORACLE = RUNTIME / 'oracle'
sys.path[:0] = [str(ROOT / 'tests'), str(ROOT)]
sources = [ROOT / name for name in (
    'hornresp.py', 'hornresp_loudspeaker_wizard.py', 'hornresp_loudspeaker_boxplan.py',
    'hornresp_loudspeaker_controls.py', 'hornresp_driver_conversion.py', 'hornresp_design.py',
    'tests/test_loudspeaker_wizard.py', 'analysis/vb6-current/011262b0.c',
    'analysis/vb6-current/00dcbcc0.c', 'analysis/vb6-current/00dc3bd0.c',
    'analysis/vb6-current/00dc95b0.c', 'hornresp_geometry_tools.py',
    'hornresp_special_offset.py',
    'hornresp_chambers.py', 'hornresp_drivers.py', 'hornresp_multiple_entry.py',
    'hornresp_radiation.py', 'hornresp_segments.py', 'hornresp_topologies.py',
    'hornresp_filter_settings.py', 'hornresp_filters.py', 'hornresp_phase.py',
    'hornresp_chart_export.py', 'hornresp_chart_sample.py', 'hornresp_direct_radiators.py',
    'analysis/initial/extracted/Hornresp.exe', 'analysis/initial/extracted/Hornresp.hlp',
)]
sources += [ROOT / f'analysis/vb6-current/pass-6/{address:08x}.c' for address in (
    0x854590, 0x838E30, 0xD80AA0, 0xD81970, 0xCF0FF0, 0xD57E10,
    0xE4C2B0, 0xE4DC90, 0xDA86D0, 0xDF0B10, 0xE802F0, 0xE7BF90, 0xE7F280,
    0xE98100, 0x1164AF0, 0x10D78C0, 0x10FCA10, 0xCEF970, 0xDF99B0, 0x1165810, 0x1165F30, 0x631AA0,
    0xE4D490, 0xE4E200, 0xE10590, 0xE11A30, 0xE12E40, 0xE14750, 0xE011E0,
    0xDBF490, 0xDBFBB0, 0xDC58E0, 0xDC8560, 0xDC8980, 0xDC8F30, 0xDD0830, 0xD83FC0,
)]
sources += [HERE / name for name in (
    'build.py', 'native_oracle.c', 'validate.py', 'HANDOFF.md', 'native/manifest.json',
    'native/image.bin', 'native/helpers.bin',
)]
sources += [RUNTIME / name for name in ('oracle', 'image.bin', 'vb-image.bin', 'oa2k.image.bin',
                                        'format_support.inc', 'profile_support.inc', 'oleaut_setup.inc')]


def hashes():
    return {str(p.relative_to(ROOT)): hashlib.sha256(p.read_bytes()).hexdigest() for p in sources}


before = hashes()
calls = []
original_run = subprocess.run


def record(command, *args, **options):
    response = original_run(command, *args, **options)
    if command[0] == ORACLE:
        calls.append(dict(input_hex=options['input'].hex(), output_hex=response.stdout.hex(),
                          returncode=response.returncode, stderr=response.stderr.decode()))
    return response


with patch('subprocess.run', record):
    suite = unittest.defaultTestLoader.loadTestsFromName('test_loudspeaker_wizard')
    result = unittest.TextTestRunner(verbosity=2).run(suite)
unchanged = before == hashes()
success = result.wasSuccessful() and not result.skipped and unchanged and len(calls) == 215
receipt = dict(success=success, tests=result.testsRun, native_calls=len(calls), skipped=len(result.skipped),
               source_and_binary_hashes_match_after_test=unchanged, sha256=before, calls=calls)
(HERE / 'validation.json').write_text(json.dumps(receipt, indent=2) + '\n')
print(f'{len(calls)} native calls')
raise SystemExit(0 if success else 1)
