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
                rows.append(("Co= " if count == 34 else "Comment=") + "Saved design")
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


class RecordTransferTest(TestCase):
    def test_original_edited_dat_and_text_are_equivalent(self):
        from hornresp_dat import DatRecord
        from hornresp_record_exchange import record_exchange_from_dat, record_exchange_to_dat

        base = load_record_exchange(FIXTURES / "native-default.txt")
        edited_text = load_record_exchange(FIXTURES / "native-edited.txt")
        edited_dat = DatRecord.from_bytes((FIXTURES / "native-edited.dat").read_bytes())
        self.assertEqual(record_exchange_from_dat(edited_dat, template=base), edited_text)
        self.assertEqual(record_exchange_to_dat(edited_text, template=edited_dat).to_bytes(),
                         (FIXTURES / "native-edited.dat").read_bytes())
        self.assertEqual(edited_text.values[2], "1.25")

    def test_shared_fields_map_across_dat_edit(self):
        from hornresp_dat import DatRecord
        from hornresp_record_exchange import record_exchange_from_dat, record_exchange_to_dat

        text = load_record_exchange(FIXTURES / "native-default.txt")
        dat = DatRecord.from_bytes((FIXTURES / "native-edited.dat").read_bytes())
        updates = {21: "18.50", 22: "3.75E-04", 33: "3.75", 46: "103", 63: "4",
                   79: "-4.0", 93: "2.5", 106: "0", 108: "2"}
        fields = list(text.with_values(updates).fields)
        for index in (8, 12, 16):
            caption, value = fields[index]
            fields[index] = caption + "S", value
        changes = replace(text, fields=tuple(fields), comment="Édité")
        encoded = record_exchange_to_dat(changes, template=dat)
        self.assertEqual(encoded.fields[24], "   18.50")
        self.assertEqual(encoded.fields[21], "3.75E-04")
        self.assertEqual(encoded.fields[43], "    3.75")
        self.assertEqual(encoded.fields[28], dat.fields[28])
        self.assertEqual(encoded.fields[110], dat.fields[110])
        self.assertEqual(record_exchange_from_dat(encoded, template=text), changes)

    def test_passive_dat_filters_retain_their_bank_and_connection_modes(self):
        from hornresp_record_exchange import record_exchange_from_dat, record_exchange_to_dat

        template = load_record_exchange(FIXTURES / "native-default.txt")
        labelled = tuple((caption or old, value) for caption, (old, value) in
                         zip(record_exchange_captions("passive"), template.fields))
        passive = replace(template, fields=labelled).with_values({
            74: "P", 76: "P", 77: "4.70", 80: "2.35", 96: "1.820", 111: "3",
        })
        saved = record_exchange_to_dat(passive)
        self.assertEqual(saved.fields[89:93], ("S", "P", "S", "P"))
        self.assertEqual(saved.fields[53], "   4.70")
        self.assertEqual(saved.fields[56], "   2.35")
        self.assertEqual(record_exchange_from_dat(saved), passive)
        with self.assertRaisesRegex(ValueError, "saved filter values"):
            record_exchange_to_dat(passive.with_values({80: "-1"}))

    def test_legacy_upgrade_reorders_old_driver_and_uses_legacy_defaults(self):
        from hornresp_record_exchange import upgrade_legacy_record

        current = load_record_exchange(FIXTURES / "native-default.txt")
        old_order = (*range(21), 22, 24, 26, 21, 23, 25, 27, 36, 38, 40, 37, 39, 41)
        original = "\n".join(("ID=25.00",
                             *(f"{current.fields[i][0]}={current.fields[i][1]}" for i in old_order),
                             "Co= Old amplified example"))
        legacy = parse_record_exchange(original)
        upgraded = upgrade_legacy_record(legacy, template=current)
        self.assertEqual(upgraded.fields[:28], current.fields[:28])
        self.assertEqual(upgraded.fields[36:42], current.fields[36:42])
        self.assertEqual(upgraded.values[43:48], ("100", "25", "4", "100", "5"))
        self.assertEqual(upgraded.filter_variant, "passive")
        self.assertEqual(upgraded.comment, "Old amplified example")
        self.assertEqual(parse_record_exchange(export_record_exchange(upgraded)), upgraded)


class OriginalExchangeTest(TestCase):
    def run_original(self, text, operation, locale=0x409, version=0):
        import struct
        import subprocess

        native = FIXTURES / "native"
        if not (native / "oracle").exists():
            self.skipTest("Build the private record-exchange oracle with analysis/recovery/record-exchange/build.py")
        packet = struct.pack("<I12d", operation, version, 0, locale, *([0] * 9))
        packet += text.encode("utf-16-le").ljust(8192, b"\0")
        return subprocess.run(
            [native / name for name in ("oracle", "vb-image.bin", "oa2k.image.bin",
                                       "helpers.bin", "horn-image.bin")],
            input=packet, capture_output=True, check=True, timeout=10,
        ).stdout

    def read_original(self, text, locale, version=None):
        from struct import unpack_from

        output = self.run_original(text, 1 if version is None else 2, locale, version or 0)
        fields = []
        offset = 0
        while offset < len(output):
            count, = unpack_from("<H", output, offset)
            offset += 2
            fields.append(output[offset:offset + 2*count].decode("utf-16-le"))
            offset += 2*count
        if version is not None:
            return (fields[0][8:], tuple((caption or None, value) for caption, value in
                                         zip(fields[1:-1:2], fields[2:-1:2])), fields[-1] or None)
        return fields[0], tuple(zip(fields[1::2], fields[2::2]))

    def test_original_native_loop_reads_full_fixture_and_defaults_early_flag(self):
        for name in ("native-default.txt", "native-edited.txt", "native-apr-500.txt", "native-apr-0.txt"):
            with self.subTest(name=name):
                text = (FIXTURES / name).read_bytes().decode("cp1252")
                record = parse_record_exchange(text)
                self.assertEqual(self.read_original(text, 0x409), (record.comment, record.fields))
        early = text.replace("ID = 55.30", "ID = 54.10").replace("End Correction Flag = 1\r\n", "")
        record = parse_record_exchange(early)
        localized = tuple((caption, value.replace(".", ",", 1)) for caption, value in record.fields)
        self.assertEqual(self.read_original(early, 0x407), (record.comment, localized))


    def test_original_legacy_loops_follow_each_old_layout(self):
        widths = ((12, 7), (12, 7), (4, 5), (4, 3), (4, 3), *((4, 1),)*5, (3, 1), (3, 1))
        packed = [
            "".join(str((group+index) % 10).rjust(width) for index in range(count)) +
            ("7" if group == 10 else "")
            for group, (count, width) in enumerate(widths)
        ]
        for version, count, extended in (
            (25.0, 34, False), (26.5, 36, False), (34.0, 36, True), (34.1, 37, True),
            (39.8, 38, True), (43.0, 53, False), (54.09, 53, False), (0, 45, False),
        ):
            with self.subTest(version=version or "BOXPLAN"):
                indices = (*range(count), *range(45, 53)) if extended else range(count)
                comment_prefix = "Co= " if 0 < version < 26.5 else "Comment="
                source = "\n".join([f"ID={version or 'BOXPLAN'}", *(f"x{i}={i}" for i in indices),
                                    comment_prefix + "Legacy", "", "", *packed])
                record = parse_record_exchange(source)
                self.assertEqual(self.read_original(source, 0x409, version),
                                 (record.comment, record.fields, record.meh_configuration))


    def test_native_saved_filter_writer_matches_both_output_shapes(self):
        equaliser = load_record_exchange(FIXTURES / "native-default.txt")
        passive = replace(equaliser, fields=tuple(
            (caption or old, value) for caption, (old, value) in
            zip(record_exchange_captions(), equaliser.fields)
        )).with_values({74: "P", 77: "4.70", 80: "1.00", 98: "2.120", 100: "0.314"})
        equaliser = equaliser.with_values({77: "220.00", 78: "1.20", 79: "-3.25", 80: "-2"})
        for record in (passive, equaliser):
            with self.subTest(variant=record.filter_variant):
                payload = "".join(value + "\r\n" for value in record.values)
                output = self.run_original(payload, 3)
                all_text = export_record_exchange(record)
                suffix = all_text[all_text.index("\r\n|PASSIVE FILTER"):]
                self.assertEqual(output, suffix.encode("cp1252"))


class DefaultTransferTest(TestCase):
    def test_fresh_dat_design_and_reserved_template_match_native(self):
        from hornresp_dat import DatRecord
        from hornresp_record_exchange import (
            default_exchange_record, record_exchange_from_dat, record_exchange_to_dat,
        )

        text = load_record_exchange(FIXTURES / "native-default.txt")
        self.assertEqual(default_exchange_record(), text)
        for name, dat_source, reserved in (
            ("native-default.txt", FIXTURES.parent / "dat/native-default.dat", True),
            ("native-edited.txt", FIXTURES / "native-edited.dat", False),
        ):
            with self.subTest(name=name):
                record = load_record_exchange(FIXTURES / name)
                dat = DatRecord.from_bytes(dat_source.read_bytes())
                self.assertEqual(record_exchange_to_dat(record, reserved_template=reserved), dat)
                self.assertEqual(record_exchange_from_dat(dat, reserved_template=reserved), record)


    def test_fresh_port_conversion_uses_native_drive_and_coil_captions(self):
        from json import loads
        from hornresp_dat import DatRecord
        from hornresp_record_exchange import record_exchange_from_dat, record_exchange_to_dat

        data = DatRecord.from_bytes((FIXTURES / "native-edited.dat").read_bytes())
        traces = (FIXTURES.parent / "dat/native-port-exports.tsv").read_text().splitlines()[1:]
        selected = next(line for line in traces if line.startswith("PortVDrive3Coil5\t"))
        _, edits, values = selected.split("\t")
        designed = data.with_fields({int(index): value for index, value in loads(edits).items()})
        record = record_exchange_from_dat(designed)
        self.assertEqual({index: record.fields[int(index)] for index in loads(values)},
                         {index: tuple(pair) for index, pair in loads(values).items()})
        self.assertEqual(record_exchange_to_dat(record), designed)


class AugmentedPassiveRadiatorTransferTest(TestCase):
    def test_original_apr_export_preserves_two_chambers_and_passive_diaphragm_fields(self):
        from hornresp_dat import DatDatabase
        from hornresp_record_exchange import record_exchange_from_dat, record_exchange_to_dat

        database = DatDatabase.load(FIXTURES / "native-apr.dat")
        for number, mass, port in ((2, "500", "A"), (3, "0", "1")):
            with self.subTest(mass=mass):
                original = database.record(number)
                self.assertEqual(original.fields[121], port)
                native_file = FIXTURES / f"native-apr-{mass}.txt"
                labelled = record_exchange_from_dat(original)
                self.assertEqual(labelled, load_record_exchange(native_file))
                self.assertEqual(export_record_exchange(labelled).encode("cp1252"), native_file.read_bytes())
                self.assertEqual(record_exchange_to_dat(labelled, template=original), original)
                new = record_exchange_to_dat(labelled)
                self.assertEqual(new.fields[121:123], ("A", "V"))
                self.assertEqual(record_exchange_from_dat(new), labelled)
