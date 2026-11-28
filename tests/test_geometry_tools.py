"""Construction geometry and original numeric callbacks."""

from hashlib import sha256
from math import atan, hypot, isnan, log, pi
from pathlib import Path
from struct import pack, unpack
import subprocess
import unittest
from unittest.mock import patch

from hornresp import DriverParameters, NativeHornSegment, ProfileHorn
from hornresp_design import ReflexPortTuning
from hornresp_geometry_tools import (acoustic_path_length, design_throat_adaptor, design_tube_length,
                                     dipole_path_length, exact_le_cleach_profile, horn_wireframe, HornSchematic,
                                     HornProfileRow, offset_path_length, plot_horn_panel, plot_horn_schematic,
                                     plot_horn_wireframe, schematic_system_volume,
                                     rectangular_port_tube, schematic_profile, tube_tuning_frequency,
                                     _wall_arcs)

NATIVE = Path(__file__).resolve().parents[1] / 'analysis/recovery/geometry-tools/native'
FORMAT = NATIVE.parent / 'formatting/native'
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


def native_format(operation, shape, delimiter, decimal, row=()):
    numeric = list(row)
    tag = 0.
    if numeric and isinstance(numeric[-1], str):
        label = numeric.pop()
        tag = ('Con', 'Exp', 'Uni').index(label) if shape != 3 else 0.
    numeric.extend([0.]*(6-len(numeric)))
    value, *remaining = numeric
    values = (value, 0x27f, 0x407 if decimal == ',' else 0x409, delimiter == 'csv',
              *remaining, tag, 0, shape)
    packet = pack('<I12d', operation, *values)
    result = subprocess.run([FORMAT/name for name in ('oracle', 'vb-image.bin', 'oa2k.image.bin',
                                                       'helpers.bin', 'horn-image.bin')],
                            input=packet, capture_output=True, timeout=10)
    CALLS.append(dict(fixture='formatting', operation=operation, shape=shape, values=values,
                      input_sha256=sha256(packet).hexdigest(), output_sha256=sha256(result.stdout).hexdigest(),
                      output_hex=result.stdout.hex(), exit_code=result.returncode))
    if result.returncode:
        raise AssertionError(f'Original export formatting failed ({result.returncode}): {result.stderr!r}')
    return result.stdout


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
            'Length (mm);Area (sq mm);Radius (mm);Angle (deg)\r\n\r\n0,000000;'))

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

    def test_native_inverse_tube_bracket_and_automatic_path(self):
        driver = DriverParameters(500, 80, .0003, 6, 15, 2, .5)
        for target, length in ((45, 15.092), (60, 10.317), (35, 24.251)):
            with self.subTest(target=target):
                def evaluate(_driver, _volume, _area, midpoint):
                    return ReflexPortTuning(target*length/midpoint, 0)

                with patch('hornresp_geometry_tools.tube_tuning_frequency', side_effect=evaluate):
                    calculated = design_tube_length(driver, 40, 80, target)
                self.assertEqual(calculated, native(7, target, 80, 40000, 34400, length)[0])
        cases = (
            (2, 300, 500, 8, 12, True, False, False),
            (.5, 500, 20, 0, 20, False, True, False),
            (4, 50, 100, 10, 1, False, True, True),
            (1, 100, 100, 4, 0, True, False, True),
        )
        for space, first, second, depth1, depth2, folded, open1, open2 in cases:
            with self.subTest(space=space, folded=folded):
                expected = native(5, space, first, second, depth1, depth2, folded, open1, open2)
                path = dipole_path_length(first, second, depth1, depth2, space_factor=space,
                                          folded_baffle=folded, open_first=open1, open_second=open2)
                self.assertEqual(path.length_cm, expected[0])
                self.assertAlmostEqual(path.first_leg_cm, expected[1], places=12)
                self.assertAlmostEqual(path.second_leg_cm, expected[2], places=12)
        self.assertEqual(offset_path_length(22.24, 3.3), 25.5)

    def test_original_schematic_wall_and_rectangular_dimensions(self):
        for points in (((0, 2), (3, 2.5), (6, 4)), ((0, 2), (3, 2.5), (7, 4))):
            with self.subTest(points=points):
                actual = native(6, *(x for point in points for x in point))
                for model, original in zip(_wall_arcs(*points), actual):
                    self.assertAlmostEqual(model, original, places=12)
        unsupported_circle = ((1, 2), (4, 3.1), (7, 3.8))
        actual = native(6, *(x for point in unsupported_circle for x in point))
        self.assertTrue(any(map(isnan, actual[:2])))
        self.assertEqual(_wall_arcs(*unsupported_circle), (hypot(3, 1.1), hypot(3, .7)))
        segments = NativeHornSegment('Exp', 175, 700, 40)
        for code, taper in enumerate(('Con', 'Exp', 'Uni')):
            with self.subTest(taper=taper):
                section, = schematic_profile(segments, shape='rectangular', end_widths_cm=(15, 43),
                                             taper=taper, increment_cm=4).profiles
                for row in section[1::3]:
                    a, b = native(8, code, 15, 43, 175, 700, 40, row.area_cm2, row.x_cm)[:2]
                    self.assertAlmostEqual(row.half_height_cm*2, a, places=11)
                    self.assertAlmostEqual(row.half_width_cm*2, b, places=11)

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

    def test_exact_le_cleach_full_original_profile(self):
        cases = ((50, 200, .5, 34400, 1104), (24, 75, 0, 34300, 1661), (90, 720, 1, 34300, 511))
        for area, cutoff, parameter, speed, count in cases:
            with self.subTest(area=area, cutoff=cutoff, parameter=parameter):
                exact = exact_le_cleach_profile(area, cutoff, parameter, sound_speed_cm_s=speed)
                profile = exact.profiles[0]
                self.assertEqual(len(profile), count)
                self.assertEqual(profile[-1].angle_degrees, 360)
                self.assertLess(profile[-1].x_cm, max(row.x_cm for row in profile))
                for index in (0, 1, count//2, count-2, -1):
                    actual = native(9, area, cutoff, parameter, speed, index)
                    self.assertEqual(actual[0], count)
                    row = profile[index]
                    expected = (row.x_cm, row.area_cm2, row.radius_cm, row.angle_degrees*pi/180)
                    for python_value, original_value in zip(expected, actual[1:5]):
                        self.assertAlmostEqual(python_value, original_value, delta=1e-8)

                segment = ProfileHorn('Lec', area, 3*area, 12, parameter, cutoff)
                self.assertEqual(schematic_profile(segment, exact_le_cleach=True, sound_speed_cm_s=speed), exact)
                self.assertTrue(exact.export().splitlines()[-1].endswith('\t360.000000'))
        with self.assertRaisesRegex(ValueError, 'native interval'):
            schematic_profile(segment, exact_le_cleach=True, increment_cm=1)

    def test_original_construction_table_fields(self):
        segment = NativeHornSegment('Exp', 25, 100, 10)
        circular = schematic_profile(segment, increment_cm=4)
        self.assertEqual(circular.export().splitlines()[0],
                         'Length (cm)\tArea (sq cm)\tRadius (cm)\tAngle (deg)')
        row = circular.profiles[0][0]
        self.assertAlmostEqual(row.angle_degrees, atan(row.radius_cm*log(4)/20)*180/pi)
        for height_flare, header in (
            (False, 'Side Len (cm)\tHeight/2 (cm)\tTop Len (cm)\tWidth/2 (cm)\tWidth Flare'),
            (True, 'Top Len (cm)\tWidth/2 (cm)\tSide Len (cm)\tHeight/2 (cm)\tHeight Flare'),
        ):
            rectangle = schematic_profile(segment, shape='rectangular', end_widths_cm=(4, 7),
                                          height_flare=height_flare)
            self.assertEqual(rectangle.export().splitlines()[0], 'Length (cm)\tArea (sq cm)\t'+header)
        petal = schematic_profile(segment, shape='petal', petals=5)
        heading, blank, first, *_ = petal.export().splitlines()
        self.assertFalse(blank)
        self.assertEqual(heading, 'Length (cm)\tArea (sq cm)\tRadius (cm)\tInradius (cm)\tSide Len (cm)\tWidth/2 (cm)\tPetals')
        x, area, radius, inradius, side, half_width, sides = map(float, first.split('\t'))
        self.assertEqual((x, area, side, sides), (0, 25, 0, 5))
        self.assertAlmostEqual(radius, hypot(inradius, half_width), places=5)

    def test_original_standard_construction_rows_and_endpoints(self):
        profiles = (
            ('Bes', 2.5), ('Hyp', .6), ('Obl', 5), ('Rad', 30),
            ('Sph', 1), ('Tra', 0), ('Con', 0), ('Par', 0), ('Exp', 0),
        )
        for index, (flare, parameter) in enumerate(profiles):
            with self.subTest(flare=flare):
                segment = ProfileHorn(flare, 50, 200, 10, parameter, 100)
                options = {'endpoint_angles_degrees': (5, 45)} if flare in ('Rad', 'Tra') else {}
                rows = schematic_profile(segment, increment_cm=2, **options).profiles[0]
                for point in (0, 2, len(rows)-1):
                    original = native(10, index, 2, 50, 200, 10, parameter, 100, 34400, point, 45, 5)
                    row = rows[point]
                    for actual, expected in zip((row.x_cm, row.area_cm2, row.radius_cm, row.angle_degrees), original):
                        self.assertAlmostEqual(actual, expected, delta=2e-7)

    def test_original_standard_le_cleach_tangent_interpolation(self):
        model = {
            'coordinates': tuple(zip((0, 1, 2, 3, 4, 5, 6, 5, 4, 3),
                                     (2, 2.3, 2.7, 3.2, 4, 5, 7, 8, 8.5, 9))),
            'slopes': (0, .12, .15, .28, .5, 1, 2, -5, -1, -.25),
            'mouth_index': 10, 'maximum_x_index': 7,
        }
        segment = ProfileHorn('Lec', 4*pi, 81*pi, 6, .5, 100)
        with patch('hornresp_geometry_tools.le_cleach_profile', return_value=model):
            rows = schematic_profile(segment, increment_cm=2.5).profiles[0]
        self.assertEqual(tuple(row.x_cm for row in rows), (0, 2.5, 5, 6, 5, 3))
        for i, row in enumerate(rows):
            original = native(10, 9, 2.5, 4*pi, 81*pi, 6, .5, 100, 34400, i, 0, 0)
            for actual, expected in zip((row.x_cm, row.area_cm2, row.radius_cm, row.angle_degrees), original):
                self.assertAlmostEqual(actual, expected, delta=1e-10)

    def test_original_wireframe_vertices_edges_and_rotation(self):
        for returning, rows in ((False, ((0, 2), (5, 3), (10, 4))),
                                (True, ((0, 6), (5, 7), (4, 7.5)))):
            profile = tuple(HornProfileRow(x, pi*r*r, r, 0) for x, r in rows)
            wireframe = horn_wireframe(HornSchematic('circular', (profile,)))
            geometry = tuple(value for row in rows for value in row)
            for point, edge in ((1, 1), (4, 2), (93, 62), (94, 63), (186, 152)):
                original = native(11, *geometry, int(returning), point, edge)
                for actual, expected in zip(wireframe.vertices[point-1], original):
                    self.assertAlmostEqual(actual, expected, delta=1e-10)
                self.assertEqual(tuple(i+1 for i in wireframe.edges[edge-1]), original[3:5])
                self.assertEqual((len(wireframe.vertices), len(wireframe.edges)), original[5:7])
            for first, second in ((90, 90), (30, 65)):
                matrix = native(12, first, second)
                initial = wireframe.vertices[1]
                transformed = wireframe.projected_vertices(first, second)[1]
                for i, expected in enumerate(transformed):
                    self.assertAlmostEqual(sum(a*b for a, b in zip(matrix[i*3:i*3+3], initial)),
                                           expected, delta=1e-10)

        import matplotlib
        matplotlib.use('Agg')
        from matplotlib import pyplot
        axes = plot_horn_wireframe(wireframe)
        try:
            axes.figure.canvas.draw()
            self.assertEqual(len(axes.collections), 1)
        finally:
            pyplot.close(axes.figure)

    def test_schematic_preview_and_flat_panel_data(self):
        source = NativeHornSegment('Con', 25, 200, 12)
        rectangular = schematic_profile(source, shape='rectangular', end_widths_cm=(5, 16), height_flare=True)
        height, width = rectangular.panels()
        self.assertEqual((height.label, width.label), ('Height Profile', 'Width Profile'))
        self.assertEqual((height.sections[0][-1], width.sections[0][-1]), ((12, 8), (12, 6.25)))
        side, top = rectangular.panels(flat=True)
        result = rectangular.profiles[0][-1]
        self.assertEqual(side.sections[0][-1], (result.side_length_cm, result.half_height_cm))
        self.assertEqual(top.sections[0][-1], (result.top_length_cm, result.half_width_cm))
        petal = schematic_profile(source, shape='petal', petals=5)
        panel, = petal.panels()
        self.assertGreater(panel.sections[0][-1][0], 12)

        import matplotlib
        matplotlib.use('Agg')
        from matplotlib import pyplot
        ax = plot_horn_panel(panel)
        try:
            ax.figure.canvas.draw()
            self.assertEqual(tuple(ax.lines[0].get_xdata()), tuple(x for x, _ in panel.sections[0]))
        finally:
            pyplot.close(ax.figure)

    def test_original_export_bytes(self):
        source = NativeHornSegment('Con', 25, 200, 12)
        taper = 'Exp'
        schematics = (
            schematic_profile(source, increment_cm=6),
            schematic_profile(source, shape='rectangular', end_widths_cm=(5, 16), taper=taper, increment_cm=6),
            schematic_profile(source, shape='rectangular', end_widths_cm=(5, 16), taper=taper,
                              height_flare=True, increment_cm=6),
            schematic_profile(source, shape='petal', petals=5, increment_cm=6),
        )
        adaptor = design_throat_adaptor(40, 50, 6, 8)
        for delimiter, decimal in (('tsv', '.'), ('csv', '.'), ('csv', ',')):
            for shape, schematic in enumerate(schematics):
                with self.subTest(shape=shape, delimiter=delimiter, decimal=decimal):
                    reference = native_format(4, shape, delimiter, decimal)
                    for r in schematic.profiles[0]:
                        if shape == 0:
                            values = (r.x_cm, r.area_cm2, r.radius_cm, r.angle_degrees)
                        elif shape == 1:
                            values = (r.x_cm, r.area_cm2, r.side_length_cm, r.half_height_cm,
                                      r.top_length_cm, r.half_width_cm, taper)
                        elif shape == 2:
                            values = (r.x_cm, r.area_cm2, r.top_length_cm, r.half_width_cm,
                                      r.side_length_cm, r.half_height_cm, taper)
                        else:
                            values = (r.x_cm, r.area_cm2, hypot(r.half_height_cm, r.half_width_cm),
                                      r.half_height_cm, r.side_length_cm, r.half_width_cm, '5')
                        reference += native_format(3, shape, delimiter, decimal, values)
                    self.assertEqual(schematic.export(delimiter=delimiter, decimal=decimal).encode('ascii'), reference)

            reference = native_format(4, 4, delimiter, decimal)
            for row in adaptor.profile(adaptor.length_mm/3):
                reference += native_format(3, 4, delimiter, decimal, row)
            self.assertEqual(adaptor.export(delimiter=delimiter, decimal=decimal,
                                            increment_mm=adaptor.length_mm/3).encode('ascii'), reference)

        row = HornProfileRow(0, 1.2345675, 1.2345685, -.0000001)
        schematic = HornSchematic('circular', ((row,),))
        expected = native_format(4, 0, 'tsv', '.')+native_format(3, 0, 'tsv', '.', (0, 1.2345675, 1.2345685, -.0000001))
        self.assertEqual(schematic.export().encode('ascii'), expected)

    def test_original_two_row_wall_development_uses_the_midpoint(self):
        source = NativeHornSegment('Exp', 25, 100, 12)
        options = dict(shape='rectangular', end_widths_cm=(5, 15), taper='Exp')
        full = schematic_profile(source, increment_cm=6, **options).profiles[0]
        compact = schematic_profile(source, increment_cm=12, **options).profiles[0]
        self.assertEqual(compact, full[::2])
        midpoint = native(10, 8, 12, 25, 100, 12, 0, 0, 34400, 1, 0, 0)
        self.assertEqual(midpoint[0], full[1].x_cm)
        for dimension, length in (('half_width_cm', 'side_length_cm'), ('half_height_cm', 'top_length_cm')):
            coordinates = tuple(value for row in full for value in (row.x_cm, getattr(row, dimension)))
            original = native(6, *coordinates)
            self.assertAlmostEqual(getattr(compact[-1], length), sum(original[:2]))

    def test_original_system_volume_rounds_components_then_adds(self):
        cylinder = NativeHornSegment('Cyl', 50, 50, 4)
        chambers = (1.1234, 2.3455, .0005, .0015)
        for infinite in (False, True):
            result = schematic_system_volume(cylinder, chamber_litres=chambers, infinite=infinite)
            original = native(13, *chambers, .2, 0, 0, 0, int(infinite))
            self.assertEqual(result.component_litres, original[1:6])
            if infinite:
                self.assertEqual(result.total_litres, float('inf'))
                self.assertTrue(result.title.endswith('Volume Infinite'))
                self.assertEqual(original[0], -1)
            else:
                self.assertAlmostEqual(result.total_litres, original[0])
                self.assertTrue(result.title.endswith('Volume 3.671 Litres'))
        self.assertTrue(schematic_system_volume(chamber_litres=(1,)).title.endswith('Volume 1.000 Litre'))
