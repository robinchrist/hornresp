from dataclasses import replace
from decimal import Decimal
from pathlib import Path
from tempfile import TemporaryDirectory
from unittest import TestCase

from hornresp_record_exchange import (
    HornrespRecord,
    LegacyHornrespRecord,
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

class PositionalExchangeTest(TestCase):
    def test_pre_34_imports_side_by_side_slot_layouts(self):
        for version, count in (("23.40", 34), ("26.50", 36), ("33.90", 36)):
            with self.subTest(version=version):
                rows = [f"ID={version}", *(f"field{i}={i}" for i in range(count))]
                rows.append(("Co=" if count == 34 else "Comment=") + "Saved design")
                record = parse_record_exchange("\r".join(rows))
                self.assertIsInstance(record, LegacyHornrespRecord)
                self.assertEqual(record.version, Decimal(version))
                self.assertEqual(record.fields[33], ("field33", "33"))
                self.assertEqual(record.values[34:36], ("100", "5") if count == 34 else ("34", "35"))
                self.assertEqual(record.values[49:53], ("100",) * 4)
                self.assertEqual(record.values[89:93], ("S",) * 4)
                self.assertEqual(record.comment, "Saved design")

    def test_boxplan_positional_fields_and_model_flags(self):
        rows = ["ID=BOXPLAN", *(f"field{i}={i}" for i in range(45)), "Comment=Plan"]
        rows[9] = "S2S=34"
        record = parse_record_exchange("\r\n".join(rows))
        self.assertEqual(record.version, "BOXPLAN")
        self.assertEqual(record.comment, "Plan")
        self.assertEqual(record.fields[8], ("S2S", "34"))
        self.assertEqual(record.values[38:45], tuple(str(n) for n in range(38, 45)))
        self.assertEqual((record.values[98], record.values[101:103], record.values[105]), ("1", ("1", "0"), "0"))
        with self.assertRaises(TypeError):
            export_record_exchange(record)

    def test_packed_import_each_version_boundary(self):
        groups = (
            *((12, 7),) * 2, (4, 5), *((4, 3),) * 2, *((4, 1),) * 5, (3, 1), (3, 1),
        )
        trailer = []
        for group, (count, width) in enumerate(groups):
            line = "".join(str((group+i) % 10).rjust(width) for i in range(count))
            trailer.append(line + "7" if group == 10 else line)
        for version, primary, filled, meh in (
            ("34.00", 36, True, None), ("34.10", 37, True, None),
            ("39.80", 38, True, "7"), ("43.00", 53, False, "7"), ("54.09", 53, False, "7"),
        ):
            with self.subTest(version=version):
                indices = (*range(primary), *range(45, 53)) if filled else tuple(range(primary))
                text = "\n".join([f"ID={version}", *(f"x{i}={i}" for i in indices),
                                  "Comment=Packed", "", "", *trailer])
                record = parse_record_exchange(text)
                self.assertEqual(record.comment, "Packed")
                self.assertEqual(record.fields[primary-1], (f"x{primary-1}", str(primary-1)))
                self.assertEqual(record.fields[45], ("x45", "45"))
                self.assertEqual(record.values[53:56], ("      0", "      1", "      2"))
                self.assertEqual(record.values[109:115], ("0", "1", "2", "1", "2", "3"))
                self.assertEqual(record.meh_configuration, meh)
                self.assertEqual(record.values[98], "0" if filled else "8")
                with self.assertRaisesRegex(ValueError, "Truncated packed"):
                    parse_record_exchange(text.rsplit("\n", 1)[0])
