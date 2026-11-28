"""Driver Front Volume numeric modes and original geometric boundaries."""

from hashlib import sha256
from math import pi
from pathlib import Path
from struct import pack, unpack
import subprocess
import unittest

from hornresp_driver_front_volume import DriverFrontVolume, driver_front_volume


NATIVE = Path(__file__).resolve().parents[1] / 'analysis/recovery/driver-front-volume/native'
CALLS = []


def native(operation, dimensions):
    packet = pack('<I12d', operation, *dimensions, *([0]*6))
    result = subprocess.run([NATIVE/'oracle', NATIVE/'image.bin', NATIVE/'helpers.bin'],
                            input=packet, capture_output=True, timeout=10)
    CALLS.append(dict(operation=operation, dimensions=dimensions, input_sha256=sha256(packet).hexdigest(),
                      output_sha256=sha256(result.stdout).hexdigest(), exit_code=result.returncode))
    if result.returncode:
        raise AssertionError(f'Original driver front volume failed ({result.returncode}): {result.stderr!r}')
    return unpack('<10d', result.stdout)[0]


class DriverFrontVolumeTests(unittest.TestCase):
    def test_original_volume_and_diameter_plane_area(self):
        cases = (
            (180, 138, 54, 4, 28, 16),
            (180, 138, 54, 4, 28, 40),
            (180, 138, 54, 4, 28, 28),
            (180, 138, 54, 4, 28, 1),
            (180, 138, 54, 4, 28, 55),
            (255.1, 186.2, 72.4, 6.5, 23.7, 21.1),
            (96, 82, 36, 2, 2, 2),
            (73, 51, 0, 0, 16, 16),
            (0, 0, 0, 0, 0, 0),
        )
        for dimensions in cases:
            with self.subTest(dimensions=dimensions):
                result = driver_front_volume(*dimensions)
                self.assertAlmostEqual(result.volume_cm3, native(1, dimensions), delta=1e-10)
                self.assertAlmostEqual(result.cross_section_cm2, native(2, dimensions), delta=1e-10)

    def test_sealing_strip_only_and_litres(self):
        result = driver_front_volume(96, 82, 36, 2, 2, 2)
        self.assertIsInstance(result, DriverFrontVolume)
        self.assertAlmostEqual(result.volume_cm3, pi*48**2*2/1000)
        self.assertAlmostEqual(result.cross_section_cm2, 1.92)
        self.assertAlmostEqual(result.volume_litres, pi*48**2*2/1e6)

    def test_infeasible_dimensions(self):
        bad = (
            ((10, 20, 5, 1, 2, 2), 'diameters'),
            ((40, 20, 25, 1, 2, 2), 'diameters'),
            ((40, 20, 8, 2, 1, 1), 'Suspension'),
            ((40, 20, 8, 2, 10, 15), 'Dust cap'),
            ((40, 20, 8, 2, 10, 5), 'Dust cap'),
            ((40, 20, 8, 2, 10, -1), 'nonnegative'),
            ((40, float('inf'), 8, 2, 10, 9), 'finite'),
        )
        for dimensions, message in bad:
            with self.subTest(dimensions=dimensions), self.assertRaisesRegex(ValueError, message):
                driver_front_volume(*dimensions)
