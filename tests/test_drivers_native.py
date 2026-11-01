"""Full 0xa1feb0 original-x86 comparisons through a private numeric fixture."""
import cmath
import math
from pathlib import Path
import struct
import subprocess
import unittest

from hornresp_chambers import chamber_compliance, chamber_load, cylindrical_port_load
from hornresp_drivers import (DriveLimits, driver_network, main_driver_network,
                              thermal_driver_resistance, thermal_resistance_multiplier)
from hornresp_radiation import piston_radiation_impedance

ROOT = Path(__file__).resolve().parents[1]
ORACLE = ROOT / 'analysis/recovery/drivers_chambers/native'


def native_driver(operation, inputs):
    result = subprocess.run([str(ORACLE / 'oracle'), str(ORACLE / 'image.bin'),
                             str(ORACLE / 'helpers.bin')], input=struct.pack('<I12d', operation, *inputs),
                            capture_output=True, check=True, timeout=5)
    return struct.unpack('<10d', result.stdout)


def driver_case(operation, values):
    f, sd, mass, cms, re, bl, rms, le, volume, port_area, port_length, leakage = values
    front = piston_radiation_impedance(sd, 2, 2 * math.pi * f / 34400, 34400, .001205)
    port = cylindrical_port_load(f, port_area, port_length)
    rear = chamber_load(f, port, chamber_compliance(volume), leakage)
    result = driver_network(f, sd, mass, cms, re, bl, rms, le, front, rear,
                            source_resistance=.1,
                            loss_compliance=.0002 if operation & 1 else None,
                            lossy_coil=(re, .0003, .001, .03, 20) if operation & 2 else None)
    return [result.spl, abs(result.velocity), result.front_acoustic_power,
            result.mechanical_impedance.real, result.mechanical_impedance.imag,
            result.electrical_impedance.real, result.electrical_impedance.imag,
            result.pressure, result.volume_velocity.real, result.volume_velocity.imag]


def cases():
    for operation in range(100, 104):
        for frequency in (1, 10, 30, 55, 100, 300, 1000, 5000):
            for leakage in (0, -.1, .05):
                for driver in ((500, 80, .0003, 6, 15, 2, .5),
                               (120, 12, .0007, 3.2, 5, .5, .15)):
                    yield operation, (frequency, *driver, 30, 50, 10, leakage)


class ThermalPreparationTests(unittest.TestCase):
    def test_unrounded_resistance(self):
        self.assertEqual(thermal_resistance_multiplier(), 1)
        self.assertEqual(thermal_driver_resistance(6, 20), 6)
        self.assertEqual(thermal_driver_resistance(6, 120), 8.394)
        self.assertEqual(thermal_driver_resistance(0, 120), 0)

    def test_invalid_preparation(self):
        for temperature in (math.inf, -math.inf, math.nan):
            with self.subTest(temperature=temperature), self.assertRaises(ValueError):
                thermal_resistance_multiplier(temperature)
        for resistance in (-1, math.inf, math.nan):
            with self.subTest(resistance=resistance), self.assertRaises(ValueError):
                thermal_driver_resistance(resistance, 120)


@unittest.skipUnless((ORACLE / 'oracle').exists(), 'Build private driver native oracle first')
class ThermalNativeTests(unittest.TestCase):
    def test_thermal_preparation_boundary(self):
        cases = [(operation, temperature) for operation in (570, 571)
                 for temperature in (None, 20, 0, 120)]
        cases += [(570, 19), (570, 21)]
        for operation, temperature in cases:
            values = (temperature if temperature is not None else 0, temperature is not None,
                      6, 4.5, 0, 0, 0, 0, 0, 0, 0, 0)
            resistance = 6 if operation == 570 else 4.5
            reference = (thermal_resistance_multiplier(temperature),
                         thermal_driver_resistance(resistance, temperature),
                         -1 if temperature is not None else 0, 0)
            with self.subTest(operation=operation, temperature=temperature):
                for actual, expected in zip(native_driver(operation, values), reference):
                    self.assertTrue(math.isclose(actual, expected, rel_tol=2e-12, abs_tol=2e-14),
                                    f'{actual!r} != {expected!r}')


@unittest.skipUnless((ORACLE / 'oracle').exists(), 'Build private driver native oracle first')
class DriverNativeTests(unittest.TestCase):
    def test_invalid_drive_limits(self):
        for arguments in ({'input_power': -1}, {'peak_displacement_mm': math.nan},
                          {'terminal_voltage': math.inf}, {'driver_count': 0}):
            with self.subTest(arguments=arguments), self.assertRaises(ValueError):
                DriveLimits(**arguments)

    def test_main_passive_network(self):
        from hornresp_filters import passive_filter_response, le_cleach_filter_response
        for operation in range(470, 566):
            mode, group = (operation-470) % 16, (operation-470) // 16
            if group % 2 == 0:
                base = ((2, 47, 1.5), (8, 100, .8), (1, 22, 2.2), (12, 68, .3))
                components = tuple(('P' if group == 4 and n % 2 == 0 else 'S',
                                    *(0 if group == 2 or (group == 4 and c == n % 3) else value
                                      for c, value in enumerate(branch))) for n, branch in enumerate(base))
                arguments = {'passive_branches': components}
                network = passive_filter_response
            else:
                base = (2, 47, 22, 1.5, 8, 100, 1, 22, 2.2, 12, 68, .3)
                components = tuple(0 if group == 3 or (group == 5 and n % 3 == 1) else value
                                   for n, value in enumerate(base))
                arguments = {'le_cleach_components': components}
                network = le_cleach_filter_response
            for frequency in (5, 30, 100, 700, 5000):
                for front, rear in ((.01+.02j, .004-.01j), (.001+0j, .002+.01j)):
                    values = (frequency, 500, 80, .0003, 6, 15, 2, .5,
                              front.real, front.imag, rear.real, rear.imag)
                    expected = main_driver_network(
                        frequency, 500, 80, .0003, 6, 15, 2, .5, front, rear,
                        source_resistance=.1, series_count=2 if mode & 4 else 1,
                        parallel_count=3 if mode & 4 else 1,
                        bl_multiplier=.73 if mode & 8 else 1,
                        loss_compliance=.0002 if mode & 1 else None,
                        lossy_coil=(6, .0003, .001, .03, 20) if mode & 2 else None, **arguments)
                    amplitude, phase, _ = network(frequency, expected.unit_electrical_impedance, components, .1)
                    reference = (expected.input_electrical_impedance.real, expected.input_electrical_impedance.imag,
                                 amplitude, phase, expected.branch_current.real, expected.branch_current.imag,
                                 expected.volume_velocity.real, expected.volume_velocity.imag,
                                 expected.electrical_power, expected.terminal_voltage_magnitude)
                    with self.subTest(operation=operation, values=values):
                        for index, (actual, want) in enumerate(zip(native_driver(operation, values), reference)):
                            if index in (6, 7):
                                actual *= 1e-6
                            self.assertTrue(math.isclose(actual, want, rel_tol=2e-12, abs_tol=2e-14),
                                            f'output {index}: {actual!r} != {want!r}')

    def test_exclusive_filter_modes(self):
        branches = (('S', 0, 0, 0),) * 4
        for arguments in ({'passive_branches': branches, 'filter_response': .6+.2j},
                          {'passive_branches': branches, 'le_cleach_components': (0,) * 12},
                          {'passive_branches': branches, 'drive_mode': 'velocity'}):
            with self.subTest(arguments=arguments), self.assertRaises(ValueError):
                main_driver_network(100, 500, 80, .0003, 6, 15, 2, .5, .01+.02j, **arguments)

    def test_main_maximum_drive(self):
        for operation in range(250, 458):
            mode, group = (operation - 250) % 16, (operation - 250) // 16
            thresholds = [100, 50, 10, 80, 5]
            if 1 <= group <= 5:
                thresholds[group-1] = .001
            elif group == 6:
                thresholds = [None] * 5
            elif 7 <= group <= 11:
                thresholds = [value if index == group-7 else None for index, value in enumerate(thresholds)]
            elif group == 12:
                thresholds = [0] * 5
            limits = DriveLimits(*thresholds, driver_count=36 if mode & 4 else 1)
            for frequency in (30, 100, 1000):
                for front, rear in ((.01+.02j, .004-.01j), (.001+0j, .002+.01j)):
                    values = (frequency, 500, 80, .0003, 6, 15, 2, .5,
                              front.real, front.imag, rear.real, rear.imag)
                    expected = main_driver_network(
                        frequency, 500, 80, .0003, 6, 15, 2, .5, front, rear,
                        source_resistance=.1, series_count=2 if mode & 4 else 1,
                        parallel_count=3 if mode & 4 else 1,
                        filter_response=cmath.rect(.6, .4) if mode & 8 else 1+0j,
                        bl_multiplier=.73 if mode & 8 else 1,
                        loss_compliance=.0002 if mode & 1 else None,
                        lossy_coil=(6, .0003, .001, .03, 20) if mode & 2 else None,
                        drive_limits=limits)
                    reference = (*expected.branch_current_limits, expected.limiting_constraint,
                                 abs(expected.system_current), expected.electrical_power,
                                 expected.terminal_voltage_magnitude, expected.peak_displacement_mm)
                    with self.subTest(operation=operation, values=values):
                        for index, (actual, want) in enumerate(zip(native_driver(operation, values), reference)):
                            self.assertTrue(math.isclose(actual, want, rel_tol=2e-12, abs_tol=2e-14),
                                            f'output {index}: {actual!r} != {want!r}')

    def test_main_driver_prefix(self):
        for operation in range(140, 156):
            mode = operation - 140
            for frequency in (5, 30, 100, 700, 5000):
                for resistance in (.01, .25, 3.25, 6, 6.01, 6.99, 20, 999.99):
                    for front, rear in ((.01+.02j, .004-.01j), (.03-.07j, 0j),
                                        (.001+0j, .002+.01j), (0j, 0j)):
                        values = (frequency, 500, 80, .0003, resistance, 15, 2, .5,
                                  front.real, front.imag, rear.real, rear.imag)
                        expected = main_driver_network(
                            frequency, 500, 80, .0003, resistance, 15, 2, .5, front, rear,
                            source_resistance=.1, series_count=2 if mode & 4 else 1,
                            parallel_count=3 if mode & 4 else 1,
                            filter_response=cmath.rect(.6, .4) if mode & 8 else 1+0j,
                            bl_multiplier=.73 if mode & 8 else 1,
                            loss_compliance=.0002 if mode & 1 else None,
                            lossy_coil=(resistance, .0003, .001, .03, 20) if mode & 2 else None)
                        reference = (expected.mechanical_impedance.real, expected.mechanical_impedance.imag,
                                     expected.system_electrical_impedance.real, expected.system_electrical_impedance.imag,
                                     expected.branch_current.real, expected.branch_current.imag,
                                     expected.volume_velocity.real, expected.volume_velocity.imag,
                                     expected.electrical_power, expected.terminal_voltage_magnitude)
                        with self.subTest(operation=operation, values=values):
                            for index, (actual, want) in enumerate(zip(native_driver(operation, values), reference)):
                                if index in (6, 7):
                                    actual *= 1e-6  # Native flow is cm3/s; compare in the API's m3/s.
                                self.assertTrue(math.isclose(actual, want, rel_tol=2e-12, abs_tol=2e-14),
                                                f'output {index}: {actual!r} != {want!r}')

    def test_main_driver_outputs(self):
        for operation in range(156, 236):
            mode = (operation - 140) % 16
            leakage = .05 if 172 <= operation < 188 or operation >= 220 else 0
            drive_mode = 'velocity' if 188 <= operation < 204 else 'acceleration' if 204 <= operation < 220 else 'voltage'
            rear_fraction = .4 if operation >= 220 else 1
            for frequency in (10, 100, 1000):
                for front, rear in ((.01+.02j, .004-.01j), (.001+0j, .002+.01j), (0j, 0j)):
                    values = (frequency, 500, 80, .0003, 6, 15, 2, .5,
                              front.real, front.imag, rear.real, rear.imag)
                    expected = main_driver_network(
                        frequency, 500, 80, .0003, 6, 15, 2, .5, front, rear,
                        source_resistance=.1, series_count=2 if mode & 4 else 1,
                        parallel_count=3 if mode & 4 else 1,
                        filter_response=cmath.rect(.6, .4) if mode & 8 else 1+0j,
                        bl_multiplier=.73 if mode & 8 else 1,
                        loss_compliance=.0002 if mode & 1 else None,
                        lossy_coil=(6, .0003, .001, .03, 20) if mode & 2 else None,
                        leakage_resistance=leakage, drive_mode=drive_mode,
                        rear_radiation_fraction=rear_fraction)
                    reference = (expected.front_acoustic_power, expected.rear_acoustic_power,
                                 abs(expected.velocity), expected.peak_displacement_mm,
                                 abs(expected.system_current), expected.terminal_voltage_magnitude,
                                 expected.electrical_power, expected.volume_velocity.real,
                                 expected.volume_velocity.imag, leakage)
                    with self.subTest(operation=operation, values=values):
                        for index, (actual, want) in enumerate(zip(native_driver(operation, values), reference)):
                            if index in (7, 8):
                                actual *= 1e-6
                            self.assertTrue(math.isclose(actual, want, rel_tol=2e-12, abs_tol=2e-14),
                                            f'output {index}: {actual!r} != {want!r}')

    def test_main_advanced_coil_singularities(self):
        for coil in ((6, .0003, 0, .03, 20), (6, .0003, .001, 0, 20),
                     (6, .0003, .001, .03, 0)):
            with self.subTest(coil=coil), self.assertRaises(ZeroDivisionError):
                main_driver_network(100, 500, 80, .0003, 6, 15, 2, .5,
                                    .01+.02j, lossy_coil=coil)

    def test_original_driver_path(self):
        for operation, values in cases():
            with self.subTest(operation=operation, values=values):
                for actual, expected in zip(native_driver(operation, values), driver_case(operation, values)):
                    self.assertTrue(cmath.isclose(actual, expected, rel_tol=2e-12, abs_tol=2e-14),
                                    f'{actual!r} != {expected!r}')

    def test_injected_acoustic_loads(self):
        for operation in range(104, 108):
            for frequency in (5, 30, 100, 700, 5000):
                for front, rear in ((.01+.02j, .004-.01j), (.03-.07j, 0j),
                                    (.001+0j, .002+.01j), (0j, 0j)):
                    values=(frequency,500,80,.0003,6,15,2,.5,front.real,front.imag,rear.real,rear.imag)
                    expected=driver_network(frequency,500,80,.0003,6,15,2,.5,front,rear,
                                            source_resistance=.1,
                                            loss_compliance=.0002 if operation&1 else None,
                                            lossy_coil=(6,.0003,.001,.03,20) if operation&2 else None)
                    reference=[expected.spl,abs(expected.velocity),expected.front_acoustic_power,
                               expected.mechanical_impedance.real,expected.mechanical_impedance.imag,
                               expected.electrical_impedance.real,expected.electrical_impedance.imag,
                               expected.pressure,expected.volume_velocity.real,expected.volume_velocity.imag]
                    with self.subTest(operation=operation,values=values):
                        for actual,want in zip(native_driver(operation,values),reference):
                            self.assertTrue(cmath.isclose(actual,want,rel_tol=2e-12,abs_tol=2e-14),
                                            f'{actual!r} != {want!r}')

    def test_forced_motion(self):
        for operation in range(108,116):
            mode='velocity' if operation<112 else 'acceleration'
            for frequency in (5,30,100,700,5000):
                values=(frequency,500,80,.0003,6,15,2,.5,.01,.02,.004,-.01)
                expected=driver_network(frequency,500,80,.0003,6,15,2,.5,.01+.02j,.004-.01j,
                                        source_resistance=.1,drive_mode=mode,
                                        loss_compliance=.0002 if operation&1 else None,
                                        lossy_coil=(6,.0003,.001,.03,20) if operation&2 else None)
                reference=[expected.spl,abs(expected.velocity),expected.front_acoustic_power,
                           expected.mechanical_impedance.real,expected.mechanical_impedance.imag,
                           expected.electrical_impedance.real,expected.electrical_impedance.imag,
                           expected.pressure]
                with self.subTest(operation=operation,frequency=frequency):
                    for actual,want in zip(native_driver(operation,values),reference):
                        self.assertTrue(cmath.isclose(actual,want,rel_tol=2e-12,abs_tol=2e-14),
                                        f'{actual!r} != {want!r}')

    def test_native_configuration_scaling(self):
        from hornresp_drivers import scale_driver_parameters
        for coil_mode in (0,1,2):
            for first_series,first_parallel in ((1,1),(2,1),(1,3),(2,3)):
                for second_series,second_parallel in ((1,1),(3,1),(1,2),(3,2)):
                    values=(500,80,.0003,6,15,2,.5,first_series,first_parallel,
                            second_series,second_parallel,coil_mode)
                    with self.subTest(values=values):
                        for actual,want in zip(native_driver(121,values),scale_driver_parameters(*values)):
                            self.assertTrue(cmath.isclose(actual,want,rel_tol=2e-12,abs_tol=2e-14))

    def test_lossy_inductance_force_factor(self):
        from hornresp_drivers import lossy_inductance_factor
        for resistance in (1,6,20):
            for inductance in (-1,0,.001,.1,1,10,100,10000):
                for enabled in (False,True):
                    values=(resistance,inductance,enabled,0,0,0,0,0,0,0,0,0)
                    with self.subTest(values=values):
                        actual=native_driver(127,values)[0]
                        expected=lossy_inductance_factor(resistance,inductance,enabled)
                        self.assertTrue(cmath.isclose(actual,expected,rel_tol=2e-12,abs_tol=2e-14))


class CombinedRadiationNativeTests(unittest.TestCase):
    @unittest.skipUnless((ORACLE/'oracle').exists(), 'Build private driver native oracle first')
    def test_combined_pressure(self):
        from hornresp_drivers import combined_radiation_pressure
        for frequency in (10,100,1000):
            for front,rear in ((1+2j,3-1j),(1j,2j),(-1+0j,2+0j),(1+2j,1+2j)):
                for spacing in (0,10,100):
                    for power in ((1,.2),(0,.1)):
                        values=(frequency,*power,front.real,front.imag,rear.real,rear.imag,2,spacing,0,0,0)
                        with self.subTest(values=values):
                            actual=native_driver(131,values)[0]
                            expected=combined_radiation_pressure(frequency,*power,front,rear,2,spacing)
                            self.assertTrue(math.isclose(actual,expected,rel_tol=2e-12,abs_tol=2e-14),
                                            f'{actual!r} != {expected!r}')
