"""Room gain applicability for the original main chart tools."""

from dataclasses import replace
from unittest import TestCase
from unittest.mock import patch

from hornresp import (
    DriverParameters, NativeHornSegment, RoomGainProfile, calculate_chart_sample, calculate_sweep,
)


class TestMainRoomGain(TestCase):
    @classmethod
    def setUpClass(cls):
        cls.driver = DriverParameters(350, 20, .0004, 6, 18, 4, 1)
        cls.segments = (NativeHornSegment('Con', 80, 350, 55),)
        cls.sweep = calculate_sweep(cls.segments, cls.driver)

    def test_active_room_gain_disables_main_sample_and_impulse_tools(self):
        for mode in ('included', 'profile'):
            with self.subTest(mode=mode):
                with self.assertRaisesRegex(ValueError, 'Room Gain Excluded.*Sample'):
                    calculate_chart_sample(100, self.segments, self.driver, room_gain_mode=mode)
                with patch('hornresp.impulse_response') as synthesize:
                    for tool in (self.sweep.impulse_response, self.sweep.spectrogram):
                        with self.assertRaisesRegex(ValueError, 'Room Gain Excluded.*Impulse'):
                            tool(room_gain_mode=mode)
                    synthesize.assert_not_called()

    def test_excluded_profile_uses_dry_reference_level_pressure_and_phase(self):
        profile = RoomGainProfile(((20, -3), (100, 6), (5000, 0)))
        wet = self.sweep.room_gain_chart(profile, mode='included')
        self.assertFalse(wet.valid[0])
        self.assertTrue(wet.valid[161])
        self.assertEqual(wet.values[161], self.sweep.responses[172].spl+6)
        chart = self.sweep.responses[11:-2]
        with patch('hornresp.impulse_response') as synthesize:
            with patch('hornresp.impulse_spectrogram') as spectral:
                self.assertIs(self.sweep.spectrogram(room_gain_mode='excluded'), spectral.return_value)
                spectral.assert_called_once_with(synthesize.return_value, frequency_scale=10)
        args, settings = synthesize.call_args
        self.assertEqual(tuple(args[0]), tuple(point.frequency_hz for point in chart))
        self.assertEqual(args[1], tuple(point.pressure for point in chart))
        self.assertEqual(args[2], self.sweep.reference_phase_radians[11:-2])
        self.assertEqual(args[3], self.sweep.reference_group_delay_ms[11:-1])
        self.assertEqual(settings['spl_db'], tuple(point.spl for point in chart))

    def test_excluded_angular_chart_uses_its_native_ratio(self):
        angular = replace(self.sweep, responses=tuple(
            replace(point, power_reference_pressure=point.pressure)
            for point in self.sweep.responses
        ))
        with patch('hornresp.impulse_response') as synthesize:
            angular.impulse_response()
        args, settings = synthesize.call_args
        self.assertEqual(args[1], tuple(10**(level/20) for level in settings['spl_db']))

    def test_excluded_sample_uses_exact_frequency_on_both_ranges(self):
        for scale, frequency in ((1, 47.25), (10, 121.25)):
            with self.subTest(scale=scale):
                direct = calculate_chart_sample(frequency, self.segments, self.driver, frequency_scale=scale)
                excluded = calculate_chart_sample(frequency, self.segments, self.driver,
                                                  frequency_scale=scale, room_gain_mode='excluded')
                self.assertEqual(excluded, direct)
                self.assertEqual(excluded.response.frequency_hz, frequency)
