"""Hornresp fixed-record design databases and their original storage layouts."""
from dataclasses import dataclass
from math import isfinite
from pathlib import Path
from types import MappingProxyType
import os
import stat
import tempfile


@dataclass(frozen=True)
class DatLayout:
    """A VB6 fixed-string record descriptor expanded into its physical fields."""

    groups: tuple[tuple[int, int], ...]
    descriptor_address: int
    comment_index: int

    @property
    def field_widths(self):
        return tuple(width for count, width in self.groups for _ in range(count))

    @property
    def size(self):
        return sum(count * width for count, width in self.groups)


_LATE_GROUPS = ((4, 8), (4, 3), (24, 7), (4, 5), (8, 3), (26, 1), (1, 76), (4, 3), (4, 1))
_LAYOUTS = (
    DatLayout(((34, 8), (1, 76), (4, 4), (1, 1)), 0x49A488, 34),
    DatLayout(((34, 8), (1, 76), (4, 3), (1, 1)), 0x499D68, 34),
    DatLayout(((36, 8), (1, 76), (4, 3), (1, 1)), 0x499B84, 36),
    DatLayout(((36, 8), (1, 76), (4, 3), (4, 1)), 0x499604, 36),
    DatLayout(((36, 8), *_LATE_GROUPS), 0x49A520, 106),
    DatLayout(((37, 8), *_LATE_GROUPS), 0x49A5C0, 107),
    DatLayout(((38, 8), *_LATE_GROUPS), 0x49A660, 108),
    DatLayout(((45, 8), *_LATE_GROUPS), 0x458CB4, 115),
)
DAT_LAYOUTS = MappingProxyType({layout.size: layout for layout in _LAYOUTS})
CURRENT_DAT_LAYOUT = DAT_LAYOUTS[734]
MAX_DAT_RECORDS = 9999

# Native new-file template copied from the shipped executable's initialized record.
_DEFAULT_FIELDS = (
    '0.5 x Pi', '    2.83', '   55.30', '    1.00', '   80.00', '  350.00',
    '   60.00', '    0.00', '  350.00', ' 2400.00', '   75.00', '   70.27',
    *('    0.00',)*8, '  350.00', '4.00E-04', '   20.00', '    6.00', '   18.00',
    '    4.00', '    1.00', '       1', '   14.00', '40000.00', '  900.00',
    '   16.00', '    4.00', '  350.00', '     100', '     5.0', '     0.0',
    *('    0.00',)*12, *('100',)*4,
    *('      0', '   0.01', '    0.0', '     -1')*6,
    '  100', '   25', '    0', '    0',
    '  4', '   ', '0.5', '0.5', '  0', '   ', '0.5', '0.5',
    *('\0',)*4, *'01111011002201111 1000',
    'Default horn loudspeaker parameters', 'Con', 'Exp', 'L34', 'L45', '1', '1', '1', 'A',
)


def _fit(value, width, encoding):
    if not isinstance(value, str):
        raise TypeError('DAT fields contain fixed-width text')
    raw = value.encode(encoding, 'surrogateescape')
    if len(raw) > width:
        raise ValueError(f'DAT field needs {len(raw)} bytes but only {width} fit')
    return value + ' ' * (width - len(raw))


def _record_layout(layout):
    if isinstance(layout, DatLayout) and layout in _LAYOUTS:
        return layout
    if type(layout) is int and layout in DAT_LAYOUTS:
        return DAT_LAYOUTS[layout]
    raise ValueError('Unknown Hornresp DAT record layout')


@dataclass(frozen=True)
class DatRecord:
    """A fixed-width ANSI record, with zero-based fields and original padding."""

    fields: tuple[str, ...]
    layout: DatLayout = CURRENT_DAT_LAYOUT
    encoding: str = 'cp1252'

    def __post_init__(self):
        layout = _record_layout(self.layout)
        widths = layout.field_widths
        fields = tuple(self.fields)
        if len(fields) != len(widths):
            raise ValueError(f'The {layout.size}-byte DAT layout requires {len(widths)} fields')
        object.__setattr__(self, 'layout', layout)
        if ' '.encode(self.encoding) != b' ':
            raise ValueError('Use a Windows ANSI-compatible DAT encoding')
        object.__setattr__(self, 'fields', tuple(_fit(value, width, self.encoding)
                                                 for value, width in zip(fields, widths)))

    @classmethod
    def from_bytes(cls, data, *, layout=None, encoding='cp1252'):
        layout = _record_layout(len(data) if layout is None else layout)
        if len(data) != layout.size:
            raise ValueError(f'Expected a {layout.size}-byte DAT record')
        fields = []
        offset = 0
        for width in layout.field_widths:
            fields.append(data[offset:offset + width].decode(encoding, 'surrogateescape'))
            offset += width
        return cls(tuple(fields), layout, encoding)

    def to_bytes(self):
        return b''.join(value.encode(self.encoding, 'surrogateescape') for value in self.fields)

    @property
    def comment(self):
        return self.fields[self.layout.comment_index].rstrip(' ')

    @property
    def deleted(self):
        return self.fields[-1] == 'X'

    @property
    def profiles(self):
        start = self.layout.comment_index + 1
        return tuple(value.rstrip(' ') for value in self.fields[start:start+4])

    def with_fields(self, updates):
        """Apply raw fixed-field edits and retain all unmentioned bytes."""
        fields = list(self.fields)
        for index, value in updates.items():
            if type(index) is not int or not 0 <= index < len(fields):
                raise IndexError('DAT field index out of range')
            fields[index] = value
        return DatRecord(tuple(fields), self.layout, self.encoding)

    def with_comment(self, comment):
        return self.with_fields({self.layout.comment_index: comment})


def _version_layout(data):
    if data[1:2] not in (b'.', b','):
        return DAT_LAYOUTS[365]
    text = data[16:24].strip().replace(b',', b'.')
    try:
        version = float(text)
    except ValueError:
        return None
    if not isfinite(version):
        return None
    if version in (0, .001205) or b'Con:' in data[:352] or b'Con ' in data[:352]:
        return DAT_LAYOUTS[361]
    for limit, size in ((14, 365), (26.5, 361), (28.7, 377), (34, 380),
                        (34.1, 662), (39.8, 670), (43, 678)):
        if version < limit:
            return DAT_LAYOUTS[size]
    return CURRENT_DAT_LAYOUT


def _detect_layout(data):
    candidates = [layout for layout in _LAYOUTS
                  if len(data) % layout.size == 0 and 0 < len(data)//layout.size <= MAX_DAT_RECORDS]
    if len(candidates) == 1:
        return candidates[0]
    preferred = _version_layout(data)
    if preferred in candidates:
        return preferred
    raise ValueError('DAT file size is invalid or ambiguous. Specify the known record layout.')


def _write_atomic(path, data):
    mode = stat.S_IMODE(path.stat().st_mode) if path.exists() else None
    temporary = None
    try:
        with tempfile.NamedTemporaryFile(dir=path.parent, prefix=f'.{path.name}.', delete=False) as stream:
            temporary = Path(stream.name)
            if mode is not None:
                os.fchmod(stream.fileno(), mode)
            stream.write(data)
            stream.flush()
            os.fsync(stream.fileno())
        os.replace(temporary, path)
    finally:
        if temporary is not None:
            temporary.unlink(missing_ok=True)


@dataclass(frozen=True)
class DatDatabase:
    """A design library including its reserved first record and deletion marks."""

    records: tuple[DatRecord, ...]

    def __post_init__(self):
        records = tuple(self.records)
        if not 1 <= len(records) <= MAX_DAT_RECORDS:
            raise ValueError('A DAT file contains 1–9999 records including the template')
        if any(not isinstance(record, DatRecord) for record in records):
            raise TypeError('A DAT database contains DatRecord values')
        if any(record.layout != records[0].layout or record.encoding != records[0].encoding
               for record in records[1:]):
            raise ValueError('All records in a DAT file use the same layout and encoding')
        object.__setattr__(self, 'records', records)

    @classmethod
    def from_bytes(cls, data, *, layout=None, encoding='cp1252'):
        layout = _detect_layout(data) if layout is None else _record_layout(layout)
        if len(data) % layout.size or not 1 <= len(data)//layout.size <= MAX_DAT_RECORDS:
            raise ValueError(f'Invalid number of {layout.size}-byte DAT records')
        return cls(tuple(DatRecord.from_bytes(data[offset:offset+layout.size],
                                              layout=layout, encoding=encoding)
                         for offset in range(0, len(data), layout.size)))

    @classmethod
    def load(cls, path, *, layout=None, encoding='cp1252'):
        return cls.from_bytes(Path(path).read_bytes(), layout=layout, encoding=encoding)

    @classmethod
    def new(cls, template=None):
        """Create the native seeded library from a current prepared template."""
        if template is None:
            template = DatRecord(_DEFAULT_FIELDS)
        if not isinstance(template, DatRecord) or template.layout != CURRENT_DAT_LAYOUT:
            raise ValueError('A new DAT library requires a current 734-byte codepage template')
        decimal = ',' if template.fields[0][1:2] == ',' else '.'
        version = ('55' + decimal + '30').rjust(8)
        return cls((template.with_fields({2: version, 123: 'A'}),))

    @property
    def layout(self):
        return self.records[0].layout

    @property
    def designs(self):
        """Visible design records, excluding the reserved template and tombstones."""
        return tuple(record for record in self.records[1:] if not record.deleted)

    def record(self, number):
        """Return one physical record using the native one-based number."""
        if type(number) is not int or not 1 <= number <= len(self.records):
            raise IndexError('DAT record number out of range')
        return self.records[number-1]

    def with_record(self, number, record):
        self.record(number)
        return DatDatabase(self.records[:number-1] + (record,) + self.records[number:])

    def append(self, record):
        return DatDatabase(self.records + (record,))

    def delete(self, number):
        if number == 1:
            raise ValueError('The first DAT record is the reserved template')
        record = self.record(number)
        return self.with_record(number, record.with_fields({len(record.fields)-1: 'X'}))

    def compact(self):
        return DatDatabase((self.records[0], *self.designs))

    def to_bytes(self):
        return b''.join(record.to_bytes() for record in self.records)

    def save(self, path, *, backup=False):
        """Atomically replace a DAT file, optionally backing up its previous bytes."""
        path = Path(path)
        backup_path = path.with_suffix('.bak')
        if backup and path == backup_path:
            raise ValueError('DAT and backup paths must differ')
        if backup and path.exists():
            _write_atomic(backup_path, path.read_bytes())
        _write_atomic(path, self.to_bytes())
