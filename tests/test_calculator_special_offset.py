"""Public point and sweep results against the special-offset x86 solver."""
import cmath
from dataclasses import replace
import unittest

from hornresp import DriveLimits, DriverParameters, RearChamber, calculate_horn, calculate_sweep
from hornresp_special_offset import SpecialOffsetControls, prepare_special_offset_selection
from test_main_phase_reference import CLEACH, SERIES_BRANCHES
from test_special_offset import native, selection
from test_special_offset_coupled import native as native_coupled, selection as coupled_selection


DRIVER = DriverParameters(100, 80, .00025, 6.25, 15, 2, .5)


class SpecialOffsetCalculatorTests(unittest.TestCase):
    def close(self, actual, expected):
        self.assertTrue(cmath.isclose(actual, expected, rel_tol=5e-10, abs_tol=2e-11), (actual, expected))

    def test_prepared_controls_dispatch_to_native_geometry(self):
        from hornresp import PassiveRadiator, SpecialOffset, SpecialOffsetCoupled
        ordinary = SpecialOffsetControls('OD',True,50,40,80,10)
        variants = ((ordinary,1,2,None),
                    (replace(ordinary,topology='OD1'),2,2,None),
                    (replace(ordinary,side_caption='Lp'),1,3,None),
                    (replace(ordinary,side_caption='Cmp',area_caption='Sp1',side_value=.0003),
                     1,1,PassiveRadiator(80,80,.0003,2)))
        for controls, entry, mode, passive in variants:
            expected_geometry = selection((137,mode,entry,0,0,0,0,0,0,80,10,0))
            geometry, topology = prepare_special_offset_selection(expected_geometry.segments, controls,
                                                                 passive_radiator=passive)
            self.assertIsInstance(geometry,SpecialOffset)
            self.assertEqual((geometry,topology),(expected_geometry,'normal'))
            result = calculate_horn(137,geometry,DRIVER,topology=topology,source_resistance=.1)
            original = native(340+(entry-1)*3+mode-1,(137,80,.00025,6.25,15,2,.5,2.83,.1,0,1,0))
            self.close(result.spl,original[1])
            self.close(result.mouth_volume_velocity,complex(*original[6:8])*1e-6)

        sealed_controls = replace(ordinary,rear_volume_litres=30,rear_length_cm=45)
        sealed, _ = prepare_special_offset_selection(geometry.segments,sealed_controls)
        self.assertEqual(sealed.sealed_front_chamber,(30,45))

        coupled = coupled_selection((100,2,0,0,500,600,40,30,45,0,0,0))
        ch1 = replace(ordinary,topology='CH1',l34_caption='Con')
        result, topology = prepare_special_offset_selection(coupled.segments,ch1,
            port=coupled.port,front_chamber=coupled.front_chamber)
        self.assertIsInstance(result,SpecialOffsetCoupled)
        self.assertEqual((result,topology),(coupled,'normal'))
        fallback = replace(ordinary,closed_mouth=False)
        normal, topology = prepare_special_offset_selection(geometry.segments,fallback)
        self.assertEqual((normal,topology),(geometry.segments,'OD'))
        self.assertIsNone(calculate_horn(100,normal,DRIVER,topology=topology).special_offset_output)

    def test_native_selector_with_final_source_and_mouth_flows(self):
        cases = (
            (1, 1, 'front', 0, {}),
            (1, 2, 'rear', 8, dict(series_count=2, parallel_count=3)),
            (2, 1, 'combined', 0, dict(spacing_cm=175)),
            (2, 2, 'front', 32, dict(drive_mode='velocity')),
            (2, 1, 'rear', 64, dict(drive_mode='acceleration')),
            (1, 1, 'combined', 128, dict(drive_limits=DriveLimits(100, 50, 10, 80, 5))),
            (2, 1, 'combined', 1024, dict(passive_branches=SERIES_BRANCHES)),
            (3, 2, 'front', 2048, dict(le_cleach_components=CLEACH)),
        )
        for mode, entry, radiation, flags, options in cases:
            with self.subTest(mode=mode, entry=entry, radiation=radiation, flags=flags):
                frequency = 137
                geometry = selection((frequency, mode, entry, 0, 0, 0, 0, 0, 0, 80, 10, 0))
                magnitude, phase = (.6, .4) if flags in (0, 8) else (1., 0.)
                result = calculate_horn(frequency, geometry, DRIVER, radiation=radiation, source_resistance=.1,
                    filter_response=cmath.rect(magnitude, phase), **options)
                flags |= {'front': 0, 'rear': 512, 'combined': 16384}[radiation]
                if options.get('spacing_cm'):
                    flags |= 1 << 20
                expected = native(340 + (entry-1)*3 + mode-1,
                    (frequency, 80, .00025, 6.25, 15, 2, .5, 2.83, .1, flags, magnitude, phase))
                selected = result.special_offset_output
                for actual, wanted in zip((result.pressure, result.spl, selected.phase_degrees, selected.reference_phase_radians,
                                           result.driver.front_acoustic_power), expected):
                    self.close(actual, wanted)
                self.close(result.mouth_volume_velocity, complex(*expected[6:8])*1e-6)
                if mode == 3:
                    self.assertIsNone(result.rear_mouth_volume_velocity)
                else:
                    self.close(result.radiators[1].acoustic_power, expected[5])
                    self.close(result.rear_mouth_volume_velocity, complex(*expected[8:10])*1e-6)

    def test_sweep_uses_special_offset_selector_for_phase_and_delay(self):
        geometry = selection((100, 2, 1, 0, 0, 0, 0, 0, 0, 80, 10, 0))
        sweep = calculate_sweep(geometry, DRIVER, source_resistance=.1, radiation='combined', spacing_cm=175)

        def original(frequency):
            return native(341, (frequency, 80, .00025, 6.25, 15, 2, .5, 2.83, .1, 16384 | (1<<20), 1, 0))

        for index in (172, 333):
            f = sweep.responses[index].frequency_hz
            point, lo, hi = original(f), original(f-.1), original(f+.1)
            self.close(sweep.phase_degrees[index], point[2])
            self.close(sweep.reference_phase_radians[index], point[3])
            self.close(sweep.group_delay_ms[index], -(hi[2]-lo[2])/0.2*1000/360)

    def test_coupled_front_uses_emitted_flows_in_point_and_sweep(self):
        driver = DriverParameters(100, 80, .0003, 6, 15, 2, .5)
        values = (100, 2, 0, 0, 500, 600, 40, 30, 45, 0, 0, 0)
        geometry = coupled_selection(values)
        for operation, radiation, spacing in ((347, 'front', 0), (348, 'rear', 0),
                                               (349, 'combined', 0), (350, 'combined', 175)):
            options = dict(radiation=radiation, spacing_cm=spacing, source_resistance=.1)
            result = calculate_horn(100, geometry, driver, **options)
            expected = native_coupled(operation, values)
            output = result.special_offset_output
            for observed, wanted in zip((result.pressure, result.spl, output.phase_degrees,
                                         output.reference_phase_radians, *[r.acoustic_power for r in result.radiators]), expected):
                self.close(observed, wanted)
            self.close(result.mouth_volume_velocity, complex(*expected[6:8])*1e-6)
            self.close(result.rear_mouth_volume_velocity, complex(*expected[8:10])*1e-6)
            if spacing:
                sweep = calculate_sweep(geometry, driver, **options)
                f = sweep.responses[333].frequency_hz
                at_f = native_coupled(operation, (f, *values[1:]))
                self.close(sweep.phase_degrees[333], at_f[2])
                self.close(sweep.reference_phase_radians[333], at_f[3])

    def test_seeded_zero_drive_and_native_sweep_order(self):
        from unittest.mock import patch
        from hornresp import SpecialOffsetOutput
        geometry = selection((100, 2, 1, 0, 0, 30, 45, 0, 0, 80, 10, 0))
        seed = SpecialOffsetOutput(.25,82,17,.7)
        for selector, expected in [('front',17),('rear',17),('combined',0)]:
            point = calculate_horn(100,geometry,DRIVER,voltage=0,radiation=selector,previous_special_offset=seed)
            stored = point.special_offset_output
            self.assertEqual((stored.pressure,stored.spl_db,stored.phase_degrees,stored.reference_phase_radians),
                             (.25,-990,expected,.7))
            self.assertTrue(stored.zero_drive)
        calls = []
        def record(f,*args,**kw):
            point = calculate_horn(f,*args,**kw)
            calls.append((f,kw['previous_special_offset'],point.special_offset_output))
            return point
        with patch('hornresp.calculate_horn',record):
            sweep = calculate_sweep(geometry,DRIVER,previous_special_offset=seed)
        self.assertIs(calls[0][1],seed)
        self.assertEqual([round(c[0],2) for c in calls[:3]],[.8,.7,.9])
        self.assertTrue(all(b[1] is a[2] for a,b in zip(calls,calls[1:])))
        self.assertIs(sweep.final_special_offset,calls[-1][2])

    def test_closed_and_sealed_faces_and_conflicting_geometry(self):
        geometry = selection((100, 2, 1, 0, 0, 30, 45, 0, 0, 80, 10, 0))
        for frequency in (40, 173, 1200):
            point = calculate_horn(frequency, geometry, DRIVER)
            self.assertEqual((point.pressure, point.spl), (0., -990))
            self.assertEqual(point.driver.front_acoustic_power, 0)
            self.assertGreater(calculate_horn(frequency, geometry, DRIVER, radiation='rear').pressure, 0)
        cancelled = calculate_horn(100, geometry, DRIVER, radiation='combined', voltage=0)
        self.assertTrue(cancelled.special_offset_output.cancelled)
        self.assertEqual((cancelled.pressure, cancelled.spl), (0., -990))
        closed = replace(geometry, mode='closed', sealed_front_chamber=None)
        for options in (dict(radiation='rear'), dict(radiation='combined'), dict(topology='OD'),
                        dict(rear_chamber=RearChamber(30)), dict(temperature_c=40)):
            with self.subTest(options=options), self.assertRaises(ValueError):
                calculate_horn(100, closed, DRIVER, **options)
        angular = calculate_horn(100, closed, DRIVER, angle_degrees=15)
        self.assertEqual(angular.power_reference_pressure, calculate_horn(100, closed, DRIVER).pressure)
