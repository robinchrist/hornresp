"""Filter Wizard bindings compared with the original x86 chart callbacks."""

from cmath import rect
from math import isclose, log10
from struct import unpack
import unittest

from hornresp import (ActiveFilter, Crossover, DirectRadiator, DriveLimits, DriverParameters,
                      EqualizerBand, RearChamber, calculate_filter_impulse, calculate_horn,
                      calculate_sweep)
from hornresp_filters import le_cleach_filter_response, passive_filter_response
from hornresp_math import complex_phase
from test_time_domain import native, original_chart

DRIVER = DriverParameters(500, 80, .0003, 6, 15, 2, .5)
BOX = RearChamber(40, depth_cm=45)
SOURCE_RESISTANCE = 1.25
VOLTAGE = 2.83
SPACE = 2
CROSSOVER = Crossover(2, 40, 300, 2, 4)
BANDS = (EqualizerBand(-11, 200, .7, 3),)
ACTIVE = ActiveFilter(CROSSOVER, BANDS)
EQ = ActiveFilter(bands=BANDS)
PASSIVE = (('S', .45, 0, 1.2), ('P', 22, 60, 0), ('S', 0, 410, .3), ('P', 0, 0, 0))
LE_CLEACH = (9, 100, 220, 1.1, 20, 25, 8, 110, 3, 10, 34, 5)


class FilterWizardImpulseTests(unittest.TestCase):
    def assert_series(self, actual, expected, rel_tol=3e-12, abs_tol=1e-12):
        self.assertEqual(len(actual), len(expected))
        for i, (a, b) in enumerate(zip(actual, expected)):
            if not isclose(a, b, rel_tol=rel_tol, abs_tol=abs_tol):
                self.fail(f'Row {i}: {a!r} versus {b!r}')

    def test_native_preparation_and_impulse(self):
        variants = (
            (1, dict(active_filter=ACTIVE), None, 10, VOLTAGE),
            (2, dict(passive_branches=PASSIVE), 32, 10, VOLTAGE),
            (3, dict(le_cleach_components=LE_CLEACH), None, 1, VOLTAGE),
            (1, dict(active_filter=ACTIVE), 32, 1, VOLTAGE),
            (2, dict(passive_branches=PASSIVE), None, 10, -VOLTAGE),
            (3, dict(le_cleach_components=LE_CLEACH), 32, 10, VOLTAGE),
        )
        for selector, settings, angle, scale, voltage in variants:
            with self.subTest(selector=selector, angle=angle, scale=scale, voltage=voltage):
                options = dict(angle_degrees=angle, voltage=voltage, space_factor=SPACE, frequency_scale=scale,
                               source_resistance=SOURCE_RESISTANCE,
                               series_count=2 if angle is None else 1, parallel_count=1)
                base = calculate_sweep(DirectRadiator(), DRIVER, BOX, **options)
                rows, expected = [], []
                for i, point in enumerate(base.responses[11:-1], 11):
                    f = point.frequency_hz
                    dry_phase = base.reference_phase_radians[i]
                    z = point.main_driver.system_electrical_impedance
                    dry_terminal = voltage*z/(z + SOURCE_RESISTANCE)
                    baseline = (point.spl if point.power_reference_pressure is None
                                else 20*log10(point.power_reference_pressure/20e-6))
                    directionality = point.directivity_correction_db + 10*log10(4/SPACE)
                    eq_gain, eq_phase = 1, 0
                    if selector == 1:
                        gain, phase = CROSSOVER.response(f)
                        eq_gain, eq_phase = EQ.response(f)
                        level_shift = 20*log10(gain*eq_gain)
                        phase_shift = phase + eq_phase
                    else:
                        if selector == 2:
                            gain, phase, _ = passive_filter_response(f, z, PASSIVE, SOURCE_RESISTANCE)
                        else:
                            gain, phase, _ = le_cleach_filter_response(f, z, LE_CLEACH, SOURCE_RESISTANCE)
                        gain, phase = abs(voltage)*gain, complex_phase(rect(voltage, phase))
                        level_shift = 20*log10(gain/abs(dry_terminal))
                        phase_shift = phase - complex_phase(dry_terminal)
                    level = point.spl + level_shift
                    rows.extend((f, baseline, directionality, dry_phase, base.reference_group_delay_ms[i],
                                 z.real, z.imag, abs(dry_terminal), gain, phase, eq_gain, eq_phase))
                    expected.append((point.spl, level, 10**(level/20), dry_phase+phase_shift,
                                     base.reference_group_delay_ms[i-1]))
                count = len(expected)-1
                payload = (*rows, base.reference_group_delay_ms[10])
                output = native(7, (count, selector, SPACE, voltage, SOURCE_RESISTANCE, angle is not None), payload)
                actual = unpack(f'<{len(output)//8}d', output)
                length, stride = map(int, actual[:2])
                prepared = actual[20003 + 2*length:]
                self.assert_series(prepared, [v for row in expected[:-1] for v in row] + [expected[-1][-1]])
                response = calculate_filter_impulse(DirectRadiator(), DRIVER, BOX, **settings, **options)
                peak = max(map(abs, actual[2:20003]))
                self.assert_series(response.raw_samples, actual[2:20003], abs_tol=peak*3e-12)
                self.assert_series(response.times_ms, actual[20003+length:20003+2*length])
                pcm = tuple(map(int, actual[20003:20003+length]))
                differences = [(a,b) for a,b in zip(response.samples_pcm16, pcm) if a != b]
                if differences:
                    self.assertEqual(len(differences), 1)
                    self.assertIn(set(differences[0]), ({-32767, -32768}, {32766, 32767}))
                self.assertEqual(response.spectrogram_stride, stride)
                self.assertLess(response.times_ms[0], 0)
                self.assertGreater(response.times_ms[-1], 0)
                self.assertNotEqual(prepared[-1], base.reference_group_delay_ms[-2])

    def test_typed_filter_validation_matches_point_calculator(self):
        cases = (
            dict(active_filter=1),
            dict(passive_branches=PASSIVE[:-1]),
            dict(passive_branches=(('X', .45, 0, 1.2), *PASSIVE[1:])),
            dict(passive_branches=(('S', -.45, 0, 1.2), *PASSIVE[1:])),
            dict(passive_branches=(('S', .45, float('nan'), 1.2), *PASSIVE[1:])),
            dict(le_cleach_components=LE_CLEACH[:-1]),
            dict(le_cleach_components=(*LE_CLEACH[:-1], float('inf'))),
            dict(filter_response=float('nan')),
            dict(source_resistance=-10000),
            dict(series_count=0),
        )
        for settings in cases:
            with self.subTest(settings=settings):
                with self.assertRaises(ValueError) as point:
                    calculate_horn(100, DirectRadiator(), DRIVER, BOX, **settings)
                with self.assertRaises(ValueError) as wizard:
                    calculate_filter_impulse(DirectRadiator(), DRIVER, BOX, **settings)
                self.assertEqual(str(point.exception), str(wizard.exception))

    def test_wizard_rejects_colliding_drive_and_filter_settings(self):
        for options in (dict(drive_mode='velocity'), dict(drive_limits=DriveLimits(terminal_voltage=4)),
                        dict(temperature_c=30), dict(filter_response=.5)):
            with self.subTest(options=options), self.assertRaisesRegex(ValueError, 'voltage drive'):
                calculate_filter_impulse(DirectRadiator(), DRIVER, BOX, active_filter=ACTIVE, **options)
        for options in (dict(active_filter=ACTIVE, passive_branches=PASSIVE),
                        dict(active_filter=ACTIVE, le_cleach_components=LE_CLEACH),
                        dict(passive_branches=PASSIVE, le_cleach_components=LE_CLEACH)):
            with self.subTest(options=options), self.assertRaisesRegex(ValueError, 'Select one'):
                calculate_filter_impulse(DirectRadiator(), DRIVER, BOX, **options)

    def test_ordinary_chart_keeps_negative_time(self):
        sweep = calculate_sweep(DirectRadiator(), DRIVER, BOX)
        response = sweep.impulse_response()
        rows = sweep.responses[11:-2]
        actual = original_chart(1, [r.frequency_hz for r in rows], [r.pressure for r in rows],
                                sweep.reference_phase_radians[11:-2], sweep.reference_group_delay_ms[11:-1],
                                [r.spl for r in rows])
        self.assert_series(response.times_ms, actual[20003+int(actual[0]):])
        self.assertLess(response.times_ms[0], 0)
        self.assertGreater(response.times_ms[-1], 0)
        self.assertLess(min(map(abs, response.times_ms)), 1e-10)
