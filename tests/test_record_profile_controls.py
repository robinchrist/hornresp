from json import loads
from pathlib import Path
from unittest import TestCase

from hornresp_dat import DatDatabase
from hornresp_record_exchange import (
    HornrespRecord, default_exchange_record, load_record_exchange, record_exchange_from_dat,
)
from hornresp_record_profiles import decode_profile_controls, encode_profile_controls


EVIDENCE = Path(__file__).resolve().parents[1] / "analysis/recovery/dat"


def _decode(dat, mode):
    original = default_exchange_record()
    captions, values = list(original.captions), list(original.values)
    captions[27] = mode
    for slot, profile in zip((6, 10, 14, 18), dat.profiles):
        captions[slot] = profile
    for slot in (3, 6, 7, 11, 15):
        values[slot] = dat.fields[slot].strip().replace(",", ".", 1)
    values[105] = dat.fields[102]
    decode_profile_controls(dat, captions, values)
    return HornrespRecord(tuple(zip(captions, values)))


def _change(record, slot, caption, value):
    fields = list(record.fields)
    fields[slot] = caption, value
    return HornrespRecord(tuple(fields))


class RecordProfileControlsTests(TestCase):
    def setUp(self):
        self.template = DatDatabase.new().record(1)

    def test_original_record_pairs_keep_saved_profile_controls(self):
        examples = EVIDENCE / "examples"
        database = DatDatabase.load(examples / "designs.dat")
        relevant = ("Nd", "OD", "CH", "SH1", "TH", "PH1")
        for path in sorted(examples.glob("*.txt")):
            expected = load_record_exchange(path)
            if expected.captions[27] not in relevant:
                continue
            with self.subTest(design=path.stem):
                raw = next(record for record in database.designs if record.comment == expected.comment)
                exported = record_exchange_from_dat(raw)
                for slot in (0, 3, 6, 7, 11, 15, 105, 113):
                    self.assertEqual(exported.fields[slot], expected.fields[slot])

    def test_native_add_and_export_profile_rows_agree(self):
        rows = (EVIDENCE / "native-profile-exports.tsv").read_text().splitlines()[1:]
        self.assertEqual(len(rows), 17)
        for row in rows:
            name, source, output = row.split("\t")
            with self.subTest(record=name):
                raw = self.template.with_fields({int(slot): value for slot, value in loads(source).items()})
                expected = {int(slot): tuple(pair) for slot, pair in loads(output).items()}
                exported = _decode(raw, expected.pop(27)[0])
                self.assertEqual({slot: exported.fields[slot] for slot in expected}, expected)
                updates = encode_profile_controls(exported, raw)
                self.assertEqual(raw.with_fields(updates), raw)

    def test_decimal_angle_and_closed_shape_restore_the_native_fields(self):
        raw = self.template.with_fields({0: "0,5 x Pi", 3: "    0,00", 102: "1"})
        exported = _decode(raw, "OD")
        self.assertEqual(exported.fields[0], ("Ang", "0.5 x Pi"))
        self.assertEqual(exported.fields[3], ("Clo", "0.00"))
        self.assertEqual(encode_profile_controls(exported, raw), {0: "0,5 x Pi", 3: "    0,00"})
        record = _change(exported, 0, "Ang", "2")
        self.assertEqual(encode_profile_controls(record, raw)[0], "2,0 x Pi")
        with self.assertRaisesRegex(ValueError, "native DAT angle"):
            encode_profile_controls(_change(record, 0, "Ang", "0.25"), raw)
        with self.assertRaisesRegex(ValueError, "Closed Mouth Flag"):
            encode_profile_controls(exported.with_values({105: "0"}), raw)

    def test_me_amplifier_polarity_is_a_physical_byte_only_for_me_records(self):
        for code, mode, polarity in (("6", "ME1", "2"), ("7", "ME2", "0")):
            with self.subTest(mode=mode):
                raw = self.template.with_fields({109: polarity, 116: "Hyp", 122: code})
                record = _decode(raw, mode)
                self.assertEqual(record.values[113], polarity)
                self.assertEqual(record.captions[6:7] + record.captions[11:12], ("Hyp", "T"))
                self.assertEqual(encode_profile_controls(record, raw), {109: polarity})
                with self.assertRaisesRegex(ValueError, "ME amplifier polarity"):
                    encode_profile_controls(record.with_values({113: "-1"}), raw)
        self.assertEqual(_decode(raw, "Nd").values[113], "1")
        self.assertNotIn(109, encode_profile_controls(_decode(raw, "Nd"), raw))
