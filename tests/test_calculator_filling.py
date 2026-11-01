"""Filled normal horn to original main-driver numeric boundary."""
import cmath
import math
import struct
import subprocess
import unittest

from hornresp import DriverParameters, HornFilling, NativeHornSegment, ProfileHorn, calculate_horn
from test_drivers_native import ORACLE, native_driver
from test_filled_horns import NATIVE


class FilledCalculatorTests(unittest.TestCase):
    def assertClose(self, actual, expected):
        self.assertTrue(cmath.isclose(actual, expected, rel_tol=3e-11, abs_tol=2e-13),
                        f"{actual!r} != {expected!r}")

    def test_unsupported_filling_scope(self):
        driver = DriverParameters(500, 80, .0003, 6, 15, 2, .5)
        horn = [NativeHornSegment("Con", 100, 400, 50)]
        for kwargs in ({"infinite": True}, {"topology": "TH"}, {"topology": "OD"}):
            with self.assertRaises(ValueError):
                calculate_horn(100, horn, driver, fillings=[HornFilling(10000)], **kwargs)
        with self.assertRaises(ValueError):
            calculate_horn(100, ProfileHorn("Exp", 100, 400, 50), driver,
                           fillings=[HornFilling(10000)])

    @unittest.skipUnless((NATIVE / "oracle").exists() and (ORACLE / "oracle").exists(),
                         "Build private profile and driver oracles first")
    def test_native_load_mouth_and_main_power_convention(self):
        driver = DriverParameters(500, 80, .0003, 6, 15, 2, .5)
        for profile, tal, resistivity in (("Con", -40, 10000), ("Exp", 40, 10000),
                                          ("Con", 100, 10000), ("Exp", -100, 10000),
                                          ("Con", 0, 10000), ("Exp", 40, 0),
                                          ("Par", -30, 10000), ("Par", 80, 10000)):
            horn = [NativeHornSegment(profile, 100, 1000, 100)]
            response = calculate_horn(100, horn, driver, source_resistance=.1,
                                      fillings=[HornFilling(resistivity, tal)])
            packet = struct.pack("<I12d", 110, ("Con", "Exp", "Par").index(profile), 100, 1000, 100,
                                 tal, 100, resistivity, 0, 0, 0, 0, 0)
            raw = subprocess.run([str(NATIVE / p) for p in ("oracle", "image.bin", "helpers.bin")],
                                  input=packet, capture_output=True, check=True, timeout=5)
            native = struct.unpack("<10d", raw.stdout)
            load, mouth_q, mouth_p = complex(*native[4:6]), complex(*native[6:8]), complex(*native[8:10])
            main = native_driver(156, (100, 500, 80, .0003, 6, 15, 2, .5, load.real, load.imag, 0, 0))
            driver_q = complex(*main[7:9])*1e-6
            with self.subTest(profile=profile, tal=tal, resistivity=resistivity):
                self.assertClose(response.horn.throat_impedance, load)
                self.assertClose(response.driver.volume_velocity, driver_q)
                self.assertClose(response.mouth_volume_velocity, driver_q*mouth_q)
                self.assertClose(response.mouth_pressure, driver_q*mouth_p*1e5)
                self.assertClose(response.driver.front_acoustic_power, main[0])
                self.assertClose(response.pressure, math.sqrt(1.205*344*main[0]/(2*math.pi)))
                transmitted = (response.mouth_pressure*response.mouth_volume_velocity.conjugate()).real
                if tal and resistivity:
                    self.assertLess(transmitted, main[0])
                else:
                    self.assertClose(transmitted, main[0])


if __name__ == "__main__":
    unittest.main()
