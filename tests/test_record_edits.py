from pathlib import Path
import json
from tempfile import TemporaryDirectory
from unittest import TestCase

from hornresp import (
    DatDatabase, HornFilling, LoudspeakerWizard, NativeHornSegment, WizardPortControl,
    default_exchange_record, load_record_exchange, record_exchange_from_dat, record_exchange_to_dat,
)


class WizardRecordStorageTests(TestCase):
    def test_saved_geometry_displays_match_original_application_refresh(self):
        root = Path(__file__).resolve().parents[1] / 'analysis/recovery/dat'
        captures = (root/'native-profile-exports.tsv').read_text().splitlines()[1:]
        checked = set()
        for row in captures:
            name, physical, exported = row.split('\t')
            if name not in ('SoloExp', 'ConFta', 'Paren', 'ConPar', 'ExpCon', 'ParFirst'):
                continue
            with self.subTest(name=name):
                checked.add(name)
                dat = DatDatabase.new().record(1).with_fields({int(i): v for i, v in json.loads(physical).items()})
                original = record_exchange_from_dat(dat, reserved_template=True)
                geometry = tuple(NativeHornSegment(original.captions[i+2], *map(float, original.values[i:i+3]))
                                 for i in range(4, 20, 4) if float(original.values[i+2]))
                readouts = (3, 7, 11) if len(geometry) > 1 or original.captions[11] == 'AT' else (3, 7)
                stale = original.with_values({i: '99.00' for i in readouts})
                saved = LoudspeakerWizard(geometry).save().apply_to(stale)
                expected = json.loads(exported)
                for i in (3, 7, 11):
                    self.assertEqual(saved.fields[i], tuple(expected[str(i)]))
        self.assertEqual(len(checked), 6)

    def test_volume_in_cc_retains_the_native_unit(self):
        original = default_exchange_record().with_values({102: '2', 36: '14000.00'})
        edit = LoudspeakerWizard((NativeHornSegment('Con', 80, 350, 60),), rear_volume_litres=17.5).save()
        self.assertEqual(edit.apply_to(original).fields[36], ('Vrc', '17500.00'))

    def test_wizard_save_updates_the_design_and_reopens_from_disk(self):
        original = default_exchange_record()
        wizard = LoudspeakerWizard(
            (NativeHornSegment('Con', 100, 250, 20), NativeHornSegment('Exp', 250, 900, 50)),
            rear_volume_litres=21.5, path_length_cm=12.3,
            fillings=(HornFilling(8500, -40), None),
            port_control=WizardPortControl('rear_vent', 18.5, 8.125, end_correction=False),
        )
        saved = wizard.save().apply_to(original)
        raw = record_exchange_to_dat(saved)
        with TemporaryDirectory() as directory:
            path = Path(directory) / 'Hornresp.dat'
            DatDatabase.new().append(raw).save(path)
            reread = record_exchange_from_dat(DatDatabase.load(path).record(2))
        self.assertEqual(saved, reread)
        self.assertEqual(reread.fields[36:40], (
            ('Vrc', '21.50'), ('Lrc', '16.00'), ('Ap', '18.50'), ('Lpt', '8.13')))
        self.assertEqual(reread.values[4:7], ('100.00', '250.00', '20.00'))
        self.assertEqual(reread.values[42], '12.3')
        self.assertEqual(reread.values[49:57], ('8500.00', '0.00', '0.00', '0.00', '-40', '-0', '-0', '-0'))
        self.assertEqual(reread.values[107], '0')
        self.assertEqual(reread.fields[57:101], original.fields[57:101])

    def test_tapped_port_switch_retains_the_previous_active_port(self):
        fixture = Path(__file__).resolve().parents[1] / 'analysis/recovery/dat/examples/TH.txt'
        original = load_record_exchange(fixture)
        wizard = LoudspeakerWizard(
            (NativeHornSegment('Con', 200, 400, 30),), topology='TH',
            port_control=WizardPortControl('throat_adaptor', 50, 12, profile='Cyl'),
        )
        saved = wizard.save().apply_to(original)
        self.assertEqual((saved.fields[35], saved.fields[42]), (('Ap', '100.00'), ('Lpt', '2.00')))
        reread = record_exchange_from_dat(record_exchange_to_dat(saved))
        self.assertEqual(reread.fields[35:43], saved.fields[35:43])
        self.assertEqual(reread.values[107], '1')
