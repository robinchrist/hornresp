"""Geometry invariants and isolated original-profile export comparisons."""
import math
from pathlib import Path
import struct
import subprocess
import unittest

from hornresp_profiles import profile_radius, profile_area, profile_coordinates, le_cleach_profile

ROOT = Path(__file__).resolve().parents[1]
NATIVE = ROOT / "analysis/recovery/profiles/native"
CASES = [
    ("Con", 100, 1000, 100, 0, 100),
    ("Con", 1000, 100, 23.7, 0, 100),
    ("Con", 100, 100, 19, 0, 100),
    ("Exp", 100, 1000, 100, 0, 100),
    ("Exp", 1000, 100, 23.7, 0, 100),
    ("Exp", 100, 100, 19, 0, 100),
    ("Par", 100, 1000, 100, 0, 100),
    ("Par", 1000, 100, 23.7, 0, 100),
    ("Bes", 100, 1000, 100, 3.5, 100),
    ("Bes", 100, 1000, 31, -2, 100),
    ("Bes", 1000, 100, 23.7, -4.7, 100),
    ("Hyp", 100, 1000, 100, 0, 100),
    ("Hyp", 100, 1000, 31, 0.5, 100),
    ("Hyp", 100, 1000, 100, 1, 100),
    ("Hyp", 100, 1000, 100, 2, 100),
    ("Hyp", 1000, 100, 23.7, 2, 100),
    ("Hyp", 100, 1000, 100, 99999.99, 100),
    ("Obl", 100, 1000, 100, 5, 100),
    ("Obl", 20, 3000, 43, 0, 100),
    ("Rad", 100, 1000, 100, 300, 100),
    ("Rad", 1000, 100, 23.7, 30, 100),
    ("Sph", 100, 1000, 100, 1, 100),
    ("Sph", 100, 1000, 90, 0.5, 100),
    ("Sph", 20, 3000, 43, 0.7, 70),
    ("Tra", 100, 1000, 100, 0, 100),
    ("Tra", 20, 3000, 43, 0, 70),
]
LABELS = ["Con", "Exp", "Par", "Bes", "Hyp", "Obl", "Rad", "Sph", "Tra"]


def native_profile(case, selected):
    profile, s1, s2, length, parameter, cutoff = case
    values = [LABELS.index(profile), s1, s2, length, parameter, cutoff, 34400, selected]
    result = subprocess.run([str(NATIVE / "oracle"), str(NATIVE / "image.bin"), str(NATIVE / "helpers.bin")],
                            input=struct.pack("<I12d", 100, *values, *([0] * 4)),
                            capture_output=True, timeout=5)
    if result.returncode:
        raise AssertionError(f"native {case} failed: {result.returncode}: {result.stderr!r}")
    return struct.unpack("<10d", result.stdout)


class ProfileTests(unittest.TestCase):
    def test_basic_endpoints_and_special_cases(self):
        for profile in ("Con", "Exp", "Par"):
            self.assertAlmostEqual(profile_area(profile, 100, 1000, 100, 0), 100)
            self.assertAlmostEqual(profile_area(profile, 100, 1000, 100, 100), 1000)
        for exponent, profile in ((1, "Par"), (2, "Con"), (99999, "Exp")):
            self.assertEqual(profile_radius("Bes", 100, 1000, 100, 37, parameter=exponent),
                             profile_radius(profile, 100, 1000, 100, 37))
        self.assertAlmostEqual(profile_area("Bes", 100, 1000, 100, 37, parameter=0), 100)
        self.assertAlmostEqual(profile_radius("Hyp", 100, 1000, 100, 37, parameter=1),
                               profile_radius("Exp", 100, 1000, 100, 37))

    def test_explicit_limits(self):
        with self.assertRaises(ValueError):
            profile_radius("Lec", 100, 1000, 100, 20)
        for values in ((0, 1000, 100, 20), (100, 1000, 0, 0), (100, 1000, 100, 101)):
            with self.assertRaises(ValueError):
                profile_radius("Con", *values)
        with self.assertRaises(ValueError):
            profile_radius("Sph", 100, 1000, 100, 20, parameter=1)

    @unittest.skipUnless((NATIVE / "oracle").exists(), "build private profile oracle first")
    def test_original_profile_export_grid(self):
        for case in CASES:
            profile, s1, s2, length, parameter, cutoff = case
            coordinates = profile_coordinates(profile, s1, s2, length, parameter=parameter, cutoff_hz=cutoff)
            for index, (x, radius) in enumerate(coordinates):
                with self.subTest(case=case, index=index):
                    result = native_profile(case, index)
                    self.assertEqual(result[5], x)
                    self.assertTrue(math.isclose(radius, result[6], rel_tol=2e-12, abs_tol=2e-12),
                                    (radius, result[6]))
                    self.assertEqual(result[7], len(coordinates) - 1)


class LeCleachTests(unittest.TestCase):
    @unittest.skipUnless((NATIVE / "oracle").exists(), "build private profile oracle first")
    def test_original_construction(self):
        for s1, s2, cutoff, parameter, tangent in (
            (100, 1000, 100, 0, 90), (100, 1000, 100, 0.5, 90),
            (100, 1000, 100, 1, 90), (100, 1000, 100, 2, 90),
            (20, 3000, 70, 0.7, 90), (100, 0, 100, 1, 45),
            (100, 0, 100, 1, 90), (100, 0, 100, 1, 135)):
            translated = le_cleach_profile(s1, s2, cutoff, parameter, mouth_tangent_angle=tangent)
            count = len(translated["coordinates"])
            selected = sorted({1, 2, 3, 4, count // 4, count // 2, count,
                               translated["mouth_index"], translated["maximum_x_index"]})
            for index in selected:
                with self.subTest(s1=s1, s2=s2, cutoff=cutoff, parameter=parameter, tangent=tangent, index=index):
                    values = [s1, s2, cutoff, parameter, tangent, 34400, index]
                    result = subprocess.run([str(NATIVE / "oracle"), str(NATIVE / "image.bin"), str(NATIVE / "helpers.bin")],
                                            input=struct.pack("<I12d", 101, *values, *([0] * 5)),
                                            capture_output=True, timeout=5)
                    self.assertEqual(result.returncode, 0, result.stderr)
                    native = struct.unpack("<10d", result.stdout)
                    expected = [translated["slopes"][index - 1], *translated["coordinates"][index - 1],
                                count, translated["mouth_index"], translated["maximum_x_index"],
                                translated["maximum_radius_index"], translated["mouth_tangent_angle"]]
                    for actual, reference in zip(expected, native):
                        self.assertTrue(math.isclose(actual, reference, rel_tol=2e-10, abs_tol=2e-10), (actual, reference))


class ProfileVolumeTests(unittest.TestCase):
    @unittest.skipUnless((NATIVE / "oracle").exists(), "build private profile oracle first")
    def test_original_volume_dispatcher(self):
        from hornresp_profiles import profile_volume
        cases = CASES + [("Bes", 100, 1000, 100, -1, 100),
                         ("Hyp", 100, 1000, 100, 101, 100),
                         ("Hyp", 100, 1000, 31, 1000, 100)]
        cases += [("Lec", 100, s2, 100, t, 100) for s2 in (1000, 20000) for t in (0, 0.5, 1, 2)]
        labels = LABELS + ["Lec"]
        for case in cases:
            profile, s1, s2, length, parameter, cutoff = case
            with self.subTest(case=case):
                values = [labels.index(profile), s1, s2, length, parameter, cutoff, 34400]
                result = subprocess.run([str(NATIVE / "oracle"), str(NATIVE / "image.bin"), str(NATIVE / "helpers.bin")],
                                        input=struct.pack("<I12d", 104, *values, *([0] * 5)),
                                        capture_output=True, timeout=5)
                self.assertEqual(result.returncode, 0, result.stderr)
                native = struct.unpack("<10d", result.stdout)
                expected = profile_volume(profile, s1, s2, length, parameter=parameter, cutoff_hz=cutoff)
                for actual, reference in zip(expected, native):
                    self.assertTrue(math.isclose(actual, reference, rel_tol=2e-11, abs_tol=2e-11), (actual, reference))

    @unittest.skipUnless((NATIVE / "oracle").exists(), "build private profile oracle first")
    def test_original_le_cleach_export(self):
        from hornresp_profiles import le_cleach_export
        for mouth_area in (1000, 10000, 20000):
            for parameter in (0, 0.5, 1, 2):
                shape = le_cleach_profile(100, mouth_area, 100, parameter)
                length = round(shape["coordinates"][min(shape["mouth_index"], shape["maximum_x_index"]) - 1][0], 2)
                expected = le_cleach_export(100, mouth_area, 100, parameter, length=length)
                for index in range(len(expected)):
                    with self.subTest(mouth_area=mouth_area, parameter=parameter, index=index):
                        values = [9, 100, mouth_area, length, parameter, 100, 34400, index]
                        result = subprocess.run([str(NATIVE / "oracle"), str(NATIVE / "image.bin"), str(NATIVE / "helpers.bin")],
                                                input=struct.pack("<I12d", 103, *values, *([0] * 4)),
                                                capture_output=True, timeout=5)
                        self.assertEqual(result.returncode, 0, result.stderr)
                        native = struct.unpack("<10d", result.stdout)
                        self.assertEqual(len(expected) - 1, native[7])
                        for actual, reference in zip(expected[index], native[5:7]):
                            self.assertTrue(math.isclose(actual, reference, rel_tol=2e-10, abs_tol=2e-10), (actual, reference))
