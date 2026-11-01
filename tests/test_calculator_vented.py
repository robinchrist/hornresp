"""Normal vented calculator output composed with original main/port arithmetic."""
import cmath
import math
import unittest

from hornresp import DriverParameters, NativeHornSegment, RearChamber, calculate_horn
from hornresp_chambers import chamber_compliance
from test_drivers_native import ORACLE, native_driver


class VentedCalculatorTests(unittest.TestCase):
    def assertClose(self, actual, expected):
        self.assertTrue(cmath.isclose(actual, expected, rel_tol=3e-11, abs_tol=2e-14),
                        f"{actual!r} != {expected!r}")

    def test_output_requires_supported_rear_radiator(self):
        driver = DriverParameters(500, 80, .0003, 6, 15, 2, .5)
        horn = [NativeHornSegment("Con", 100, 400, 50)]
        for rear in (None, RearChamber(30)):
            with self.subTest(rear=rear), self.assertRaises(ValueError):
                calculate_horn(100, horn, driver, rear, radiation="rear")
        with self.assertRaises(ValueError):
            calculate_horn(100, horn, driver, RearChamber(30, 50, 10), spacing_cm=25)

    @unittest.skipUnless((ORACLE / "oracle").exists(), "Build private driver oracle first")
    def test_native_vented_output_and_selection(self):
        driver = DriverParameters(500, 80, .0003, 6, 15, 2, .5)
        horn = [NativeHornSegment("Con", 100, 400, 50)]
        for frequency, length, added, leakage in ((100, 10, 0, 0), (100, 10, 0, .05),
                                                  (100, 0, 0, 0), (300, 10, 2.25, .05)):
            rear = RearChamber(30, 50, length, added, leakage)
            front = calculate_horn(frequency, horn, driver, rear, source_resistance=.1)
            load = front.horn.throat_impedance
            native = native_driver(172 if leakage else 156,
                (frequency, 500, 80, .0003, 6, 15, 2, .5,
                 load.real, load.imag, front.rear_impedance.real, front.rear_impedance.imag))
            flow = complex(*native[7:9])  # Original main returns cm³/s.
            pressure = flow * front.rear_impedance
            mouth = native_driver(580, (frequency, chamber_compliance(30), 0, 0, leakage,
                flow.real, flow.imag, pressure.real, pressure.imag, 50, length, added))
            rear_flow, rear_pressure = complex(*mouth[:2])*1e-6, complex(*mouth[2:4])/10
            with self.subTest(frequency=frequency, length=length, added=added, leakage=leakage):
                self.assertClose(front.driver.volume_velocity, flow*1e-6)
                self.assertClose(front.rear_mouth_volume_velocity, rear_flow)
                self.assertClose(front.rear_mouth_pressure, rear_pressure)
                self.assertClose((rear_pressure*rear_flow.conjugate()).real, native[1])
                self.assertClose(front.pressure, front.driver.pressure)
                for radiation, spacing in (("rear", 0), ("combined", 0), ("combined", 25)):
                    response = calculate_horn(frequency, horn, driver, rear,
                        source_resistance=.1, radiation=radiation, spacing_cm=spacing)
                    expected = native_driver(131, (frequency,
                        native[0] if radiation == "combined" else 0, native[1],
                        response.mouth_volume_velocity.real, response.mouth_volume_velocity.imag,
                        rear_flow.real, rear_flow.imag, 2, spacing, 0, 0, 0))[0]
                    self.assertClose(response.pressure, expected)
                    self.assertClose(response.spl, 20*math.log10(expected/.00002))
                    self.assertClose(response.driver.spl, front.driver.spl)


if __name__ == "__main__":
    unittest.main()
