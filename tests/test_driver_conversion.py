"""Actual frmCalcDriver arithmetic at explicit formatting/rounding boundaries."""
import math
from pathlib import Path
import struct
import subprocess
import unittest

from hornresp_driver_conversion import (
    electromechanical_to_thiele_small_numeric,
    thiele_small_to_electromechanical_numeric,
    electromechanical_to_thiele_small,
    thiele_small_to_electromechanical,
    _scientific_compliance,
)

NATIVE = Path(__file__).resolve().parents[1] / 'analysis/recovery/profiles/native'
FORMATTING = NATIVE.parents[1] / 'runtime-formatting/native'


def original(operation, inputs):
    result = subprocess.run([str(NATIVE / name) for name in ('oracle', 'image.bin', 'helpers.bin')],
        input=struct.pack('<I12d', operation, *inputs, *([0] * (12 - len(inputs)))),
        capture_output=True, timeout=5)
    if result.returncode:
        raise AssertionError((result.returncode, result.stderr))
    return struct.unpack('<10d', result.stdout)


def rounded_original(operation, inputs):
    result = subprocess.run([str(FORMATTING / name) for name in
        ('oracle', 'vb-image.bin', 'oa2k.image.bin', 'helpers.bin', 'horn-image.bin')],
        input=struct.pack('<I12d', operation, *inputs, *([0] * (12 - len(inputs)))),
        capture_output=True, timeout=5)
    if result.returncode:
        raise AssertionError((result.returncode, result.stderr))
    return result.stdout


class DriverConversionTests(unittest.TestCase):
    @unittest.skipUnless((FORMATTING / 'oracle').exists(), 'build isolated runtime formatter first')
    def test_original_rounded_conversion_fields(self):
        cases = [(500, 6, 40, 100, .4, 5, 34400, .001205),
                 (50, 3, 100, 2, .7, 3, 34400, .001205),
                 (1000, 8, 25, 300, .25, 10, 34400, .001205),
                 (500, 6, 40, 100, .4, 5, 34000, .00118),
                 (500.005, 6.005, 40, 100, .4, 5, 34400, .001205)]
        for cms in (.0002805, .0002804999999999995):
            vas = (cms * ((.001205 * 34400**2) * 500**2)) / 1e6
            cases.append((500, 6, 40, vas, .4, 5, 34400, .001205))
        for case in cases:
            sd, re, fs, vas, qes, qms, speed, density = case
            actual = thiele_small_to_electromechanical(sd, re, fs, vas, qes, qms,
                sound_speed_cm_s=speed, density_g_cm3=density)
            for locale in (0x409, 0x407):
                with self.subTest(direction='forward', case=case, locale=locale):
                    expected = struct.unpack('<10d', rounded_original(10, [*case, locale]))
                    self.assertEqual((actual.sd_cm2, actual.re_ohm, actual.bl_tm,
                        actual.cms_m_per_n, actual.rms_ns_per_m, actual.mmd_grams), expected[:6])
        cases = [(500, 6, 10, .0003, 2, 50, 34400, .001205),
                 (50, 3, 5, .0005, 1, 5, 34400, .001205),
                 (1000, 8, 20, .0002, 4, 150, 34400, .001205),
                 (500, 6, 10, .0003, 2, 50, 34000, .00118),
                 (500.005, 6.005, 10, .0003, 2, 50, 34400, .001205)]
        raw = electromechanical_to_thiele_small_numeric(500, 6, 10, .0003, 2, 50)
        omega = 2 * math.pi * raw.fs_hz
        bl = math.sqrt(6 / ((omega * .0003) * .3334))
        rms = 1 / ((omega * .0003) * 1.2344)
        cases.append((500, 6, bl, .0003, rms, 50, 34400, .001205))
        from hornresp_rounding import round_r8
        result = electromechanical_to_thiele_small(*cases[-1][:6])
        self.assertEqual(result.qts, .262)
        self.assertNotEqual(result.qts, round_r8((.3334 * 1.2344) / (.3334 + 1.2344), 3))
        for case in cases:
            sd, re, bl, cms, rms, mmd, speed, density = case
            actual = electromechanical_to_thiele_small(sd, re, bl, cms, rms, mmd,
                sound_speed_cm_s=speed, density_g_cm3=density)
            for locale in (0x409, 0x407):
                with self.subTest(direction='inverse', case=case, locale=locale):
                    expected = struct.unpack('<10d', rounded_original(11, [*case, locale]))
                    self.assertEqual((actual.sd_cm2, actual.re_ohm, actual.fs_hz, actual.vas_litres,
                        actual.qes, actual.qms, actual.qts), expected[:7])
                    self.assertTrue(math.isclose(actual.mms_grams, expected[7], rel_tol=2e-12, abs_tol=2e-14))

    @unittest.skipUnless((FORMATTING / 'oracle').exists(), 'build isolated runtime formatter first')
    def test_original_scientific_compliance_boundaries(self):
        for value in (.0002805149806220252, math.nextafter(.0002805, 0),
                      .0002804999999999995, .0009995, 1e-6):
            text, parsed = _scientific_compliance(value)
            for locale in (0x409, 0x407):
                packet = rounded_original(0, [value, 0x27f, locale])
                header = struct.unpack('<4d', packet[:32])
                expected = packet[32:32+2*int(header[2])].decode('utf-16le')
                self.assertEqual(expected, text if locale == 0x409 else text.replace('.', ','))
                self.assertEqual(parsed, header[3])
        self.assertEqual(_scientific_compliance(.0002804999999999995), ('2.81E-04', .000281))
        self.assertEqual(format(.0002804999999999995, '.2E'), '2.80E-04')

    @unittest.skipUnless((NATIVE / 'oracle').exists(), 'build private profile oracle first')
    def test_original_prepared_forward(self):
        cases = [(500, 6, 40, 100, .4, 5, .000281, 34400, .001205),
                 (50, 3, 100, 2, .7, 3, .000561, 34400, .001205),
                 (1000, 8, 25, 300, .25, 10, .000210, 34400, .001205),
                 (200, 4, 60, 20, .5, 4, .000351, 34400, .001205),
                 (500, 6, 40, 100, .4, 5, .000293, 34000, .00118)]
        for case in cases:
            with self.subTest(case=case):
                sd, re, fs, vas, qes, qms, cms, speed, density = case
                expected = original(111, case)
                actual = thiele_small_to_electromechanical_numeric(sd, re, fs, vas, qes, qms,
                    prepared_cms_m_per_n=cms, sound_speed_cm_s=speed, density_g_cm3=density)
                for py, native in zip((actual.raw_cms_m_per_n, actual.prepared_cms_m_per_n,
                                       actual.mmd_grams, actual.bl_tm, actual.rms_ns_per_m), expected):
                    self.assertTrue(math.isclose(py, native, rel_tol=2e-12, abs_tol=2e-14), (py, native))
                self.assertEqual(expected[5], 2)  # Both original scientific-format calls reached.
                self.assertNotEqual(actual.raw_cms_m_per_n, actual.prepared_cms_m_per_n)

    @unittest.skipUnless((NATIVE / 'oracle').exists(), 'build private profile oracle first')
    def test_original_inverse_before_quality_rounding(self):
        cases = [(500, 6, 10, .0003, 2, 50, 34400, .001205),
                 (50, 3, 5, .0005, 1, 5, 34400, .001205),
                 (1000, 8, 20, .0002, 4, 150, 34400, .001205),
                 (200, 4, 8, .00035, 1.5, 20, 34400, .001205),
                 (500, 6, 10, .0003, 2, 50, 34000, .00118)]
        # One versus two iterations at the original strict bracket-width stop.
        cases += [(500, 6, 10, (1 / (2 * math.pi * upper))**2, 2, 1000, 34400, .001205)
                  for upper in (.0001999, .0002001)]
        for case in cases:
            with self.subTest(case=case):
                sd, re, bl, cms, rms, mmd, speed, density = case
                expected = original(112, case)
                actual = electromechanical_to_thiele_small_numeric(sd, re, bl, cms, rms, mmd,
                    sound_speed_cm_s=speed, density_g_cm3=density)
                for py, native in zip((actual.fs_hz, actual.vas_litres / 1000,
                                       actual.qes_before_rounding, actual.qms_before_rounding), expected):
                    self.assertTrue(math.isclose(py, native, rel_tol=2e-12, abs_tol=2e-14), (py, native))
                self.assertFalse(hasattr(actual, 'qts'))

    def test_prepared_boundary_and_invalid_inputs(self):
        values = (500, 6, 40, 100, .4, 5)
        with self.assertRaises(TypeError):
            thiele_small_to_electromechanical_numeric(*values)
        low = thiele_small_to_electromechanical_numeric(*values, prepared_cms_m_per_n=.000280)
        high = thiele_small_to_electromechanical_numeric(*values, prepared_cms_m_per_n=.000281)
        self.assertEqual(low.raw_cms_m_per_n, high.raw_cms_m_per_n)
        self.assertNotEqual(low.mmd_grams, high.mmd_grams)
        for invalid in (0, -1, math.inf, math.nan):
            with self.assertRaises(ValueError):
                thiele_small_to_electromechanical_numeric(*values, prepared_cms_m_per_n=invalid)
            with self.assertRaises(ValueError):
                electromechanical_to_thiele_small_numeric(500, 6, 10, invalid, 2, 50)
        with self.assertRaises(ValueError):
            thiele_small_to_electromechanical_numeric(*values, prepared_cms_m_per_n=1)
        with self.assertRaises(ValueError):
            thiele_small_to_electromechanical(500, 6, 40, 100, .4, 1e20)
        with self.assertRaises(ValueError):
            electromechanical_to_thiele_small(500, 6, 10, 1e6, 2, 1000)


if __name__ == '__main__':
    unittest.main()
