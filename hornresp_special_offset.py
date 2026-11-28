"""Hornresp 60.60 offset PR/vented/closed line, original solver0x1135b80.

Acoustic impedances are native cgs. Flows and pressures are normalized to the
same diaphragm volume velocity; the side outlet retains its outward flow sign.
The additional coupled-front route selected by11871b4 is a separate configuration.
"""
from __future__ import annotations

from dataclasses import asdict, dataclass
from math import cos, isfinite, pi, sin, sqrt
from typing import TYPE_CHECKING

from hornresp_enclosures import EnclosureRadiator
from hornresp_math import complex_phase, real_log10
from hornresp_phase import phase_outputs
from hornresp_radiation import piston_radiation_impedance
from hornresp_rounding import round_r8
from hornresp_segments import cylindrical_transfer, propagate_pair, transform_impedance
from hornresp_topologies import NativeHornSegment, HornLoad, segment_transfer

if TYPE_CHECKING:
    from hornresp import PassiveRadiator
    from hornresp_special_offset_coupled import SpecialOffsetCoupled

_CLOSED = complex(1e99, 1e99)
_IDENTITY = ((1, 0), (0, 1))
_PROFILES = ('Con', 'Exp', 'Par', 'Cyl')


@dataclass(frozen=True)
class SpecialOffsetClassification:
    mode_code: int
    side_branch_flag: int
    sealed_opposite_face: bool
    coupled_front: bool

    @property
    def mode(self):
        return (None, 'passive_radiator', 'vented', 'closed')[self.mode_code]


@dataclass(frozen=True)
class SpecialOffsetControls:
    """Parsed control values and captions at the original dispatch boundary."""

    topology: str
    closed_mouth: bool
    l34_cm: float
    l45_cm: float
    side_area_cm2: float
    side_value: float
    rear_volume_litres: float = 0
    rear_length_cm: float = 0
    side_caption: str = 'Lpt'
    area_caption: str = 'Ap'
    secondary_area_cm2: float = 0
    secondary_value: float = 0
    l34_caption: str = 'L34'

    def classify(self):
        return classify_special_offset_controls(**asdict(self))


def classify_special_offset_controls(topology: str, *, closed_mouth: bool,
                                     l34_cm: float, l45_cm: float,
                                     rear_volume_litres: float, rear_length_cm: float,
                                     side_area_cm2: float, side_value: float,
                                     side_caption: str = 'Lpt', area_caption: str = 'Ap',
                                     secondary_area_cm2: float = 0., secondary_value: float = 0.,
                                     l34_caption: str = 'L34') -> SpecialOffsetClassification:
    """Classify the prepared OD, OD1 and CH1 body in 0x909df0.

    side_value is numeric control 32 (Lpt, Cmp or Lp). The secondary pair
    supplies controls 30 and 33. Caption comparisons use the exact native
    labels after input parsing and the earlier topology validity checks.
    """
    dimensions = (l34_cm, l45_cm, rear_volume_litres, rear_length_cm,
                  side_area_cm2, side_value, secondary_area_cm2, secondary_value)
    if not all(map(isfinite, dimensions)):
        raise ValueError('Offset control values must be finite')
    rear_present = rear_volume_litres*rear_length_cm != 0
    secondary_present = secondary_area_cm2*secondary_value != 0
    primary = (closed_mouth and side_value*(side_area_cm2*l34_cm) != 0
               and (topology == 'OD' or (topology == 'OD1' and l45_cm != 0)))
    fallback = (closed_mouth and topology == 'OD1'
                and side_value*(side_area_cm2*l45_cm) != 0 and not rear_present)

    mode = 0
    if primary or fallback:
        if side_caption == 'Cmp':
            mode = 1
        if not secondary_present:
            if area_caption == 'Ap':
                mode = 2
            if not rear_present and side_caption == 'Lp':
                mode = 3

    side_branch_flag = 0
    coupled_gate = topology == 'CH1' and closed_mouth and area_caption == 'Ap' and l34_caption != 'L34'
    if mode == 2 or coupled_gate:
        side_product = side_area_cm2*side_value
        if side_caption == 'Lpt':
            if side_product > 0:
                side_branch_flag = 0xffff
        elif side_product != 0:
            if secondary_value == 0:
                side_branch_flag = -1
            elif secondary_value*side_product > 0:
                side_branch_flag = 0xffff
    return SpecialOffsetClassification(mode, side_branch_flag, rear_present and mode in (1, 2),
                                       topology == 'CH1' and side_branch_flag != 0)


@dataclass(frozen=True)
class SpecialOffsetPort:
    """Side branch geometry in cm²/cm; zero throat area selects a cylinder.

    end_correction applies the original rounded cylindrical mouth correction.
    A tapered branch uses its entered length and bypasses this correction.
    The closed selector always uses a cylinder at mouth_area_cm2.
    """
    mouth_area_cm2: float
    length_cm: float
    throat_area_cm2: float = 0
    profile: str = 'Con'
    end_correction: bool = False

    def __post_init__(self):
        if self.profile not in _PROFILES:
            raise ValueError('Offset side branches support Con/Exp/Par/Cyl')
        if not isfinite(self.mouth_area_cm2) or self.mouth_area_cm2 <= 0:
            raise ValueError('Offset side area must be positive and finite')
        if not all(isfinite(x) and x >= 0 for x in (self.length_cm, self.throat_area_cm2)):
            raise ValueError('Offset side length and throat area must be nonnegative and finite')
        if self.length_cm == 0 and self.throat_area_cm2 not in (0, self.mouth_area_cm2):
            raise ValueError('A tapered side branch requires positive length')
        if self.profile == 'Cyl' and self.throat_area_cm2 not in (0, self.mouth_area_cm2):
            raise ValueError('A cylindrical side branch requires equal areas')


@dataclass(frozen=True)
class SpecialOffset:
    """Closed-ended offset line with a side termination before its final segment.

    entry_index counts segments before the driver: S2=1, S3=2. Three segments
    support S2; four support S2/S3. A sealed_front_chamber is (litres, depth_cm)
    on the other driver face; native leakage then bypasses the line shunt.
    passive_radiator is the existing PassiveRadiator value, already prepared.
    """
    segments: tuple[NativeHornSegment, ...]
    port: SpecialOffsetPort
    entry_index: int = 1
    mode: str = 'vented'
    passive_radiator: object | None = None
    sealed_front_chamber: tuple[float, float] | None = None
    leakage_resistance: float = 0

    def __post_init__(self):
        object.__setattr__(self, 'segments', tuple(self.segments))
        if (len(self.segments) not in (3, 4) or type(self.entry_index) is not int
                or self.entry_index not in (1, 2) or self.entry_index >= len(self.segments)-1):
            raise ValueError('Offset side termination needs three segments at S2 or four at S2/S3')
        if any(not isinstance(s, NativeHornSegment) or s.profile not in _PROFILES for s in self.segments):
            raise ValueError('Offset lines support NativeHornSegment Con/Exp/Par/Cyl')
        if not isinstance(self.port, SpecialOffsetPort):
            raise ValueError('Use SpecialOffsetPort for the side branch')
        if self.mode not in ('vented', 'passive_radiator', 'closed'):
            raise ValueError('Offset mode must be vented, passive_radiator or closed')
        if (self.passive_radiator is not None) != (self.mode == 'passive_radiator'):
            raise ValueError('The passive_radiator selector requires a prepared diaphragm')
        if self.mode == 'passive_radiator' and (self.port.length_cm or self.port.throat_area_cm2 or self.port.end_correction):
            raise ValueError('Offset PR bypasses the side tube; its geometry options must be zero')
        if self.mode == 'closed' and (self.port.end_correction or self.port.throat_area_cm2):
            raise ValueError('Closed offset termination uses its cylindrical area and entered length')
        if not isfinite(self.leakage_resistance):
            raise ValueError('Offset leakage resistance must be finite')
        if self.sealed_front_chamber is not None:
            chamber = tuple(self.sealed_front_chamber)
            if len(chamber) != 2 or not all(isfinite(x) and x > 0 for x in chamber):
                raise ValueError('Sealed opposite chamber requires positive litres and depth')
            if self.mode == 'closed':
                raise ValueError('Original closed offset selector does not select a second sealed chamber')
            object.__setattr__(self, 'sealed_front_chamber', chamber)


def prepare_special_offset_selection(
    segments: tuple[NativeHornSegment, ...], controls: SpecialOffsetControls, *,
    port: SpecialOffsetPort | None = None, passive_radiator: PassiveRadiator | None = None,
    front_chamber: tuple[float, float] | None = None, front_chamber_lumped: bool = False,
    leakage_resistance: float = 0,
) -> tuple[SpecialOffset | SpecialOffsetCoupled | tuple[NativeHornSegment, ...], str]:
    """Return the calculator geometry and topology for an already prepared record.

    Pass a prepared port for a tapered or translated vent. Prepare the
    acoustic segments separately from the raw classification fields.
    """
    from hornresp import PassiveRadiator
    from hornresp_special_offset_coupled import SpecialOffsetCoupled

    if not isinstance(controls, SpecialOffsetControls):
        raise ValueError('Supply parsed SpecialOffsetControls')
    classification = controls.classify()
    geometry = tuple(segments)
    mode = classification.mode
    if mode is None and not classification.coupled_front:
        return geometry, 'normal' if controls.topology == 'Nd' else controls.topology
    if mode == 'passive_radiator':
        if not isinstance(passive_radiator, PassiveRadiator):
            raise ValueError('Supply the prepared side passive radiator')
        if port is None:
            port = SpecialOffsetPort(passive_radiator.area_cm2*passive_radiator.count, 0)
    elif port is None:
        if controls.side_caption not in ('Lpt', 'Lp'):
            raise ValueError('Supply the prepared side port for these captions')
        port = SpecialOffsetPort(controls.side_area_cm2, controls.side_value)
    if classification.coupled_front:
        return SpecialOffsetCoupled(geometry, port, front_chamber, front_chamber_lumped,
                                    leakage_resistance), 'normal'
    sealed = (controls.rear_volume_litres, controls.rear_length_cm) if classification.sealed_opposite_face else None
    return SpecialOffset(geometry, port, entry_index=2 if controls.topology == 'OD1' else 1,
                         mode=mode, passive_radiator=passive_radiator, sealed_front_chamber=sealed,
                         leakage_resistance=leakage_resistance), 'normal'


@dataclass(frozen=True)
class SpecialOffsetLoad:
    first_face_impedance: complex
    second_face_impedance: complex
    upstream_impedance: complex
    downstream_impedance: complex
    side_branch_impedance: complex
    side_path: HornLoad
    side_volume_velocity_ratio: complex
    side_pressure_per_driver_volume_velocity: complex
    side_radiation_impedance: complex | None
    side_area_cm2: float
    added_length_cm: float
    radiators: tuple[EnclosureRadiator, ...]
    radiation_face_impedances: tuple[complex, complex] | None = None

    @property
    def input_impedance(self):
        return self.first_face_impedance+self.second_face_impedance


@dataclass(frozen=True)
class SpecialOffsetOutput:
    pressure: float
    spl_db: float
    phase_degrees: float
    reference_phase_radians: float
    cancelled: bool = False
    zero_drive: bool = False


def special_offset_output(frequency_hz: float, front_power: float, side_power: float,
                          front_flow: complex, side_flow: complex,
                          drive_reference: complex = 1+0j, filter_phase: float = 0,
                          *, radiation: str = 'front', spacing_cm: float = 0,
                          space_factor: float = 2, sound_speed_cm_s: float = 34400,
                          density_g_cm3: float = .001205,
                          diaphragm_flow: complex | None = None,
                          previous: SpecialOffsetOutput | None = None,
                          zero_drive: bool = False) -> SpecialOffsetOutput:
    """Original 0x1135b80 output selector. Powers are W and pressure is Pa RMS.

    Flow units must agree. On the coupled-front route, supply diaphragm_flow
    separately for the exact cancellation check. Pass the prior solver chart
    output to retain the pressure and reference on cancellation. Zero drive
    reaches the native division by zero after writing the SPL sentinel.
    """
    if radiation not in ('front', 'rear', 'combined'):
        raise ValueError('Offset radiation output must be front, rear or combined')
    history = previous if previous is not None else SpecialOffsetOutput(0, -990, 0, 0)
    if zero_drive:
        cancelled = radiation == 'combined' and spacing_cm == 0
        return SpecialOffsetOutput(history.pressure, -990, 0 if cancelled else history.phase_degrees,
                                   history.reference_phase_radians, cancelled=cancelled, zero_drive=True)
    spreading = density_g_cm3*1000*(sound_speed_cm_s/100)/(pi*space_factor)
    if radiation == 'front':
        pressure = sqrt(spreading*front_power)
        flow = front_flow
    elif radiation == 'rear':
        pressure = sqrt(spreading*side_power)
        flow = -side_flow
    else:
        if spacing_cm == 0 and side_flow == (front_flow if diaphragm_flow is None else diaphragm_flow):
            return SpecialOffsetOutput(history.pressure, -990, 0, history.reference_phase_radians,
                                       cancelled=True)
        front = sqrt(spreading*front_power)
        side = sqrt(spreading*side_power)
        phase_difference = complex_phase(-1j*side_flow)-complex_phase(1j*front_flow)
        cross = 2*front*side*cos(phase_difference)
        if spacing_cm != 0:
            kd = spacing_cm*(2*pi*frequency_hz/sound_speed_cm_s)
            cross *= sin(kd)/kd
        pressure = sqrt(abs(front*front+side*side+cross))
        flow = front_flow-side_flow
    spl = 20*real_log10(pressure/.00002) if pressure > 0 else -990
    if spl < -200 or (radiation == 'combined' and spacing_cm == 0 and pressure < 2e-12):
        spl = -990
    phase, reference = phase_outputs(flow, drive_reference,
        zero_phase_reference=filter_phase if radiation == 'combined' else None)
    return SpecialOffsetOutput(pressure, spl, phase, reference)


def special_offset_load(selection: SpecialOffset, frequency_hz: float, driver_area_cm2: float,
                        space_factor: float = 2, sound_speed_cm_s: float = 34400,
                        density_g_cm3: float = .001205) -> SpecialOffsetLoad:
    """Native load assembly and original side-mouth state per unit driver flow.

    Bind first_face_impedance and second_face_impedance to main_driver_network.
    Its ordinary rear power is not the emitted side power: use abs(Q*side_ratio)²
    times side_radiation_impedance.real*1e5, or zero for closed termination.
    """
    if not isinstance(selection, SpecialOffset):
        raise ValueError('Use a SpecialOffset selection')
    if not all(isfinite(x) and x > 0 for x in
               (frequency_hz, driver_area_cm2, sound_speed_cm_s, density_g_cm3)):
        raise ValueError('Frequency, driver area, sound speed and density must be positive and finite')
    if space_factor not in (.5, 1, 2, 4):
        raise ValueError('Offset radiation selector must be .5,1,2 or4')
    k, rho_c = 2*pi*frequency_hz/sound_speed_cm_s, density_g_cm3*sound_speed_cm_s
    radiation = lambda area: piston_radiation_impedance(area, space_factor, k, sound_speed_cm_s, density_g_cm3)
    matrix = lambda segment: segment_transfer(segment, k, rho_c)
    segments, port = selection.segments, selection.port
    upstream = _CLOSED
    # The original reverses each upstream segment in entered order.
    for s in segments[:selection.entry_index]:
        reverse = NativeHornSegment(s.profile, s.mouth_area_cm2, s.throat_area_cm2, s.length_cm)
        upstream = transform_impedance(matrix(reverse), upstream)
    tail = transform_impedance(matrix(segments[-1]), _CLOSED)
    added = 0.0
    if selection.mode == 'passive_radiator':
        pr = selection.passive_radiator
        area = pr.area_cm2*pr.count
        rad = radiation(area)
        side = pr.impedance(frequency_hz, space_factor, sound_speed_cm_s, density_g_cm3)
        side_matrix = _IDENTITY
    else:
        area = port.mouth_area_cm2
        rad = None if selection.mode == 'closed' else radiation(area)
        terminal = _CLOSED if rad is None else rad
        if selection.mode == 'closed' or port.throat_area_cm2 in (0, area):
            if selection.mode == 'vented' and port.end_correction:
                added = round_r8(pi*.1952*sqrt(2/space_factor)*sqrt(area/pi), 2)
            side_matrix = cylindrical_transfer(area, port.length_cm+added, k, rho_c)
        else:
            side_matrix = matrix(NativeHornSegment(port.profile, port.throat_area_cm2, area, port.length_cm))
        side = transform_impedance(side_matrix, terminal)
    junction = tail*side/(tail+side)
    downstream = junction
    middle = segments[selection.entry_index:-1]
    for s in reversed(middle):
        downstream = transform_impedance(matrix(s), downstream)
    line = upstream*downstream/(upstream+downstream)
    if selection.sealed_front_chamber is None:
        first = radiation(driver_area_cm2)
        if selection.leakage_resistance > 0:
            line = 1/(1/line+1/selection.leakage_resistance)
    else:
        volume, depth = selection.sealed_front_chamber
        first = transform_impedance(cylindrical_transfer(1000*volume/depth, depth, k, rho_c), _CLOSED)
    flow, pressure = line/downstream, line
    flows, pressures, loads = [flow], [pressure], [downstream]
    for s in middle:
        flow, pressure = propagate_pair(matrix(s), flow, pressure)
        flows.append(flow); pressures.append(pressure)
        loads.append(pressure/flow)
    # Shared pressure at the final closed branch and side branch; split Q here.
    side_flow = pressure/side
    if selection.mode == 'closed':
        # Native closed/PR branches bypass the vent's forward tube matrix.
        mouth_flow, mouth_pressure = side_flow, pressure
    else:
        mouth_flow, mouth_pressure = propagate_pair(side_matrix, side_flow, pressure)
        mouth_pressure = mouth_flow*rad
    radiators = [EnclosureRadiator(None, 'front', driver_area_cm2, 1+0j, first, first)]
    if rad is not None:
        radiators.append(EnclosureRadiator(1, 'rear', area, mouth_flow, rad, mouth_pressure))
    path = HornLoad(downstream, tuple(loads), tuple(flows), tuple(pressures), None)
    return SpecialOffsetLoad(first, line, upstream, downstream, side, path,
                             mouth_flow, mouth_pressure, rad, area, added, tuple(radiators))
