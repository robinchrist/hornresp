"""Check the room profile through the main chart and the Loudspeaker Wizard."""
from math import isnan
from pathlib import Path
import unittest
from unittest.mock import patch

from hornresp import (DriverParameters, FrontChamber, LoudspeakerWizard, LoudspeakerWizardSession,
                      NativeHornSegment, RearChamber, RoomGainProfile, calculate_filter_impulse, calculate_sweep)


class RoomGainWiringTests(unittest.TestCase):
    @classmethod
    def setUpClass(cls):
        cls.driver = DriverParameters(350, 20, .0004, 6, 18, 4, 1)
        cls.segments = (NativeHornSegment('Con', 80, 350, 60), NativeHornSegment('Exp', 350, 2400, 75))
        cls.rear = RearChamber(14, depth_cm=16, lining_thickness_cm=4, lining_flow_resistivity_native=40000)
        cls.front = FrontChamber(900, 350)
        cls.sweep = calculate_sweep(cls.segments, cls.driver, cls.rear, space_factor=.5, front_chamber=cls.front)
        cls.profile = RoomGainProfile.parse('20 -3\n100 6\n1000 0\n5000 -2')

    def test_native_main_export_every_spl_and_blank(self):
        receipt = Path(__file__).resolve().parents[1]/'analysis/recovery/room-gain/native-included-spl.tsv'
        original = [line.split('\t') for line in receipt.read_text().splitlines()]
        exported = self.sweep.export('all', room_gain=self.profile).decode().splitlines()[2:]
        self.assertEqual(len(original), len(exported))
        for (frequency, level), row in zip(original, exported):
            columns = row.split('\t')
            self.assertEqual(columns[0], frequency)
            if level != '-':
                self.assertAlmostEqual(float(columns[4]), float(level), delta=.000002)
            else:
                self.assertEqual(columns[4], ' '*8)
        frd = self.sweep.export('spl', room_gain=self.profile, file_format='frd').splitlines()
        self.assertEqual(len(frd)-1, sum(self.profile.valid))
        self.assertEqual(self.sweep.export('ze', room_gain=self.profile), self.sweep.export('ze'))

    def test_main_profile_modes(self):
        view = self.sweep.room_gain_chart(self.profile)
        self.assertTrue(isnan(view.values[0]))
        self.assertEqual(view.valid, self.profile.valid[:-1])
        dry = self.sweep.room_gain_chart(mode='excluded')
        profile = self.sweep.room_gain_chart(self.profile, mode='profile')
        self.assertAlmostEqual(view.values[161], dry.values[161] + 6)
        self.assertEqual(profile.values[161], 6)

    def test_filter_impulse_uses_the_corrected_level_and_retains_the_dry_phase(self):
        options = dict(space_factor=.5, front_chamber=self.front, room_gain=self.profile)
        with patch('hornresp.impulse_response') as synthesize:
            calculate_filter_impulse(self.segments, self.driver, self.rear, **options)
        arguments, named = synthesize.call_args
        expected = [p.spl + gain for p, gain in zip(self.sweep.responses[11:-2], self.profile.gain_db)]
        self.assertEqual(named['spl_db'], expected)
        self.assertEqual(list(arguments[1]), [10**(level/20) for level in expected])
        self.assertEqual(tuple(arguments[2]), self.sweep.reference_phase_radians[11:-2])
        with self.assertRaisesRegex(ValueError, 'scale'):
            calculate_filter_impulse(self.segments, self.driver, self.rear, frequency_scale=1, **options)

    def test_wizard_f7_and_f9(self):
        session = LoudspeakerWizardSession(LoudspeakerWizard(self.segments), self.driver, room_gain=self.profile)
        requested = (10, 20, 100, 6000)
        dry = session.chart(frequencies_hz=requested)
        dry_file = session.export(file_format='frd').splitlines()
        session.capture(frequencies_hz=requested)
        self.assertTrue(session.toggle_room_gain())
        wet = session.chart(frequencies_hz=requested)
        self.assertEqual(wet.frequencies_hz, (20, 100))
        self.assertEqual(wet.values, (dry.values[1]-3, dry.values[2]+6))
        self.assertEqual(wet.phase_degrees, dry.phase_degrees[1:3])
        self.assertFalse(session.toggle_capture())
        with self.assertRaises(ValueError):
            session.capture()
        wet_file = session.export(file_format='frd').splitlines()
        self.assertEqual(len(wet_file), len(dry_file))
        self.assertEqual(wet_file[1], dry_file[1])
        self.assertEqual(wet_file[-1], dry_file[-1])
        self.assertAlmostEqual(float(wet_file[162].split()[1])-float(dry_file[162].split()[1]), 6)
        self.assertFalse(session.toggle_room_gain())
        self.assertEqual(session.chart(frequencies_hz=requested), dry)
        low = LoudspeakerWizardSession(session.wizard, self.driver, frequency_scale=1, room_gain=self.profile)
        with self.assertRaises(ValueError):
            low.toggle_room_gain()
