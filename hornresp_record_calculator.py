"""Prepare the calculator geometry and driver from a Hornresp text record."""

from dataclasses import dataclass, replace
from math import isfinite, pi, prod, sqrt
import re
from types import MappingProxyType
from typing import Mapping, TYPE_CHECKING

from hornresp_dat import DatRecord
from hornresp_record_exchange import HornrespRecord, LegacyHornrespRecord
from hornresp_rounding import round_r8

if TYPE_CHECKING:
    from hornresp import DriverParameters

_STANDARD_PROFILES = ('Con', 'Cyl', 'Exp', 'Par', 'Bes', 'Hyp')
_SAMPLED_PROFILES = ('Lec', 'Obl', 'Rad', 'Sph', 'Tra')
_COMPOUND = ('CH', 'CH1', 'CH2', 'CH3')
_OFFSET = ('OD', 'OD1', 'OD2')
_TAPPED = ('TH', 'TH1')
_STUBBED = ('SH1', 'SH2', 'SH3', 'SH4')
_PARAFLEX = ('PH1', 'PH2', 'PH3', 'PH4')
_SERIAL_FLARES = ('Con', 'Cyl', 'Exp', 'Par')
_NORMAL_DRIVE = {'Eg': 'voltage', 'Vel': 'velocity', 'Acc': 'acceleration'}
_ENCLOSURES = {
    'BP4': (2, 1), 'BP6S': (2, 2), 'BP6P': (2, 2),
    'BP8S': (3, 3), 'BP8P': (3, 3), 'BPA': (2, 3), 'BPB': (3, 3),
    'BPC': (3, 3), 'DBR': (2, 2), 'ABC': (2, 3), 'APR': (2, 0),
}


@dataclass(frozen=True)
class RecordCalculatorInputs:
    """Prepared arguments shared by the point solver and logarithmic sweep."""

    segments: object
    driver: DriverParameters
    rear_chamber: object
    options: Mapping[str, object]

    def at(self, frequency_hz, **overrides):
        from hornresp import calculate_horn

        return calculate_horn(frequency_hz, self.segments, self.driver, self.rear_chamber,
                              **{**self.options, **overrides})

    def sweep(self, **overrides):
        from hornresp import calculate_sweep

        return calculate_sweep(self.segments, self.driver, self.rear_chamber,
                               **{**self.options, **overrides})


class _Fields:
    def __init__(self, record):
        self.values = tuple(value.strip() for value in record.values)
        self.names = tuple(name.strip() for name in record.captions)
        self.variant = record.filter_variant

    def number(self, index, default=None):
        text = self.values[index]
        if not text and default is not None:
            return default
        try:
            value = float(text.replace(',', '.'))
        except ValueError:
            value = float('nan')
        if not isfinite(value):
            raise ValueError(f'Invalid {self.names[index]} at record slot {index}: {text!r}')
        return value

    def integer(self, index, default=None):
        value = self.number(index, default)
        if value != int(value):
            raise ValueError(f'{self.names[index]} must be an integer')
        return int(value)

    def flag(self, index):
        value = self.integer(index)
        if value not in (0, 1, -1):
            raise ValueError(f'Invalid {self.names[index]}')
        return bool(value)


def _driver_counts(text):
    if text == '1':
        return (1, 1, 1, 1)
    text = ''.join(text.split())
    tokens = re.findall(r'([1-9])([spSP])', text)
    if ''.join(''.join(token) for token in tokens) != text or not tokens:
        raise ValueError(f'Unsupported Nd configuration {text!r}')
    modes = [mode for _, mode in tokens]
    if len(set(modes)) != len(modes) or ('s' in modes and 'p' in modes):
        raise ValueError(f'Conflicting Nd configuration {text!r}')
    counts = dict((mode, int(count)) for count, mode in tokens)
    return tuple(counts.get(mode, 1) for mode in 'spSP')


def _driver(fields, counts, lossy):
    from hornresp import DriverParameters, scale_driver_parameters

    coil_mode = {'Bl': 0, 'Bls': 1, 'Blp': 2}.get(fields.names[21])
    if coil_mode is None:
        raise ValueError(f'Unsupported driver force-factor caption {fields.names[21]!r}')
    parameters = list(scale_driver_parameters(
        *(fields.number(i) for i in (20, 24, 22, 26, 21, 23, 25)),
        *counts, coil_mode=coil_mode))
    parameters[3] = round_r8(parameters[3], 2)
    coil = None
    damping = None
    if fields.flag(103):
        if lossy:
            raise ValueError('Select either Lossy Le or the semi-inductance model')
        fs, fp, ns, np = counts
        ratio = fs*ns/(fp*np)
        r0, leb, le, ke, rss = (fields.number(i) for i in range(28, 33))
        coil = (round_r8(r0*ratio, 2), leb*ratio/1000, le*ratio/1000, ke*ratio, rss*ratio)
    if fields.flag(104):
        parameters[5] = fields.number(33)*prod(counts)
        damping = fields.number(34)/prod(counts)
    return DriverParameters(*parameters, loss_compliance=damping, lossy_coil=coil,
                            lossy_inductance=lossy, effective_driver_counts=counts)


def _filter(fields):
    from hornresp_filter_settings import ActiveFilter, Crossover, EqualizerBand

    mode = fields.integer(111)
    if mode == 1:
        return {}
    if mode == 2:
        alignment = fields.integer(71)
        switch = fields.integer(72)
        if alignment not in range(1, 6) or switch not in (1, 2, 3):
            raise ValueError('Unsupported active filter selection')
        crossover = None
        if switch == 3:
            parameter = 61 + (alignment-1)*2
            crossover = Crossover(alignment, fields.number(57), fields.number(59),
                                  fields.number(parameter), fields.number(parameter+1))
        bands = []
        if fields.variant == 'equaliser':
            for i in range(77, 101, 4):
                band = EqualizerBand(fields.integer(i+3), fields.number(i), fields.number(i+1), fields.number(i+2))
                if band.kind == -16 and band.frequency_hz:
                    raise ValueError('Record Linkwitz transform requires separate closed-box design parameters')
                bands.append(band)
        return {'active_filter': ActiveFilter(crossover, tuple(bands))}
    if fields.variant != 'passive':
        raise ValueError('The selected passive filter requires its saved component fields')
    if mode == 3:
        return {'passive_branches': tuple(
            (fields.values[73+i], *(fields.number(j, 0) for j in range(77+3*i, 80+3*i)))
            for i in range(4))}
    if mode == 4:
        return {'le_cleach_components': tuple(fields.number(i, 0) for i in range(89, 101))}
    raise ValueError(f'Unsupported record filter type {mode}')


def _sections(fields, *, infinite, curved_wavefront):
    from hornresp import NativeHornSegment, ProfileHorn

    segments = []
    for i in range(4, 20, 4):
        throat, mouth, length = (fields.number(j) for j in range(i, i+3))
        if not (throat or mouth or length):
            segments.append(None)
            continue
        profile = fields.names[i+2]
        parameter_tag = {'Bes':'m', 'Hyp':'T', 'Lec':'T', 'Obl':'AT',
                         'Rad':'R', 'Sph':'T'}.get(profile)
        parameter = None
        if parameter_tag:
            if i != 4 or fields.names[11] != parameter_tag:
                raise ValueError(f'{profile} requires its saved {parameter_tag} field')
            parameter = fields.number(11)
        if i == 4 and (profile in _SAMPLED_PROFILES or
                       curved_wavefront and all(fields.number(j) == 0 for j in (8, 9, 10)) and
                       profile in ('Bes', 'Exp', 'Hyp') and not infinite):
            if infinite:
                raise ValueError('The selected sampled profile needs a finite mouth')
            cutoff = None
            if profile in ('Lec','Obl','Sph','Tra'):
                if fields.names[7] not in ('F12','Fc'):
                    raise ValueError(f'{profile} requires a separately stored cutoff')
                cutoff = fields.number(7)
            tangent = fields.number(3) if fields.names[3] == 'Fta' else 90.
            segments.append(ProfileHorn(profile, throat, mouth, length, parameter, cutoff,
                                        curved_wavefront, tangent))
            continue
        if profile not in _STANDARD_PROFILES:
            raise ValueError(f'Unsupported active section flare {profile!r} at slot {i+2}')
        segments.append(NativeHornSegment(profile, throat, mouth, length, 1. if parameter is None else parameter))
    return tuple(segments)


def _filling(fields, index, *, reverse=False):
    from hornresp import HornFilling

    fr, tal = fields.number(49+index), fields.integer(53+index)
    if fr < 0 or abs(tal) > 100:
        raise ValueError('Filling requires nonnegative Fr and signed Tal from −100 to 100')
    return HornFilling(fr, -tal if reverse else tal) if fr and tal else None


def _paraflex_geometry(fields, infinite):
    from hornresp import NativeHornSegment

    if fields.names[36:42:2] != ('S6', 'S8', 'S9'):
        raise ValueError('Paraflex requires the saved S6, S8 and S9 loop geometry')
    first_profile, second_profile, last_profile = fields.names[37:42:2]
    if first_profile != second_profile or first_profile not in _SERIAL_FLARES or last_profile not in _SERIAL_FLARES:
        raise ValueError('Paraflex uses one shared first-loop flare and a separate final-loop flare')
    a, b, c = (fields.number(i) for i in (36, 38, 40))
    first, second, third = (fields.number(i) for i in (37, 39, 41))
    if min(a, b, c, first, second, third) <= 0:
        raise ValueError('Paraflex loop areas and lengths must be positive')
    ratio = first/(first+second)
    if first_profile == 'Con':
        middle = (sqrt(a) + (sqrt(b)-sqrt(a))*ratio)**2
    elif first_profile == 'Exp':
        middle = a*(b/a)**ratio
    else:
        middle = a+(b-a)*ratio
    loop = (
        NativeHornSegment(first_profile, a, a if first_profile == 'Cyl' else middle, first),
        NativeHornSegment(second_profile, b if second_profile == 'Cyl' else middle, b, second),
        NativeHornSegment(last_profile, c if last_profile == 'Cyl' else b, c, third),
    )
    segments = _sections(fields, infinite=infinite, curved_wavefront=False)
    if any(section is None or section.profile not in _SERIAL_FLARES for section in segments):
        raise ValueError('Paraflex needs four active Con, Cyl, Exp or Par main sections')
    return segments, loop


def _passive_radiator(fields):
    from hornresp import PassiveRadiator

    label = re.fullmatch(r'Sp([1-9])', fields.names[38])
    if label is None or fields.names[39:42] != ('Cmp', 'Mmp', 'Rmp') or fields.names[35] != 'Added Mass':
        raise ValueError('A saved passive radiator requires Sp1–Sp9, Cmp, Mmp, Rmp and Added Mass')
    return PassiveRadiator(fields.number(38), fields.number(40), fields.number(39),
                           fields.number(41), fields.number(35), int(label[1]))


def _saved_leakage_q(fields, fallback):
    if fields.names[3] == 'Lossless':
        return None
    if fields.names[3] not in ('QL', 'Cir'):
        return fallback
    value = fields.number(3)
    if fields.names[3] == 'Cir':
        if value >= -100:
            return fallback
        value = (-value-100)/10
    if value == 20.1:
        return None
    if not .1 <= value <= 20:
        raise ValueError('Saved port QL must lie between 0.1 and 20')
    return value


def _closed_offset_geometry(fields, topology, volume, depth, lumped, radiation):
    from hornresp_special_offset import SpecialOffset, SpecialOffsetControls, SpecialOffsetPort
    from hornresp_special_offset import prepare_special_offset_selection

    if topology not in ('OD','OD1','CH1') or fields.names[36:38] != ('Vrc','Lrc'):
        raise ValueError('The saved closed-mouth geometry requires a qualifying offset line')
    raw = _sections(fields, infinite=False, curved_wavefront=False)
    sections = tuple(s for s in raw if s is not None)
    if raw[:len(sections)] != sections or any(_filling(fields, i) for i in range(4)):
        raise ValueError('Closed offset needs a contiguous dry horn')
    area_caption, side_caption = fields.names[38:40]
    area, length = fields.number(38), fields.number(39)
    secondary_area, secondary_value = (fields.number(i) for i in (40,41))
    controls = SpecialOffsetControls(topology,True,fields.number(14),fields.number(18),
        area,length,volume,depth,side_caption,area_caption,secondary_area,secondary_value,fields.names[14])
    decision = controls.classify()
    if decision.mode is None and not decision.coupled_front:
        raise ValueError('The closed-mouth record has no qualified side termination')
    if lumped and not decision.coupled_front:
        raise ValueError('Closed offset requires a distributed opposite chamber')
    passive = _passive_radiator(fields) if decision.mode == 'passive_radiator' else None
    port = None
    if passive is None:
        throat, profile, correction = 0., 'Cyl', False
        if side_caption in ('Con','Exp','Par') and fields.names[41] == 'Apt':
            throat, profile = secondary_value, side_caption
        elif side_caption == 'Lpt':
            correction = fields.flag(107)
        elif side_caption != 'Lp':
            raise ValueError('The offset side port needs its length or flare caption')
        port = SpecialOffsetPort(area,length,throat,profile,correction)
    chamber = (volume,depth) if decision.coupled_front and volume and depth else None
    selection, _ = prepare_special_offset_selection(sections,controls,port=port,
        passive_radiator=passive,front_chamber=chamber,front_chamber_lumped=lumped and chamber is not None)
    if isinstance(selection,SpecialOffset) and selection.mode == 'closed':
        choices, default = ('front',), 'front'
    elif isinstance(selection,SpecialOffset) and selection.sealed_front_chamber is not None:
        choices, default = ('rear',), 'rear'
    else:
        choices, default = ('front','rear','combined'), 'combined'
    output = default if radiation is None else radiation
    if output not in choices:
        raise ValueError(f'This closed-offset record supports {choices}')
    return selection, output


def _enclosure_port_correction(mode, port_index, area, length, chambers, space):
    from hornresp_chambers import chamber_compliance, port_end_corrections

    if (mode, port_index) in (('DBR', 0), ('BPA', 2), ('ABC', 2)):
        _, inner = port_end_corrections(area, 2, True)
        added = 2*inner
        estimate = added
        volumes = tuple(c.volume_litres for c in chambers)
    else:
        unflanged = (port_index == 0 and mode in ('BP8S', 'BP8P', 'BPB', 'BPC')
                     or port_index == 1 and mode == 'BP8P')
        between = port_index == 1 and mode in ('BP6S', 'BP8S')
        radiation, inner = port_end_corrections(area, 2 if unflanged or between else space, True)
        added = radiation + inner if unflanged else 2*inner if between else inner
        estimate = added if unflanged or between else radiation+inner
        volumes = (chambers[port_index].volume_litres,)
    total_length = length + estimate
    quarter_wave = 34400/(4*total_length)
    air_mass = .001205*total_length/area
    return added if all(1/(2*pi*sqrt(air_mass*chamber_compliance(v))) < quarter_wave
                        for v in volumes) else 0.


def _enclosure_leakage(selection, driver, space_factor, leakage_q):
    from hornresp_chambers import chamber_compliance
    from hornresp_design import leakage_resistance_from_ql
    from hornresp_drivers import mechanical_impedance
    from hornresp_enclosures import enclosure_load

    previous, before = 0., 0.
    peak, dip = None, None
    for i in range(371):
        f = 10*10**(i/161)
        load = enclosure_load(f, selection.mode, selection.chambers, selection.ports,
            driver_area_cm2=driver.area_cm2, passive_radiator=selection.passive_radiator,
            passive_port_index=selection.passive_port_index, augmented_area_cm2=selection.augmented_area_cm2,
            space_factor=space_factor)
        acoustic = (load.first_face_impedance+load.second_face_impedance)*(driver.area_cm2*1e-4)**2*1e5
        mechanical = mechanical_impedance(f,driver.moving_mass_g,driver.compliance,
            driver.mechanical_resistance, acoustic, driver.loss_compliance)
        motional = 1/abs(mechanical)
        if peak is None and before <= previous > motional:
            peak = i-1
        elif dip is None and previous > 0 and before >= previous < motional:
            dip = i-1
        before, previous = previous, motional
    index = dip if dip is not None and 0 < dip < 322 else peak or 0
    tuning = round_r8(10*10**(max(0, min(370,index))/161),1)
    return tuple(replace(c, leakage_resistance=leakage_resistance_from_ql(
        leakage_q,tuning,chamber_compliance(c.volume_litres))) for c in selection.chambers)


def _enclosure_geometry(fields, mode, driver, space_factor, leakage_q, radiation):
    from hornresp import EnclosureChamber, EnclosurePort, EnclosureSelection

    chamber_count, port_count = _ENCLOSURES[mode]
    chambers, ports = [], []
    passive_index = None
    for i in range(chamber_count):
        slot = 4+4*i
        captions = (f'Vc{i+1}', 'Sp2' if mode == 'APR' and i == 1 else f'Lc{i+1}')
        if fields.names[slot:slot+2] != captions:
            raise ValueError(f'{mode} requires saved {captions[0]} and {captions[1]}')
        volume = fields.number(slot)
        depth = 1 if mode == 'APR' and i == 1 else fields.number(slot+1)
        if min(volume, depth) <= 0:
            raise ValueError(f'{mode} requires positive chamber volume and depth')
        position = .5
        if mode in ('BP4', 'BP6S', 'BP6P'):
            offset = fields.number(13+4*i)
            position = offset/depth if mode == 'BP6P' and i == 1 else 1-offset/depth
        chambers.append(EnclosureChamber(volume, depth, position))
    for i in range(port_count):
        slot = 6+4*i
        if fields.names[slot] == 'PR':
            if passive_index is not None:
                raise ValueError('An enclosure record can select only one passive port')
            passive_index = i+1
            ports.append(EnclosurePort(1., 0.))
            continue
        if mode == 'BPB' and i == 1:
            ports.append(EnclosurePort(0., 0.))
            continue
        if fields.names[slot:slot+2] != (f'Ap{i+1}', f'Lp{i+1}'):
            raise ValueError(f'{mode} requires saved Ap{i+1} and Lp{i+1}')
        area, length = fields.number(slot), fields.number(slot+1)
        if area == 0 and mode in ('BP6P','BP6S') and i == 1:
            mode = 'BP4'
            break
        if area <= 0 or length < 0:
            raise ValueError('Each saved enclosure port needs positive area and nonnegative length')
        added = (_enclosure_port_correction(mode,i,area,length,chambers,space_factor)
                 if fields.flag(107) else 0.)
        ports.append(EnclosurePort(area,length,added))
    passive = _passive_radiator(fields) if passive_index or mode == 'APR' else None
    selection = EnclosureSelection(mode,tuple(chambers),tuple(ports),passive,passive_index,
                                   fields.number(9) if mode == 'APR' else None)
    if leakage_q is not None:
        selection = replace(selection,chambers=_enclosure_leakage(selection,driver,space_factor,leakage_q))
    combined = mode in ('BP6P', 'BPA', 'BPC', 'DBR', 'ABC', 'APR')
    output = radiation if radiation is not None else ('combined' if combined else 'front')
    outlets = ('front','combined','port1','port2') if mode == 'ABC' else ('front','combined','rear')
    if output not in outlets:
        raise ValueError(f'Unsupported radiation selection {output!r} for {mode}')
    if not combined and output != 'front':
        raise ValueError(f'{mode} has one external output')
    if output == 'combined' and fields.flag(101):
        raise ValueError('The enclosure automatic path requires its prepared acoustic spacing')
    return selection, output


def _rear_chamber(fields, volume, depth, topology, lumped, leakage_q, space_factor):
    from hornresp import DistributedRearChamber, RearChamber, prepare_reflex_leakage

    suffix = fields.names[38:40]
    if suffix == ('Ap', 'Lpt'):
        area, length = fields.number(38), fields.number(39)
        if topology in _TAPPED:
            return DistributedRearChamber(volume, depth) if volume and depth else None
        if topology != 'normal' or not volume or not depth or not area or not length:
            raise ValueError('A qualified rear port requires a normal horn, chamber and port geometry')
        correction = fields.flag(107)
        if leakage_q is None:
            return RearChamber(volume, area, length, depth_cm=0 if lumped else depth,
                               port_extra_correction=correction)
        setup = prepare_reflex_leakage(volume, area, length, leakage_q,
            enclosure_depth_cm=None if lumped else depth, space_factor=space_factor,
            port_extra_correction=correction)
        return RearChamber(volume, area, length, setup.extra_length_cm, setup.leakage_resistance,
                           0 if lumped else depth)
    if suffix != ('Fr', 'Tal') and not (suffix[0] in ('Ap1', 'Ap2') and
                                        suffix[1] in ('Lp', 'Con', 'Cyl', 'Exp', 'Par')):
        raise ValueError(f'Unsupported chamber controls {suffix[0]}/{suffix[1]}')
    if not volume or not depth:
        return None
    resistivity, thickness = (fields.number(38), fields.number(39)) if suffix == ('Fr', 'Tal') else (0, 0)
    if min(resistivity, thickness) < 0:
        raise ValueError('Chamber lining dimensions must be nonnegative')
    if topology not in ('normal', *_OFFSET, *_STUBBED) and resistivity and thickness:
        raise ValueError('Lining is unavailable for this horn topology')
    if topology in (*_TAPPED, *_COMPOUND) and not lumped:
        return DistributedRearChamber(volume, depth)
    return RearChamber(volume, depth_cm=0 if lumped else depth,
                       lining_thickness_cm=thickness if resistivity and not lumped else 0,
                       lining_flow_resistivity_native=resistivity if thickness and not lumped else 0)


def _current_record(record, template):
    if isinstance(record, LegacyHornrespRecord):
        from hornresp_record_exchange import upgrade_legacy_record

        record = upgrade_legacy_record(record, template=template)
    elif isinstance(record, DatRecord):
        from hornresp_record_exchange import record_exchange_from_dat

        record = record_exchange_from_dat(record, template=template)
    if not isinstance(record, HornrespRecord):
        raise TypeError('Supply a parsed HornrespRecord')
    return record


def _record_angle(fields):
    angle = re.fullmatch(r'([0-9]+(?:[.,][0-9]+)?)(?:\s*[x×]\s*Pi)?',
                        fields.values[0], flags=re.IGNORECASE)
    space = float(angle[1].replace(',', '.')) if angle else -1
    if fields.names[0] != 'Ang' or space not in (0, .5, 1, 2, 4):
        raise ValueError('Ang must be 0, 0.5, 1, 2 or 4 times Pi')
    return space


def _entry_assembly(fields, role, space, lumped, *, ignore_port=False):
    from hornresp import NativeHornSegment, RearAirLoad, RearChamber
    from hornresp_multiple_entry import EntryDriver

    offset = role != 'Nd'
    if fields.names[27] != role or fields.flag(105):
        raise ValueError(f'Supply an open {role} record for this assembly')
    if fields.names[36:38] != ('Vrc','Lrc') or fields.names[40:42] != ('Vtc','Atc'):
        raise ValueError(f'{role} requires rear and throat chamber fields')
    if offset and fields.names[1] != 'Eg':
        raise ValueError(f'{role} requires a voltage drive')
    units = fields.integer(102)
    if units not in (0, 2) or (offset and units):
        raise ValueError('Multiple Entry records require the standard inductance model and litre offset volumes')
    driver = _driver(fields, _driver_counts(fields.values[27]), False)
    volume, depth = fields.number(36)/(1000 if units & 2 else 1), fields.number(37)
    if min(volume, depth) < 0:
        raise ValueError('Rear chamber volume and depth must be nonnegative')
    if not volume or not depth:
        rear = RearAirLoad()
    elif ignore_port and fields.names[38:40] == ('Ap', 'Lpt'):
        rear = RearChamber(volume, depth_cm=0 if lumped else depth)
    else:
        rear = _rear_chamber(fields, volume, depth, 'normal', lumped, None, space)

    throat_volume, throat_area = (fields.number(i) for i in (40,41))
    if min(throat_volume, throat_area) < 0:
        raise ValueError('Throat chamber volume and area must be nonnegative')
    duct = []
    filling = 0.
    if throat_volume and throat_area:
        duct.append(NativeHornSegment('Cyl', throat_area, throat_area, throat_volume/throat_area))
        if offset:
            if fields.names[4:6] != ('Ap1','Ap2'):
                raise ValueError(f'{role} requires the saved Ap1 and Ap2 duct sections')
            first, last, length = (fields.number(i) for i in (4,5,6))
            profile = 'Con' if fields.names[6] == 'Lp' else fields.names[6]
        elif fields.names[38] == 'Ap1':
            first, length = (fields.number(i) for i in (38,39))
            profile = 'Cyl' if fields.names[39] == 'Lp' else fields.names[39]
            last = first if profile == 'Cyl' else fields.number(4)
        else:
            first = last = length = 0.
            profile = 'Cyl'
        if min(first,last,length) < 0:
            raise ValueError('Duct areas and length must be nonnegative')
        if first and last and length:
            if profile not in _SERIAL_FLARES:
                raise ValueError(f'Unsupported {role} port profile {profile!r}')
            duct.append(NativeHornSegment(profile, first, last, length))
            if offset and fields.names[38:40] == ('Fr','Tal') and not fields.number(39):
                filling = fields.number(38)
    # The Wizard reuses the fourth filling resistivity field for delay in cm.
    delay = fields.number(52, 0) if offset else 0.
    polarity = -1 if offset and fields.integer(113,1) != 1 else 1
    voltage = fields.number(1)
    if offset and voltage == 0:
        voltage = 2.83
    return EntryDriver(driver, voltage, fields.number(2), delay if delay <= 200 else 0.,
                       polarity, rear, tuple(duct), _entry_filter(fields), filling)


def _entry_filter(fields):
    from hornresp_filter_settings import ActiveFilter, Crossover, EqualizerBand

    crossover = None
    if fields.integer(72) == 3:
        alignment = fields.integer(71)
        if alignment not in (1,2):
            raise ValueError('Multiple Entry supports Butterworth and Linkwitz–Riley crossovers')
        parameter = 61 + (alignment-1)*2
        crossover = Crossover(alignment, fields.number(57), fields.number(59),
                              fields.number(parameter), fields.number(parameter+1))
    bands = []
    if fields.variant == 'equaliser':
        for i in range(77, 93, 4):
            kind, frequency = fields.integer(i+3), fields.number(i)
            if kind > -7 or frequency == 0:
                continue
            if kind not in (-11,-12,-13,-14,-15):
                raise ValueError('Multiple Entry supports peaking, shelf, low-pass and high-pass EQ')
            bands.append(EqualizerBand(kind, frequency, fields.number(i+1), fields.number(i+2)))
    return ActiveFilter(crossover, tuple(bands)) if crossover or bands else None


def _multiple_entry_arguments(nd, me1, me2, lumped, auto_junctions):
    if type(lumped) is not bool:
        raise ValueError('The chamber selector is boolean')
    throat = _Fields(_current_record(nd, None))
    space = _record_angle(throat)
    drive = _NORMAL_DRIVE.get(throat.names[1])
    if not space or drive is None or throat.names[27] != 'Nd':
        raise ValueError('Multiple Entry requires a finite Nd record and source setting')
    if not throat.flag(106):
        raise ValueError('The Nd record must use continuous junction areas')
    if any(_filling(throat, i) is not None for i in range(4)):
        raise ValueError('The Multiple Entry horn path must have dry main sections')
    raw = _sections(throat, infinite=False, curved_wavefront=False)
    segments = tuple(s for s in raw if s is not None)
    section_count = len(segments)
    if section_count < 2 or segments != raw[:section_count]:
        raise ValueError('The Nd record requires two or more contiguous horn sections')
    if me1 is None:
        raise ValueError('Supply the active ME1 companion record')
    records = (me1, me2) if me2 is not None and section_count > 2 else (me1,)
    entries = [_entry_assembly(throat, 'Nd', space, lumped)]
    for i, record in enumerate(records, 1):
        entries.append(_entry_assembly(_Fields(_current_record(record, None)), f'ME{i}',
                                       space, lumped, ignore_port=i == 1 and len(records) == 2))
    selector = throat.integer(112,0)
    indices = {
        (3,2,2): (0,2), (4,2,5): (0,2), (4,2,6): (0,3),
        (4,3,8): (0,1,3), (4,3,9): (0,2,3),
    }.get((section_count,len(entries),selector))
    return dict(segments=segments, entries=tuple(entries), entry_indices=indices,
                space_factor=space, auto_junctions=auto_junctions, drive_mode=drive)


def prepare_record_calculator(record, *, template=None, radiation=None, lumped=False,
                              leakage_q=7, curved_wavefront=False, maximum_output=False):
    """Bind a current exchange record or an older record with its current template.

    Radiation, resonance masking, and the volume-resonance controls belong to
    the chart or application session. Use the corresponding keyword to select
    a saved session option separately from the text record.
    """
    from hornresp import DirectRadiator, DriveLimits, FrontChamber, HornDuct, NativeHornSegment, RearAirLoad, RearChamber

    if any(type(option) is not bool for option in (lumped, curved_wavefront, maximum_output)):
        raise ValueError('The chamber, wavefront and maximum-output options are boolean')
    fields = _Fields(_current_record(record, template))
    mode = fields.names[27]
    topology = 'normal' if mode == 'Nd' else mode
    if topology not in ('normal', 'OD3', *_COMPOUND, *_OFFSET, *_TAPPED, *_STUBBED, *_PARAFLEX, *_ENCLOSURES):
        raise ValueError(f'Unsupported record topology {mode!r}')
    if fields.integer(112, 0):
        raise ValueError('Use MultipleEntryWizard.from_records with the companion driver records')
    closed_mouth = fields.flag(105)
    space = _record_angle(fields)
    infinite = space == 0
    drive = _NORMAL_DRIVE.get(fields.names[1])
    if drive is None:
        raise ValueError(f'Unsupported source caption {fields.names[1]!r}')
    units = fields.integer(102)
    if units not in range(4):
        raise ValueError('Invalid saved Lossy Le and rear-volume setting')
    counts = _driver_counts(fields.values[27])
    driver = _driver(fields, counts, bool(units & 1))
    options = {'space_factor': space or 4, 'drive_mode': drive, 'voltage': fields.number(1),
               'source_resistance': fields.number(2) if drive == 'voltage' else 0,
               **_filter(fields)}
    leakage_q = _saved_leakage_q(fields, leakage_q)
    if maximum_output:
        mask = fields.number(48)
        mask = 3 if mask == .5 else fields.integer(48)
        if mask not in range(1, 32):
            raise ValueError('Maximum SPL requires at least one saved limit')
        limits = [fields.number(43+i) if mask & (16 >> i) else None for i in range(5)]
        options['drive_limits'] = DriveLimits(*limits, driver_count=prod(counts))
    if closed_mouth:
        if infinite or curved_wavefront:
            raise ValueError('Closed-mouth records require a finite analytic horn')
        volume = fields.number(36)/(1000 if units & 2 else 1)
        selection, output = _closed_offset_geometry(fields,topology,volume,fields.number(37),lumped,radiation)
        if output == 'combined' and fields.flag(101):
            raise ValueError('The offset automatic path requires its prepared acoustic spacing')
        options.update(radiation=output,spacing_cm=fields.number(42) if output == 'combined' else 0.)
        return RecordCalculatorInputs(selection, driver, None, MappingProxyType(options))
    if topology in _PARAFLEX:
        if radiation not in (None, 'front') or lumped or curved_wavefront or any(
                _filling(fields, i) for i in range(4)):
            raise ValueError('Paraflex records use the front output and a dry analytic geometry')
        segments, loop = _paraflex_geometry(fields, infinite)
        options.update(topology=topology, infinite=infinite, radiation='front', loop_segments=loop)
        return RecordCalculatorInputs(segments, driver, None, MappingProxyType(options))
    if topology in _ENCLOSURES:
        if (infinite or lumped or curved_wavefront or maximum_output or drive != 'voltage'
                or 'passive_branches' in options or 'le_cleach_components' in options):
            raise ValueError('Saved enclosure supports distributed voltage drive and active filtering')
        selection, output = _enclosure_geometry(fields,topology,driver,space,leakage_q,radiation)
        options.update(radiation=output, spacing_cm=fields.number(42) if output == 'combined' else 0.)
        return RecordCalculatorInputs(selection, driver, None, MappingProxyType(options))
    is_passive = fields.names[39] == 'Cmp'
    if fields.names[36:38] != ('Vrc', 'Lrc') or (not is_passive and fields.names[40:42] != ('Vtc', 'Atc')):
        raise ValueError('The saved chamber captions require separately prepared geometry')
    volume = fields.number(36)/(1000 if units & 2 else 1)
    depth = fields.number(37)
    front_values = (0., 0.) if is_passive else tuple(fields.number(i) for i in (40, 41))
    if min(volume, depth, *front_values) < 0:
        raise ValueError('Chamber dimensions must be nonnegative')
    geometry_slots = tuple(fields.number(i) for i in (4, 5, 6, 8, 9, 10, 12, 13, 14, 16, 17, 18))
    direct = topology == 'normal' and all(value == 0 for value in geometry_slots)
    if is_passive:
        if topology != 'normal' or not volume or not depth:
            raise ValueError('The saved passive diaphragm requires a normal rear chamber')
        if _saved_leakage_q(fields, None) is not None:
            raise ValueError('A saved passive diaphragm with QL needs prepared leakage resistance')
        rear = RearChamber(volume, depth_cm=0 if lumped else depth, passive_radiator=_passive_radiator(fields))
    else:
        if topology not in _TAPPED and fields.number(35):
            raise ValueError('Additional mass requires a passive diaphragm')
        rear = _rear_chamber(fields, volume, depth, topology, lumped,
                            leakage_q if direct else None, options['space_factor'])
    front = FrontChamber(*front_values, lumped) if all(front_values) else None

    filling = tuple(_filling(fields, i) for i in range(4))
    if direct:
        if front or infinite or any(filling):
            raise ValueError('The direct radiator record must select a finite Ang and bare front face')
        segments = DirectRadiator()
    else:
        if topology == 'normal' and geometry_slots[0] and not any(geometry_slots[1:]) and rear is None and front is None:
            if any(filling):
                raise ValueError('A flat baffle record has no material-filled sections')
            area = max(driver.area_cm2, geometry_slots[0])
            baffle_mode = 'unbaffled' if area == driver.area_cm2 else 'flat_baffle'
            segments = DirectRadiator(baffle_mode, area)
        else:
            raw = _sections(fields, infinite=infinite, curved_wavefront=curved_wavefront)
            frame = (topology == 'CH' and raw[0] and raw[3] and raw[1:3] == (None, None)
                     and rear is None and front is None
                     and raw[0].throat_area_cm2 == raw[0].mouth_area_cm2 ==
                         raw[3].throat_area_cm2 == raw[3].mouth_area_cm2)
            if frame:
                front_depth, rear_depth = raw[0].length_cm, raw[3].length_cm
                area = raw[0].throat_area_cm2
                sides = (front_depth > .1) + (rear_depth > .1)
                segments = DirectRadiator(
                    ('unbaffled' if area == driver.area_cm2 else 'flat_baffle', 'u_frame', 'h_frame')[sides],
                    area, front_depth, rear_depth, filling[0], _filling(fields, 3, reverse=True))
                if any(filling[1:3]):
                    raise ValueError('Frame filling is confined to the two face sections')
                topology = 'normal'
            else:
                rear_section = None
                if topology in ('CH', 'CH1'):
                    rear_section, raw = raw[3], raw[:3]
                    if rear_section is None:
                        raise ValueError('CH and CH1 require the rear horn in section four')
                if topology in _STUBBED:
                    if raw[3] is None:
                        raise ValueError('Stubbed horns require the absorber in section four')
                    options['stub'] = raw[3]
                    raw = raw[:3]
                segments = tuple(section for section in raw if section is not None)
                if not segments or raw[:len(segments)] != segments:
                    raise ValueError('Retain contiguous active horn section slots')
                if rear_section is not None:
                    segments += (rear_section,)
                if topology in _STUBBED and int(topology[-1])-1 > len(segments):
                    raise ValueError(f'{topology} requires a main horn at its specified junction')
                if topology != 'normal' and any(
                        section.profile not in _SERIAL_FLARES
                        for section in (*segments, *((options['stub'],) if 'stub' in options else ()))):
                    raise ValueError(f'{topology} requires Con, Cyl, Exp or Par sections')
                if any(filling):
                    if topology != 'normal' or infinite or any(filling[len(segments):]):
                        raise ValueError('The saved filling requires a supported finite horn section')
                    options['fillings'] = filling[:len(segments)]
                if not isinstance(segments[0], NativeHornSegment):
                    if topology != 'normal' or len(segments) != 1 or any(filling):
                        raise ValueError('Sampled flares require one dry ordinary horn')
                    segments = segments[0]
    if infinite and (topology != 'normal' or isinstance(segments, DirectRadiator)):
        raise ValueError('Infinite Ang requires an ordinary horn')
    if topology == 'CH1' and len(segments) < 3:
        raise ValueError('CH1 requires two front horn sections and the rear horn')
    if topology in ('CH2', 'CH3', 'OD3') and len(segments) != 4:
        raise ValueError(f'{topology} requires four active sections')
    if topology in _OFFSET and len(segments) <= _OFFSET.index(topology)+1:
        raise ValueError(f'{topology} requires the sections on both sides of the entry')
    if topology in _TAPPED:
        if lumped or len(segments) not in (3, 4) or (topology == 'TH1' and len(segments) != 4):
            raise ValueError('Tapped horn requires distributed chambers and three or four sections')
        if fields.names[38:40] == ('Ap', 'Lpt'):
            options['rear_duct'] = HornDuct(fields.number(38), fields.number(39))
        if fields.names[38] == 'Ap1':
            if fields.names[39] not in ('Lp', 'Cyl'):
                raise ValueError('Tapped horn throat expansion needs its paired port fields')
            options['front_duct'] = HornDuct(fields.number(38), fields.number(39))
        if fields.names[38] == 'Ap2':
            raise ValueError('Tapped dual throat ports require separately prepared expansion geometry')
        second_port = fields.number(35)*fields.number(42)
        if second_port:
            other = {('Ap1', 'Lp'): 'front_duct', ('Ap', 'Lpt'): 'rear_duct'}.get(
                (fields.names[35], fields.names[42]))
            if other is None or other in options:
                raise ValueError('The second tapped port needs its area and length captions')
            options[other] = HornDuct(fields.number(35), fields.number(42))
    elif fields.names[42] in ('Lp', 'Lpt') and fields.number(42):
        raise ValueError('The saved second port requires a tapped horn')
    elif fields.names[38] in ('Ap1', 'Ap2'):
        area, length = fields.number(38), fields.number(39)
        if area and length:
            if isinstance(segments, DirectRadiator):
                raise ValueError('Direct radiators have no horn throat adaptor')
            if fields.names[38] == 'Ap2' and topology not in _STUBBED:
                raise ValueError('This Ap2 port needs a separately prepared chamber geometry')
            if fields.names[38] == 'Ap1' and front is None:
                raise ValueError('A throat adaptor requires the saved throat chamber')
            profile = fields.names[39] if fields.names[39] != 'Lp' else 'Cyl'
            if fields.names[38] == 'Ap2':
                target = options['stub'].throat_area_cm2
            elif isinstance(segments, tuple):
                target = segments[1 if topology == 'CH1' else 0].throat_area_cm2
            else:
                target = segments.throat_area_cm2
            neck = NativeHornSegment(profile, area, area if profile == 'Cyl' else target, length)
            options['stub_neck' if fields.names[38] == 'Ap2' else 'front_neck'] = neck
    if front is not None:
        if isinstance(segments, DirectRadiator) or topology == 'OD3':
            raise ValueError('This direct radiator mode has no front chamber')
        options['front_chamber'] = front
    if topology == 'OD3' and rear is not None:
        raise ValueError('OD3 requires exposed faces')
    if rear is None and not isinstance(segments, DirectRadiator) and topology not in (*_COMPOUND, *_TAPPED, 'OD3'):
        if radiation != 'front':
            raise ValueError('Specify radiation="front" for a record with an exposed rear diaphragm')
        rear = RearAirLoad()

    combined = (topology in (*_COMPOUND, 'OD3') or
                isinstance(segments, DirectRadiator) and segments.mode != 'infinite_baffle' or
                getattr(rear, 'port_area_cm2', None) is not None or is_passive)
    output = radiation if radiation is not None else ('combined' if combined else 'front')
    if output not in ('front', 'rear', 'combined') or (output != 'front' and not combined):
        raise ValueError(f'Unsupported radiation selection {output!r} for this record')
    if output == 'combined' and (not isinstance(segments, DirectRadiator) or
            segments.mode == 'infinite_baffle') and fields.names[42] == 'Acoustic Path Length':
        if fields.flag(101):
            raise ValueError('Automatic source spacing for this record requires a prepared path length')
        options['spacing_cm'] = fields.number(42)
    if fields.names[42] not in ('Acoustic Path Length', 'Lp', 'Lpt'):
        raise ValueError('The saved acoustic path field requires separately prepared geometry')
    options.update(topology=topology, infinite=infinite, radiation=output)
    return RecordCalculatorInputs(segments, driver, rear, MappingProxyType(options))
