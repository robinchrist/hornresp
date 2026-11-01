"""Public driver options composed with original main-driver arithmetic."""
import cmath
from dataclasses import replace
import math
import unittest

from hornresp import DriveLimits, DriverParameters, NativeHornSegment, RearChamber, calculate_horn, scale_driver_parameters
from test_drivers_native import ORACLE, native_driver

DRIVER = DriverParameters(500, 80, .0003, 6, 15, 2, .5)
HORN = [NativeHornSegment("Con", 100, 400, 50)]
LADDER = (('S', 2, 47, 1.5), ('S', 8, 100, .8), ('S', 1, 22, 2.2), ('S', 12, 68, .3))
LE_CLEACH = (2, 47, 22, 1.5, 8, 100, 1, 22, 2.2, 12, 68, .3)


class CalculatorDriveTests(unittest.TestCase):
    def assertClose(self, actual, expected):
        self.assertTrue(cmath.isclose(actual, expected, rel_tol=3e-11, abs_tol=2e-14),
                        f"{actual!r} != {expected!r}")

    def test_option_validation(self):
        for kwargs in ({'series_count': 0}, {'parallel_count': 1.5}, {'series_count': True},
                       {'drive_mode': 'unknown'}, {'drive_mode': 'velocity', 'voltage': -1},
                       {'drive_limits': {}}, {'passive_branches': LADDER[:3]},
                       {'passive_branches': (('S', -1, 0, 0),)*4},
                       {'le_cleach_components': (math.nan,)*12},
                       {'le_cleach_components': (0,)*11},
                       {'passive_branches': LADDER, 'filter_response': .5},
                       {'passive_branches': LADDER, 'le_cleach_components': LE_CLEACH},
                       {'passive_branches': LADDER, 'drive_mode': 'velocity'}):
            with self.subTest(kwargs=kwargs), self.assertRaises(ValueError):
                calculate_horn(100, HORN, DRIVER, **kwargs)

    @unittest.skipUnless((ORACLE/'oracle').exists(), 'Build driver oracle first')
    def test_counts_and_forced_motion(self):
        for drive_mode, operation in (('voltage', 156), ('velocity', 188), ('acceleration', 204)):
            for mode in (0, 4, 7):
                driver = replace(DRIVER, loss_compliance=.0002 if mode & 1 else None,
                                 lossy_coil=(6, .0003, .001, .03, 20) if mode & 2 else None)
                response = calculate_horn(100, HORN, driver, RearChamber(30), source_resistance=.1,
                    series_count=2 if mode & 4 else 1, parallel_count=3 if mode & 4 else 1,
                    drive_mode=drive_mode)
                front, rear = response.horn.throat_impedance, response.rear_impedance
                actual = native_driver(operation+mode, (100, 500, 80, .0003, 6, 15, 2, .5,
                    front.real, front.imag, rear.real, rear.imag))
                with self.subTest(mode=mode, drive_mode=drive_mode):
                    main = response.main_driver
                    expected = (main.front_acoustic_power, main.rear_acoustic_power,
                        abs(main.velocity), main.peak_displacement_mm, abs(main.system_current),
                        main.terminal_voltage_magnitude, main.electrical_power)
                    for py, native in zip(expected, actual):
                        self.assertClose(py, native)
                    self.assertClose(response.driver.volume_velocity, complex(*actual[7:9])*1e-6)
                    self.assertClose(response.pressure, math.sqrt(1.205*344*actual[0]/(2*math.pi)))
                    count = 6 if mode & 4 else 1
                    self.assertClose(main.total_acoustic_power, (actual[0]+actual[1])*count)

    @unittest.skipUnless((ORACLE/'oracle').exists(), 'Build driver oracle first')
    def test_maximum_output_constraints(self):
        for group in (0, 1, 2, 3, 4, 5, 12):
            thresholds = [100, 50, 10, 80, 5]
            if 1 <= group <= 5:
                thresholds[group-1] = .001
            elif group == 12:
                thresholds = [0]*5
            response = calculate_horn(100, HORN, DRIVER, RearChamber(30), source_resistance=.1,
                series_count=2, parallel_count=3, drive_limits=DriveLimits(*thresholds, driver_count=36))
            front, rear = response.horn.throat_impedance, response.rear_impedance
            actual = native_driver(250+16*group+4, (100, 500, 80, .0003, 6, 15, 2, .5,
                front.real, front.imag, rear.real, rear.imag))
            main = response.main_driver
            expected = (*main.branch_current_limits, main.limiting_constraint, abs(main.system_current),
                main.electrical_power, main.terminal_voltage_magnitude, main.peak_displacement_mm)
            with self.subTest(group=group):
                for py, native in zip(expected, actual):
                    self.assertClose(py, native)
        self.assertEqual(response.main_driver.limiting_constraint, 1)
        self.assertEqual(response.spl, -990)

    @unittest.skipUnless((ORACLE/'oracle').exists(), 'Build driver oracle first')
    def test_passive_main_binding(self):
        for group, kwargs in ((0, {'passive_branches': LADDER}),
                              (1, {'le_cleach_components': LE_CLEACH}),
                              (2, {'passive_branches': (('S', 0, 0, 0),)*4}),
                              (3, {'le_cleach_components': (0,)*12})):
            for mode in (0, 7):
                driver = replace(DRIVER, loss_compliance=.0002 if mode & 1 else None,
                                 lossy_coil=(6, .0003, .001, .03, 20) if mode & 2 else None)
                response = calculate_horn(100, HORN, driver, RearChamber(30), source_resistance=.1,
                    series_count=2 if mode & 4 else 1, parallel_count=3 if mode & 4 else 1, **kwargs)
                front, rear = response.horn.throat_impedance, response.rear_impedance
                actual = native_driver(470+16*group+mode, (100, 500, 80, .0003, 6, 15, 2, .5,
                    front.real, front.imag, rear.real, rear.imag))
                with self.subTest(group=group, mode=mode):
                    self.assertClose(response.driver.electrical_impedance, complex(*actual[:2]))
                    self.assertClose(response.main_driver.branch_current, complex(*actual[4:6]))
                    self.assertClose(response.driver.volume_velocity, complex(*actual[6:8])*1e-6)
                    self.assertClose(response.main_driver.electrical_power, actual[8])
                    self.assertClose(response.main_driver.terminal_voltage_magnitude, actual[9])

    def test_prepared_driver_count_scaling(self):
        effective = DriverParameters(*scale_driver_parameters(500, 80, .0003, 6, 15, 2, .5,
                                                               area_series=2, area_parallel=3))
        response = calculate_horn(100, HORN, effective)
        self.assertEqual(effective.area_cm2, 3000)
        self.assertClose(response.driver.volume_velocity, response.driver.velocity*.3)


if __name__ == '__main__':
    unittest.main()
