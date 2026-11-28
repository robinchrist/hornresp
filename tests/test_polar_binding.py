"""Public point and chart bindings against the original angular continuations."""
from dataclasses import replace
from math import log10
import unittest

from hornresp import (
    DirectRadiator, DriveLimits, DriverParameters, FrontChamber, NativeHornSegment,
    PassiveRadiator, ProfileHorn, SpecialOffset, SpecialOffsetCoupled, SpecialOffsetPort,
    calculate_directivity, calculate_horn, design_hypex_with_driver, hypex_calculator_inputs,
)
from hornresp_directivity import directivity_grid
from test_calculator_enclosures import selection as enclosure_selection
from test_enclosures import parameters as enclosure_parameters
from test_polar_kernels import native_pattern


DRIVER = DriverParameters(500, 80, .0003, 6, 15, 2, .5)
SEGMENTS = (NativeHornSegment('Con', 100, 200, 10),
            NativeHornSegment('Exp', 200, 400, 20),
            NativeHornSegment('Par', 400, 600, 30),
            NativeHornSegment('Con', 130, 1800, 42))


class PolarBindingTests(unittest.TestCase):
    def check_outlet(self, model, code, throat, mouth, length, **options):
        frequency, angle, space = 2000, 19, 2
        maximum, stride = directivity_grid(space)
        base = calculate_horn(frequency, model, DRIVER, **options)
        point = calculate_horn(frequency, model, DRIVER, angle_degrees=angle, **options)
        charts = calculate_directivity(model, DRIVER, **options)
        expected = native_pattern(354, (code, frequency, throat, mouth, length, angle, space,
                                        34400, maximum, stride, stride, base.spl))
        self.assertAlmostEqual(point.spl, expected[9], places=8)
        self.assertAlmostEqual(charts.source.response(frequency, angle, space, 34400).correction_db,
                               expected[0], places=9)

    def test_rear_compound_branch_with_active_front_neck(self):
        for topology in ('CH', 'CH1'):
            with self.subTest(topology=topology):
                options = dict(topology=topology, front_chamber=FrontChamber(1000, 100),
                               front_neck=NativeHornSegment('Cyl', 100, 100, 8))
                self.check_outlet(SEGMENTS, 110, 130, 1800, 42, radiation='rear', **options)
                with self.assertRaisesRegex(ValueError, 'single eligible'):
                    calculate_directivity(SEGMENTS, DRIVER, **options)

    def test_coupled_offset_horn_and_side_port(self):
        model = SpecialOffsetCoupled(SEGMENTS, SpecialOffsetPort(210, 18, 95, 'Exp'))
        self.check_outlet(model, 10, 130, 1800, 42)
        self.check_outlet(model, 111, 95, 210, 18, radiation='rear')

        model = SpecialOffset(SEGMENTS[:3], SpecialOffsetPort(140, 0, 140))
        self.check_outlet(model, 121, 140, 140, 0, radiation='rear')
        closed = SpecialOffset(SEGMENTS[:3], SpecialOffsetPort(140, 18), mode='closed')
        self.check_outlet(closed, 3, 500, 500, 0)
        with self.assertRaisesRegex(ValueError, 'rear outlet'):
            calculate_directivity(closed, DRIVER, radiation='rear')
        sealed = replace(model, sealed_front_chamber=(20, 30))
        with self.assertRaisesRegex(ValueError, 'no radiating outlet'):
            calculate_directivity(sealed, DRIVER)

    def test_enclosure_uses_the_emitted_outlet(self):
        values = enclosure_parameters()
        model = enclosure_selection('ABC', values, passive_port_index=1,
                                    passive_radiator=PassiveRadiator(620, 80, .0003, 2))
        self.check_outlet(model, 3, 500, 500, 0)
        self.check_outlet(model, 4, 500, 620, 0, radiation='port1')
        self.check_outlet(model, 121, model.ports[1].area_cm2, model.ports[1].area_cm2,
                          model.ports[1].length_cm, radiation='port2')
        self.check_outlet(enclosure_selection('BP4', values), 21, values[7], values[7], values[8])
        apr = enclosure_selection('APR', values)
        self.check_outlet(apr, 4, 500, apr.passive_radiator.area_cm2, 0, radiation='rear')
        with self.assertRaisesRegex(ValueError, 'single passive radiator'):
            calculate_directivity(replace(apr, passive_radiator=replace(apr.passive_radiator, count=2)),
                                  DRIVER, radiation='rear')

    def test_active_frames_and_combined_open_baffle(self):
        front_frame = DirectRadiator('u_frame', 800, 10, 0)
        self.check_outlet(front_frame, 21, 800, 800, 10)
        self.check_outlet(front_frame, 3, 500, 500, 0, radiation='rear')
        self.check_outlet(front_frame, 5, 0, 0, 0, radiation='combined')

    def test_zero_mouth_area_uses_native_profile_constructor(self):
        frequency, angle, space = 5000, 19, 2
        for code, profile, parameter, cutoff, tangent, length in (
                (15, 'Lec', .6, 200, 90, 46.55), (15, 'Lec', .6, 200, 55, 42.49),
                (18, 'Sph', 1, 150, 90, 32)):
            with self.subTest(profile=profile, tangent=tangent):
                model = ProfileHorn(profile, 100, 0, length, parameter, cutoff, mouth_tangent_angle=tangent)
                chart = calculate_directivity(model, DRIVER)
                base = calculate_horn(frequency, model, DRIVER)
                point = calculate_horn(frequency, model, DRIVER, angle_degrees=angle)
                expected = native_pattern(353, (code, frequency, 100, 0, length, angle, space, 34400,
                                                cutoff, parameter, tangent, 0))[0]
                self.assertAlmostEqual(chart.source.response(frequency, angle, space, 34400,
                                                              dense=True).correction_db, expected, places=8)
                self.assertAlmostEqual(point.spl, base.spl+expected-10*log10(4/space), places=8)

    def test_counts_and_modes_apply_to_point_and_chart_workflows(self):
        model = SEGMENTS[-1:]
        for options in ({'series_count': 2}, {'parallel_count': 2}, {'temperature_c': 45},
                        {'drive_limits': DriveLimits(100)}, {'infinite': True}):
            with self.subTest(options=options):
                with self.assertRaisesRegex(ValueError, 'Directivity requires finite'):
                    calculate_directivity(model, DRIVER, **options)
                with self.assertRaisesRegex(ValueError, 'Directivity requires finite'):
                    calculate_horn(100, model, DRIVER, angle_degrees=0, **options)
        with self.assertRaisesRegex(ValueError, 'Radiation output'):
            calculate_directivity(model, DRIVER, radiation='other')
        with self.assertRaisesRegex(ValueError, 'Radiation mode'):
            calculate_directivity(model, DRIVER, space_factor=3)
        design = design_hypex_with_driver(800, 16, 20, .0002, 5, 6.03, 1, upper_hz=1600,
                                          fixed_area_parallel=2, area_series=3)
        inputs = hypex_calculator_inputs(design, inductance_mh=.15, distributed=False)
        driver = inputs['driver']
        self.assertEqual(driver.effective_driver_counts, (1, 2, 3, 1))
        self.assertEqual(calculate_directivity(**inputs).source.profile, 'Hyp')
        for prepared in (driver, replace(driver, effective_driver_counts=(1, 2, 1, 1))):
            with self.assertRaisesRegex(ValueError, 'single-driver Nd'):
                calculate_directivity(DirectRadiator(), prepared)
            with self.assertRaisesRegex(ValueError, 'single-driver Nd'):
                calculate_horn(100, DirectRadiator(), prepared, angle_degrees=0)
            frame = DirectRadiator('u_frame', 800, 10, 0)
            self.assertEqual(calculate_directivity(frame, prepared).source.profile, 'Cyl')
            self.assertEqual(calculate_directivity(frame, prepared, radiation='combined').source.profile, 'Cosine')
