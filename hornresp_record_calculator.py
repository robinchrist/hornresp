"""Prepare the calculator geometry and driver from a Hornresp text record."""

from dataclasses import dataclass
from math import isfinite, prod
import re
from types import MappingProxyType
from typing import Mapping, TYPE_CHECKING

from hornresp_dat import DatRecord
from hornresp_record_exchange import HornrespRecord, LegacyHornrespRecord
from hornresp_rounding import round_r8

if TYPE_CHECKING:
    from hornresp import DriverParameters

_STANDARD_PROFILES = ('Con', 'Cyl', 'Exp', 'Par', 'Bes', 'Hyp')
_SAMPLED_PROFILES = ('Rad', 'Tra')
_COMPOUND = ('CH', 'CH1', 'CH2', 'CH3')
_OFFSET = ('OD', 'OD1', 'OD2')
_TAPPED = ('TH', 'TH1')
_STUBBED = ('SH1', 'SH2', 'SH3', 'SH4')
_NORMAL_DRIVE = {'Eg': 'voltage', 'Vel': 'velocity', 'Acc': 'acceleration'}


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
        profile, parameter_caption = fields.names[i+2:i+4]
        if profile in ('Lec', 'Obl', 'Sph'):
            raise ValueError(f'{profile} requires separately prepared flare and cutoff values')
        if i == 4 and (profile in _SAMPLED_PROFILES or
                       curved_wavefront and all(fields.number(j) == 0 for j in (8, 9, 10)) and
                       profile in ('Bes', 'Exp', 'Hyp') and not infinite):
            if infinite:
                raise ValueError('The selected sampled profile needs a finite mouth')
            parameter = fields.number(i+3) if profile not in ('Exp', 'Tra') else None
            cutoff = None
            if profile == 'Tra':
                if parameter_caption not in ('F12', 'Fc'):
                    raise ValueError(f'{profile} requires a separately stored cutoff')
                cutoff = fields.number(i+3)
            if profile == 'Rad' and parameter_caption != 'R':
                raise ValueError('Radius profile requires its stored R')
            tangent = fields.number(3) if fields.names[3] == 'Fta' else 90.
            segments.append(ProfileHorn(profile, throat, mouth, length, parameter, cutoff,
                                        curved_wavefront, tangent))
            continue
        if profile not in _STANDARD_PROFILES:
            raise ValueError(f'Unsupported active section flare {profile!r} at slot {i+2}')
        parameter = 1.
        if profile in ('Bes', 'Hyp'):
            if parameter_caption != ('m' if profile == 'Bes' else 'T'):
                raise ValueError(f'{profile} requires its native flare parameter')
            parameter = fields.number(i+3)
        segments.append(NativeHornSegment(profile, throat, mouth, length, parameter))
    return tuple(segments)


def _filling(fields, index, *, reverse=False):
    from hornresp import HornFilling

    fr, tal = fields.number(49+index), fields.integer(53+index)
    if fr < 0 or abs(tal) > 100:
        raise ValueError('Filling requires nonnegative Fr and signed Tal from −100 to 100')
    return HornFilling(fr, -tal if reverse else tal) if fr and tal else None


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
    if topology != 'normal' and resistivity and thickness:
        raise ValueError('Lining is unavailable for this horn topology')
    if topology in (*_TAPPED, *_COMPOUND) and not lumped:
        return DistributedRearChamber(volume, depth)
    return RearChamber(volume, depth_cm=0 if lumped else depth,
                       lining_thickness_cm=thickness if resistivity and not lumped else 0,
                       lining_flow_resistivity_native=resistivity if thickness and not lumped else 0)


def prepare_record_calculator(record, *, template=None, radiation=None, lumped=False,
                              leakage_q=7, curved_wavefront=False, maximum_output=False):
    """Bind a current exchange record or an older record with its current template.

    Radiation, resonance masking, and the volume-resonance controls belong to
    the chart or application session. Use the corresponding keyword to select
    a saved session option separately from the text record.
    """
    from hornresp import DirectRadiator, DriveLimits, FrontChamber, HornDuct, NativeHornSegment, RearAirLoad

    if isinstance(record, LegacyHornrespRecord):
        from hornresp_record_exchange import upgrade_legacy_record

        record = upgrade_legacy_record(record, template=template)
    elif isinstance(record, DatRecord):
        from hornresp_record_exchange import record_exchange_from_dat

        record = record_exchange_from_dat(record, template=template)
    if not isinstance(record, HornrespRecord):
        raise TypeError('Supply a parsed HornrespRecord')
    if any(type(option) is not bool for option in (lumped, curved_wavefront, maximum_output)):
        raise ValueError('The chamber, wavefront and maximum-output options are boolean')
    fields = _Fields(record)
    mode = fields.names[27]
    topology = 'normal' if mode == 'Nd' else mode
    if topology not in ('normal', 'OD3', *_COMPOUND, *_OFFSET, *_TAPPED, *_STUBBED):
        raise ValueError(f'Unsupported record topology {mode!r}')
    if fields.integer(112):
        raise ValueError('Multiple-entry record requires its other driver records')
    if fields.flag(105):
        raise ValueError('The saved closed-mouth configuration needs a separately prepared termination')
    if fields.names[36:38] != ('Vrc', 'Lrc') or fields.names[40:42] != ('Vtc', 'Atc'):
        raise ValueError('The saved chamber captions require separately prepared geometry')
    angle = re.fullmatch(r'([0-9]+(?:[.,][0-9]+)?)(?:\s*[x×]\s*Pi)?',
                        fields.values[0], flags=re.IGNORECASE)
    space = float(angle[1].replace(',', '.')) if angle else -1
    if fields.names[0] != 'Ang' or space not in (0, .5, 1, 2, 4):
        raise ValueError('Ang must be 0, 0.5, 1, 2 or 4 times Pi')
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
    if fields.names[3] in ('QL', 'Lossless'):
        stored_q = fields.number(3)
        if fields.names[3] == 'Lossless' or stored_q == 20.1:
            leakage_q = None
        elif .1 <= stored_q <= 20:
            leakage_q = stored_q
        else:
            raise ValueError('Saved port QL must lie between 0.1 and 20')
    if maximum_output:
        mask = fields.number(48)
        mask = 3 if mask == .5 else fields.integer(48)
        if mask not in range(1, 32):
            raise ValueError('Maximum SPL requires at least one saved limit')
        limits = [fields.number(43+i) if mask & (16 >> i) else None for i in range(5)]
        options['drive_limits'] = DriveLimits(*limits, driver_count=prod(counts))
    volume = fields.number(36)/(1000 if units & 2 else 1)
    depth = fields.number(37)
    front_values = tuple(fields.number(i) for i in (40, 41))
    if min(volume, depth, *front_values) < 0:
        raise ValueError('Chamber dimensions must be nonnegative')
    if fields.names[39] == 'Cmp' or (topology not in _TAPPED and fields.number(35)):
        raise ValueError('The passive radiator record requires a separately prepared diaphragm')
    rear = _rear_chamber(fields, volume, depth, topology, lumped, leakage_q, options['space_factor'])
    front = FrontChamber(*front_values, lumped) if all(front_values) else None

    geometry_slots = tuple(fields.number(i) for i in (4, 5, 6, 8, 9, 10, 12, 13, 14, 16, 17, 18))
    filling = tuple(_filling(fields, i) for i in range(4))
    direct = topology == 'normal' and all(value == 0 for value in geometry_slots)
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
                if topology in _STUBBED:
                    if raw[3] is None:
                        raise ValueError('Stubbed horns require the absorber in section four')
                    options['stub'] = raw[3]
                    raw = raw[:3]
                segments = tuple(section for section in raw if section is not None)
                if not segments or raw[:len(segments)] != segments:
                    raise ValueError('Retain contiguous active horn section slots')
                if topology in _STUBBED and int(topology[-1])-1 > len(segments):
                    raise ValueError(f'{topology} requires a main horn at its specified junction')
                if topology != 'normal' and any(
                        section.profile not in ('Con', 'Cyl', 'Exp', 'Par')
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
    if topology in (*_COMPOUND, 'OD3') and len(segments) != 4:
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
            target = options['stub'].throat_area_cm2 if fields.names[38] == 'Ap2' else (
                segments[0].throat_area_cm2 if isinstance(segments, tuple) else segments.throat_area_cm2)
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
                getattr(rear, 'port_area_cm2', None) is not None)
    output = radiation if radiation is not None else ('combined' if combined else 'front')
    if output not in ('front', 'rear', 'combined') or (output != 'front' and not combined):
        raise ValueError(f'Unsupported radiation selection {output!r} for this record')
    if output == 'combined' and not isinstance(segments, DirectRadiator) and fields.names[42] == 'Acoustic Path Length':
        if fields.flag(101):
            raise ValueError('Automatic source spacing for this record requires a prepared path length')
        options['spacing_cm'] = fields.number(42)
    if fields.names[42] not in ('Acoustic Path Length', 'Lp', 'Lpt'):
        raise ValueError('The saved acoustic path field requires separately prepared geometry')
    options.update(topology=topology, infinite=infinite, radiation=output)
    return RecordCalculatorInputs(segments, driver, rear, MappingProxyType(options))
