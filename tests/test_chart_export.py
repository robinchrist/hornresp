"""Compare complete portable chart files with original chart-writer rows."""

from dataclasses import replace
from math import pi
from pathlib import Path
from struct import pack
import subprocess
import unittest

from hornresp import DirectRadiator, DriverParameters, calculate_directivity, calculate_sweep
from hornresp_chart_export import export_chart_data, export_directivity_index
from hornresp_math import complex_phase
from hornresp_stations import ThroatImpedance


NATIVE = Path(__file__).resolve().parents[1] / 'analysis/recovery/chart-export/native'
DRIVER = DriverParameters(330, 48, .00042, 5.6, 12, 1.1, .8)


def native_writer(operation, rows, *, decimal='.', csv=False, mask=None):
    flags = 0 if mask is None else 1 + 2*int(not mask[0]) + 4*int(not mask[1])
    packet = pack('<I44d', operation, 0, 0x27f, 0x407 if decimal == ',' else 0x409,
                  csv, flags, *(0,)*7, *rows[0], *rows[1])
    result = subprocess.run([NATIVE/name for name in ('oracle', 'vb-image.bin', 'oa2k.image.bin',
                                                       'helpers.bin', 'horn-image.bin')],
                            input=packet, capture_output=True, timeout=10)
    if result.returncode:
        raise AssertionError(f'Original chart writer failed ({result.returncode}): {result.stderr!r}')
    return result.stdout


def original_columns(sweep, index):
    point = sweep.responses[index]
    drive = point.main_driver
    za = point.throat_impedance.normalized
    ze = drive.input_electrical_impedance
    return (point.frequency_hz, za.real, za.imag, point.spl, abs(ze), drive.peak_displacement_mm,
            sweep.phase_degrees[index], sweep.group_delay_ms[index], 170,
            sweep.unwrapped_phase_degrees[index-2], complex_phase(ze)*180/pi,
            point.power_report.efficiency_percent, drive.terminal_voltage_magnitude,
            abs(drive.system_current), drive.electrical_power, -sweep.unwrapped_phase_degrees[index-2])


def first_and_last(data, header_lines=1):
    lines = data.splitlines(keepends=True)
    return b''.join((*lines[:header_lines], lines[header_lines], lines[-1]))


class ChartExportTests(unittest.TestCase):
    @classmethod
    def setUpClass(cls):
        cls.sweep = calculate_sweep(DirectRadiator(), DRIVER, frequency_scale=1, source_resistance=.75)

    def test_main_export_workflow(self):
        for chart, kind in (('all', 'csv'), ('spl', 'frd'), ('ze', 'zma'), ('za', 'txt')):
            with self.subTest(chart=chart):
                data = export_chart_data(self.sweep, chart, file_format=kind)
                lines = data.splitlines(keepends=True)
                self.assertEqual(len(lines), 533 + (2 if chart == 'all' else 1))
                self.assertTrue(lines[-1].startswith(b'2000.'))
                self.assertTrue(all(line.endswith(b'\r\n') for line in lines))
                self.assertNotIn(b'2000.10', data)
        with self.assertRaisesRegex(ValueError, 'frd'):
            export_chart_data(self.sweep, 'spl', file_format='csv')
        with self.assertRaisesRegex(ValueError, 'SPL mask'):
            export_chart_data(self.sweep, 'all', valid_samples=(True,))
        with self.assertRaisesRegex(ValueError, 'decimal'):
            export_chart_data(self.sweep, 'ze', decimal=':')

    @unittest.skipUnless((NATIVE/'oracle').is_file(), 'Build analysis/recovery/chart-export/build.py first')
    def test_main_writers_native_first_and_last_rows(self):
        sweep = self.sweep
        rows = tuple(original_columns(sweep, index) for index in (11, 543))
        for mode, fmt, operation in (('all', 'txt', 3), ('all', 'csv', 3), ('spl', 'frd', 4),
                                     ('ze', 'zma', 5), ('za', 'txt', 6), ('za', 'csv', 7)):
            for decimal in ('.', ','):
                with self.subTest(mode=mode, fmt=fmt, decimal=decimal):
                    actual = export_chart_data(sweep, mode, file_format=fmt, decimal=decimal)
                    expected = native_writer(operation, rows, decimal=decimal, csv=fmt=='csv')
                    self.assertEqual(first_and_last(actual, 2 if mode == 'all' else 1), expected)

    @unittest.skipUnless((NATIVE/'oracle').is_file(), 'Build analysis/recovery/chart-export/build.py first')
    def test_caps_mask_and_two_stage_quantization(self):
        points = list(self.sweep.responses)
        for index, frequency, spl, za in (
                (11, 9.9949999, -.0049999, complex(-1230,-2000)),
                (543, 19999.9999999, -.0050001, complex(991,22.999999))):
            points[index] = replace(points[index], frequency_hz=frequency, spl=spl,
                                    throat_impedance=ThroatImpedance(42+99j, za))
        sweep = replace(self.sweep, responses=tuple(points))
        rows = tuple(original_columns(sweep,index) for index in (11, 543))
        for decimal in ('.', ','):
            for mode, operation in (('all',3),('spl',4),('za',6),('za',7)):
                for visible in (True, False):
                    with self.subTest(decimal=decimal, mode=mode, op=operation, mask=visible):
                        mask = (visible,) + (True,)*532
                        kind = 'csv' if operation == 7 else 'txt'
                        data = export_chart_data(sweep, mode, file_format=kind, decimal=decimal,
                                                 valid_samples=mask)
                        expected = native_writer(operation, rows, decimal=decimal, csv=kind=='csv',
                                                 mask=(visible, True))
                        if mode == 'spl' and not visible:
                            lines = data.splitlines(keepends=True)
                            selected = lines[0]+lines[-1]
                        else:
                            selected = first_and_last(data, 2 if mode=='all' else 1)
                        self.assertEqual(selected, expected)

    @unittest.skipUnless((NATIVE/'oracle').is_file(), 'Build analysis/recovery/chart-export/build.py first')
    def test_directivity_index_native_format(self):
        chart = calculate_directivity(DirectRadiator(), DRIVER).directivity_index(13)
        self.assertEqual(len(chart.values), 533)
        self.assertEqual(chart.frequencies_hz[-1], 20000)
        for values in ((chart.values[0], chart.values[-1]), (-.0049999, 12345.555549999)):
            curve = replace(chart, values=(values[0], *chart.values[1:-1], values[1]))
            rows = tuple((f, *(0,)*14, value) for f,value in zip(
                (curve.frequencies_hz[0], curve.frequencies_hz[-1]), values))
            for kind in ('txt', 'csv'):
                for decimal in ('.', ','):
                    with self.subTest(values=values, kind=kind, decimal=decimal):
                        actual = export_directivity_index(curve, file_format=kind, decimal=decimal)
                        self.assertEqual(first_and_last(actual), native_writer(8, rows, decimal=decimal,
                                                                              csv=kind=='csv'))


if __name__ == '__main__':
    unittest.main()
