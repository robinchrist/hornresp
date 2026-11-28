from dataclasses import replace
from decimal import Decimal
from pathlib import Path
from tempfile import TemporaryDirectory
from unittest import TestCase

from hornresp_record_exchange import (
    HornrespRecord,
    export_record_exchange,
    load_record_exchange,
    parse_record_exchange,
    record_exchange_captions,
    save_record_exchange,
)


FIXTURES = Path(__file__).resolve().parents[1] / "analysis/recovery/record-exchange"


class LabelledExchangeTest(TestCase):
    def setUp(self):
        self.fixture = FIXTURES / "native-default.txt"
        self.record = load_record_exchange(self.fixture)

    def test_original_windows_export_matches_byte_for_byte(self):
        self.assertEqual(self.record.version, Decimal("55.30"))
        self.assertEqual(len(self.record.fields), 114)
        self.assertEqual(self.record.filter_variant, "equaliser")
        self.assertEqual(self.record.fields[0], ("Ang", "0.5 x Pi"))
        self.assertEqual(self.record.fields[6:11], (
            ("Con", "60.00"), ("F12", "0.00"), ("S2", "350.00"),
            ("S3", "2400.00"), ("Exp", "75.00"),
        ))
        self.assertEqual(self.record.fields[22], ("Cms", "4.00E-04"))
        self.assertEqual(self.record.fields[42], ("Acoustic Path Length", "0.0"))
        self.assertEqual(self.record.fields[113], ("ME Amplifier Polarity Value", "1"))
        self.assertEqual(export_record_exchange(self.record).encode("cp1252"), self.fixture.read_bytes())

    def test_passive_record_has_native_component_labels_and_position(self):
        fields = tuple((caption or current, value) for caption, (current, value) in
                       zip(record_exchange_captions(), self.record.fields))
        passive = replace(self.record, fields=fields, comment=" Test d'axe à 90° ")
        passive = passive.with_values({6: "28,75", 77: "1,00", 98: "6,000"})
        with TemporaryDirectory() as directory:
            path = Path(directory) / "enclosure.txt"
            save_record_exchange(path, passive, decimal_separator=",")
            self.assertIn(b"|LE CL\xc9AC'H PASSIVE FILTER PARAMETER VALUES:\r\n", path.read_bytes())
            readback = load_record_exchange(path)
        self.assertEqual(readback.comment, "Test d'axe à 90°")
        self.assertEqual(readback.filter_variant, "passive")
        self.assertEqual(readback.fields[77], ("Passive R1", "1.00"))
        self.assertEqual(readback.fields[98:101], (
            ("Le Cléac'h R4", "6.000"), ("Le Cléac'h C5", "0.0"), ("Le Cléac'h L3", "-1"),
        ))
        self.assertEqual(readback.values[6], "28.75")

    def test_early_labelled_record_defaults_missing_end_correction(self):
        text = export_record_exchange(self.record).replace("\r\n", "\n")
        text = text.replace("ID = 55.30", "ID = 54.10")
        text = text.replace("End Correction Flag = 1\n", "")
        text = text.replace("Comment = Default horn loudspeaker parameters", "Comment = à= |test|")
        restored = parse_record_exchange(text + "Trailing line left unread")
        self.assertEqual(restored.version, Decimal("54.10"))
        self.assertEqual(restored.comment, "à= |test|")
        self.assertEqual(restored.fields, self.record.fields)

    def test_invalid_and_truncated_records(self):
        text = export_record_exchange(self.record)
        with self.assertRaisesRegex(ValueError, "Unsupported.*99"):
            parse_record_exchange(text.replace("55.30", "99.0", 1))
        with self.assertRaisesRegex(ValueError, "114 fields"):
            parse_record_exchange(text.rsplit("ME Amplifier", 1)[0])
        with self.assertRaisesRegex(ValueError, "comment.*one line"):
            HornrespRecord(self.record.fields, "line one\nline two")
        with self.assertRaises(IndexError):
            self.record.with_values({114: "1"})
