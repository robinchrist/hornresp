"""Original frmWavefront numerical iteration and editable grid workflow."""

from math import cos, pi
from pathlib import Path
import struct
import subprocess
from tempfile import TemporaryDirectory
import unittest

from hornresp_wavefront import WavefrontDesign, WavefrontSimulation, WavefrontSource, _advance_wave, _wave_sweeps


NATIVE = Path(__file__).resolve().parents[1]/'analysis/recovery/wavefront/native'
CALLS = []


def original(values):
    packet = struct.pack('<I12d', 360, *values)
    call = subprocess.run([str(NATIVE/name) for name in ('oracle', 'image.bin', 'helpers.bin')],
                          input=packet, capture_output=True, timeout=6)
    CALLS.append(dict(operation=360, input_hex=packet.hex(), output_hex=call.stdout.hex(),
                      exit_code=call.returncode))
    if call.returncode or len(call.stdout) != 80:
        raise AssertionError(f'Original frmWavefront error {call.returncode}: {call.stderr.hex()}')
    return struct.unpack('<10d', call.stdout)


class WavefrontTests(unittest.TestCase):
    def test_original_walls_sweeps_absorption_and_sources(self):
        cases = (
            (1, 0, 0, 0, 0, 2, 100, 0, .02, 1, 23, 1),
            (1, 1, 0, 0, 0, 2, 100, 0, .02, 0, 15, .8),
            (4, 3, 1, -20, .00023, 2, 700, -.5, .02, 1, 23, .87),
            (7, 2, -1, 0, .00039, 1.5, 350, .25, 0, 0, 17, .93),
            (12, 3, 2, 20, .001, 2.5, 500, 0, .03, 1, 29, .99),
        )
        for case in cases:
            with self.subTest(case=case):
                steps, layout, sources, drive_db, delay, cell, f, baseline, seed, forward, sample, border = case
                walls = [False]*49
                walls[16], walls[17] = bool(layout&1), bool(layout&2)
                sweeps = _wave_sweeps(7, walls)
                p = [seed*((i*7)%13-6) for i in range(49)]
                q = [seed*((i*3)%11-5) for i in range(49)]
                gains = [border if i%7 == 1 or i//7 == 1 else 1 for i in range(49)]
                phase = 0.
                for _ in range(steps):
                    _advance_wave(p, q, sweeps[forward], gains, .25)
                    forward = not forward
                    phase += .25
                    if sources:
                        amplitude = 10**(drive_db/20)
                        drive = amplitude*cos(f*(pi*cell/34400*(phase-baseline)-2*pi*delay))
                        p[24], q[24] = drive*(-1 if sources == -1 else 1), 0
                    if sources == 2:
                        p[31], q[31] = -drive, 0
                expected = original(case)
                output = tuple(v for i in range(sample,sample+4) for v in (p[i],q[i])) + (phase,forward)
                for actual, wanted in zip(output,expected):
                    self.assertAlmostEqual(actual,wanted,places=12)

    def test_public_source_layout_file_and_legacy_numeric_delay(self):
        design = WavefrontDesign(27, 2.5)
        design.wall_box((2,3), (10,12))
        design.wall_line((13,6), (16,11))
        design.point_source((2,5), power_db=-6, delay=3.5, delay_unit='ms', reverse=True)
        design.driver_source((18,6), (18,8), power_db=9, delay=1.5, delay_unit='cm')
        self.assertNotIn((2,5), design.walls)
        self.assertEqual(design.sources[17,7].side, -1)
        self.assertEqual(design.sources[18,7].side, 0)
        self.assertEqual(design.sources[19,7].side, 1)
        self.assertEqual(design.to_wfs().splitlines()[1+27*5+2], 'AABB' + chr(71) + '3.5')
        with TemporaryDirectory() as tmp:
            path = Path(tmp)/'test.wfs'
            design.save(path)
            restored = WavefrontDesign.open(path)
        self.assertEqual(restored.to_wfs(), design.to_wfs())
        legacy = design.to_wfs().replace('AABB'+chr(71)+'3.5', 'AABB3,5')
        self.assertEqual(WavefrontDesign.from_wfs(legacy).sources[2,5], WavefrontSource(0,3.5,'ms',True))
        with self.assertRaisesRegex(ValueError, 'element count'):
            WavefrontDesign.from_wfs('10\nX\nW\n')

    def test_public_frame_aliasing_and_reset(self):
        design = WavefrontDesign(27, 2)
        design.point_source((13,13), reverse=True, delay=2, delay_unit='elements')
        design.set_wall((12,13))
        simulator = WavefrontSimulation(design, 1500)
        self.assertFalse(simulator.aliasing)
        step = simulator.advance()
        self.assertEqual((len(step.pressure),len(step.pressure[0])),(27,27))
        self.assertAlmostEqual(step.time_seconds, 2/(8*34400))
        self.assertAlmostEqual(step.pressure[13][13], -cos(2*pi*1500*(step.time_seconds-4/34400)))
        self.assertEqual(step.pressure[13][12], 0)
        later = simulator.advance(3)
        self.assertNotEqual(later.pressure[13][14], 0)
        self.assertEqual(later.pressure[13][12], 0)
        cleared = simulator.reset()
        self.assertEqual(cleared.time_seconds, 0)
        self.assertEqual(sum(map(sum,cleared.pressure)), 0)
        self.assertTrue(WavefrontSimulation(design, 2500).aliasing)
