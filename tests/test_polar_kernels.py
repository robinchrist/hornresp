"""Numerical comparisons with Hornresp's original angular kernels."""

from math import asin, degrees, isclose, log10, pi, sqrt
from pathlib import Path
import struct
import subprocess
import unittest

from hornresp_directivity import directivity_grid, horn_directivity

ROOT = Path(__file__).resolve().parents[1]
ORACLE = ROOT/'analysis/recovery/polar/native'
CALLS = []


def native_pattern(operation, values):
    packet = struct.pack('<I12d', operation, *values)
    result = subprocess.run([str(ORACLE/'oracle'), str(ORACLE/'image.bin'), str(ORACLE/'helpers.bin')],
                            input=packet, capture_output=True, timeout=5)
    CALLS.append(dict(operation=operation, input_hex=packet.hex(),
                      output_hex=result.stdout.hex(), exit_code=result.returncode))
    if result.returncode or len(result.stdout) != 80:
        raise AssertionError(f'Original angular kernel failed: {result.returncode}, {result.stderr!r}')
    return struct.unpack('<10d', result.stdout)


class PolarKernelTests(unittest.TestCase):
    def assert_native_pattern(self, expected, result, angle, start=15, count=6):
        actual = (result.correction_db, result.peak_amplitude, result.pattern[0],
                  result.pattern[round(angle)], *result.pattern[start:start+count])
        for i, (left, right) in enumerate(zip(actual, expected)):
            self.assertTrue(isclose(left, right, rel_tol=6e-10, abs_tol=3e-12), f'field {i}: {left} != {right}')

    def check_pattern(self, code, profile, frequency, space, angle, polar, parameter=0,
                      throat=100, mouth=1200, length=32):
        maximum, step = directivity_grid(space)
        expected = native_pattern(351, (code, frequency, throat, mouth, length, angle, space,
                                        34400, maximum, 1 if polar else step, step, parameter))
        result = horn_directivity(frequency, profile, throat, mouth, length, angle_degrees=angle,
                                  radiation_mode=space, polar=polar, parameter=parameter,
                                  cutoff_hz=parameter if profile == 'Tra' else None)
        self.assert_native_pattern(expected, result, angle)
        axis = horn_directivity(frequency, profile, throat, mouth, length, radiation_mode=space,
                                polar=polar, parameter=parameter,
                                cutoff_hz=parameter if profile == 'Tra' else None)
        self.assertAlmostEqual(axis.directivity_index_db, axis.correction_db, places=11)
        return result

    def test_primary_apertures_and_native_control_bindings(self):
        for code, profile, throat in (
                (3, 'Piston', 100), (4, 'Piston', 100), (5, 'Cosine', 0),
                (10, 'Con', 100), (11, 'Exp', 100), (12, 'Par', 100),
                (20, 'Con', 100), (20, 'Cyl', 0), (21, 'Exp', 100), (22, 'Par', 100),
                (110, 'Con', 100), (111, 'Exp', 100), (112, 'Par', 100),
                (111, 'Cyl', 1200), (121, 'Cyl', 0)):
            for frequency, space, angle, polar in (
                    (2000, 2, 18, False), (8000, 4, 40, True), (200, .5, 19, False)):
                with self.subTest(profile=profile, code=code, f=frequency, space=space):
                    self.check_pattern(code, profile, frequency, space, angle, polar, throat=throat)

    def test_curved_aperture_grid_and_fractional_slot(self):
        for code, profile, parameter in ((3,'Piston',0),(10,'Con',0),(13,'Bes',4),(16,'Obl',8)):
            with self.subTest(profile=profile):
                sparse = self.check_pattern(code, profile, 80000, 2, 20, False, parameter)
                dense = self.check_pattern(code, profile, 80000, 2, 20, True, parameter)
                self.assertAlmostEqual(sparse.correction_db, dense.correction_db, places=10)
                self.check_pattern(code, profile, 5000, .5, 19.5, False, parameter)

    def test_power_law_hyperbolic_oblate_and_tractrix(self):
        for code, profile, parameter in (
                (13,'Bes',0), (13,'Bes',1), (13,'Bes',2), (13,'Bes',4), (13,'Bes',12),
                (14,'Hyp',0), (14,'Hyp',.5), (14,'Hyp',1), (14,'Hyp',3.5), (14,'Hyp',5),
                (16,'Obl',1), (19,'Tra',100), (19,'Tra',200)):
            for frequency, space in ((200, 4), (5000, 2), (14000, 4)):
                with self.subTest(profile=profile, parameter=parameter, f=frequency):
                    self.check_pattern(code, profile, frequency, space, 19, True, parameter)

    def test_original_spherical_le_cleach_and_radial_geometry(self):
        for code, profile, fc, parameter, mouth, tangent in (
                (15,'Lec',200,.6,1200,90), (15,'Lec',200,.6,0,55), (18,'Sph',150,1,1200,90),
                (17,'Rad',0,50,1200,90), (17,'Rad',0,250,1200,90), (17,'Rad',0,500,1200,90)):
            for frequency, space in ((200, .5), (2000, 1), (5000, 2), (14000, 4)):
                with self.subTest(profile=profile, parameter=parameter, f=frequency, mouth=mouth):
                    if code == 17:
                        # Limits supplied from the Rad geometry control boundary.
                        difference = sqrt(1200/pi)-sqrt(100/pi)
                        chord = sqrt(32**2+difference**2)
                        center = 16-sqrt(parameter**2-(chord/2)**2)*difference/chord
                        geometry = (degrees(asin(-center/parameter)), parameter,
                                    degrees(asin((32-center)/parameter)), parameter*difference/chord**2)
                    else:
                        geometry = (fc, parameter, tangent, 0)
                    expected = native_pattern(353, (code,frequency,100,mouth,32,19,space,34400,*geometry))
                    result = horn_directivity(frequency, profile, 100, mouth, 32, angle_degrees=19,
                        radiation_mode=space, polar=True, parameter=parameter,
                        cutoff_hz=fc if fc else None, mouth_tangent_angle=tangent)
                    self.assert_native_pattern(expected, result, 19)

    def test_original_beam_composition_fixture(self):
        for frequency, space, width in (
                (100, .5, 82.81924421854173), (100, 2, 180), (2000, 2, 32.76724033458552)):
            maximum, step = directivity_grid(space)
            captured = native_pattern(352, (10, frequency,100,1200,32,19,space,34400,maximum,1,step,0))
            result = horn_directivity(frequency, 'Con', 100, 1200, 32, angle_degrees=19,
                                      radiation_mode=space, polar=True)
            self.assert_native_pattern(captured, result, 19, count=5)
            self.assertAlmostEqual(captured[-1], width, places=9)

    def test_original_level_normalization_after_pattern(self):
        for code, profile, space in ((10,'Con',.5),(11,'Exp',1),(12,'Par',2),(3,'Piston',4)):
            maximum, step = directivity_grid(space)
            captured = native_pattern(354, (code,2000,100,1200,32,19,space,34400,maximum,step,step,95))
            result = horn_directivity(2000, profile, 100, 1200, 32, angle_degrees=19, radiation_mode=space)
            self.assert_native_pattern(captured, result, 19, count=5)
            self.assertAlmostEqual(captured[-1], 95 - 10*log10(4/space) + result.correction_db, places=11)
