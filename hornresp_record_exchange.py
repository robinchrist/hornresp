"""Hornresp text record exchange, independent of the Windows form controls."""

from dataclasses import dataclass, replace
from decimal import Decimal, InvalidOperation
from pathlib import Path
from typing import Literal

from hornresp_dat import CURRENT_DAT_LAYOUT, DatRecord


RECORD_EXCHANGE_VERSION = Decimal("55.30")

_HEADINGS = {
    0: "RADIATION, SOURCE AND MOUTH PARAMETER VALUES",
    4: "HORN PARAMETER VALUES",
    20: "TRADITIONAL DRIVER PARAMETER VALUES",
    28: "ADVANCED DRIVER PARAMETER VALUES FOR SEMI-INDUCTANCE MODEL",
    33: "ADVANCED DRIVER PARAMETER VALUES FOR FREQUENCY-DEPENDENT DAMPING MODEL",
    35: "PASSIVE RADIATOR PARAMETER VALUE",
    36: "CHAMBER PARAMETER VALUES",
    43: "MAXIMUM SPL PARAMETER VALUES",
    49: "ABSORBENT FILLING MATERIAL PARAMETER VALUES",
    57: "ACTIVE BAND PASS FILTER PARAMETER VALUES",
    73: "PASSIVE FILTER PARAMETER VALUES",
    101: "STATUS FLAGS",
    108: "OTHER SETTINGS",
}
_BLANK_BEFORE = (42, 48, 53, 61, 67, 71, 111, 112)
_EQ_CAPTIONS = tuple(f"Band {band} {name}" for band in range(1, 7)
                     for name in ("Frequency", "Q Factor", "Gain", "Type"))
_PASSIVE_CAPTIONS = tuple(f"Passive {element}{stage}" for stage in range(1, 5)
                          for element in "RCL")
_LE_CLEACH_CAPTIONS = tuple(f"Le Cléac'h {element}" for element in
                           ("R1", "C1", "C2", "L1", "R2", "C3", "R3", "C4", "L2", "R4", "C5", "L3"))
_FIXED_CAPTIONS = (
    "Re'", "Leb", "Le", "Ke", "Rss", "Rms", "Ams", None,
    *(None,) * 7,
    "Pamp", "Vamp", "Iamp", "Pmax", "Xmax", "Maximum SPL Setting",
    *(f"Fr{i}" for i in range(1, 5)), *(f"Tal{i}" for i in range(1, 5)),
    "High Pass Frequency", "High Pass Slope", "Low Pass Frequency", "Low Pass Slope",
    *(f"{alignment} {side} Pass Order"
      for alignment in ("Butterworth", "Linkwitz-Riley", "Bessel") for side in ("High", "Low")),
    *(f"{order} Order {side} Pass Q"
      for order in ("2nd", "4th") for side in ("High", "Low")),
    "Active Filter Alignment", "Active Filter On / Off Switch",
    *(f"Series / Parallel {i}" for i in range(1, 5)),
)
_STATUS_CAPTIONS = (
    "Auto Path Flag", "Lossy Inductance Model Flag", "Semi-Inductance Model Flag",
    "Damping Model Flag", "Closed Mouth Flag", "Continuous Flag", "End Correction Flag",
    "Filter Type Index", "Filter Input Index", "Filter Output Index", "Filter Type",
    "MEH Configuration", "ME Amplifier Polarity Value",
)
FilterVariant = Literal["passive", "equaliser"]


def record_exchange_captions(variant: FilterVariant = "passive") -> tuple[str | None, ...]:
    """Return the writer's caption by slot, with None for form-dependent captions."""
    if variant == "passive":
        filter_captions = _PASSIVE_CAPTIONS + _LE_CLEACH_CAPTIONS
    elif variant == "equaliser":
        filter_captions = _EQ_CAPTIONS
    else:
        raise ValueError(f"Unknown record filter variant {variant!r}")
    return (None,) * 28 + _FIXED_CAPTIONS + filter_captions + _STATUS_CAPTIONS


def _single_line(value: str) -> bool:
    return isinstance(value, str) and not any(character in value for character in "\r\n\0")


@dataclass(frozen=True)
class HornrespRecord:
    """One record in the 54.10–55.30 ordered text layout.

    Slot numbers are zero-based and remain stable when topology captions change
    or a caption repeats. Values hold the original spelling, including units.
    """

    fields: tuple[tuple[str, str], ...]
    comment: str = ""
    version: Decimal = RECORD_EXCHANGE_VERSION

    def __post_init__(self):
        fields = tuple((caption, value) for caption, value in self.fields)
        if len(fields) != 114:
            raise ValueError("A Hornresp record requires 114 fields")
        if not _single_line(self.comment):
            raise ValueError("The record comment must fit on one line")
        for caption, value in fields:
            if not _single_line(caption) or not caption or caption.startswith("|") or "=" in caption:
                raise ValueError(f"Invalid field caption {caption!r}")
            if not _single_line(value):
                raise ValueError(f"The value for {caption} must fit on one line")
        object.__setattr__(self, "fields", fields)

    @property
    def captions(self) -> tuple[str, ...]:
        return tuple(caption for caption, _ in self.fields)

    @property
    def values(self) -> tuple[str, ...]:
        return tuple(value for _, value in self.fields)

    @property
    def filter_variant(self) -> FilterVariant:
        return "equaliser" if self.fields[77][0] == _EQ_CAPTIONS[0] else "passive"

    def with_values(self, updates: dict[int, str]) -> "HornrespRecord":
        """Replace values by slot while retaining the captured topology captions."""
        fields = list(self.fields)
        for index, value in updates.items():
            if not 0 <= index < len(fields):
                raise IndexError(index)
            fields[index] = fields[index][0], value
        return replace(self, fields=tuple(fields))


_DEFAULT_DYNAMIC_CAPTIONS = (
    "Ang", "Eg", "Rg", "Cir",
    "S1", "S2", "Con", "F12", "S2", "S3", "Exp", "F23",
    "S3", "S4", "L34", "F34", "S4", "S5", "L45", "F45",
    "Sd", "Bl", "Cms", "Rms", "Mmd", "Le", "Re", "Nd",
    "Added Mass", "Vrc", "Lrc", "Fr", "Tal", "Vtc", "Atc", "Acoustic Path Length",
)
_DEFAULT_VALUES = (
    '0.5 x Pi', '2.83', '0.00', '1.00', '80.00', '350.00', '60.00', '0.00', '350.00', '2400.00',
    '75.00', '70.27', '0.00', '0.00', '0.00', '0.00', '0.00', '0.00', '0.00', '0.00', '350.00',
    '18.00', '4.00E-04', '4.00', '20.00', '1.00', '6.00', '1', '0.00', '0.00', '0.00', '0.00',
    '0.00', '0.00', '0.00', '0.00', '14.00', '16.00', '40000.00', '4.00', '900.00', '350.00',
    '0.0', '100', '25', '4', '100', '5.0', '3', '0.00', '0.00', '0.00', '0.00', '100', '100',
    '100', '100', '0', '1', '0', '1', '1', '1', '2', '2', '1', '1', '0.5', '0.5', '0.5', '0.5',
    '1', '1', 'S', 'S', 'S', 'S', '0', '0.01', '0.0', '-1', '0', '0.01', '0.0', '-1', '0',
    '0.01', '0.0', '-1', '0', '0.01', '0.0', '-1', '0', '0.01', '0.0', '-1', '0', '0.01', '0.0',
    '-1', '0', '0', '0', '0', '0', '1', '1', '0', '0', '0', '1', '0', '1',
)


def default_exchange_record() -> HornrespRecord:
    """Return the original 60.60 default exchange design."""
    dynamic = iter(_DEFAULT_DYNAMIC_CAPTIONS)
    captions = (caption or next(dynamic) for caption in record_exchange_captions("equaliser"))
    return HornrespRecord(tuple(zip(captions, _DEFAULT_VALUES)), "Default horn loudspeaker parameters")


def _current_record(lines, version):
    if len(lines) < 3 or lines[1] != "" or not lines[2].startswith("Comment = "):
        raise ValueError("A labelled record requires the blank line and Comment row after its ID")
    fields = []
    for line in lines[3:]:
        if line == "" or line.startswith("|"):
            continue
        caption, separator, value = line.partition(" = ")
        if not separator:
            raise ValueError(f"Invalid record row {line!r}")
        if len(fields) == 107 and caption != _STATUS_CAPTIONS[6]:
            fields.append((_STATUS_CAPTIONS[6], "1"))
        fields.append((caption, value))
        if len(fields) == 114:
            break
    return HornrespRecord(tuple(fields), lines[2][10:], version)


@dataclass(frozen=True)
class LegacyHornrespRecord:
    """A positional import record before ID 54.10 or from Boxplan.

    Fields are in the original legacy slot order. The parameter captions
    supplied by the file are retained, while packed fields have no caption.
    Missing slots contain the early reader's default or an empty string.
    """

    fields: tuple[tuple[str | None, str], ...]
    comment: str
    version: Decimal | Literal["BOXPLAN"]
    meh_configuration: str | None = None

    @property
    def captions(self) -> tuple[str | None, ...]:
        return tuple(caption for caption, _ in self.fields)

    @property
    def values(self) -> tuple[str, ...]:
        return tuple(value for _, value in self.fields)


# The packed trailer consumes one source line per group. The last three
# slots start at 112; column four on the preceding line is the MEH setting.
_LEGACY_GROUPS = (
    (53, 12, 7), (65, 12, 7), (77, 4, 5), (81, 4, 3), (85, 4, 3),
    (89, 4, 1), (93, 4, 1), (97, 4, 1), (101, 4, 1), (105, 4, 1),
    (109, 3, 1), (112, 3, 1),
)


def _legacy_record(lines, version):
    boxplan = version == "BOXPLAN"
    if boxplan:
        primary, filled = 45, False
    elif version < Decimal("26.5"):
        primary, filled = 34, False
    elif version < 34:
        primary, filled = 36, False
    elif version < Decimal("34.1"):
        primary, filled = 36, True
    elif version < Decimal("39.8"):
        primary, filled = 37, True
    elif version < 43:
        primary, filled = 38, True
    else:
        primary, filled = 53, False

    fields = [(None, "0")] * 115
    indices = (*range(primary), *range(45, 53)) if filled else tuple(range(primary))
    comment_index = len(indices) + 1
    if len(lines) <= comment_index:
        raise ValueError("Truncated legacy record")
    for index, line in zip(indices, lines[1:comment_index]):
        caption, separator, value = line.partition("=")
        if not separator or not caption:
            raise ValueError(f"Invalid legacy record row {line!r}")
        fields[index] = caption, value
    comment = lines[comment_index]
    if not boxplan and version < Decimal("26.5"):
        comment = comment[4:]  # Native Co= prefix followed by a space.
        fields[34:36] = [(None, "100"), (None, "5")]
    else:
        comment = comment[8:]  # Native Comment= prefix.
    if boxplan or version < 34:
        fields[49:53] = [(None, "100")] * 4
        fields[81:89] = [(None, "0.5")] * 8
        fields[89:93] = [(None, "S")] * 4
        fields[93:101] = [(None, "1")] * 8
        fields[101:105] = [(None, "2")] * 4
        fields[105:112] = [(None, "1")] * 7
        if boxplan:
            try:
                numeric = [Decimal(value.strip().replace(",", ".") or "0")
                           for _, value in fields[38:45]]
            except InvalidOperation:
                raise ValueError("Invalid Boxplan driver extension") from None
            fields[98] = (None, "1" if all(numeric[:5]) else "0")
            fields[101] = (None, "1" if all(numeric[5:]) else "0")
            fields[93] = (None, "1" if fields[25][0].upper() == "LE1" and not all(numeric[:5]) else "0")
            fields[25] = "Le", fields[25][1]
            fields[105] = (None, "0" if fields[8][0] == "S2S" else "1")
            fields[102] = (None, "0")
        else:
            fields[98], fields[101], fields[102] = [(None, "0")] * 3
        return LegacyHornrespRecord(tuple(fields), comment, version)

    packed = lines[comment_index + 3:comment_index + 15]
    if len(packed) != len(_LEGACY_GROUPS):
        raise ValueError("Truncated packed filter and flag rows")
    for (start, count, width), line in zip(_LEGACY_GROUPS, packed):
        for offset in range(count):
            fields[start + offset] = None, line[offset * width:(offset + 1) * width]
    if version < 43:
        fields[98], fields[101], fields[102] = [(None, "0")] * 3
    meh = packed[10][3] if version >= Decimal("39.8") and len(packed[10]) == 4 else None
    return LegacyHornrespRecord(tuple(fields), comment, version, meh)


def parse_record_exchange(text: str) -> HornrespRecord | LegacyHornrespRecord:
    """Read a current, legacy, or Boxplan record with DOS, Unix or CR line endings."""
    lines = text.replace("\r\n", "\n").replace("\r", "\n").split("\n")
    id_caption, separator, stamp = lines[0].partition("=")
    if not separator or id_caption.strip().upper() != "ID":
        raise ValueError("Missing Hornresp record ID")
    if stamp.strip().upper() == "BOXPLAN":
        return _legacy_record(lines, "BOXPLAN")
    try:
        version = Decimal(stamp.strip().replace(",", "."))
    except InvalidOperation:
        raise ValueError(f"Invalid Hornresp record version {stamp!r}") from None
    if not version.is_finite() or not 0 < version <= RECORD_EXCHANGE_VERSION:
        raise ValueError(f"Unsupported Hornresp record version {version}")
    return _current_record(lines, version) if version >= Decimal("54.10") else _legacy_record(lines, version)


def export_record_exchange(record: HornrespRecord, *, decimal_separator: str = ".") -> str:
    """Write record rows with the Hornresp 55.30 headings and Windows line endings."""
    if not isinstance(record, HornrespRecord):
        raise TypeError("Export requires a labelled HornrespRecord")
    if decimal_separator not in (".", ","):
        raise ValueError("Decimal separator must be a period or comma")
    headings = _HEADINGS | ({77: "EQUALISER FILTER PARAMETER VALUES"} if record.filter_variant == "equaliser"
                            else {89: "LE CLÉAC'H PASSIVE FILTER PARAMETER VALUES"})
    lines = ["ID = 55.30", "", "Comment = " + record.comment.strip(" ")]
    for index, (caption, value) in enumerate(record.fields):
        if index in headings:
            lines.extend(("", f"|{headings[index]}:", ""))
        elif index == 77 or index in _BLANK_BEFORE:
            lines.append("")
        value = value.replace(decimal_separator, ".", 1).strip(" ")
        lines.append(f"{caption} = {value}")
    return "\r\n".join(lines) + "\r\n"


def load_record_exchange(path: str | Path, *, encoding: str = "cp1252") -> HornrespRecord | LegacyHornrespRecord:
    """Read one exchange file using the original Windows code page by default."""
    return parse_record_exchange(Path(path).read_bytes().decode(encoding))


def save_record_exchange(path: str | Path, record: HornrespRecord, *,
                         encoding: str = "cp1252", decimal_separator: str = ".") -> None:
    """Save one Hornresp text record using Windows CRLF and the chosen code page."""
    Path(path).write_bytes(export_record_exchange(record, decimal_separator=decimal_separator).encode(encoding))


# Shared numeric positions in the current fixed record and labelled exchange.
# Some end-correction, port and system settings occupy packed DAT flags.
_DAT_SLOTS = (
    *range(21), 24, 21, 25, 22, 26, 23, 27,
    *range(38, 45), 37, 28, 31, 29, 32, 30, 33,
    36, 77, 78, 81, 34, 35, 82,
    *range(45, 53),
    79, 95, 80, 96, 99, 100, 103, 104, 107, 108,
    83, 84, 87, 88, 111, 94,
    *range(89, 93), *range(53, 77),
    85, 93, 98, 101, 102, 105, None,
    114, 113, 112, 97, 86, None,
)
_PROFILE_SLOTS = (6, 10, 14, 18)


def _check_dat_transfer(record, template):
    if not isinstance(record, DatRecord) or record.layout != CURRENT_DAT_LAYOUT:
        raise ValueError("Record transfer requires the 734-byte DAT layout")
    if not isinstance(template, HornrespRecord):
        raise TypeError("Record transfer requires a labelled template")
    if record.deleted:
        raise ValueError("Record transfer requires an active DAT record")


def _decimal_text(value: str) -> Decimal:
    try:
        number = Decimal(value.strip().replace(",", "."))
    except InvalidOperation:
        raise ValueError(f"Invalid numeric field {value!r}") from None
    if not number.is_finite():
        raise ValueError(f"Invalid numeric field {value!r}")
    return number


def record_exchange_from_dat(record: DatRecord, *, template: HornrespRecord | None = None,
                             reserved_template: bool = False) -> HornrespRecord:
    """Apply shared DAT values to a labelled record with the same form settings.

    Use reserved_template for the database's first record, whose schema
    version replaces Rg. Supply a template to retain unsaved form settings.
    """
    template = default_exchange_record() if template is None else template
    _check_dat_transfer(record, template)
    raw = tuple(value.strip(" \0") for value in record.fields)
    variant = "equaliser" if _decimal_text(raw[56] or "0") < 0 else "passive"
    captions = record_exchange_captions(variant)
    fields = list(template.fields)
    decimal = "," if raw[0][1:2] == "," else "."
    for index, dat_index in enumerate(_DAT_SLOTS):
        if dat_index is not None and (not reserved_template or index not in (2, 106)):
            value = raw[dat_index].replace(decimal, ".", 1)
            fields[index] = captions[index] or fields[index][0], value or fields[index][1]
    for exchange_index, label in zip(_PROFILE_SLOTS, raw[116:120]):
        if label:
            fields[exchange_index] = label, fields[exchange_index][1]
    if raw[106] in ("1", "2", "3"):
        fields[1] = {"1": "Eg", "2": "Vel", "3": "Acc"}[raw[106]], fields[1][1]
    fields[101] = fields[101][0], str(int(_decimal_text(raw[85] or "0") == 1))
    if variant == "equaliser":
        fields[73:77] = [(captions[index], "S") for index in range(73, 77)]
    if _decimal_text(raw[3]) < -100 and fields[3][0] == "QL":
        value = (-_decimal_text(raw[3]) - 100) / 10
        fields[3] = "QL", format(value, ".2f")
    return HornrespRecord(tuple(fields), record.comment)


def record_exchange_to_dat(record: HornrespRecord, *, template: DatRecord | None = None,
                           reserved_template: bool = False, encoding: str = "cp1252") -> DatRecord:
    """Write shared labelled values into a matching current DAT record.

    The template retains the destination's otherwise unedited metadata.
    Use reserved_template for the first DAT record's version slot.
    """
    if template is None:
        fields = [""] * len(CURRENT_DAT_LAYOUT.field_widths)
        fields[106] = fields[109] = fields[120] = fields[121] = fields[122] = "1"
        fields[105] = "0"
        fields[110] = "" if reserved_template else "0"
        fields[123] = "A"
        if not reserved_template:
            fields[82] = "  3"
            fields[86] = "0"
        template = DatRecord(tuple(fields), encoding=encoding)
    _check_dat_transfer(template, record)
    decimal = "," if template.fields[0][1:2] == "," else "."
    values = record.values
    widths = template.layout.field_widths
    changes = {}
    for index, dat_index in enumerate(_DAT_SLOTS):
        if dat_index is None or (index == 106 and reserved_template):
            continue
        if index == 2 and reserved_template:
            value = str(RECORD_EXCHANGE_VERSION)
        elif index in range(73, 77) and record.filter_variant == "equaliser":
            value = "\0"
        elif index == 3 and record.fields[3][0] == "QL":
            value = format(-100 - 10 * _decimal_text(values[3]), ".2f")
        else:
            value = values[index]
        current = template.fields[dat_index]
        value = value.replace(".", decimal, 1)
        if current.strip(" ") == value:
            continue
        if not current.strip(" ") and (index, value) in ((48, "3"), (112, "0")):
            continue
        changes[dat_index] = value if index == 112 else value.rjust(widths[dat_index])
    for dat_index, exchange_index in zip(range(116, 120), _PROFILE_SLOTS):
        changes[dat_index] = record.fields[exchange_index][0]
    mode = {"Eg": "1", "Vel": "2", "Acc": "3"}.get(record.fields[1][0])
    if mode is not None:
        changes[106] = mode
    changes[template.layout.comment_index] = record.comment
    return template.with_fields(changes)


def _legacy_driver_number(value: str) -> str:
    """Restore the packed pre-29 driver-group count notation."""
    padded = value.ljust(8)
    if padded[2] == "s" and padded[7] in "SP" and padded[6] in "23456789":
        return padded[6] + padded[7].lower()
    if padded[2] == "S" and padded[7] == "P" and padded[1] in "23456789" and padded[6] in "23456789":
        return padded[6] + "P " + padded[1] + "S"
    return value


def upgrade_legacy_record(record: LegacyHornrespRecord, *,
                          template: HornrespRecord | None = None) -> HornrespRecord:
    """Prepare a labelled design from the historic positional import fields.

    The native older import leaves later controls in the open design. Supply
    that form context using a labelled template with compatible settings.
    """
    template = default_exchange_record() if template is None else template
    if not isinstance(record, LegacyHornrespRecord) or not isinstance(template, HornrespRecord):
        raise TypeError("Legacy upgrade requires a positional record and a labelled template")
    boxplan = record.version == "BOXPLAN"
    values = [value.strip().replace(",", ".", 1) for value in record.values]
    old_captions = list(record.captions)
    if not boxplan and record.version < 29:
        values[27] = _legacy_driver_number(record.values[27]).strip()
    if not boxplan and record.version < 33 and old_captions[30] == "Fr":
        values[30] = format(min(_decimal_text(values[30]) * 1000, Decimal("99999.99")), "f")
    if not boxplan and record.version < 48 and old_captions[27] == "ABC":
        values[14:16] = values[30:32]
        values[30:32] = "0", "0"
    if not boxplan and old_captions[27] == "OD2":
        old_captions[27] = "OD3"
    if not boxplan and record.version < 42:
        if record.version < 41:
            limit = _decimal_text(values[34])
            values[77] = str(int(limit < 0))
            values[34] = values[34].removeprefix("-")
        values[93] = values[77]
        values[77], values[78], values[81] = "100", "25", "4"
    if _decimal_text(values[82] or "0.5") == Decimal("0.5"):
        values[82] = "3"
    if not boxplan and record.version < Decimal("42.1"):
        try:
            _decimal_text(values[97])
        except ValueError:
            values[97] = "1"
    variant = "equaliser" if _decimal_text(values[56] or "0") < 0 else "passive"
    captions = record_exchange_captions(variant)
    fields = list(template.fields)
    for index, old_index in enumerate(_DAT_SLOTS):
        if old_index is None or index in (101, 112):
            continue
        old_caption = old_captions[old_index] if captions[index] is None else None
        fields[index] = old_caption or captions[index] or fields[index][0], values[old_index] or fields[index][1]
    if variant == "equaliser":
        fields[73:77] = [(captions[index], "S") for index in range(73, 77)]
    if boxplan:
        fields[25] = "Le", fields[25][1]
        fields[105] = fields[105][0], str(int(fields[3][0] == "Clo"))
    fields[101] = fields[101][0], str(int(_decimal_text(values[85] or "0") == 1))
    if record.meh_configuration is not None:
        fields[112] = fields[112][0], record.meh_configuration
    return HornrespRecord(tuple(fields), record.comment)
