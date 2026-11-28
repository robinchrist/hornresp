"""Room gain import, native frequency coverage and power chart views."""

from math import isnan
from pathlib import Path
from struct import pack, unpack
import subprocess
from tempfile import TemporaryDirectory
import unittest

from hornresp_room_gain import RoomGainProfile, room_gain_chart


NATIVE = Path(__file__).resolve().parents[1]/'analysis/recovery/room-gain/native'


def original(records, mode=0):
    fields = [len(records), mode, *(value for row in records for value in row)]
    packet = pack('<130d', *fields, *([0]*(130-len(fields))))
    result = subprocess.run((NATIVE/'oracle', NATIVE/'image.bin', NATIVE/'helpers.bin'),
                            input=packet, capture_output=True, check=True, timeout=5)
    first, last, *samples = unpack('<1601d', result.stdout)
    return (int(first), int(last)), tuple(samples[::3]), tuple(samples[1::3]), tuple(map(bool, samples[2::3]))


class RoomGainTests(unittest.TestCase):
    def test_text_formats_and_uncovered_guard(self):
        text = b'Hornresp gain \xe9\r\n\r\n  8,50  123\r\n10\t0  -12.56\r\n  50,5\t-4,25\r\n'
        text += b'100.00   9.5  0\r\n20100  12\r\n'
        profile = RoomGainProfile.parse(text)
        self.assertEqual(profile.records, ((10., 0.), (50.5, -4.25), (100., 9.5)))
        self.assertTrue(profile.valid[0])
        self.assertEqual(profile.gain_db[0], 0)
        self.assertEqual(profile.gain_at(75.25), 2.625)
        self.assertIsNone(profile.gain_at(104))
        self.assertFalse(profile.valid[162])
        self.assertEqual(profile.gain_db[162], 0)
        with TemporaryDirectory() as directory:
            path = Path(directory)/'Living room.frd'
            path.write_bytes(text)
            self.assertEqual(RoomGainProfile.load(path), profile)

    def test_invalid_and_empty_profiles(self):
        with self.assertRaisesRegex(ValueError, 'finite frequency and gain'):
            RoomGainProfile.parse('Comments only')
        with self.assertRaisesRegex(ValueError, 'line 2'):
            RoomGainProfile.parse('1 2\n8')
        with self.assertRaisesRegex(ValueError, 'increase strictly'):
            RoomGainProfile.parse('15 4\n13 6')
        with self.assertRaisesRegex(ValueError, 'increase strictly'):
            RoomGainProfile.parse('15 4\n15 6')
        empty = RoomGainProfile.parse('5 1\n40000 12')
        self.assertFalse(any(empty.valid))
        self.assertTrue(all(isnan(v) for v in empty.chart().values))

    def test_chart_modes_preserve_mask_and_driver_values(self):
        profile = RoomGainProfile.parse('100 0\n200 6\n20000 -5')
        frequencies = profile.frequencies_hz
        self.assertEqual(len(frequencies),533)
        self.assertEqual((frequencies[161],frequencies[-1]),(100,20000))
        dry = (78.,)*len(frequencies)
        included = room_gain_chart(frequencies,dry,profile=profile,mode='included')
        self.assertEqual(included.valid,profile.valid)
        self.assertTrue(isnan(included.values[160]))
        self.assertEqual(included.values[161],78)
        self.assertEqual(included.values[-1],73)
        self.assertEqual(profile.chart().values[-1],-5)
        excluded = room_gain_chart(frequencies,dry,profile=profile)
        self.assertEqual(excluded.values,dry)
        self.assertTrue(all(excluded.valid))
        upper = room_gain_chart(frequencies[161:532],dry[161:532],profile=profile,mode='included',start_index=162)
        self.assertEqual(upper.values,included.values[161:532])
        with self.assertRaisesRegex(ValueError,'10–20000'):
            room_gain_chart((1,), (80,), profile=profile, mode='included', frequency_scale=1)
        with self.assertRaisesRegex(ValueError,'Import a room gain profile'):
            room_gain_chart((10,), (80,), mode='included')
        with self.assertRaisesRegex(ValueError,'1–533'):
            room_gain_chart((20000,20010), profile=profile, mode='profile', start_index=533)

    @unittest.skipUnless((NATIVE/'oracle').is_file(),'Build the native room gain fixture')
    def test_native_import_compaction_and_all_frequency_bins(self):
        cases = (
            ((3., 500.),(12.,3.),(80.,14.),(480.,-2.),(20000.,4.),(25000.,-500.)),
            ((10.,-5.),(100.,0.),(1000.,6.),(1300.,0.)),
            ((100.,13.),),
            ((10.,0.),(20000.,0.)),
            ((25.001,4.),(25.002,7.)),
            ((5.,1.),(40000.,2.)),
            ((20000.,-9.),),
        )
        for records in cases:
            with self.subTest(records=records):
                bounds, frequencies, gains, valid = original(records)
                profile = RoomGainProfile(records)
                self.assertEqual(valid,profile.valid)
                active = tuple(i for i, keep in enumerate(valid, 1) if keep)
                self.assertEqual(bounds,(active[0],active[-1]) if active else (0,0))
                for f, expected in zip(profile.frequencies_hz,frequencies):
                    self.assertAlmostEqual(f,expected,delta=expected*3e-15)
                for gain, expected in zip(profile.gain_db,gains):
                    self.assertAlmostEqual(gain,expected,delta=max(1e-13,abs(expected)*3e-15))

    @unittest.skipUnless((NATIVE/'oracle').is_file(),'Build the native room gain fixture')
    def test_native_room_gain_display_operations(self):
        profile = RoomGainProfile.parse('50.1 5\n200 0\n15000 -5')
        frequencies = profile.frequencies_hz
        dry = tuple(80+i*.0625 for i in range(1,len(frequencies)+1))
        for mode, index in (('excluded',1),('included',2),('profile',3)):
            with self.subTest(mode=mode):
                _, _, native, mask = original(profile.records, index)
                chart = room_gain_chart(frequencies, dry, profile=profile, mode=mode)
                for i, (value, expected) in enumerate(zip(chart.values,native)):
                    if mode == 'excluded' or mask[i]:
                        self.assertAlmostEqual(value,expected,places=12)
                    else:
                        self.assertTrue(isnan(value))
                        self.assertEqual(expected,dry[i] if mode == 'included' else 0)
