from pathlib import Path
from unittest import TestCase

from hornresp import (
    DatDatabase, load_record_exchange, record_exchange_from_dat, record_exchange_to_dat,
)


class OriginalDesignRecordTests(TestCase):
    def test_fractional_leakage_code_survives_storage(self):
        directory = Path(__file__).resolve().parents[1] / 'analysis/recovery/dat/examples'
        reflex = load_record_exchange(directory/'bass-reflex-loudspeaker.txt')
        design = reflex.with_values({3: '-123.50'})
        stored = record_exchange_to_dat(design)
        self.assertEqual(stored.fields[3], '  -123.5')
        self.assertEqual(record_exchange_from_dat(stored), design)
        original = stored.with_fields({3: ' -123.50'})
        self.assertEqual(record_exchange_to_dat(design, template=original), original)

    def test_original_designs_match_every_exchange_field_and_dat_byte(self):
        directory = Path(__file__).resolve().parents[1] / 'analysis/recovery/dat/examples'
        database = DatDatabase.load(directory / 'designs.dat')
        designs = {record.comment: record for record in database.designs}
        self.assertEqual(len(designs), 19)
        for path in sorted(directory.glob('*.txt')):
            with self.subTest(path=path.name):
                exported = load_record_exchange(path)
                stored = designs.pop(exported.comment)
                self.assertEqual(record_exchange_from_dat(stored), exported)
                self.assertEqual(record_exchange_to_dat(exported).to_bytes(), stored.to_bytes())
                self.assertEqual(record_exchange_to_dat(exported, template=stored), stored)
        self.assertFalse(designs)
