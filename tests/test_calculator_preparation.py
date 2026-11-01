"""Original preparation arithmetic -> actual VB rounding -> native numeric load."""
import cmath
import math
import struct
import unittest

from hornresp import DriverParameters, NativeHornSegment, RearChamber, calculate_horn
from test_drivers_native import ORACLE, native_driver
from test_runtime_rounding import RUNTIMES, native_round


@unittest.skipUnless(RUNTIMES and (ORACLE/'oracle').exists(), 'Build driver and runtime oracles')
class CalculatorPreparationTests(unittest.TestCase):
    def assertClose(self, actual, expected):
        self.assertTrue(cmath.isclose(actual, expected, rel_tol=3e-11, abs_tol=2e-13), (actual, expected))

    def test_thermal_resistance_into_main_driver(self):
        horn = [NativeHornSegment('Con', 100, 400, 50)]
        for advanced in (False, True):
            driver = DriverParameters(500, 80, .0003, 6, 15, 2, .5,
                lossy_coil=(6, .0003, .001, .03, 20) if advanced else None)
            for temperature in (20, 120):
                response = calculate_horn(100, horn, driver, source_resistance=.1, temperature_c=temperature)
                preparation = native_driver(571 if advanced else 570,
                                             (temperature, 1, 6, 6)+(0,)*8)
                resistance = native_round(RUNTIMES[0], 2, preparation[1], 2)[0]
                load = response.horn.throat_impedance
                original = native_driver(158 if advanced else 156,
                    (100, 500, 80, .0003, resistance, 15, 2, .5, load.real, load.imag, 0, 0))
                self.assertClose(response.driver.volume_velocity, complex(*original[7:9])*1e-6)
                self.assertClose(response.main_driver.electrical_power, original[6])
                self.assertEqual(driver.resistance, 6)

    def test_rounded_extra_port_length_load_and_output(self):
        horn = [NativeHornSegment('Con', 100, 400, 50)]
        driver = DriverParameters(500, 80, .0003, 6, 15, 2, .5)
        chamber = RearChamber(30, 50, 10, port_extra_correction=True)
        raw = native_driver(122, (math.sqrt(50/math.pi), 2, 1)+(0,)*9)
        added = native_round(RUNTIMES[0], 2, raw[1], 2)[0]
        self.assertEqual(chamber.added_port_length(), added)
        response = calculate_horn(100, horn, driver, chamber, radiation='combined')
        explicit = calculate_horn(100, horn, driver, RearChamber(30, 50, 10, added), radiation='combined')
        self.assertEqual(response, explicit)
        original = native_driver(582, (100, 30, 0, 50, 10, added, 2, 0)+(0,)*4)
        self.assertClose(response.rear_impedance, complex(*original[:2]))

    def test_preparation_boundaries(self):
        horn = [NativeHornSegment('Con', 100, 400, 50)]
        driver = DriverParameters(500, 80, .0003, 6, 15, 2, .5)
        for options in (dict(temperature_c=math.nan), dict(temperature_c=True),
                        dict(temperature_c=120, filter_response=.5),
                        dict(temperature_c=120, drive_mode='velocity')):
            with self.assertRaises(ValueError):
                calculate_horn(100, horn, driver, **options)
        with self.assertRaises(ValueError):
            RearChamber(30, 50, 10, 1, port_extra_correction=True)

    def test_fractional_temperature_original_formatting(self):
        from test_driver_conversion import rounded_original
        driver = DriverParameters(500, 80, .0003, 6, 15, 2, .5)
        horn = [NativeHornSegment('Con', 100, 400, 50)]
        for temperature in (20.5, math.nextafter(20.5, 0), -20.5, -.4):
            output = rounded_original(2, (temperature, 0x27f, 0x409))
            prepared = struct.unpack('<4d', output[:32])[3]
            fractional = calculate_horn(100, horn, driver, temperature_c=temperature)
            explicit = calculate_horn(100, horn, driver, temperature_c=prepared)
            self.assertEqual(fractional, explicit)


if __name__ == '__main__':
    unittest.main()
