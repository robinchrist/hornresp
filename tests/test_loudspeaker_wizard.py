"""Original Loudspeaker Wizard editor slices and public calculator binding."""
from dataclasses import replace
from pathlib import Path
import struct
import subprocess
import unittest

from hornresp import (DriverParameters, RearChamber, calculate_horn, calculate_sweep)
from hornresp_direct_radiators import DirectRadiator
from hornresp_loudspeaker_wizard import (
    DualOffsetTLWizard, LoudspeakerWizard, loudspeaker_wizard_calculator_inputs,
)
from hornresp_topologies import NativeHornSegment

ROOT = Path(__file__).resolve().parents[1]
NATIVE = ROOT / 'analysis/recovery/loudspeaker-wizard/native'
RUNTIME = NATIVE.parent.parent / 'hypex-design/native'
ORACLE = RUNTIME / 'oracle'
PROFILES = ('Con', 'Exp', 'Par')


def native(operation, flags, inputs):
    packet = struct.pack('<I12d', operation | flags << 8, *inputs, *((0.,) * (12-len(inputs))))
    result = subprocess.run([ORACLE, RUNTIME / 'vb-image.bin', RUNTIME / 'oa2k.image.bin',
                             NATIVE / 'helpers.bin', NATIVE / 'image.bin'],
                            input=packet, capture_output=True, timeout=5)
    if result.returncode:
        raise AssertionError(f'Original Loudspeaker Wizard returned {result.returncode}: {result.stderr!r}')
    return struct.unpack('<10d', result.stdout)


def geometry(lengths=(40., 20., 30., 15.), *, profile='Con'):
    areas = (100.125, 200.125, 300.125, 700.125, 700.125)
    return tuple(NativeHornSegment(profile, areas[i], areas[i+1], length)
                 for i, length in enumerate(lengths))


def endpoints(segments):
    return tuple(a for segment in segments for a in (segment.throat_area_cm2, segment.mouth_area_cm2))


class LoudspeakerWizardTests(unittest.TestCase):
    def test_width_uses_original_heights_and_unit_mode(self):
        for volume_in_cc in (False, True):
            original = LoudspeakerWizard(geometry(), rear_volume_litres=70.123, volume_in_cc=volume_in_cc)
            edited = original.with_width(19.95, initial_width_cm=22)
            for width, entered in ((20., edited), (300., edited.with_width(400.)), (1., edited.with_width(.5))):
                with self.subTest(volume_in_cc=volume_in_cc, width=width):
                    expected = native(1, volume_in_cc, (*endpoints(original.geometry), 22., width, 70.123))
                    self.assertEqual(endpoints(entered.geometry), expected[:8])
                    self.assertEqual(entered.rear_volume_litres, expected[8])
                    self.assertEqual(tuple(s.length_cm for s in entered.geometry), (40, 20, 30, 15))

    def test_width_rejects_geometry_and_volume_limits(self):
        for areas, volume, cc in (((10., 99999.), 12., False), ((10., 20.), 99999., True)):
            original = LoudspeakerWizard((NativeHornSegment('Con', *areas, 10),),
                                         rear_volume_litres=volume, volume_in_cc=cc)
            expected = native(1, cc, (*areas, 0, 0, 0, 0, 0, 0, 10, 20, volume))
            self.assertEqual(expected[:2], areas)
            self.assertEqual(expected[8], volume)
            with self.assertRaisesRegex(ValueError, 'geometry limit'):
                original.with_width(20, initial_width_cm=10)

    def test_active_record_fields_and_volume(self):
        lengths = (40.125, 20.125, 30.125, 15.125)
        for count in range(1, 5):
            raw = geometry(lengths[:count])
            editor = LoudspeakerWizard(raw, rear_volume_litres=70.125, volume_in_cc=True)
            packet = (*endpoints(raw), *(0,)*(8-count*2), *lengths)
            receipt = native(2, count, packet)
            expected = receipt[:min(count*3, 9)]
            if count == 4:
                expected += native(2, count | 8, packet)[:3]
            values = editor.record_values
            self.assertEqual(tuple(values[k] for k in sorted(values) if k != 28), expected)
            self.assertEqual(sum(1 << k for k in values if k != 28), int(receipt[9]))
            self.assertEqual(values[28], native(6, 0, (70.125,))[0])
            self.assertEqual(editor.record_captions, {6+4*i: 'Con' for i in range(count)})
        cyl = NativeHornSegment('Cyl', 100, 100, 10)
        self.assertEqual(LoudspeakerWizard((cyl,)).record_captions, {6: 'Con'})

    def test_calculator_point_and_sweep_prepared_or_saved(self):
        driver = DriverParameters(530, 140, .00025, 6, 18, 3, 1.1)
        chamber = RearChamber(40)
        editor = LoudspeakerWizard(geometry((40.125,)), rear_volume_litres=41.125)
        for committed, volume in ((False, 41.125), (True, 41.13)):
            kwargs = loudspeaker_wizard_calculator_inputs(editor, driver, rear_chamber=chamber, committed=committed)
            segments = editor.committed_geometry if committed else editor.geometry
            expected = calculate_horn(100, segments, driver, replace(chamber, volume_litres=volume))
            self.assertEqual(calculate_horn(100, **kwargs), expected)
            sweep = calculate_sweep(**kwargs)
            self.assertEqual(sweep.responses[20], calculate_horn(sweep.responses[20].frequency_hz, **kwargs))
        for model, topology in ((DirectRadiator('flat_baffle', 850), 'normal'), (geometry((40, 20, 30)), 'OD1')):
            editor = LoudspeakerWizard(model, topology=topology)
            kwargs = loudspeaker_wizard_calculator_inputs(editor, driver)
            self.assertEqual(calculate_horn(100, **kwargs), calculate_horn(100, model, driver, topology=topology))


class DualOffsetTLWizardTests(unittest.TestCase):
    def test_fixed_and_moving_centre_redistribution_and_clamps(self):
        for starting_lengths in ((40., 20., 30., 15.), (10., 20., 55., 15.), (60., 20., 10.)):
            for fixed_centre in (False, True):
                lengths = starting_lengths
                editor = DualOffsetTLWizard(geometry(lengths), fixed_centre=fixed_centre)
                total = sum(lengths)
                centre = lengths[0] + lengths[1] / 2
                for request in (33., 200., .1):
                    with self.subTest(lengths=lengths, fixed_centre=fixed_centre, request=request):
                        expected = native(4, fixed_centre, (lengths[0], request, lengths[2],
                                                          lengths[3] if len(lengths)==4 else 0., total, centre))
                        editor = editor.edit_l23(request)
                        lengths = tuple(s.length_cm for s in editor.segments)
                        for result, original in zip(lengths, expected):
                            self.assertAlmostEqual(result, original, places=12)
                        self.assertAlmostEqual(sum(lengths), total, places=12)
                        centre = expected[4]

    def test_auto_s3_and_manual_transition(self):
        for index, profile in enumerate(PROFILES):
            for areas in ((200., 700.), (700., 200.), (200., 200.)):
                segments = geometry(profile=profile)
                segments = (segments[0], replace(segments[1], throat_area_cm2=areas[0]),
                            replace(segments[2], mouth_area_cm2=areas[1]), segments[3])
                editor = DualOffsetTLWizard(segments, auto_s3=True).edit_l23(29.5)
                lengths = tuple(s.length_cm for s in editor.segments)
                expected = native(5, index, (*areas, *lengths[1:3]))[1]
                self.assertEqual(editor.segments[1].mouth_area_cm2, expected)
                self.assertEqual(editor.segments[2].throat_area_cm2, expected)
                manual = editor.set_auto_s3(False).edit_l23(16)
                self.assertEqual(manual.segments[2].throat_area_cm2, expected)
                manual = manual.edit_s3(255.125)
                self.assertEqual(manual.record_values[9], 255.13)
                self.assertEqual(manual.record_values[12], 255.13)

    def test_auto_path_rounding_and_port_exclusion(self):
        for mode, lengths in (('open', (40, 20, 30.05)), ('open', (40, 20.1, 30, 15)),
                              ('mass_load', (40, 20.1, 30, 15)), ('port', (40, 20.1, 30, 15))):
            editor = DualOffsetTLWizard(geometry(lengths), termination=mode)
            padded = (*lengths, *(0,)*(4-len(lengths)))
            flag = 2 if mode == 'port' else 0
            self.assertEqual(editor.path_length_cm, native(3, 1 | flag, (*padded, 2.75))[0])
            manual = replace(editor.set_auto_path(False), manual_path_cm=2.75)
            self.assertEqual(manual.edit_l23(35).path_length_cm, native(3, flag, (*padded, 2.75))[0])
            self.assertEqual(manual.set_auto_path(True).path_length_cm, editor.path_length_cm)


if __name__ == '__main__':
    unittest.main()
