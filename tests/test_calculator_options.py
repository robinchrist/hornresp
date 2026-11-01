"""Native compositions for recovered options on existing horn topologies."""
import cmath
import math
import unittest

from hornresp import (DistributedRearChamber, DriveLimits, DriverParameters, FrontChamber, HornDuct,
                      NativeHornSegment, RearChamber, calculate_horn)
from test_drivers_native import ORACLE as DRIVER_ORACLE, native_driver
from test_topologies import ORACLE, native

DRIVER = DriverParameters(500, 80, .0003, 6, 15, 2, .5)


class CalculatorTopologyOptionsTests(unittest.TestCase):
    def assertClose(self, actual, expected):
        self.assertTrue(cmath.isclose(actual, expected, rel_tol=3e-11, abs_tol=2e-14),
                        f"{actual!r} != {expected!r}")

    def test_unsupported_options(self):
        horn = [NativeHornSegment('Con', 100, 400, 50)]
        for kwargs in ({'rear_duct': HornDuct(75, 12)}, {'stub_neck': horn[0]}):
            with self.assertRaises(ValueError):
                calculate_horn(100, horn, DRIVER, **kwargs)
        for area, length in ((-1, 12), (75, float('nan'))):
            with self.assertRaises(ValueError):
                HornDuct(area, length)

    def check_main(self, response, load):
        actual = native_driver(140, (100, 500, 80, .0003, 6, 15, 2, .5,
                                    load.real, load.imag, 0, 0))
        self.assertClose(response.horn.driver_impedance, load)
        self.assertClose(response.driver.electrical_impedance, complex(*actual[2:4]))
        self.assertClose(response.driver.volume_velocity, complex(*actual[6:8])*1e-6)

    @unittest.skipUnless((ORACLE/'oracle').exists() and (DRIVER_ORACLE/'oracle').exists(),
                         'Build topology and driver oracles first')
    def test_tapped_rear_duct(self):
        for operation, topology, count in ((136, 'TH', 3), (137, 'TH', 4), (138, 'TH1', 4)):
            horn = [NativeHornSegment('Con', a, b, length) for a, b, length in
                    zip([100, 200, 400, 500][:count], [200, 400, 500, 600][:count], [30, 25, 50, 40][:count])]
            for volume, depth, area, length, front_volume in ((3, 20, 75, 12, 800),
                    (3, 20, 0, 12, 0), (3, 20, 75, 0, 0), (0, 20, 75, 12, 0), (3, 0, 75, 12, 0)):
                response = calculate_horn(100, horn, DRIVER, DistributedRearChamber(volume, depth),
                    topology=topology, rear_duct=HornDuct(area, length),
                    front_chamber=FrontChamber(front_volume, 160), front_duct=HornDuct(75, 12),
                    source_resistance=.1)
                actual = native(operation, volume, depth, front_volume, 160, 75, 12, 100, area, length)
                self.check_main(response, complex(*actual[:2])+complex(*actual[2:4]))
                self.assertEqual(response.rear_impedance, 0j)
                self.assertClose((response.mouth_pressure*response.mouth_volume_velocity.conjugate()).real,
                                  response.driver.front_acoustic_power)

    @unittest.skipUnless((ORACLE/'oracle').exists() and (DRIVER_ORACLE/'oracle').exists(),
                         'Build topology and driver oracles first')
    def test_stub_neck(self):
        horn = [NativeHornSegment('Con', a, b, length) for a, b, length in
                zip([100, 200, 400], [200, 400, 500], [30, 25, 50])]
        stub = NativeHornSegment('Con', 150, 300, 60)
        for profile_id, profile in enumerate(('Con', 'Exp', 'Par', 'Cyl')):
            neck = NativeHornSegment(profile, 75, 75 if profile == 'Cyl' else 150, 12)
            response = calculate_horn(100, horn, DRIVER, topology=f'SH{profile_id+1}',
                stub=stub, stub_neck=neck, source_resistance=.1)
            actual = native(180, profile_id+1, 75, 12, 100, profile_id, 1)
            self.check_main(response, complex(*actual[:2]))
            self.assertClose(response.horn.stub_path.throat_impedance, complex(*actual[2:4]))

    @unittest.skipUnless((ORACLE/'oracle').exists() and (DRIVER_ORACLE/'oracle').exists(),
                         'Build topology and driver oracles first')
    def test_tapped_front_expansion(self):
        from test_native_oracle import native as native_component
        for operation, mode, count, profile_id in ((230, 'TH', 3, 0), (231, 'TH', 4, 1),
                                                   (232, 'TH1', 4, 2), (230, 'TH', 3, 3)):
            profile = ('Con', 'Exp', 'Par', 'Cyl')[profile_id]
            horn = [NativeHornSegment('Con', a, b, length) for a, b, length in
                    zip([100, 200, 400, 500][:count], [200, 400, 500, 600][:count], [30, 25, 50, 40][:count])]
            expansion = NativeHornSegment(profile, 275 if profile == 'Cyl' else 75, 275, 20)
            options = dict(topology=mode, front_chamber=FrontChamber(800, 160),
                           front_duct=HornDuct(75, 12), front_expansion=expansion)
            response = calculate_horn(100, horn, DRIVER, source_resistance=.1, **options)
            original = native(operation, 800, 160, 75, 12, 275, 20, 100, profile_id, 1)
            self.assertEqual(original[8], 1)
            self.check_main(response, complex(*original[:2])+complex(*original[2:4]))
            # Preserve native Par approximation residuals; compare original propagation.
            q, p = complex(*original[6:8])-1, complex(*original[4:6])
            for segment in horn[count-1 if mode == 'TH' else 2:]:
                propagated = native_component(20, segment.throat_area_cm2, segment.mouth_area_cm2,
                    segment.length_cm, 2*math.pi*100/34400, 0, 34400*.001205, 0,
                    q.real, q.imag, p.real, p.imag)
                q, p = complex(*propagated[:2]), complex(*propagated[2:4])
            self.assertClose(response.mouth_volume_velocity, q*response.driver.volume_velocity)
            self.assertClose(response.mouth_pressure, p*response.driver.volume_velocity*1e5)
            with self.assertRaises(ValueError):
                calculate_horn(100, horn, DRIVER, DistributedRearChamber(3, 20), **options)

    @unittest.skipUnless((ORACLE/'oracle').exists() and (DRIVER_ORACLE/'oracle').exists(),
                         'Build topology and driver oracles first')
    def test_compound_chambers_and_neck(self):
        horn = [NativeHornSegment('Con', a, b, length) for a, b, length in
                zip([100, 200, 400, 500], [200, 400, 500, 600], [30, 25, 50, 40])]
        for index, mode in enumerate(('CH', 'CH1', 'CH2', 'CH3')):
            for lumped in (False, True):
                with self.subTest(mode=mode, lumped=lumped):
                    response = calculate_horn(100, horn, DRIVER,
                        RearChamber(3) if lumped else DistributedRearChamber(3, 20),
                        topology=mode, front_chamber=FrontChamber(800, 160, lumped),
                        front_neck=NativeHornSegment('Cyl', 75, 75, 12), source_resistance=.1,
                        radiation='combined')
                    actual = native(200+index, 800, 160, 75, 12, 3, 20, 100, lumped, lumped, 3, 1)
                    front, rear = complex(*actual[:2]), complex(*actual[2:4])
                    main = native_driver(140, (100, 500, 80, .0003, 6, 15, 2, .5,
                                              front.real, front.imag, rear.real, rear.imag))
                    self.assertClose(response.horn.front_impedance, front)
                    self.assertClose(response.rear_impedance, rear)
                    self.assertClose(response.driver.volume_velocity, complex(*main[6:8])*1e-6)
                    self.assertClose((response.mouth_pressure*response.mouth_volume_velocity.conjugate()).real,
                                     response.main_driver.front_acoustic_power)
                    self.assertClose((response.rear_mouth_pressure*response.rear_mouth_volume_velocity.conjugate()).real,
                                     response.main_driver.rear_acoustic_power)
        for rear in (RearChamber(3, 75, 12),):
            with self.assertRaises(ValueError):
                calculate_horn(100, horn, DRIVER, rear, topology='CH')
        with self.assertRaises(ValueError):
            calculate_horn(100, horn, DRIVER, RearChamber(3), topology='CH',
                           front_chamber=FrontChamber(800, 160))

    @unittest.skipUnless((ORACLE/'oracle').exists(), 'Build topology oracle first')
    def test_special_source_drive_options(self):
        horn = [NativeHornSegment('Con', a, b, length) for a, b, length in
                zip([100, 200, 400, 500], [200, 400, 500, 600], [30, 25, 50, 40])]
        split = (150**.5+(300**.5-150**.5)*20/45)**2
        loop = [NativeHornSegment('Con', 150, split, 20), NativeHornSegment('Con', split, 300, 25),
                NativeHornSegment('Con', 300, 250, 35)]
        driver = DriverParameters(100, 80, .00025, 6.25, 15, 2, .5)
        cases = ((8, dict(series_count=2, parallel_count=3)), (32, dict(drive_mode='velocity')),
                 (64, dict(drive_mode='acceleration')),
                 (128|(1<<16), dict(drive_limits=DriveLimits(.001, 50, 10, 80, 5))),
                 (1024, dict(passive_branches=[('S', 2, 47, 1.5), ('S', 8, 100, .8),
                                                ('S', 1, 22, 2.2), ('S', 12, 68, .3)])),
                 (2048, dict(le_cleach_components=(2,47,22,1.5,8,100,1,22,2.2,12,68,.3))))
        for mode, operation in (('PH1', 190), ('OD3', 211)):
            for flags, options in cases:
                with self.subTest(mode=mode, flags=flags):
                    response = calculate_horn(100, horn, driver, topology=mode, source_resistance=.1,
                        loop_segments=loop if mode == 'PH1' else None, **options)
                    actual = native(operation, 100, 80, .00025, 6.25, 15, 2, .5, 2.83, .1, flags, 1, 0)
                    if mode == 'PH1':
                        self.assertClose(response.mouth_volume_velocity, complex(*actual[:2])*1e-6)
                        self.assertClose(response.mouth_pressure, complex(*actual[2:4])/10)
                        self.assertClose(response.driver.volume_velocity, complex(*actual[4:6])*1e-6)
                    else:
                        self.assertClose(response.rear_mouth_pressure, complex(*actual[:2])/10)
                        self.assertClose(response.rear_mouth_volume_velocity, complex(*actual[2:4])*1e-6)
                        self.assertClose(response.mouth_pressure, complex(*actual[4:6])/10)
                        self.assertClose(response.mouth_volume_velocity, complex(*actual[6:8])*1e-6)
                        self.assertClose(response.driver.volume_velocity, complex(*actual[8:10])*1e-6)


if __name__ == '__main__':
    unittest.main()
