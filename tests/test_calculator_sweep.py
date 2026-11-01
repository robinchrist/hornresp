"""Calculator flow/source binding into original phase and chart arithmetic."""
import cmath
import unittest

from hornresp import DriveLimits, DriverParameters, NativeHornSegment, RearChamber, calculate_horn, calculate_sweep
from test_native_oracle import native


class CalculatorSweepTests(unittest.TestCase):
    def test_forced_limited_and_passive_phase_reference_binding(self):
        from test_main_phase_reference import native as native_reference, SERIES_BRANCHES, CLEACH
        driver = DriverParameters(500, 80, .0003, 6, 15, 2, .5)
        horn = [NativeHornSegment('Con', 100, 400, 50)]
        cases = ((200, .012, dict(drive_mode='velocity', filter_response=.6*cmath.exp(.4j))),
                 (254, 2.83, dict(drive_limits=DriveLimits(100, 50, 10, 80, 5, driver_count=36))),
                 (474, 2.83, dict(passive_branches=iter(SERIES_BRANCHES))),
                 (490, 2.83, dict(le_cleach_components=iter(CLEACH))))
        for operation, level, options in cases:
            sweep = calculate_sweep(horn, driver, RearChamber(30, 50, 10), radiation='combined',
                source_resistance=.1, series_count=2, parallel_count=3, voltage=level, **options)
            for index in (172, 333):
                response = sweep.responses[index]
                metadata = native_reference(operation, response.frequency_hz, level,
                                            response.horn.throat_impedance, response.rear_impedance)
                reference = complex(*metadata[:2])
                self.assertTrue(cmath.isclose(response.main_driver.drive_reference, reference,
                                              rel_tol=3e-11, abs_tol=2e-13))
                flow, rear = response.mouth_volume_velocity, response.rear_mouth_volume_velocity
                original = native(73, flow.real, flow.imag, reference.real, reference.imag,
                                  rear.real, rear.imag, metadata[3])
                self.assertAlmostEqual(sweep.phase_degrees[index], original[0], places=9)
                self.assertAlmostEqual(sweep.reference_phase_radians[index], original[1], places=11)

    def test_extrapolated_excess_processing_binding(self):
        from hornresp_phase_processing import excess_phase
        from test_runtime_phase import RUNTIMES, native_phase
        driver = DriverParameters(500, 80, .0003, 6, 15, 2, .5)
        horn = [NativeHornSegment('Con', 100, 400, 50)]
        for selection in ('ordinary', 'alternate'):
            sweep = calculate_sweep(horn, driver, RearChamber(30, 50, 10), radiation='combined',
                                     phase_processing=selection)
            frequencies = tuple(response.frequency_hz for response in sweep.responses)
            actual = native_phase(RUNTIMES[0], int(selection == 'alternate'),
                                  frequencies[:6] + sweep.phase_degrees[:6])
            for expected, observed in zip(actual[:6], sweep.extrapolated_phase_radians[:6]):
                self.assertAlmostEqual(observed, expected, places=11)
            self.assertEqual(len(sweep.extrapolated_phase_radians), 544)
            self.assertEqual(len(sweep.excess_phase.phase_radians), 542)
            self.assertEqual(sweep.excess_phase, excess_phase(frequencies[:-1], sweep.phase_degrees[:-1],
                tuple(response.spl for response in sweep.responses[:-1]), selection == 'alternate'))

    def test_native_phase_and_group_delay_binding(self):
        driver = DriverParameters(500, 80, .0003, 6, 15, 2, .5)
        horn = [NativeHornSegment('Con', 100, 400, 50)]
        transfer = .6*cmath.exp(.4j)
        for radiation, rear in (('front', None), ('combined', RearChamber(30, 50, 10)),
                                ('rear', RearChamber(30, 50, 10))):
            options = dict(radiation=radiation, filter_response=transfer)
            sweep = calculate_sweep(iter(horn), driver, rear, **options)
            self.assertEqual(len(sweep.responses), 545)
            self.assertEqual(len(sweep.unwrapped_phase_degrees), 542)

            def native_phase(response):
                front = response.mouth_volume_velocity
                back = response.rear_mouth_volume_velocity or 0j
                if radiation == 'rear':
                    from test_topologies import native as native_topology
                    return native_topology(220, back.real, back.imag, 2.83, 0, 0)[:2]
                return native(73 if radiation == 'combined' else 72,
                              front.real, front.imag, 2.83, 0, back.real, back.imag, .4)[:2]

            for index in (0, 11, 172, 543, 544):
                response = sweep.responses[index]
                expected = native_phase(response)
                self.assertAlmostEqual(sweep.phase_degrees[index], expected[0], places=10)
                self.assertAlmostEqual(sweep.reference_phase_radians[index], expected[1], places=12)
                f = response.frequency_hz
                low = native_phase(calculate_horn(f-.1, horn, driver, rear, **options))
                high = native_phase(calculate_horn((f-.1)+.2, horn, driver, rear, **options))
                delay = native(68, f, 10, low[0], high[0], low[1], high[1])
                self.assertAlmostEqual(sweep.reference_group_delay_ms[index], delay[1], places=8)
                # These smooth nominal points are unchanged by column-6 cleanup.
                self.assertAlmostEqual(sweep.group_delay_ms[index], delay[0], places=8)

    def test_invalid_sweep_inputs_rejected(self):
        driver = DriverParameters(500, 80, .0003, 6, 15, 2, .5)
        horn = [NativeHornSegment('Con', 100, 400, 50)]
        for options in ({'radiation': 'rear'}, {'drive_mode': 'unknown'},
                        {'passive_branches': [('S', 0, 0, 0)]*3}, {'phase_processing': 'unknown'}):
            with self.assertRaises(ValueError):
                calculate_sweep(horn, driver, **options)

    def test_ripole_original_final_phase_and_combined_output(self):
        from test_topologies import native as native_topology
        driver = DriverParameters(100, 80, .00025, 6.25, 15, 2, .5)
        horn = [NativeHornSegment('Con', a, b, length) for a, b, length in
                zip([100, 200, 400, 500], [200, 400, 500, 600], [30, 25, 50, 40])]
        for radiation, flag in (('rear', 512), ('combined', 16384)):
            sweep = calculate_sweep(horn, driver, topology='OD3', radiation=radiation, source_resistance=.1)
            for index in (172, 200, 250):
                response = sweep.responses[index]
                actual = native_topology(211, response.frequency_hz, 80, .00025, 6.25,
                                         15, 2, .5, 2.83, .1, flag|8192, 1, 0)
                self.assertAlmostEqual(sweep.phase_degrees[index], actual[0], places=9)
                self.assertAlmostEqual(sweep.reference_phase_radians[index], actual[1], places=11)
                self.assertTrue(cmath.isclose(response.pressure, actual[8], rel_tol=3e-11, abs_tol=2e-13))


if __name__ == '__main__':
    unittest.main()
