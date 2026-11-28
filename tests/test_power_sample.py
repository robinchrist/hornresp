"""Original Sample dialog rows and end-to-end solver wiring."""
from dataclasses import replace
from pathlib import Path
import struct
import subprocess
import unittest

from hornresp import DriveLimits, DriverParameters, NativeHornSegment, calculate_horn
from hornresp_filter_settings import ActiveFilter, Crossover
from hornresp_power_sample import calculate_power_sample, power_sample_report, _thermal_compression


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
