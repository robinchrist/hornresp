"""Loudspeaker Wizard F6 import of an exported Boxplan record."""
from dataclasses import dataclass, replace
from math import isfinite
from typing import TYPE_CHECKING

from hornresp_drivers import scale_driver_parameters
from hornresp_loudspeaker_wizard import LoudspeakerWizard, loudspeaker_wizard_calculator_inputs
from hornresp_resize import _format_parameter
from hornresp_rounding import round_r8
from hornresp_topologies import NativeHornSegment

if TYPE_CHECKING:
    from hornresp import DriverParameters


@dataclass(frozen=True)
class BoxplanWizardImport:
    """Prepared positional record, the updated Wizard, and its effective driver."""

    wizard: LoudspeakerWizard
    driver: "DriverParameters"
    values: dict[int, float]
    captions: tuple[str, ...]
    imported_driver: bool

    def calculator_inputs(self, *, rear_chamber=None, front_chamber=None, radiation=None, committed=True):
        """Use the imported drive and space settings with the prepared Wizard."""
        if self.values[2] < 0:
            raise ValueError('A negative imported Rg has no calculator binding')
        inputs = loudspeaker_wizard_calculator_inputs(self.wizard, self.driver,
            rear_chamber=rear_chamber if self.values[28] else None, front_chamber=front_chamber,
            radiation=radiation, committed=committed)
        angle = self.values[0]
        inputs.update(space_factor=angle or 4, voltage=self.values[1], source_resistance=self.values[2])
        if angle == 0:
            inputs['infinite'] = True
        return inputs


_LENGTH_FIELDS = (6, 10, 14, 18)
_FLARES = {'C': 'Con', 'E': 'Exp', 'P': 'Par'}
_DRIVER_FIELDS = (20, 24, 22, 26, 21, 23, 25)
_PORT_LABELS = {'FR': ('Fr', 'Tal'), 'AP': ('Ap', 'Lpt'), 'AP1': ('Ap1', 'Lp')}
_OMIT = (3, 27)


def _number(text, fallback):
    try:
        value = float(text.strip().replace(',', '.'))
    except ValueError:
        return fallback
    return value if isfinite(value) else fallback


def _record_fields(lines):
    """Prepare the values and captions read by 0xE011E0 after 0x11262B0."""
    captions, tokens = map(list, zip(*(line.split('=', 1) for line in lines)))
    captions[27] = 'Nd' if captions[27].upper() == 'ND' else captions[27].upper()
    port = _PORT_LABELS.get(captions[30].upper())
    if port:
        captions[30:32] = port
    angle = _number(tokens[0].strip()[:3], 2.)
    values = {0: .5 if angle == 5 else angle if angle in (0., .5, 1., 2., 4.) else 2.}
    rear_and_front = {32: (0., 999999.9, 2), 34: (0., 9999., 0),
                      35: (0., 99.9, 1), 36: (0., 999.9, 2)}
    zero_floor = (1, 7, 11, 15, 19, 25, 28, 29, 30, 31, 33, *range(37, 44))
    special_area = {13: 'LO1', 17: 'LO2'}
    for i in range(1, 45):
        if i in _OMIT:
            continue
        lower, upper, pattern = rear_and_front.get(i, (.01, 99999.99, 2))
        if i in zero_floor or captions[i].upper() == special_area.get(i):
            lower = 0.
        if i == 2:
            lower = -9999.99
        elif i == 22:
            lower, upper, pattern = 9.99e-99, 9.99e99, 3
        elif i == 44:
            lower, upper, pattern = -9.99e99, 9.99e99, 3
        if i in _LENGTH_FIELDS:
            prefix = captions[i][:1].upper()
            if prefix == 'L':
                values[i] = 0.
                continue
            captions[i] = _FLARES.get(prefix, 'Par')
        elif i in (4, 5, 8, 9, 12, 13, 16, 17):
            length_field = 6 + 4*((i-4)//4)
            if captions[length_field].upper().startswith('L'):
                values[i] = 0.
                continue
        value = max(lower, min(upper, _number(tokens[i], upper)))
        if i == 32 and value > 99999.99:
            pattern = 1
        if i == 44 and 0 < value < 9.99e-99:
            value = 9.99e-99
        if i == 44:
            values[i] = 0. if value == 0 else _format_parameter(abs(value), pattern) * (1 if value > 0 else -1)
        else:
            values[i] = _format_parameter(value, pattern)
    return tuple(captions), values, tokens[27]


def _import_driver(values, counts_text):
    from hornresp import DriverParameters

    counts = [1, 1, 1, 1]
    for index in (3, 6):
        if len(counts_text) > index+1 and counts_text[index] in '123456789':
            mode = counts_text[index+1]
            if mode in ('S', 'P'):
                counts[0 if mode == 'S' else 1] = int(counts_text[index])
    parameters = list(scale_driver_parameters(*(values[i] for i in _DRIVER_FIELDS), *counts))
    parameters[3] = round_r8(parameters[3], 2)
    r0, ls, lp, k, rp = (values[i] for i in range(38, 43))
    lossy_coil = None
    if all((r0, lp, k, rp)):
        series, parallel = counts[:2]
        ratio = series / parallel
        lossy_coil = (round_r8(r0*ratio, 2), ls*ratio/1000, lp*ratio/1000, k*ratio, rp*ratio)
    return DriverParameters(*parameters, lossy_coil=lossy_coil, effective_driver_counts=tuple(counts))


def import_boxplan_wizard(text, wizard, driver=None, *, import_driver=True):
    """Import Boxplan text into a prepared ordinary or single-offset Wizard.

    Pass `import_driver=False` for the native Ctrl option. The returned field
    mapping retains the imported chamber, drive and limit entries for callers
    that hold those prepared settings outside the Wizard geometry.
    """
    if (not isinstance(wizard, LoudspeakerWizard) or not isinstance(wizard.geometry, tuple)
            or wizard.topology not in ('normal', 'OD', 'OD1', 'OD2', 'OD3')):
        raise ValueError('Boxplan requires an open ordinary serial or single-offset Wizard')
    if type(import_driver) is not bool or not import_driver and driver is None:
        raise ValueError('Supply the current driver when retaining its parameters')
    lines = text.splitlines()
    if len(lines) not in (46, 47) or any('=' not in line for line in lines[1:46]):
        raise ValueError('Boxplan requires the heading followed by 45 key=value fields')
    captions, values, counts_text = _record_fields(lines[1:46])
    mode = 'Nd' if wizard.topology == 'normal' else wizard.topology
    if captions[27] != mode:
        raise ValueError(f'Boxplan design must be {mode}')
    if captions[8] != ('S2S' if wizard.stepped_segments else 'S2'):
        raise ValueError('Boxplan and the Wizard must use the same segment junction mode')
    segments = tuple(NativeHornSegment(captions[i], values[i-2], values[i-1], values[i])
                     for i in _LENGTH_FIELDS if values[i] > 0)
    if not segments or any(values[i] == 0 for i in _LENGTH_FIELDS[:len(segments)]):
        raise ValueError('Boxplan requires a contiguous run of active serial segments')
    current_fillings = wizard.fillings
    fillings = (current_fillings + (None,)*len(segments))[:len(segments)]
    automatic = (wizard.automatic_junctions + (False,)*len(segments))[:len(segments)-1]
    path = values[36] if wizard.path_length_cm is not None else None
    port = wizard.port_control
    if port is not None and captions[30] == port.record_captions[29]:
        port = (replace(port, area_cm2=values[30], length_cm=values[31])
                if values[30] and values[31] else None)
    prepared = replace(wizard, geometry=segments, fillings=fillings, automatic_junctions=automatic,
                       closed_mouth=captions[3] == 'Clo', rear_volume_litres=values[28] or None,
                       path_length_cm=path, port_control=port, _width_reference=None)
    if import_driver:
        driver = _import_driver(values, counts_text)
    else:
        values = {i: value for i, value in values.items() if i not in (*_DRIVER_FIELDS, *range(38, 45))}
    return BoxplanWizardImport(prepared, driver, values, captions, import_driver)
