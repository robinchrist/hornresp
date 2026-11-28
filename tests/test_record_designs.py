from pathlib import Path
from unittest import TestCase

from hornresp import (
    DatDatabase, load_record_exchange, record_exchange_from_dat, record_exchange_to_dat,
)


class OriginalDesignRecordTests(TestCase):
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
