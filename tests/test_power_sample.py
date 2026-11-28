"""Original Sample dialog rows and end-to-end solver wiring."""
from dataclasses import replace
from pathlib import Path
import struct
import subprocess
import unittest

from hornresp import DriveLimits, DriverParameters, NativeHornSegment, calculate_horn
from hornresp_filter_settings import ActiveFilter, Crossover
from hornresp_power_sample import (
    calculate_power_sample, power_sample_report, second_harmonic_distortion,
    _distortion_volume, _thermal_compression,
)


ROOT = Path(__file__).resolve().parents[1] / 'analysis/recovery'
NATIVE = ROOT / 'power-sample/native'
RUNTIME = ROOT / 'hypex-design/native'
ORACLE = RUNTIME / 'oracle'
LINE = (NativeHornSegment('Con', 100., 500., 80.),)
DRIVER = DriverParameters(500., 80., .0003, 6., 15., 2., .5)


def native(operation, flags, inputs):
    packet = struct.pack('<I12d', operation | flags << 8, *inputs, *((0.,) * (12-len(inputs))))
    result = subprocess.run([ORACLE, RUNTIME / 'vb-image.bin', RUNTIME / 'oa2k.image.bin',
                             NATIVE / 'helpers.bin', NATIVE / 'image.bin'],
                            input=packet, capture_output=True, timeout=5)
    if result.returncode:
        raise AssertionError(f'Original Sample dialog returned {result.returncode}: {result.stderr!r}')
    return struct.unpack('<10d', result.stdout)


class PowerSampleTests(unittest.TestCase):
    def test_original_harmonic_profiles_and_reported_percentage(self):
        for profile, index, parameter, equal_area, infinite, second_horn in (
            ('Con', 0, 1., True, False, False),
            ('Con', 0, 1., False, True, False),
            ('Exp', 1, 1., False, False, False),
            ('Exp', 1, 1., True, True, False),
            ('Hyp', 2, .5, False, False, False),
            ('Hyp', 2, 1., False, False, False),
            ('Hyp', 2, 10., False, False, False),
            ('Hyp', 2, 12., False, True, False),
            ('Par', 3, 1., False, False, True),
            ('Bes', 5, 3., False, False, False),
        ):
            with self.subTest(profile=profile, parameter=parameter, infinite=infinite, second_horn=second_horn):
                throat, mouth, length = 100., 100. if equal_area else 400., 80.
                segment = NativeHornSegment(profile, throat, mouth, length, parameter)
                data = tuple(_distortion_volume(p, throat, mouth, length, t)
                             for p, t in ((profile, parameter), ('Exp', 1), ('Hyp', 10)))
                expected = native(3, index | 8 * infinite | 16 * second_horn,
                                  (throat, mouth, length, 200., 1., 34400., .001205, *data, parameter, mouth))
                actual = second_harmonic_distortion(200., segment, 1., infinite=infinite, second_horn=second_horn)
                self.assertAlmostEqual(actual.raw_percent, expected[0], places=10)
                self.assertEqual(actual.percent, None if expected[2] else expected[1])

    def test_sample_harmonic_wiring_and_native_overflow_threshold(self):
        point = calculate_horn(80.17, LINE, DRIVER)
        report = calculate_power_sample(80.17, LINE, DRIVER)
        segment = LINE[0]
        geometry = (segment.throat_area_cm2, segment.mouth_area_cm2, segment.length_cm)
        volumes = tuple(_distortion_volume(p, *geometry, t) for p, t in (('Con', 1), ('Exp', 1), ('Hyp', 10)))
        expected = native(3, 0, (*geometry, 80.17, point.main_driver.front_acoustic_power,
                                 34400., .001205, *volumes, 1., 500.))
        self.assertAlmostEqual(report.second_harmonic.raw_percent, expected[0], places=11)
        self.assertEqual(report.second_harmonic.percent, expected[1])

        expected = native(3, 0, (*geometry, 80.17, 0., 34400., .001205, 0., *volumes[1:], 1., 500.))
        self.assertEqual(expected[:3], (0., 0., 0.))
        self.assertEqual(expected[4], 1e-6)
        self.assertEqual(second_harmonic_distortion(80.17, segment, 0., volume_litres=0.).percent, 0.)

        baseline = second_harmonic_distortion(400., segment, 1.).raw_percent
        for raw_percent, overflow in ((99.99998, False), (100.00002, True)):
            power = (raw_percent / baseline)**2
            actual = second_harmonic_distortion(400., segment, power)
            expected = native(3, 0, (*geometry, 400., power, 34400., .001205, *volumes, 1., 500.))
            self.assertEqual(actual.above_100_percent, overflow)
            self.assertEqual(bool(expected[2]), overflow)
            self.assertEqual(actual.percent, None if overflow else expected[1])

        segments = (*LINE, NativeHornSegment('Con', 500., 700., 20.),
                    NativeHornSegment('Exp', 700., 1400., 80.), NativeHornSegment('Par', 130., 630., 90.))
        rear = calculate_horn(99.5, segments, DRIVER, topology='CH', radiation='rear')
        compound = calculate_power_sample(99.5, segments, DRIVER, topology='CH', radiation='rear')
        geometry = (130., 630., 90.)
        volumes = tuple(_distortion_volume(p, *geometry, t) for p, t in (('Par', 1), ('Exp', 1), ('Hyp', 10)))
        expected = native(3, 3 | 16, (*geometry, 99.5, rear.main_driver.rear_acoustic_power,
                                       34400., .001205, *volumes, 1., 630.))
        self.assertAlmostEqual(compound.second_harmonic.raw_percent, expected[0], places=11)

    def test_thermal_rounds_two_solves_and_restores_multiplier(self):
        for reference, warm in ((100., 98.65), (98., 100.), (100.00005, 98.998765)):
            native_row = native(1, 1, (reference, warm, 1.33))
            self.assertEqual(_thermal_compression(reference, warm), native_row[0])
            self.assertEqual(native_row[1:5], (1.33, 1., 1.33, 2.))
        dry = native(1, 0, (100., 98., 1.33))
        self.assertEqual(dry[:5], (0., 1.33, 1., 0., 1.))

    def test_heated_sample_keeps_filter_gate_for_reference(self):
        settings = ActiveFilter(Crossover(1, lowpass_hz=25))
        warm = calculate_horn(80.17, LINE, DRIVER, temperature_c=120, active_filter=settings)
        unheated = calculate_horn(80.17, LINE, DRIVER, temperature_c=20, active_filter=settings)
        report = calculate_power_sample(80.17, iter(LINE), DRIVER, temperature_c=120, active_filter=settings)
        self.assertEqual(report.power, warm.power_report)
        self.assertEqual(report.thermal_compression_db, native(1, 1, (unheated.spl, warm.spl, 1.33))[0])
        self.assertGreater(report.thermal_compression_db, 0)
        self.assertIsNone(report.maximum)

    def test_maximum_displacement_and_original_labels(self):
        limits = DriveLimits(input_power=200, terminal_voltage=200, source_current=200,
                             driver_power=200, peak_displacement_mm=50)
        for mode, field, constraint in (
            (1, 'input_power', .01), (2, 'terminal_voltage', .01), (3, 'source_current', .01),
            (4, 'driver_power', .01), (5, 'peak_displacement_mm', .01),
        ):
            with self.subTest(mode=mode):
                selected = replace(limits, **{field: constraint})
                point = calculate_horn(80.17, LINE, DRIVER, drive_limits=selected)
                report = power_sample_report(point, drive_limits=selected).maximum
                expected = native(2, mode | 8, (point.main_driver.peak_displacement_mm,
                                               selected.peak_displacement_mm))
                self.assertEqual(report.diaphragm_displacement_mm, expected[0])
                self.assertEqual(expected[1:4], (mode, int(mode == 5), 1.))
                self.assertEqual(sum(i * ord(c) for i, c in enumerate(report.limit_label, 1)), expected[4])
                self.assertEqual(report.spl_db, round(point.spl, 4))
        selected = DriveLimits(input_power=10.)
        expected = native(2, 1, (11.12345, 5.))
        report = calculate_power_sample(80.17, LINE, DRIVER, drive_limits=selected).maximum
        self.assertEqual(expected[3], 0.)
        self.assertIsNone(report.diaphragm_displacement_mm)
        self.assertEqual(report.amplifier_output_power_w, 10.)
        self.assertIsNone(report.amplifier_output_voltage_v)
