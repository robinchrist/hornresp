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

    latest = DatDatabase.load(directory / 'legacy-678.dat')
    record = latest.record(2)
    last = len(record.fields) - 1
    DatDatabase((
        latest.record(1).with_fields({2: '   40.00', 4: '   81.00', 70: '  321', 82: 'Z'})
        .with_comment('Custom legacy template'),
        record.with_fields({34: ' -100.51', 70: '  321', 90: 'q'})
        .with_comment('Signed Pmax 40.00'),
        record.with_fields({29: '   35.00', 32: '   17.12', last-1: 'A'})
        .with_comment('Legacy APR'),
        record.with_fields({last: 'X'}).with_comment('Legacy deleted'),
    )).save(directory / 'legacy-678-branches.dat')

    earliest = DatDatabase.load(directory / 'legacy-365.dat').record(2)
    integers = {i: str(round(float(value)*100)).rjust(8)
                for i, value in enumerate(earliest.fields[:34]) if i not in (0, 21)}
    integers.update({0: '       5', 2: '    1205', 21: '400-0004', 29: '     710', 35: 'CONE'})
    records = []
    for number, flag in enumerate(' HFX', 1):
        integers[27] = '     283' if number == 1 else '     400'
        integers[len(earliest.fields)-1] = flag
        records.append(earliest.with_fields(integers).with_comment(f'Legacy integer design {number}'))
    DatDatabase(records).save(directory / 'legacy-365-integer.dat')

    counts = DatDatabase.load(directory / 'legacy-377.dat')
    base = counts.record(2).with_fields({29: '    2.34'})
    variants = (
        (' 3S   4P', 'R', 'Early area count and Mode R'),
        (' 5s   6S', 'Q', 'Early fixed series and Mode Q'),
        (' 5s   7P', 'E', 'Early fixed parallel and Mode E'),
        ('       1', 'O', 'Mode O'),
        ('       1', 'P', 'Mode P'),
    )
    records = tuple(base.with_fields({27: count, len(base.fields)-1: mode}).with_comment(label)
                    for count, mode, label in variants)
    DatDatabase((counts.record(1), *records)).save(directory / 'legacy-377-counts.dat')


if __name__ == '__main__':
    legacy_inputs(Path(sys.argv[1]))
