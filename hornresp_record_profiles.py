"""Profile controls shared by current DAT and labelled design records."""

from decimal import Decimal, InvalidOperation

from hornresp_dat import CURRENT_DAT_LAYOUT


_ME_MODES = ("ME1", "ME2")
_HORN_MODES = (
    "Nd", *_ME_MODES, "OD", "OD1", "OD2", "OD3", "TH", "TH1",
    "CH", "CH1", "CH2", "CH3", "SH1", "SH2", "SH3", "SH4",
    "PH1", "PH2", "PH3", "PH4",
)
_AUXILIARY_FOURTH_SECTION = ("CH", "CH1", "SH1", "SH2", "SH3", "SH4")
_PROFILE_CONTROLS = {
    "Bes": ("Fta", "m", "AT"),
    "Hyp": ("Cir", "T", "AT"),
    "Lec": ("Fta", "T", "AT"),
    "Obl": ("Cir", "AT", "F34"),
    "Rad": ("Fta", "R", "AT"),
    "Sph": ("Fta", "T", "AT"),
    "Tra": ("Fta", "AT", "F34"),
}


def _angle_value(value):
    text = value.strip().replace(",", ".").removesuffix(" x Pi")
    try:
        angle = Decimal(text)
    except InvalidOperation as error:
        raise ValueError(f"Invalid Hornresp Ang value {value!r}") from error
    if not angle.is_finite() or angle < 0 or angle >= 10 or angle*10 != int(angle*10):
        raise ValueError(f"Ang does not fit the native DAT angle field {value!r}")
    return f"{abs(angle):.1f} x Pi"


def _profile_labels(captions, mode):
    first = captions[6]
    current = _PROFILE_CONTROLS.get(first)
    if current is not None:
        return current
    # For these systems the last physical section is a side branch.
    sections = (14, 10, 6) if mode in _AUXILIARY_FOURTH_SECTION else (18, 14, 10, 6)
    terminal = next((captions[index] for index in sections
                     if captions[index] in ("Con", "Exp", "Par")), None)
    side = "Fta" if terminal in ("Con", "Par") else "Cir"
    throat = "AT" if first in ("Exp", "Par") and captions[10] == "L23" else "F23"
    return side, throat, "F34"


def _polarity_code(text):
    if len(text) != 1 or text not in "0123456789":
        raise ValueError(f"Invalid native ME amplifier polarity value {text!r}")
    return text


def decode_profile_controls(dat, captions, values):
    """Set profile captions and stored control values after topology decoding."""
    if dat.layout != CURRENT_DAT_LAYOUT:
        raise ValueError("Profile controls require a current 734-byte DAT record")
    if captions[0] == "Ang" and dat.fields[0].strip():
        # Recall reads the three-character numerical prefix before restoring units.
        values[0] = _angle_value(dat.fields[0][:3])
    mode = captions[27]
    if mode in _HORN_MODES:
        if captions[6] in ("con", "exp", "par"):
            captions[6] = captions[6].capitalize()
        mouth, throat, extra = _profile_labels(captions, mode)
        if captions[3] != "QL":
            captions[3] = mouth
        captions[11], captions[15] = throat, extra
    if dat.fields[102] == "1" and captions[3] != "QL":
        captions[3], values[3] = "Clo", "0.00"
    stored_polarity = dat.fields[109].strip(" \0")
    values[113] = _polarity_code(stored_polarity) if mode in _ME_MODES and stored_polarity else "1"


def encode_profile_controls(record, template):
    """Return the DAT overrides needed for native angle, closure and ME controls."""
    if template.layout != CURRENT_DAT_LAYOUT:
        raise ValueError("Profile controls require a current 734-byte DAT record")
    captions = record.captions
    values = record.values
    updates = {}
    if captions[0] == "Ang":
        angle = _angle_value(values[0])
        if template.fields[0][1:2] == ",":
            angle = angle.replace(".", ",", 1)
        if angle != values[0]:
            updates[0] = angle
    if captions[3] == "Clo":
        if values[105] != "1":
            raise ValueError("Clo requires the Closed Mouth Flag")
        updates[3] = "    0,00" if template.fields[0][1:2] == "," else "    0.00"
    if captions[27] in _ME_MODES:
        updates[109] = _polarity_code(values[113])
    return updates
