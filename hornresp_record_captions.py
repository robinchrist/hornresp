"""Convert packed system selectors to the captions used in Hornresp record exchange."""
from decimal import Decimal

from hornresp_record_ports import decode_port_controls, encode_port_controls
from hornresp_record_profiles import decode_profile_controls, encode_profile_controls


_SYSTEMS = dict(zip("123456789ABCDEFGHIJKLMNOPQRSTUVW", (
    "Nd", "OD", "TH", "TH1", "CH", "ME1", "ME2", "BP6S", "BP8P",
    "ABC", "CH1", "OD1", "BP4", "BP6P", "DBR", "SH1", "SH2", "SH3", "SH4",
    "BP8S", "BPB", "BPA", "BPC", "PH1", "PH2", "PH3", "PH4", "OD3",
    "CH2", "CH3", "APR", "OD2")))
_SYSTEM_CODES = {name: code for code, name in _SYSTEMS.items()}
_FLARES = ('Con', 'Cyl', 'Exp', 'Par')
_ENCLOSURES = {'BP4','BP6S','BP6P','BP8S','BP8P','BPA','BPB','BPC','ABC','DBR'}


def _enclosure_captions(system, captions, radiator):
    captions[3:10] = 'QL', 'Vc1', 'Lc1', 'Ap1', 'Lp1', 'Vc2', 'Lc2'
    if system not in ('BP4', 'BPB'):
        captions[10:12] = 'Ap2', 'Lp2'
    if system in ('BP8S', 'BP8P', 'BPB', 'BPC'):
        captions[12:14] = 'Vc3', 'Lc3'
    if system in ('BP8S', 'BP8P', 'BPA', 'BPB', 'BPC', 'ABC'):
        captions[14:16] = 'Ap3', 'Lp3'
    if system in ('BP4', 'BP6S', 'BP6P'):
        captions[13], captions[17] = 'Lo1', 'Lo2'
    if radiator in ('1','2','3'):
        slot = 2 + 4*int(radiator)
        if captions[slot] == 'Ap' + radiator:
            captions[slot] = 'PR'


def decode_dat_controls(dat, *, captions=None, values=None):
    """Return exchange caption and value overrides for the packed DAT selectors."""
    if captions is None or values is None:
        from hornresp_record_exchange import default_exchange_record
        default = default_exchange_record()
        captions = default.captions if captions is None else captions
        values = default.values if values is None else values
    original_captions, original_values = tuple(captions), tuple(values)
    names, numbers = list(captions), list(values)
    code = dat.fields[122]
    if code not in _SYSTEMS:
        raise ValueError(f'Unknown Hornresp system selector {code!r}')
    system = names[27] = _SYSTEMS[code]
    for i, profile in enumerate(dat.profiles):
        names[6 + 4*i] = profile
    auxiliary = dat.fields[110]
    if system == 'APR':
        names[3] = 'Cir'
        names[4:6] = 'Vc1', 'Lc1'
        names[8:10] = 'Vc2', 'Sp2'
        # The APR form always restores the first diaphragm's controls.
        if dat.fields[121] != 'A':
            dat = dat.with_fields({121: 'A'})
    elif system in _ENCLOSURES:
        _enclosure_captions(system, names, auxiliary)
    else:
        if dat.fields[105] == '0' and numbers[106] == '0':
            names[8], names[12], names[16] = 'S2S', 'S3S', 'S4S'
        if system.startswith(('SH','CH')):
            names[16], names[17], names[19] = 'S5', 'S6', 'F56'
            if names[18] == 'L45':
                names[18] = 'L56'
        if system in ('ME1', 'ME2'):
            names[4:6] = 'Ap1', 'Ap2'
    decode_port_controls(dat, names, numbers)
    if system.startswith('PH'):
        flare_code = auxiliary.upper()
        if flare_code not in tuple('ABCDEFGHIJKLMNOP'):
            raise ValueError(f'Unknown Paraflex profile pair {auxiliary!r}')
        shared, last = divmod(ord(flare_code) - ord('A'), 4)
        names[36:42] = 'S6', _FLARES[shared], 'S8', _FLARES[shared], 'S9', _FLARES[last]
    elif auxiliary in ('4', '5', '6', '7'):
        names[36], names[37] = 'Ap2', _FLARES[int(auxiliary)-4]
    decode_profile_controls(dat, names, numbers)
    if numbers[3] and Decimal(numbers[3].replace(',','.')) < -100:
        numbers[3] = format(Decimal(dat.fields[3].strip().replace(',','.')), '.2f')
    return ({i: label for i, label in enumerate(names) if label != original_captions[i]},
            {i: value for i, value in enumerate(numbers) if value != original_values[i]})


def encode_dat_controls(record, template):
    """Encode system, duct, port and radiator selectors from ordered text rows."""
    names = record.captions
    system = names[27]
    if system not in _SYSTEM_CODES:
        raise ValueError(f'Unknown Hornresp system caption {system!r}')
    auxiliary = template.fields[110]
    if system.startswith('PH'):
        if names[36:42:2] != ('S6', 'S8', 'S9') or names[37] != names[39]:
            raise ValueError('Paraflex requires S6/S8/S9 with a common flare for sections 5 and 6')
        shared, last = _FLARES.index(names[37]), _FLARES.index(names[41])
        pair = chr(ord('A') + 4*shared + last)
        auxiliary = pair if auxiliary.isupper() else pair.lower()
        # The loop fields replace ordinary chamber captions. The native record
        # retains its background port selection while the loop is active.
        port_names = list(record.fields)
        port_names[38:40] = [('Ap', record.values[38]), ('Lpt', record.values[39])]
        from dataclasses import replace
        updates = encode_port_controls(replace(record, fields=tuple(port_names)), template)
        if template.fields[122] == _SYSTEM_CODES[system]:
            updates[121] = template.fields[121]
    else:
        updates = encode_port_controls(record, template)
        if system == 'APR':
            if (names[4:6] != ('Vc1', 'Lc1') or names[8:10] != ('Vc2', 'Sp2')
                    or names[38:42] != ('Sp1', 'Cmp', 'Mmp', 'Rmp')):
                raise ValueError('APR requires its two chambers and augmented passive radiator controls')
            if template.fields[122] == _SYSTEM_CODES[system]:
                updates[121] = template.fields[121]
        elif names[36] == 'Ap2':
            auxiliary = str(4 + _FLARES.index(names[37]))
        elif system in _ENCLOSURES:
            selected = [str(i) for i in (1, 2, 3) if names[2+4*i] == 'PR']
            if len(selected) > 1:
                raise ValueError('A band-pass record can select one passive radiator')
            auxiliary = selected[0] if selected else '0'
        elif auxiliary not in (' ', '0', '\0') and system != 'APR':
            auxiliary = '0'
    updates.update(encode_profile_controls(record, template))
    updates[122] = _SYSTEM_CODES[system]
    updates[110] = auxiliary
    raw = Decimal(record.values[3].replace(',', '.'))
    if system in _ENCLOSURES or raw < -100:
        if raw < -100:
            current = template.fields[3].strip().replace(',', '.')
            number = current if current and Decimal(current) == raw else format(raw.normalize(), 'f')
        else:
            number = record.values[3]
        if ',' in template.fields[0]:
            number = number.replace('.', ',')
        updates[3] = number.rjust(8)
    return updates
