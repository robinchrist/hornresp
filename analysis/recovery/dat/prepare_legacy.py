"""Construct disposable legacy inputs from the original default design."""
from pathlib import Path
import sys

HERE = Path(__file__).resolve().parent
sys.path.insert(0, str(HERE.parents[2]))
from hornresp_dat import DAT_LAYOUTS, DatDatabase, DatRecord


def legacy_inputs(directory):
    modern = DatDatabase.load(HERE / 'native-default.dat').records[0]
    meta = {365: '13.00', 361: '26.40', 377: '28.60', 380: '33.99',
            662: '34.00', 670: '39.70', 678: '42.10'}
    directory.mkdir(parents=True, exist_ok=True)
    for size, version in meta.items():
        layout = DAT_LAYOUTS[size]
        prefix = layout.groups[0][0]
        records = []
        for number in (1, 2):
            headline = modern.with_fields({2: (version if number == 1 else '0.15').rjust(8)})
            headline = headline.with_comment(f'Legacy {size} record {number}')
            primary = headline.fields[:prefix]
            if size <= 380:
                profiles = headline.profiles
                state = headline.fields[-4:] if size == 380 else (headline.fields[-1],)
                fields = (*primary, headline.comment, *profiles, *state)
            else:
                fields = (*primary, *headline.fields[45:])
            records.append(DatRecord(fields, layout))
        DatDatabase(records).save(directory / f'legacy-{size}.dat')


if __name__ == '__main__':
    legacy_inputs(Path(sys.argv[1]))
