"""Physical layouts, native DAT bytes and library editing."""
from pathlib import Path
import runpy
import struct
import tempfile
import unittest

from hornresp_dat import CURRENT_DAT_LAYOUT, DAT_LAYOUTS, DatDatabase, DatRecord


ROOT = Path(__file__).resolve().parents[1]
NATIVE = ROOT / 'analysis/recovery/dat/native-default.dat'
MIGRATIONS = NATIVE.parent / 'native-migrations'
PREPARE_LEGACY = NATIVE.parent / 'prepare_legacy.py'


def legacy_record(size, version):
    layout = DAT_LAYOUTS[size]
    fields = [''] * len(layout.field_widths)
    fields[0], fields[2], fields[layout.comment_index] = '0.5 x Pi', version, 'Legacy design'
    fields[layout.comment_index+1] = 'Con'
    fields[-1] = 'A'
    return DatRecord(fields, layout)


class DatStorageTests(unittest.TestCase):
    def test_native_default_decodes_and_recreates_every_byte(self):
        original = NATIVE.read_bytes()
        database = DatDatabase.from_bytes(original)
        self.assertEqual(database, DatDatabase.new())
        self.assertEqual(database.to_bytes(), original)
        self.assertEqual(database.layout, CURRENT_DAT_LAYOUT)
        self.assertEqual(len(database.record(1).fields), 124)
        self.assertEqual(database.record(1).comment, 'Default horn loudspeaker parameters')
        self.assertEqual(database.record(1).profiles, ('Con', 'Exp', 'L34', 'L45'))
        self.assertEqual(database.record(1).fields[89:93], ('\0',) * 4)
        self.assertEqual(database.designs, ())

    def test_original_descriptor_runs_match_each_layout(self):
        executable = (ROOT / 'analysis/initial/extracted/Hornresp.exe').read_bytes()
        pe = struct.unpack_from('<I', executable, 0x3c)[0]
        sections = struct.unpack_from('<H', executable, pe+6)[0]
        table = pe + 24 + struct.unpack_from('<H', executable, pe+20)[0]
        mappings = [struct.unpack_from('<4I', executable, table+40*i+8)
                    for i in range(sections)]
        for size, layout in DAT_LAYOUTS.items():
            with self.subTest(size=size):
                rva = layout.descriptor_address - 0x400000
                length, start, disk_length, disk_start = next(m for m in mappings if m[1] <= rva < m[1]+m[2])
                origin = disk_start + rva - start
                ram_size, groups = struct.unpack_from('<IH', executable, origin)
                self.assertEqual(ram_size, 2*size)
                original = [struct.unpack_from('<HHII', executable, origin+12+i*12) for i in range(groups)]
                self.assertTrue(all(kind in (6, 22) for _, kind, _, _ in original))
                self.assertEqual(tuple((count, width) for _, _, count, width in original), layout.groups)

    def test_all_legacy_widths_and_ambiguous_file_size_detection(self):
        versions = {365: '13.00', 361: '26.40', 377: '28.60', 380: '33.99',
                    662: '34.00', 670: '39.70', 678: '42.10'}
        for size, version in versions.items():
            with self.subTest(size=size):
                prefix = legacy_record(size, version)
                existing = prefix.with_fields({2: '0.5'}).with_comment('Existing design')
                database = DatDatabase((prefix, existing))
                self.assertEqual(database, DatDatabase.from_bytes(database.to_bytes()))
                self.assertEqual(database.append(existing).record(3).profiles[0], 'Con')
                self.assertEqual(len(database.delete(2).compact().records), 1)
        record = legacy_record(361, '26.40')
        data = record.to_bytes() * 365
        self.assertEqual(DatDatabase.from_bytes(data).layout.size, 361)
        data = legacy_record(361, 'invald').to_bytes() * 365
        with self.assertRaisesRegex(ValueError, 'ambiguous'):
            DatDatabase.from_bytes(data)
        self.assertEqual(DatDatabase.from_bytes(data, layout=361).layout.size, 361)

    def test_raw_edits_preserve_ansi_and_unknown_bytes(self):
        original = bytearray(NATIVE.read_bytes())
        original[650:653] = b'\x81\xe9\x80'
        record = DatRecord.from_bytes(original)
        self.assertEqual(record.to_bytes(), original)
        changed = record.with_fields({4: '   90.00'})
        self.assertEqual(changed.to_bytes()[:32], original[:32])
        self.assertEqual(changed.to_bytes()[40:], original[40:])
        self.assertIn('é€', changed.comment)
        self.assertEqual(record.with_comment('Été').comment, 'Été')
        with self.assertRaises(ValueError):
            record.with_fields({4: '123456789'})
        with self.assertRaises(IndexError):
            record.with_fields({-1: 'X'})
        with self.assertRaises(UnicodeEncodeError):
            record.with_comment('😊')

    def test_transfer_preserves_design_bytes_and_the_two_library_headers(self):
        target = DatDatabase.new()
        first = target.record(1).with_comment('Design one').with_fields({2: '    0.00'})
        second = first.with_comment('Design two')
        source = DatDatabase.new().append(first).append(second).append(first).delete(4)
        copied, copy_target = source.transfer_to(target, (3, 2))
        self.assertIs(copied, source)
        self.assertEqual(copy_target.records, (target.record(1), second, first))
        moved, move_target = source.transfer_to(target, (2,), move=True)
        self.assertEqual(move_target.records, (target.record(1), first))
        self.assertEqual(moved.records, (source.record(1), second, source.record(4)))
        for invalid in ((1,), (4,), (2, 2)):
            with self.subTest(invalid=invalid), self.assertRaises(ValueError):
                source.transfer_to(target, invalid, move=True)

    def test_original_application_migrates_each_legacy_layout(self):
        prepare = runpy.run_path(str(PREPARE_LEGACY))['legacy_inputs']
        with tempfile.TemporaryDirectory() as temporary:
            directory = Path(temporary)
            prepare(directory)
            variants = (*(str(size) for size in DAT_LAYOUTS if size != 734),
                        '678-branches', '365-integer', '377-counts')
            for name in variants:
                witness = MIGRATIONS / f'{name}-upgraded.dat'
                with self.subTest(variant=name):
                    saved = directory / f'legacy-{name}.dat'
                    old = DatDatabase.load(saved)
                    upgraded = old.upgrade()
                    self.assertEqual(upgraded.to_bytes(), witness.read_bytes())
                    self.assertEqual(upgraded.upgrade(), upgraded)
                    upgraded.save(saved, backup=True)
                    self.assertEqual(DatDatabase.load(saved), upgraded)
                    self.assertEqual(saved.with_suffix('.bak').read_bytes(), old.to_bytes())

    def test_current_locale_migration_preserves_comments_and_non_numeric_fields(self):
        default = DatDatabase.new()
        original = default.append(default.record(1).with_comment('Period. And comma, unchanged'))
        localized = original.upgrade(decimal=',')
        self.assertEqual(localized.record(1).fields[0], '0,5 x Pi')
        self.assertEqual(localized.record(1).fields[2], '   55,30')
        self.assertEqual(localized.record(2).comment, original.record(2).comment)
        self.assertEqual(localized.record(2).fields[89:], original.record(2).fields[89:])
        self.assertEqual(localized.upgrade(), original)
        future = default.with_record(1, default.record(1).with_fields({2: '   55.40'}))
        with self.assertRaisesRegex(ValueError, 'newer'):
            future.upgrade()
        with self.assertRaisesRegex(ValueError, 'does not match'):
            DatDatabase((legacy_record(662, '42.1'),)).upgrade()

    def test_on_disk_edit_delete_compact_and_backup(self):
        current = DatDatabase.new()
        first = current.record(1).with_fields({2: '    0.15', 123: ' '}).with_comment('First design')
        second = first.with_comment('Second design')
        initial = current.append(first).append(second)
        with tempfile.TemporaryDirectory() as temporary:
            path = Path(temporary) / 'Acoustics.dat'
            initial.save(path)
            self.assertEqual(DatDatabase.load(path), initial)
            next_version = initial.delete(2)
            self.assertTrue(next_version.record(2).deleted)
            self.assertEqual(next_version.designs, (second,))
            next_version = next_version.compact()
            next_version.save(path, backup=True)
            self.assertEqual(DatDatabase.load(path), next_version)
            self.assertEqual(path.with_suffix('.bak').read_bytes(), initial.to_bytes())
            self.assertEqual(next_version.records, (current.record(1), second))
            self.assertEqual(len(list(path.parent.iterdir())), 2)
        with self.assertRaises(ValueError):
            initial.delete(1)
        with self.assertRaises(ValueError):
            initial.append(legacy_record(361, '26.4'))
        with self.assertRaises(IndexError):
            initial.record(0)
        with self.assertRaises(ValueError):
            DatDatabase.from_bytes(initial.to_bytes()[:-1], layout=734)
