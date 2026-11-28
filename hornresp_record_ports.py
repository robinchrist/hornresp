"""Storage selectors for Hornresp driver controls and port dimensions."""
from decimal import Decimal, InvalidOperation

from hornresp_dat import CURRENT_DAT_LAYOUT


_DRIVE_MODES = {"1": "Eg", "2": "Vel", "3": "Acc"}
_DRIVE_CODES = {name: code for code, name in _DRIVE_MODES.items()}
_COIL_MODES = ("Bl", "Bls", "Blp")
_PORT_MODES = {
    "1": ("Fr", "Tal"),
    "2": ("Ap", "Lpt"),
    "V": ("Ap", "Lpt"),
    "S": ("Ap", "Con"),
    "T": ("Ap", "Exp"),
    "U": ("Ap", "Par"),
    **dict(zip("3JKLM", (("Ap1", name) for name in ("Lp", "Con", "Exp", "Par", "Cyl")))),
    **dict(zip("NOPQR", (("Ap2", name) for name in ("Lp", "Con", "Exp", "Par", "Cyl")))),
    **{chr(64+index): (f"Sp{index}", "Cmp") for index in range(1, 10)},
}
_PORT_CODES = {names: code for code, names in _PORT_MODES.items() if code != "V"}
_SHAPED_REAR = ("S", "T", "U")


def _numeric(value):
    try:
        number = Decimal(value.strip().replace(",", "."))
    except InvalidOperation as error:
        raise ValueError(f"Invalid port value {value!r}") from error
    if not number.is_finite():
        raise ValueError(f"Invalid port value {value!r}")
    return number


def _tapped_slots(active_side):
    if active_side == "Ap":
        return ("Ap1", "Lp"), {35: 36, 42: 37}
    if active_side == "Ap1":
        return ("Ap", "Lpt"), {35: 29, 42: 32, 38: 36, 39: 37}
    raise ValueError(f"Unsupported tapped horn port controls {active_side!r}")


def decode_port_controls(dat, captions, values):
    """Apply current DAT port and driver selectors to prepared exchange rows."""
    if dat.layout != CURRENT_DAT_LAYOUT:
        raise ValueError("Port controls require a current 734-byte DAT record")
    drive = dat.fields[106]
    coil = dat.fields[120]
    port = dat.fields[121]
    if drive not in (*_DRIVE_MODES, " ", "\0"):
        raise ValueError(f"Unknown DAT drive selector {drive!r}")
    if coil not in "123456":
        raise ValueError(f"Unknown DAT voice coil selector {coil!r}")
    if port not in _PORT_MODES:
        raise ValueError(f"Unknown DAT port selector {port!r}")

    captions[1] = _DRIVE_MODES.get(drive, "Eg")
    captions[21] = _COIL_MODES[(int(coil)-1)//2]
    side, profile = _PORT_MODES[port]
    captions[38:40] = side, profile
    if profile == "Cmp":
        captions[40:42] = "Mmp", "Rmp"
    elif port in _SHAPED_REAR:
        captions[41] = "Apt"
    if captions[27] in ("TH", "TH1"):
        other, numeric = _tapped_slots(side)
        captions[35], captions[42] = other
        for exchange, physical in numeric.items():
            values[exchange] = dat.fields[physical].strip().replace(",", ".", 1)

    values[107] = "0" if port == "V" or port in _SHAPED_REAR else "1"
    if captions[7] == "Lp1":
        if _numeric(dat.fields[28].strip() or "0") == -100:
            values[36] = "-100.00"
            values[107] = "0"
        else:
            values[107] = "1"


def encode_port_controls(record, template):
    """Return physical DAT updates for the port and drive controls in an exchange record."""
    if template.layout != CURRENT_DAT_LAYOUT:
        raise ValueError("Port controls require a current 734-byte DAT record")
    captions = record.captions
    values = record.values
    drive = captions[1]
    coil = captions[21]
    if drive not in _DRIVE_CODES:
        raise ValueError(f"Unsupported exchange drive control {drive!r}")
    if coil not in _COIL_MODES:
        raise ValueError(f"Unsupported exchange voice coil control {coil!r}")
    pair = captions[38:40]
    if pair not in _PORT_CODES:
        raise ValueError(f"Unsupported exchange port controls {pair[0]!r}/{pair[1]!r}")
    port = _PORT_CODES[pair]
    if pair[1] == "Cmp" and captions[40:42] != ("Mmp", "Rmp"):
        raise ValueError("Compensated ports require Mmp and Rmp")
    if port in _SHAPED_REAR and captions[41] != "Apt":
        raise ValueError("Shaped rear ports require Apt")
    if values[107] not in ("0", "1"):
        raise ValueError(f"Invalid End Correction Flag {values[107]!r}")
    enabled = values[107] == "1"
    external = captions[7] == "Lp1"
    if not external:
        if enabled and port in _SHAPED_REAR:
            raise ValueError("Shaped rear ports have fixed end correction disabled")
        if not enabled and port not in ("2", *_SHAPED_REAR):
            raise ValueError(f"DAT cannot store disabled end correction for {pair[0]}/{pair[1]}")
    if port == "2" and not enabled:
        port = "V"

    # The file combines the Bl caption with a command-button state absent
    # from the text file. Keep the destination's parity when it exists.
    parity = int(template.fields[120] in "246")
    updates = {106: _DRIVE_CODES[drive], 120: str(2*_COIL_MODES.index(coil)+1+parity), 121: port}
    if drive == "Eg" and template.fields[106] in (" ", "\0"):
        updates[106] = template.fields[106]
    if external:
        volume = _numeric(values[36])
        if not enabled:
            if volume not in (0, -100):
                raise ValueError("DAT external-port correction would overwrite a nonzero Vrc")
            existing = template.fields[28].strip()
            updates[28] = template.fields[28] if existing and _numeric(existing) == -100 else "    -100"
        elif volume == -100:
            raise ValueError("Vrc −100 is reserved for disabled external-port correction")
    if captions[27] in ("TH", "TH1"):
        other, numeric = _tapped_slots(pair[0])
        if (captions[35], captions[42]) != other:
            raise ValueError("Tapped horn exchange fields must include the other port")
        decimal = "," if template.fields[0][1:2] == "," else "."
        for exchange, physical in numeric.items():
            updates[physical] = values[exchange].replace(".", decimal, 1).rjust(8)
    return updates
