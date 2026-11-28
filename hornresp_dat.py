"""Hornresp fixed-record design databases and their original storage layouts."""
from dataclasses import dataclass
from decimal import Decimal, InvalidOperation, ROUND_HALF_UP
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


def _schema_version(data, *, allow_flare_marker=True):
    if data[1:2] not in (b'.', b','):
        return 5.6
    text = data[16:24].strip().replace(b',', b'.')
    try:
        version = float(text)
    except ValueError:
        return None
    if not isfinite(version):
        return None
    if allow_flare_marker and any(token in data[:352].lower() for token in (b'con:', b'con ')):
        return 13
    return {0: 15, .001205: 14}.get(version, version)


def _version_layout(version):
    if version is None:
        return None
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
    for allow_flare_marker in (False, True):
        preferred = _version_layout(_schema_version(data, allow_flare_marker=allow_flare_marker))
        if preferred in candidates:
            return preferred
    raise ValueError('DAT file size is invalid or ambiguous. Specify the known record layout.')


_EARLY_MODE_CHANGES = (
    (20.1, dict(zip('IJKLMNO', 'HIIJJKK'))),
    (23.4, dict(zip('MLKJIH', 'QPONMJ'))),
    (26.4, dict(zip('QPONMLKJIHGF', 'SRQPONMLKJHG'))),
)
_MODE_FLAGS = dict(zip(
    ' EFGHIJKLMNOPQRS',
    ('111', '121', '131', '211', '221', '231', '112', '122', '132', '212',
     '222', '232', '133', '233', '135', '235'),
))
_EARLY_FILTERS = (
    *('    0.00',)*4, *('100',)*4, *('    0.0',)*24, *('    0',)*4, *('0.5',)*8,
    *'SSSS1111111122221111111000',
)


def _legacy_number(value):
    try:
        number = Decimal(value.strip().replace(',', '.'))
    except InvalidOperation as failure:
        raise ValueError(f'Invalid numeric value in legacy DAT record {value!r}') from failure
    if not number.is_finite():
        raise ValueError(f'Invalid numeric value in legacy DAT record {value!r}')
    return number


def _legacy_fixed(number, places):
    rounded = number.quantize(Decimal(1).scaleb(-places), rounding=ROUND_HALF_UP)
    return format(rounded, f'.{places}f').rjust(8)


def _restore_integer_record(fields):
    for index, value in enumerate(fields[:34]):
        if value == ' INVALID':
            continue
        if index == 21:
            mantissa = _legacy_number(value[:3]).scaleb(-2)
            exponent = int(_legacy_number(value[3:]))
            formatted = format(mantissa.scaleb(exponent), '.2E')
            coefficient, power = formatted.split('E')
            fields[index] = f'{coefficient}E{int(power):+03d}'.rjust(8)
            continue
        number = _legacy_number(value)
        if index == 0:
            fields[index] = f'{number.scaleb(-1):.1f} x Pi'
        elif index == 2:
            fields[index] = _legacy_fixed(number.scaleb(-6), 6)
        else:
            fields[index] = _legacy_fixed(number.scaleb(-2), 2)


def _upgrade_driver_count(value):
    if value[2] == 's':
        if value[7] in ('S', 'P') and int(value[6]) > 1:
            return f'{value[6]}{value[7].lower()}'.rjust(8)
    elif value[2] == 'S' and value[7] == 'P' and min(int(value[1]), int(value[6])) > 1:
        return f'{value[6]}P {value[1]}S'.rjust(8)
    return value


def _upgrade_record(record, version, convert_voltage, carried_mode):
    fields = list(record.fields)
    if version < 5.7:
        _restore_integer_record(fields)
    if convert_voltage:
        fields[1], fields[2], fields[27] = fields[27], '    0.00', '       1'
    if version < 26.5:
        fields[34:34] = ['     100', '     5.0']
    if version < 28.7:
        code = fields[-1]
        for threshold, mapping in _EARLY_MODE_CHANGES:
            if version < threshold:
                code = mapping.get(code, code)
        carried_mode = _MODE_FLAGS.get(code, carried_mode)
        fields[-1:] = [*carried_mode, 'X' if code == 'X' else ' ']
    if version < 29:
        fields[27] = _upgrade_driver_count(fields[27])
    if version < 33 and fields[-3] == '1':
        fields[29] = _legacy_fixed(min(Decimal('99999.99'), _legacy_number(fields[29])*1000), 2)
    if version < 34:
        fields[36:36] = _EARLY_FILTERS
    if version < 34.1:
        fields[36:36] = ['     0.0']
    if version < 34.2 and fields[-2] in ('3', '4') and fields[-3] != '3':
        fields[-3] = '2'
    if version < 39.8:
        fields[37:37] = ['    0.00']
    if version < 43:
        # Insert the new numeric fields before applying the late rewrites so
        # each rewrite uses the physical field number in the current layout.
        fields[38:38] = ['    0.00']*6 + ['0.00e+00']
        fields[98] = fields[101] = '0'
    if version < 41:
        power = _legacy_number(fields[34])
        fields[77] = '    1' if power < 0 else '    0'
        if power < 0:
            fields[34] = _legacy_fixed(-power, 0)
    if version < 42:
        fields[93] = fields[77].strip()[:1]
        fields[77], fields[78], fields[81] = '  100', '   25', '  4'
    if version < 42.1 and fields[97] not in '0123456789':
        fields[97] = '1'
    if version < 46:
        fields[102] = '0'
    if version < 48 and fields[122] == 'A':
        fields[14], fields[15] = fields[29], fields[32]
        fields[29] = fields[32] = '    0.00'
    if version < 14:
        for index in range(116, 120):
            part = fields[index]
            fields[index] = part[:1] + part[1:3].lower()
    return fields, carried_mode


_DECIMAL_FIELDS = (*range(49), *range(53, 77), *range(81, 89))


def _localized_record(fields, encoding, decimal):
    if decimal == ',':
        for index in _DECIMAL_FIELDS:
            fields[index] = fields[index].replace('.', ',', 1)
    else:
        for index in _DECIMAL_FIELDS:
            fields[index] = fields[index].replace(',', '.', 1)
    return DatRecord(tuple(fields), encoding=encoding)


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

    def transfer_to(self, destination, numbers, *, move=False):
        """Append selected designs to another library and return both edited libraries."""
        if not isinstance(destination, DatDatabase) or destination is self:
            raise ValueError('Select another DAT library as the destination')
        numbers = tuple(numbers)
        selected = tuple(self.record(n) for n in numbers)
        if 1 in numbers or any(record.deleted for record in selected) or len(set(numbers)) != len(numbers):
            raise ValueError('Select each live design once, excluding the reserved first record')
        target = DatDatabase((*destination.records, *selected))
        if not move:
            return self, target
        moved = set(numbers)
        source = DatDatabase(tuple(record for n, record in enumerate(self.records, 1) if n not in moved))
        return source, target

    def upgrade(self, *, decimal='.'):
        """Apply the original historical migrations and return a current DAT library."""
        if decimal not in ('.', ','):
            raise ValueError('DAT decimal separator must be period or comma')
        first = self.records[0]
        version = _schema_version(first.to_bytes(), allow_flare_marker=self.layout.size == 365)
        if version is None or _version_layout(version) != self.layout:
            raise ValueError('DAT version marker does not match its record layout')
        if version > 55.3:
            raise ValueError('DAT version is newer than the recovered layout')
        if version == 55.3 and first.fields[0][1] == decimal:
            return self
        if version == 55.3:
            return DatDatabase(tuple(_localized_record(list(record.fields), first.encoding, decimal)
                                     for record in self.records))

        # Startup rebuilds the reserved record from the initialized controls.
        # Its stored application state and active filter mode bytes survive.
        header = list(_DEFAULT_FIELDS)
        if first.fields[-1] not in (' ', '\0'):
            header[-1] = first.fields[-1]
        if version < 34:
            header[89:93] = 'SSSS'
        else:
            modes = first.layout.comment_index - 26
            header[89:93] = first.fields[modes:modes+4]
        records = [_localized_record(header, first.encoding, decimal)]

        first_count = first.fields[27].strip().replace(',', '.')
        if version < 5.7 and first_count != 'INVALID':
            first_count = f'{_legacy_number(first_count).scaleb(-2):.2f}'
        convert_voltage = version < 14 and first_count == '2.83'
        carried_mode = _MODE_FLAGS.get(first.fields[-1], '\0'*3)
        for record in self.records[1:]:
            fields, carried_mode = _upgrade_record(record, version, convert_voltage, carried_mode)
            records.append(_localized_record(fields, first.encoding, decimal))
        return DatDatabase(tuple(records))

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
