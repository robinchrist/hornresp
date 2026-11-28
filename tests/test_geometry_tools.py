"""Construction geometry and original numeric callbacks."""

from hashlib import sha256
from math import hypot, pi
from pathlib import Path
from struct import pack, unpack
import subprocess
import unittest

from hornresp import DriverParameters, NativeHornSegment
from hornresp_geometry_tools import (acoustic_path_length, design_throat_adaptor, design_tube_length,
                                     plot_horn_schematic, rectangular_port_tube, schematic_profile,
                                     tube_tuning_frequency)

NATIVE = Path(__file__).resolve().parents[1] / 'analysis/recovery/geometry-tools/native'
CALLS = []


def native(operation, *values):
    packet = pack('<I12d', operation, *values, *([0]*(12-len(values))))
    result = subprocess.run([NATIVE/'oracle', NATIVE/'image.bin', NATIVE/'helpers.bin'],
                            input=packet, capture_output=True, timeout=10)
    CALLS.append(dict(operation=operation, values=values, input_sha256=sha256(packet).hexdigest(),
                      output_sha256=sha256(result.stdout).hexdigest(), exit_code=result.returncode))
    if result.returncode:
        raise AssertionError(f'Original geometry code failed ({result.returncode}): {result.stderr!r}')
    return unpack('<10d', result.stdout)


class GeometryTests(unittest.TestCase):
    def test_original_throat_length_and_radius(self):
        for data in ((40, 50, 6, 8), (40, 50, 8, 6), (26, 88, 20, 52), (70, 200, 34, 13)):
            with self.subTest(data=data):
                actual = native(1, *data)
                adaptor = design_throat_adaptor(*data)
                self.assertAlmostEqual(actual[0], adaptor.length_mm, delta=1e-10)
                self.assertAlmostEqual(actual[1], adaptor.arc_radius_mm, delta=1e-10)
                path = adaptor.profile()
                self.assertEqual(path[0], (0, pi*(data[0]/2)**2, data[0]/2, data[2]))
                self.assertEqual(path[-1], (adaptor.length_mm, pi*(data[1]/2)**2, data[1]/2, data[3]))
                self.assertGreater(len(path), 20)
                self.assertTrue(all(a[2] < b[2] for a,b in zip(path, path[1:])))
        straight = design_throat_adaptor(40, 50, 20, 20)
        self.assertAlmostEqual(straight.length_mm, native(1, 40, 50, 20, 20)[0])
        self.assertIsNone(straight.arc_radius_mm)
        self.assertEqual(straight.profile(3)[1][-1], 20)
        self.assertTrue(straight.export(delimiter='csv', decimal=',').startswith(
            'Length (mm);Area (sq mm);Radius (mm);Angle (deg)\r\n0,000000;'))

    def test_original_rectangular_port_conversions(self):
        for width, area, length in ((12, 120, 9), (25, 45, 14), (7, 49, 4.5)):
            with self.subTest(width=width, area=area, length=length):
                source = rectangular_port_tube(width_cm=width, simulation_area_cm2=area, simulation_length_cm=length)
                actual = native(2, width, area, length)
                self.assertAlmostEqual(source.height_cm, actual[0])
                self.assertAlmostEqual(source.length_cm, actual[2])
                self.assertAlmostEqual(source.volume_litres, actual[7])

                swapped = rectangular_port_tube(height_cm=width, simulation_area_cm2=area, simulation_length_cm=length)
                actual = native(4, width, area, length)
                self.assertAlmostEqual(swapped.width_cm, actual[1])
                self.assertAlmostEqual(swapped.length_cm, actual[2])
                self.assertAlmostEqual(swapped.volume_litres, actual[7])

                recovered = rectangular_port_tube(height_cm=source.height_cm, width_cm=width, length_cm=source.length_cm)
                actual = native(3, width, source.height_cm, source.length_cm)
                self.assertAlmostEqual(recovered.simulation_area_cm2, actual[3])
                self.assertAlmostEqual(recovered.simulation_length_cm, actual[4])
                self.assertAlmostEqual(recovered.simulation_length_cm, length)
                self.assertAlmostEqual(recovered.volume_litres, actual[7])

    def test_tube_length_and_tuning_round_trip(self):
        driver = DriverParameters(500, 80, .0003, 6, 15, 2, .5)
        for target, expected_length in ((40, 29.29), (45, 21.73), (50, 16.28)):
            length = design_tube_length(driver, 40, 80, target)
            self.assertEqual(length, expected_length)
            tuning = tube_tuning_frequency(driver, 40, 80, length)
            self.assertAlmostEqual(tuning.frequency_hz, target, places=1)
            self.assertEqual(tuning.extra_length_cm, 3.09)
        with self.assertRaisesRegex(ValueError, 'no positive'):
            design_tube_length(driver, 40, 80, 1000)

    def test_schematic_rows_and_construction_exports(self):
        segment = NativeHornSegment('Con', pi, 4*pi, 12)
        circ = schematic_profile(segment, increment_cm=5)
        self.assertEqual(tuple(r.x_cm for r in circ.profiles[0]), (0, 5, 10, 12))
        self.assertEqual(circ.profiles[0][0].radius_cm, 1)
        self.assertEqual(circ.profiles[0][-1].radius_cm, 2)
        self.assertIn('12.000000,12.566371,2.000000', circ.export(delimiter='csv'))
        for taper in ('Con', 'Exp', 'Uni'):
            rect = schematic_profile(segment, shape='rectangular', end_widths_cm=(2, 8), taper=taper)
            first, *_, last = rect.profiles[0]
            self.assertEqual((first.half_width_cm, last.half_width_cm), (1, 4))
            for row in rect.profiles[0]:
                self.assertAlmostEqual(4*row.half_width_cm*row.half_height_cm, row.area_cm2)
            self.assertGreaterEqual(last.top_length_cm, 12)
            self.assertIn('Side Len (cm)', rect.export())
        petal = schematic_profile(segment, shape='petal', petals=4)
        self.assertAlmostEqual(petal.profiles[0][0].half_width_cm, (pi/4)**.5)
        self.assertAlmostEqual(petal.profiles[0][-1].side_length_cm, hypot(12, (pi/4)**.5))
        self.assertIn('Width/2 (cm)', petal.export())
        self.assertEqual(acoustic_path_length((0, 0, 0), (3, 4, 12)), 13)

        import matplotlib
        matplotlib.use('Agg')
        from matplotlib import pyplot
        ax = plot_horn_schematic(circ)
        try:
            ax.figure.canvas.draw()
            self.assertEqual(tuple(ax.lines[0].get_xdata()), (0, 5, 10, 12))
        finally:
            pyplot.close(ax.figure)

    def test_reject_discontinuous_or_unusable_dimensions(self):
        with self.assertRaisesRegex(ValueError, 'continuous'):
            schematic_profile((NativeHornSegment('Con', 1, 2, 5), NativeHornSegment('Con', 3, 4, 5)))
        with self.assertRaisesRegex(ValueError, 'admit'):
            design_throat_adaptor(40, 50, 0, 0)
        with self.assertRaisesRegex(ValueError, 'simulation dimensions'):
            rectangular_port_tube(height_cm=3, width_cm=4, simulation_area_cm2=12, simulation_length_cm=5)
