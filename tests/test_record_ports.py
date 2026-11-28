from json import loads
from pathlib import Path
from unittest import TestCase

from hornresp_dat import DatDatabase
from hornresp_record_exchange import HornrespRecord, default_exchange_record
from hornresp_record_ports import decode_port_controls, encode_port_controls


def _record(*, labels=None, values=None):
    original = default_exchange_record()
    labels = labels or {}
    values = values or {}
    return HornrespRecord(tuple((labels.get(index, label), values.get(index, value))
                                for index, (label, value) in enumerate(original.fields)))


def _decode(dat, labels=None):
    prepared = _record(labels=labels, values={
        text: dat.fields[physical].strip()
        for text, physical in ((1, 1), (21, 24), (35, 37), (36, 28),
                               (38, 29), (39, 32), (40, 30), (41, 33), (42, 36))
    })
    captions, values = list(prepared.captions), list(prepared.values)
    decode_port_controls(dat, captions, values)
    return HornrespRecord(tuple(zip(captions, values)))


class RecordPortControlsTests(TestCase):
    def setUp(self):
        self.template = DatDatabase.new().record(1)

    def test_drive_selector_and_voice_coil_caption_preserve_unexported_parity(self):
        for drive, name in zip("123", ("Eg", "Vel", "Acc")):
            for coil, bl_name in zip("123456", ("Bl", "Bl", "Bls", "Bls", "Blp", "Blp")):
                with self.subTest(drive=drive, coil=coil):
                    native = self.template.with_fields({106: drive, 120: coil})
                    decoded = _decode(native)
                    self.assertEqual((decoded.captions[1], decoded.captions[21]), (name, bl_name))
                    self.assertEqual(encode_port_controls(decoded, native), {106: drive, 120: coil, 121: "1"})
        native = self.template.with_fields({120: "2"})
        self.assertEqual(encode_port_controls(_record(labels={21: "Blp"}), native)[120], "6")

    def test_port_labels_and_correction_mode_round_trip(self):
        modes = {
            "1": ("Fr", "Tal", "1"),
            "2": ("Ap", "Lpt", "1"), "V": ("Ap", "Lpt", "0"),
            "S": ("Ap", "Con", "0"), "T": ("Ap", "Exp", "0"), "U": ("Ap", "Par", "0"),
            "3": ("Ap1", "Lp", "1"), "J": ("Ap1", "Con", "1"), "K": ("Ap1", "Exp", "1"),
            "L": ("Ap1", "Par", "1"), "M": ("Ap1", "Cyl", "1"),
            "N": ("Ap2", "Lp", "1"), "O": ("Ap2", "Con", "1"), "P": ("Ap2", "Exp", "1"),
            "Q": ("Ap2", "Par", "1"), "R": ("Ap2", "Cyl", "1"),
        }
        modes.update({chr(64+index): (f"Sp{index}", "Cmp", "1") for index in range(1, 10)})
        for mode, (area, length, flag) in modes.items():
            with self.subTest(mode=mode):
                native = self.template.with_fields({121: mode})
                decoded = _decode(native)
                self.assertEqual(decoded.captions[38:40], (area, length))
                self.assertEqual(decoded.values[107], flag)
                if length == "Cmp":
                    self.assertEqual(decoded.captions[40:42], ("Mmp", "Rmp"))
                if mode in "STU":
                    self.assertEqual(decoded.captions[41], "Apt")
                self.assertEqual(encode_port_controls(decoded, native)[121], mode)

    def test_tapped_port_fields_switch_views_independently_of_physical_layout(self):
        physical = {29: "   25.00", 32: "    5.50", 36: "   82.50", 37: "   16.25"}
        for mode, topology, labels, expected in (
            ("2", "TH", ("Ap1", "Ap", "Lpt", "Lp"), ("82.50", "25.00", "5.50", "16.25")),
            ("3", "TH1", ("Ap", "Ap1", "Lp", "Lpt"), ("25.00", "82.50", "16.25", "5.50")),
        ):
            with self.subTest(mode=mode):
                native = self.template.with_fields({**physical, 121: mode})
                decoded = _decode(native, labels={27: topology})
                slots = (35, 38, 39, 42)
                self.assertEqual(tuple(decoded.captions[index] for index in slots), labels)
                self.assertEqual(tuple(decoded.values[index] for index in slots), expected)
                updates = encode_port_controls(decoded, native)
                for index in ((36, 37) if mode == "2" else physical):
                    self.assertEqual(updates[index], physical[index])

    def test_external_port_sentinel_has_an_exact_caption_and_numeric_gate(self):
        signed = self.template.with_fields({28: " -100.00"})
        ordinary = _decode(signed)
        self.assertEqual((ordinary.values[36], ordinary.values[107]), ("-100.00", "1"))
        external = _decode(signed, labels={7: "Lp1"})
        self.assertEqual((external.values[36], external.values[107]), ("-100.00", "0"))
        self.assertEqual(encode_port_controls(external, signed)[28], " -100.00")
        self.assertEqual(encode_port_controls(external.with_values({36: "0.00"}), self.template)[28], "    -100")
        retained = _decode(self.template.with_fields({28: "  -99.99"}), labels={7: "Lp1"})
        self.assertEqual((retained.values[36], retained.values[107]), ("-99.99", "1"))
        with self.assertRaisesRegex(ValueError, "overwrite a nonzero Vrc"):
            encode_port_controls(external.with_values({36: "14.00"}), self.template)

    def test_unknown_raw_flags_and_unrepresentable_exchange_controls(self):
        for slot, message in ((106, "drive"), (120, "voice coil"), (121, "port")):
            with self.subTest(slot=slot):
                with self.assertRaisesRegex(ValueError, f"Unknown DAT {message} selector"):
                    _decode(self.template.with_fields({slot: "Z"}))
        disabled = _record(values={107: "0"})
        with self.assertRaisesRegex(ValueError, "cannot store disabled end correction"):
            encode_port_controls(disabled, self.template)
        with self.assertRaisesRegex(ValueError, "fixed end correction disabled"):
            encode_port_controls(_record(labels={38: "Ap", 39: "Con", 41: "Apt"}), self.template)
        with self.assertRaisesRegex(ValueError, "Unsupported exchange port controls"):
            encode_port_controls(_record(labels={39: "Hyp"}), self.template)

    def test_original_application_exports_reproduce_the_same_controls(self):
        evidence = Path(__file__).resolve().parents[1] / "analysis/recovery/dat/native-port-exports.tsv"
        rows = evidence.read_text().splitlines()[1:]
        self.assertEqual(len(rows), 21)
        for row in rows:
            name, source, output = row.split("\t")
            with self.subTest(record=name):
                native = self.template.with_fields({int(i): value for i, value in loads(source).items()})
                expected = {int(i): tuple(field) for i, field in loads(output).items()}
                labels = {i: expected.pop(i)[0] for i in (7, 27)}
                exchange = _decode(native, labels=labels)
                self.assertEqual({i: exchange.fields[i] for i in expected}, expected)
                for i, value in encode_port_controls(exchange, native).items():
                    self.assertEqual(value, native.fields[i])
