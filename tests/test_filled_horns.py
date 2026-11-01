"""Bounded normal Con/Exp/Par filling: native caller checks and serial assembly."""

import cmath
import math
from pathlib import Path
import struct
import subprocess
import unittest

from hornresp_profile_losses import normal_filled_segment_transfer
from hornresp_segments import propagate_pair, transform_impedance
from hornresp_topologies import HornFilling, NativeHornSegment, horn_load, segment_transfer


ROOT = Path(__file__).resolve().parents[1]
NATIVE = ROOT / "analysis/recovery/profiles/native"
NATIVE_CALLS = []


class FilledHornTests(unittest.TestCase):
    def assertClose(self, actual, expected):
        self.assertTrue(cmath.isclose(actual, expected, rel_tol=3e-11, abs_tol=2e-13),
                        f"{actual!r} != {expected!r}")

    @unittest.skipUnless((NATIVE / "oracle").exists(), "build private profile oracle first")
    def test_original_normal_load_and_forward(self):
        cases = [("Con", 100, 1000, 100, tal, 100, 10000)
                 for tal in (-100, -40, 0, 40, 100)]
        cases += [("Exp", 500, 1000, 70, tal, 250, 5000) for tal in (-30, 30, 100)]
        cases += [("Con", 1000, 100, 60, tal, 75, 2000) for tal in (-25, 25)]
        cases += [("Exp", 200, 200, 50, tal, 150, 5000) for tal in (-30, 30)]
        cases += [("Con", 100, 1000, 100, 40, 100, 0)]
        cases += [("Par", 100, 1000, 100, tal, 100, 1000) for tal in (-40, 0, 40, 100)]
        cases += [("Par", 1000, 100, 50, 70, 200, 1000),
                  ("Par", 200, 200, 50, -30, 150, 5000)]
        for profile, s1, s2, length, tal, frequency, resistivity in cases:
            with self.subTest(case=(profile, s1, s2, length, tal, frequency, resistivity)):
                inputs = [("Con", "Exp", "Par").index(profile), s1, s2, length, tal, frequency, resistivity]
                native = subprocess.run([str(NATIVE / p) for p in ("oracle", "image.bin", "helpers.bin")],
                    input=struct.pack("<I12d", 110, *inputs, *([0] * 5)),
                    capture_output=True, timeout=5)
                self.assertEqual(native.returncode, 0, native.stderr)
                self.assertEqual(len(native.stdout), 80)
                outputs = struct.unpack("<10d", native.stdout)
                NATIVE_CALLS.append({"operation": 110, "inputs": inputs, "outputs": outputs})
                response = horn_load([NativeHornSegment(profile, s1, s2, length)], frequency,
                                     fillings=[HornFilling(resistivity, tal)])
                z = response.throat_impedance
                q = response.volume_velocity_ratios[-1]
                p = response.pressure_per_throat_volume_velocity[-1]
                for actual, expected in zip((z.real, z.imag, q.real, q.imag, p.real, p.imag), outputs[4:]):
                    self.assertClose(actual, expected)
                self.assertClose(p / q, response.mouth_radiation_impedance)

    def test_mixed_serial_composition_and_dissipation(self):
        segments = [NativeHornSegment("Con", 100, 250, 30),
                    NativeHornSegment("Exp", 250, 500, 45),
                    NativeHornSegment("Cyl", 500, 500, 70)]
        fillings = [HornFilling(10000, -40), HornFilling(5000, 30), None]
        frequency, speed, density = 200, 34000, .00118
        response = horn_load(segments, frequency, sound_speed_cm_s=speed,
                             density_g_cm3=density, fillings=fillings,
                             terminal_impedance=.02+.03j)
        k, rho_c = 2 * math.pi * frequency / speed, density * speed
        matrices = [normal_filled_segment_transfer(s.profile, s.throat_area_cm2,
            s.mouth_area_cm2, s.length_cm, frequency, filling.airflow_resistivity_mks,
            tal_percent=filling.tal_percent, sound_speed=speed, density=density,
            density_si=density*1000) if filling else segment_transfer(s, k, rho_c)
            for s, filling in zip(segments, fillings)]
        loads = [.02+.03j]
        for matrix in reversed(matrices):
            loads.append(transform_impedance(matrix, loads[-1]))
        for actual, expected in zip(response.junction_impedances, reversed(loads)):
            self.assertClose(actual, expected)
        q, p = 1+0j, loads[-1]
        for i, matrix in enumerate(matrices, 1):
            q, p = propagate_pair(matrix, q, p)
            self.assertClose(response.volume_velocity_ratios[i], q)
            self.assertClose(response.pressure_per_throat_volume_velocity[i], p)
            self.assertClose(p/q, response.junction_impedances[i])
        powers = [(p*q.conjugate()).real for p, q in zip(
            response.pressure_per_throat_volume_velocity, response.volume_velocity_ratios)]
        self.assertGreater(powers[0], powers[1])
        self.assertGreater(powers[1], powers[2])
        self.assertGreater(powers[2], 0)
        self.assertClose(powers[2], powers[3])

    def test_empty_and_disabled_filling_preserve_lossless(self):
        for profile in ("Con", "Par"):
            segment = NativeHornSegment(profile, 100, 1000, 100)
            baseline = horn_load([segment], 100)
            for fillings in (None, [None], [HornFilling(0, -40)], [HornFilling(10000, 0)]):
                self.assertEqual(horn_load([segment], 100, fillings=fillings), baseline)
            self.assertEqual(horn_load([segment], 100, fillings=[HornFilling(10000, -100)]),
                             horn_load([segment], 100, fillings=[HornFilling(10000, 100)]))

    def test_validation_and_unsupported_scope(self):
        for resistivity in (-1, math.inf, math.nan):
            with self.assertRaises(ValueError):
                HornFilling(resistivity)
        for tal in (-101, 101, 20.5, math.inf, math.nan):
            with self.assertRaises(ValueError):
                HornFilling(10000, tal)
        con = NativeHornSegment("Con", 100, 200, 50)
        for fillings in ([], [None, None], [10000]):
            with self.assertRaises(ValueError):
                horn_load([con], 100, fillings=fillings)
        with self.assertRaises(ValueError):
            horn_load([con], 100, infinite=True, fillings=[HornFilling(10000)])
        for profile in ("Bes", "Hyp", "Cyl"):
            segment = NativeHornSegment(profile, 100, 100, 50)
            for filling in (HornFilling(10000), HornFilling(0), HornFilling(10000, 0)):
                with self.assertRaises(ValueError):
                    horn_load([segment], 100, fillings=[filling])


if __name__ == "__main__":
    unittest.main()
