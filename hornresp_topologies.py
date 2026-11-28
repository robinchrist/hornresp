"""Hornresp 60.60 horn-load and forward-propagation assembly.

The public inputs use the native acoustic units: cm, cm², cm/s, g/cm³ and Hz.
Loads are in g/(cm⁴ s); multiply by 1e5 for SI acoustic impedance. Serial and
offset-driver, tapped, and stubbed load assemblies are recovered. Remaining
mode and option coverage is listed in analysis/recovery/topologies/coverage.csv.
"""

from dataclasses import dataclass
from math import cos, exp, isfinite, log, pi, sin, sqrt

from hornresp_profile_losses import normal_filled_segment_transfer, tal_percent_to_native
from hornresp_radiation import (
    infinite_conical_impedance, infinite_exponential_impedance,
    infinite_parabolic_impedance, infinite_power_law_impedance,
    piston_radiation_impedance,
)
from hornresp_segments import (
    conical_transfer, cylindrical_transfer, lossless_exponential_transfer,
    lossless_parabolic_transfer, lossless_power_law_transfer,
    propagate_pair, transform_impedance,
)


@dataclass(frozen=True)
class NativeHornSegment:
    """One native segment; Bes uses the area exponent, Hyp the T parameter."""

    profile: str
    throat_area_cm2: float
    mouth_area_cm2: float
    length_cm: float
    profile_parameter: float = 1.0

    def __post_init__(self):
        if self.profile not in ("Con", "Exp", "Par", "Bes", "Hyp", "Cyl"):
            raise ValueError(f"Unreconstructed analytic acoustic profile: {self.profile}")
        if not all(isfinite(x) and x > 0 for x in
                   (self.throat_area_cm2, self.mouth_area_cm2, self.length_cm)):
            raise ValueError("Segment areas and length must be positive and finite")
        if not isfinite(self.profile_parameter):
            raise ValueError("Profile parameter must be finite")
        if self.profile == "Cyl" and self.throat_area_cm2 != self.mouth_area_cm2:
            raise ValueError("A cylindrical segment must have equal end areas")


@dataclass(frozen=True)
class HornFilling:
    """Normal Con/Exp/Par filling: Fr in mks rayls/m, entered integer Tal percent.

    Positive Tal fills from the mouth; negative Tal fills from the throat.
    Zero Tal or Fr bypasses material; either signed100 fills the whole segment.
    """

    airflow_resistivity_mks: float
    tal_percent: int = 100

    def __post_init__(self):
        if not isfinite(self.airflow_resistivity_mks) or self.airflow_resistivity_mks < 0:
            raise ValueError("Airflow resistivity must be nonnegative and finite")
        tal_percent_to_native(self.tal_percent)


@dataclass(frozen=True)
class HornLoad:
    """Complex loading and forward state for unit throat volume velocity.

    junction_impedances starts at the throat and ends at the mouth; the two
    state arrays use the same order. Infinite termination has no mouth radiation
    impedance; its last reported state is the finite reference plane.
    """

    throat_impedance: complex
    junction_impedances: tuple[complex, ...]
    volume_velocity_ratios: tuple[complex, ...]
    pressure_per_throat_volume_velocity: tuple[complex, ...]
    mouth_radiation_impedance: complex | None


@dataclass(frozen=True)
class OffsetHornLoad:
    """OD/OD1/OD2 driver junction with two outgoing acoustic branches.

    Each path's states are normalized to its own branch input flow. Multiply
    those states by its flow fraction for unit total driver volume velocity.
    The closed path runs from the entry toward the original S1 closed end.
    """

    driver_impedance: complex
    mouth_path: HornLoad
    closed_path: HornLoad
    mouth_path_flow_fraction: complex
    closed_path_flow_fraction: complex


@dataclass(frozen=True)
class TappedHornLoad:
    """TH/TH1 two-face loading for unit driver volume velocity.

    first_face_load is the pressure before the optional front chamber/duct;
    second_face_load is minus the pressure at the rear driver face. Their sum
    is the driver's acoustic load. Inter-entry states start after the front
    path and end before the rear path; chamber paths need not have unit flow.
    """

    driver_impedance: complex
    first_face_load: complex
    second_face_load: complex
    mouth_path: HornLoad
    closed_path: HornLoad
    mouth_path_flow_fraction: complex
    closed_path_flow_fraction: complex
    inter_entry_volume_velocity_ratios: tuple[complex, ...]
    inter_entry_pressure_per_driver_volume_velocity: tuple[complex, ...]


@dataclass(frozen=True)
class StubbedHornLoad:
    """SH1–SH4 main-path states after the stub flow leaves its junction."""

    driver_impedance: complex
    main_volume_velocity_ratios: tuple[complex, ...]
    main_pressure_per_driver_volume_velocity: tuple[complex, ...]
    mouth_radiation_impedance: complex
    stub_path: HornLoad
    stub_flow_fraction: complex


def lossless_hyperbolic_transfer(throat_area: float, mouth_area: float,
                                 length: float, parameter: float,
                                 wavenumber: float, native_impedance: float):
    """0x010fb840: Hyp matrix, including equal-area and exact-cutoff branches."""
    if throat_area == mouth_area:
        return cylindrical_transfer(throat_area, length, wavenumber, native_impedance)
    ratio = mouth_area / throat_area
    flare = log((sqrt(ratio) + sqrt(ratio - 1 + parameter**2)) /
                (1 + parameter)) / length
    flare_length = flare * length
    sh = (exp(flare_length) - exp(-flare_length)) / 2
    ch = (exp(flare_length) + exp(-flare_length)) / 2
    scale = ch + parameter * sh
    slope = sh + parameter * ch
    if wavenumber == abs(flare):
        a = scale - flare_length * slope
        b = wavenumber * scale * length
        c = ((parameter * flare**2 * sh + parameter**2 * flare**2 * ch) * length
             - flare * (parameter**2 - 1) * sh) / wavenumber
        d = scale * (1 + parameter * flare_length)
    else:
        root = sqrt(abs(wavenumber**2 - flare**2))
        angle = root * length
        if wavenumber < abs(flare):
            sine = (exp(angle) - exp(-angle)) / 2
            cosine = (exp(angle) + exp(-angle)) / 2
            signed_root_squared = -root**2
        else:
            sine, cosine = sin(angle), cos(angle)
            signed_root_squared = root**2
        a = scale * cosine - flare * slope * sine / root
        b = wavenumber * scale * sine / root
        c = ((parameter * (flare**2 + signed_root_squared) * sh
              + (parameter**2 * flare**2 + signed_root_squared) * ch) * sine / root
             - flare * (parameter**2 - 1) * sh * cosine) / wavenumber
        d = scale * (cosine + parameter * flare * sine / root)
    return ((a, -1j * native_impedance / mouth_area * b),
            (-1j * throat_area / native_impedance * c, throat_area / mouth_area * d))


def hyperbolic_cutoff_hz(throat_area, mouth_area, length, parameter, sound_speed):
    """0x929b60, unformatted F12 supplied to the infinite Hyp solver."""
    linear = -sqrt(4*mouth_area/throat_area)
    plus = parameter + 1
    discriminant = linear**2 - (4*plus)*(1-parameter)
    flare = log((sqrt(discriminant)-linear)/(2*plus))/length
    return sound_speed*flare/(2*pi)


def infinite_hyperbolic_impedance(throat_area: float, frequency_hz: float,
                                  cutoff_hz: float, parameter: float,
                                  sound_speed_cm_s: float, density_g_cm3: float) -> complex:
    """0x010c70c0: Hyp load, preserving the native +0.1 Hz pole adjustment."""
    ratio = cutoff_hz / frequency_hz
    if 1 - (1 - parameter**2) * ratio**2 == 0:
        ratio = cutoff_hz / (frequency_hz + 0.1)
    if ratio > 1:
        resistance = 0.0
        reactance = parameter * ratio - sqrt(ratio**2 - 1)
    else:
        resistance = sqrt(1 - ratio**2)
        reactance = parameter * ratio
    denominator = 1 - (1 - parameter**2) * ratio**2
    return complex(resistance, reactance) / denominator * (
        sound_speed_cm_s * density_g_cm3 / throat_area)


def segment_transfer(segment: NativeHornSegment, wavenumber: float,
                     native_impedance: float):
    """Analytic dispatch traced in 0x010c0d20 and 0x010b3460."""
    s1, s2, length = segment.throat_area_cm2, segment.mouth_area_cm2, segment.length_cm
    if segment.profile == "Cyl":
        return cylindrical_transfer(s1, length, wavenumber, native_impedance)
    if segment.profile == "Con":
        return conical_transfer(s1, s2, length, wavenumber, native_impedance)
    if segment.profile == "Exp":
        return lossless_exponential_transfer(s1, s2, length, wavenumber, native_impedance)
    if segment.profile == "Par":
        return lossless_parabolic_transfer(s1, s2, length, wavenumber, native_impedance)
    if segment.profile == "Hyp":
        return lossless_hyperbolic_transfer(s1, s2, length, segment.profile_parameter,
                                            wavenumber, native_impedance)
    exponent = segment.profile_parameter
    if exponent == 0:
        return cylindrical_transfer(s1, length, wavenumber, native_impedance)
    if exponent == 1:
        return lossless_parabolic_transfer(s1, s2, length, wavenumber, native_impedance)
    if exponent == 2:
        return conical_transfer(s1, s2, length, wavenumber, native_impedance)
    if exponent == 99999:
        return lossless_exponential_transfer(s1, s2, length, wavenumber, native_impedance)
    return lossless_power_law_transfer(s1, s2, length, exponent, wavenumber, native_impedance)


def _frequency_constants(frequency_hz, sound_speed_cm_s, density_g_cm3):
    if not all(isfinite(x) and x > 0 for x in
               (frequency_hz, sound_speed_cm_s, density_g_cm3)):
        raise ValueError("Frequency, sound speed and density must be positive and finite")
    return 2 * pi * frequency_hz / sound_speed_cm_s, sound_speed_cm_s * density_g_cm3


def horn_load(segments, frequency_hz: float, space_factor: float = 2.0,
              sound_speed_cm_s: float = 34400.0, density_g_cm3: float = 0.001205,
              *, infinite: bool = False, terminal_impedance: complex | None = None,
              fillings=None) -> HornLoad:
    """Load a serial horn, then propagate unit throat flow to every junction.

    space_factor is the numeric argument of 0x010d78c0, not steradians. The
    analytic source dispatch is 0x010c0d20; sampled reverse/forward loops are
    0x010bffc0 / 0x010d73a0. An explicit terminal load supports chamber assembly.
    fillings supplies one HornFilling or None per segment, for finite normal
    Con/Exp/Par only. Its reverse/forward pair is 0x1165810 / 0x11667f0.
    """
    segments = tuple(segments)
    if not segments:
        raise ValueError("At least one horn segment is required")
    if not isfinite(space_factor) or space_factor <= 0:
        raise ValueError("Native radiation space factor must be positive and finite")
    if infinite and terminal_impedance is not None:
        raise ValueError("Infinite continuation and explicit terminal load are mutually exclusive")
    fillings = (None,) * len(segments) if fillings is None else tuple(fillings)
    if len(fillings) != len(segments):
        raise ValueError("Provide one filling entry per horn segment")
    for segment, filling in zip(segments, fillings):
        if filling is not None:
            if not isinstance(filling, HornFilling):
                raise ValueError("Filling entries must be HornFilling or None")
            if infinite or segment.profile not in ("Con", "Exp", "Par"):
                raise ValueError("Filling is qualified only for finite normal Con/Exp/Par segments")
    k, rho_c = _frequency_constants(frequency_hz, sound_speed_cm_s, density_g_cm3)
    matrices = [segment_transfer(s, k, rho_c) if filling is None else
                normal_filled_segment_transfer(s.profile, s.throat_area_cm2, s.mouth_area_cm2,
                    s.length_cm, frequency_hz, filling.airflow_resistivity_mks,
                    tal_percent=filling.tal_percent, sound_speed=sound_speed_cm_s,
                    density=density_g_cm3, density_si=density_g_cm3*1000)
                for s, filling in zip(segments, fillings)]
    if infinite:
        last = segments[-1]
        args = (last.throat_area_cm2, last.mouth_area_cm2, last.length_cm,
                k, sound_speed_cm_s, density_g_cm3)
        if last.profile in ("Con", "Cyl"):
            load = infinite_conical_impedance(*args)
        elif last.profile == "Exp":
            load = infinite_exponential_impedance(*args)
        elif last.profile == "Par":
            load = infinite_parabolic_impedance(*args)
        elif last.profile == "Hyp":
            t = last.profile_parameter
            cutoff = hyperbolic_cutoff_hz(last.throat_area_cm2, last.mouth_area_cm2, last.length_cm, t, sound_speed_cm_s)
            load = infinite_hyperbolic_impedance(last.throat_area_cm2, frequency_hz,
                                                  cutoff, t, sound_speed_cm_s, density_g_cm3)
        elif last.profile_parameter in (0, 2):
            load = infinite_conical_impedance(*args)
        elif last.profile_parameter == 1:
            load = infinite_parabolic_impedance(*args)
        elif last.profile_parameter == 99999:
            load = infinite_exponential_impedance(*args)
        else:
            load = infinite_power_law_impedance(*args[:3], last.profile_parameter, *args[3:])
        terminal = None
        reverse_matrices = matrices[:-1]
    else:
        terminal = (piston_radiation_impedance(segments[-1].mouth_area_cm2, space_factor, k,
                                              sound_speed_cm_s, density_g_cm3)
                    if terminal_impedance is None else complex(terminal_impedance))
        load = terminal
        reverse_matrices = matrices
    reverse_loads = [load]
    for matrix in reversed(reverse_matrices):
        load = transform_impedance(matrix, load)
        reverse_loads.append(load)
    flow, pressure = 1+0j, load
    flows, pressures = [flow], [pressure]
    loads = list(reversed(reverse_loads))
    for matrix in matrices:
        flow, pressure = propagate_pair(matrix, flow, pressure)
        flows.append(flow)
        pressures.append(pressure)
    if infinite:
        loads.append(pressure / flow)
    return HornLoad(load, tuple(loads), tuple(flows), tuple(pressures), terminal)


def sampled_horn_load(areas_cm2, lengths_cm, frequency_hz: float,
                      reference_throat_area_cm2: float | None = None,
                      sound_speed_cm_s: float = 34400.0,
                      density_g_cm3: float = 0.001205) -> complex:
    """0x010bffc0: conical sampled-profile load, fixed factor 2 and 12-place round.

    The native routine rescales by sampled area[0] / reference S1, then rounds
    the two components individually. Geometry sampling is supplied by the caller.
    """
    areas, lengths = tuple(areas_cm2), tuple(lengths_cm)
    if len(areas) != len(lengths) + 1 or not lengths:
        raise ValueError("Provide one more area than segment lengths")
    segments = [NativeHornSegment("Con", a, b, length)
                for a, b, length in zip(areas, areas[1:], lengths)]
    reference = areas[0] if reference_throat_area_cm2 is None else reference_throat_area_cm2
    if not isfinite(reference) or reference <= 0:
        raise ValueError("Reference throat area must be positive and finite")
    z = horn_load(segments, frequency_hz, 2.0, sound_speed_cm_s, density_g_cm3).throat_impedance
    z *= areas[0] / reference
    return complex(round(z.real, 12), round(z.imag, 12))


@dataclass(frozen=True)
class SampledHornResponse:
    """Rounded reverse load and distinct geometric forward-grid states."""

    throat_impedance: complex
    volume_velocity_ratios: tuple[complex, ...]
    pressure_per_throat_volume_velocity: tuple[complex, ...]


def sampled_horn_response(reverse_areas_cm2, reverse_lengths_cm,
                          forward_areas_cm2, forward_lengths_cm,
                          frequency_hz: float, reference_throat_area_cm2: float,
                          sound_speed_cm_s: float = 34400.0,
                          density_g_cm3: float = 0.001205) -> SampledHornResponse:
    """0x10bffc0 followed by 0x10d73a0; lengths omit native index zero.

    Reverse samples include wavefront corrections; forward samples retain the
    axial geometry. Forward pressure starts at the rounded, rescaled load.
    """
    reverse_areas, reverse_lengths = tuple(reverse_areas_cm2), tuple(reverse_lengths_cm)
    forward_areas, forward_lengths = tuple(forward_areas_cm2), tuple(forward_lengths_cm)
    if (len(forward_areas) != len(reverse_areas)
            or len(forward_lengths) != len(reverse_lengths)
            or len(forward_areas) != len(forward_lengths)+1):
        raise ValueError("Reverse and forward sampled grids must have matching sizes")
    segments = [NativeHornSegment("Con", a, b, length)
                for a, b, length in zip(forward_areas, forward_areas[1:], forward_lengths)]
    load = sampled_horn_load(reverse_areas, reverse_lengths, frequency_hz,
                             reference_throat_area_cm2, sound_speed_cm_s, density_g_cm3)
    k, rho_c = _frequency_constants(frequency_hz, sound_speed_cm_s, density_g_cm3)
    flow, pressure = 1+0j, load
    flows, pressures = [flow], [pressure]
    for segment in segments:
        flow, pressure = propagate_pair(segment_transfer(segment, k, rho_c), flow, pressure)
        flows.append(flow)
        pressures.append(pressure)
    return SampledHornResponse(load, tuple(flows), tuple(pressures))


def offset_horn_load(segments, entry_index: int, frequency_hz: float,
                     space_factor: float = 2.0, sound_speed_cm_s: float = 34400.0,
                     density_g_cm3: float = 0.001205) -> OffsetHornLoad:
    """0x010c0d20: OD, OD1 and OD2 place the driver at S2, S3 and S4.

    entry_index counts upstream segments. Both branches see the same entry
    pressure; the reversed upstream branch uses the native 1e99+i*1e99 closure.
    These paths accept the native Co/Ex/Pa segment family, not OD3's extra branch.
    """
    segments = tuple(segments)
    if (not isinstance(entry_index, int) or not 1 <= entry_index <= 3
            or entry_index >= len(segments) or len(segments) > 4):
        raise ValueError("OD/OD1/OD2 need 2–4 segments and an internal entry at S2, S3 or S4")
    if any(s.profile not in ("Con", "Exp", "Par", "Cyl") for s in segments):
        raise ValueError("Native offset dispatch is reconstructed only for Con/Exp/Par/Cyl")
    reverse_segments = [NativeHornSegment(s.profile, s.mouth_area_cm2, s.throat_area_cm2,
                                          s.length_cm, s.profile_parameter)
                        for s in reversed(segments[:entry_index])]
    mouth_path = horn_load(segments[entry_index:], frequency_hz, space_factor,
                           sound_speed_cm_s, density_g_cm3)
    closed_path = horn_load(reverse_segments, frequency_hz, space_factor,
                            sound_speed_cm_s, density_g_cm3,
                            terminal_impedance=complex(1e99, 1e99))
    zm, zc = mouth_path.throat_impedance, closed_path.throat_impedance
    load = zm * zc / (zm + zc)
    return OffsetHornLoad(load, mouth_path, closed_path, zc / (zm + zc), zm / (zm + zc))


def tapped_horn_load(segments, frequency_hz: float, mode: str = "TH",
                     space_factor: float = 2.0, sound_speed_cm_s: float = 34400.0,
                     density_g_cm3: float = 0.001205, *,
                     front_chamber_volume_cm3: float = 0.0,
                     front_chamber_area_cm2: float = 0.0,
                     front_duct_area_cm2: float = 0.0,
                     front_duct_length_cm: float = 0.0,
                     rear_chamber_volume_litres: float = 0.0,
                     rear_chamber_depth_cm: float = 0.0,
                     rear_duct_area_cm2: float = 0.0,
                     rear_duct_length_cm: float = 0.0,
                     front_expansion: NativeHornSegment | None = None) -> TappedHornLoad:
    """0x010e4180: TH/TH1 with distributed chambers and optional front duct.

    TH entries are S2 and S3 with three segments, S2 and S4 with four. TH1
    keeps S2 and S3 with four segments. The same driver injects +Q at the
    first entry and -Q at the second. No independent-face radiation is assumed.
    Front Vtc/Atc form a cylinder of length Vtc/Atc; zero volume or area bypasses
    it AND the front duct. A nonzero-area/length cylindrical duct follows the
    chamber, using entered length directly without extra end correction.
    Rear Vrc litres and Lrc cm form a cylinder of area1000*Vrc/Lrc. Zero rear
    volume or depth bypasses the whole rear path. Its optional cylindrical duct
    precedes the chamber and uses the entered length without end correction.
    An optional front expansion follows the neck and requires all front inputs
    positive. Con/Exp/Par start at the duct area; Cyl uses its own area (Ap2).
    Expansion mode disables the native rear path, so rear options are rejected.
    """
    from hornresp_chambers import coupled_tap_loads

    segments = tuple(segments)
    if mode not in ("TH", "TH1") or len(segments) not in (3, 4) or (mode == "TH1" and len(segments) != 4):
        raise ValueError("TH requires three or four segments; TH1 requires four")
    if any(s.profile not in ("Con", "Exp", "Par", "Cyl") for s in segments):
        raise ValueError("Native tapped dispatch is reconstructed only for Con/Exp/Par/Cyl")
    second_entry = len(segments)-1 if mode == "TH" else 2
    k, rho_c = _frequency_constants(frequency_hz, sound_speed_cm_s, density_g_cm3)
    volume, area = front_chamber_volume_cm3, front_chamber_area_cm2
    duct_area, duct_length = front_duct_area_cm2, front_duct_length_cm
    rear_volume, rear_depth = rear_chamber_volume_litres, rear_chamber_depth_cm
    if not all(isfinite(x) and x >= 0 for x in
               (volume, area, duct_area, duct_length, rear_volume, rear_depth,
                rear_duct_area_cm2, rear_duct_length_cm)):
        raise ValueError("Chamber/duct geometry must be nonnegative and finite")
    front = (cylindrical_transfer(area, volume/area, k, rho_c)
             if volume*area != 0 else ((1, 0), (0, 1)))
    if volume*area != 0 and duct_area*duct_length != 0:
        front = _matrix_product(front, cylindrical_transfer(duct_area, duct_length, k, rho_c))
    if front_expansion is not None:
        if front_expansion.profile not in ("Con", "Exp", "Par", "Cyl"):
            raise ValueError("TH front expansion supports Con/Exp/Par/Cyl")
        if not all(x > 0 for x in (volume, area, duct_area, duct_length)):
            raise ValueError("TH front expansion requires an active front chamber and duct")
        if any(x != 0 for x in (rear_volume, rear_depth, rear_duct_area_cm2, rear_duct_length_cm)):
            raise ValueError("TH front expansion disables the separate rear chamber/duct path")
        if front_expansion.profile != "Cyl" and front_expansion.throat_area_cm2 != duct_area:
            raise ValueError("TH front expansion must start at the front duct area")
        front = _matrix_product(front, segment_transfer(front_expansion, k, rho_c))
    (fa, fb), (fc, fd) = front
    front_path = (complex(fa).real, complex(fb).imag, complex(fc).imag, complex(fd).real)
    rear = (cylindrical_transfer(1000*rear_volume/rear_depth, rear_depth, k, rho_c)
            if rear_volume*rear_depth != 0 else ((1, 0), (0, 1)))
    if rear_volume*rear_depth != 0 and rear_duct_area_cm2*rear_duct_length_cm != 0:
        rear = _matrix_product(cylindrical_transfer(rear_duct_area_cm2, rear_duct_length_cm, k, rho_c), rear)
    (ra, rb), (rc, rd) = rear
    rear_path = (complex(ra).real, complex(rb).imag, complex(rc).imag, complex(rd).real)
    middle = [segment_transfer(s, k, rho_c) for s in segments[1:second_entry]]
    (a, b), (c, d) = middle[0]
    for (e, f), (g, h) in middle[1:]:
        a, b, c, d = a*e+b*g, a*f+b*h, c*e+d*g, c*f+d*h
    inter_entry = (complex(a).real, complex(b).imag, complex(c).imag, complex(d).real)
    first = segments[0]
    reverse_first = NativeHornSegment(first.profile, first.mouth_area_cm2,
                                      first.throat_area_cm2, first.length_cm)
    closed_path = horn_load([reverse_first], frequency_hz, space_factor,
                            sound_speed_cm_s, density_g_cm3,
                            terminal_impedance=complex(1e99, 1e99))
    mouth_path = horn_load(segments[second_entry:], frequency_hz, space_factor,
                           sound_speed_cm_s, density_g_cm3)
    zl, zr = closed_path.throat_impedance, mouth_path.throat_impedance
    z1, z2, _, _ = coupled_tap_loads(inter_entry, front_path, rear_path, zl, zr)
    front_flow, pressure = propagate_pair(front, 1+0j, z1)
    closed_flow = pressure/zl
    flow = front_flow-closed_flow
    flows, pressures = [flow], [pressure]
    for matrix in middle:
        flow, pressure = propagate_pair(matrix, flow, pressure)
        flows.append(flow)
        pressures.append(pressure)
    mouth_flow = pressure/zr
    return TappedHornLoad(z1+z2, z1, z2, mouth_path, closed_path, mouth_flow, closed_flow,
                          tuple(flows), tuple(pressures))


def stubbed_horn_load(segments, stub: NativeHornSegment, junction_index: int,
                      frequency_hz: float, space_factor: float = 2.0,
                      sound_speed_cm_s: float = 34400.0,
                      density_g_cm3: float = 0.001205, *,
                      stub_neck: NativeHornSegment | None = None) -> StubbedHornLoad:
    """0x0112e990: SH1/SH2/SH3/SH4 attach a closed stub at S1/S2/S3/S4.

    The main horn has one to three segments. The stub's orientation follows
    input fields 16/17; unlike the OD closed branch its end areas are not swapped.
    An optional neck runs from the main junction toward the entered stub throat.
    Noncylindrical necks must end at that throat area; a cylinder uses only its
    own area. Pass None for the native inactive/zero-area/zero-length bypass.
    """
    segments = tuple(segments)
    if (not 1 <= len(segments) <= 3 or not isinstance(junction_index, int)
            or not 0 <= junction_index <= len(segments)):
        raise ValueError("SH needs 1–3 main segments and a stub at an existing junction")
    if any(s.profile not in ("Con", "Exp", "Par", "Cyl") for s in (*segments, stub)):
        raise ValueError("Native stub dispatch is reconstructed only for Con/Exp/Par/Cyl")
    k, rho_c = _frequency_constants(frequency_hz, sound_speed_cm_s, density_g_cm3)
    if stub_neck is not None:
        if stub_neck.profile not in ("Con", "Exp", "Par", "Cyl"):
            raise ValueError("Native stub neck is reconstructed only for Con/Exp/Par/Cyl")
        if stub_neck.profile != "Cyl" and stub_neck.mouth_area_cm2 != stub.throat_area_cm2:
            raise ValueError("Stub neck must end at the entered stub throat area")
    stub_path = horn_load(([stub_neck, stub] if stub_neck is not None else [stub]),
                          frequency_hz, space_factor, sound_speed_cm_s, density_g_cm3,
                          terminal_impedance=complex(1e99, 1e99))
    zs = stub_path.throat_impedance
    radiation = piston_radiation_impedance(segments[-1].mouth_area_cm2, space_factor, k,
                                           sound_speed_cm_s, density_g_cm3)
    matrices = [segment_transfer(s, k, rho_c) for s in segments]
    load = radiation
    if junction_index == len(segments):
        load = load * zs / (load + zs)
    for i in range(len(segments)-1, -1, -1):
        load = transform_impedance(matrices[i], load)
        if i == junction_index:
            load = load * zs / (load + zs)
    flow, pressure = 1+0j, load
    stub_flow = 0j
    if junction_index == 0:
        stub_flow = pressure/zs
        flow -= stub_flow
    flows, pressures = [flow], [pressure]
    for i, matrix in enumerate(matrices, 1):
        flow, pressure = propagate_pair(matrix, flow, pressure)
        if i == junction_index:
            stub_flow = pressure/zs
            flow -= stub_flow
        flows.append(flow)
        pressures.append(pressure)
    return StubbedHornLoad(load, tuple(flows), tuple(pressures), radiation, stub_path, stub_flow)


@dataclass(frozen=True)
class RipoleHornLoad:
    """OD3 two-face loads; branch states run outward from each driver face.

    First-face physical pressure/flow have negative driver-flow polarity;
    second-face values have positive polarity. The explicit mouth fields use
    native cylindrical propagation despite conical load paths; do not use the
    conical path's final state as the native OD3 output.
    """

    driver_impedance: complex
    first_face_load: complex
    second_face_load: complex
    first_radiating_path: HornLoad
    first_closed_path: HornLoad
    second_closed_path: HornLoad
    second_radiating_path: HornLoad
    first_radiating_flow_fraction: complex
    second_radiating_flow_fraction: complex
    first_mouth_volume_velocity_ratio: complex
    first_mouth_pressure_per_driver_volume_velocity: complex
    second_mouth_volume_velocity_ratio: complex
    second_mouth_pressure_per_driver_volume_velocity: complex


def ripole_horn_load(segments, frequency_hz: float, space_factor: float = 2.0,
                     sound_speed_cm_s: float = 34400.0,
                     density_g_cm3: float = 0.001205) -> RipoleHornLoad:
    """0x1167630 OD3: two independent parallel pairs on opposite driver faces.

    Four entered segments are respectively radiating/reversed, closed/forward,
    closed/reversed and radiating/forward. The native solver always uses cones.
    Areas need not be shared between adjacent entered segments.
    """
    segments = tuple(segments)
    if len(segments) != 4 or any(s.profile not in ("Con", "Cyl") for s in segments):
        raise ValueError("OD3 requires four conical or cylindrical segments")
    common = (frequency_hz, space_factor, sound_speed_cm_s, density_g_cm3)
    def reverse(s):
        return NativeHornSegment(s.profile, s.mouth_area_cm2, s.throat_area_cm2, s.length_cm)
    first_mouth = horn_load([reverse(segments[0])], *common)
    first_closed = horn_load([segments[1]], *common, terminal_impedance=complex(1e99, 1e99))
    second_closed = horn_load([reverse(segments[2])], *common,
                              terminal_impedance=complex(1e99, 1e99))
    second_mouth = horn_load([segments[3]], *common)
    a, b = first_mouth.throat_impedance, first_closed.throat_impedance
    c, d = second_closed.throat_impedance, second_mouth.throat_impedance
    first, second = a*b/(a+b), c*d/(c+d)
    qfirst, qsecond = -first/a, second/d
    k, rho_c = _frequency_constants(frequency_hz, sound_speed_cm_s, density_g_cm3)
    first_output = propagate_pair(cylindrical_transfer(segments[0].throat_area_cm2,
                                  segments[0].length_cm, k, rho_c), qfirst, -first)
    second_output = propagate_pair(cylindrical_transfer(segments[3].mouth_area_cm2,
                                   segments[3].length_cm, k, rho_c), qsecond, second)
    return RipoleHornLoad(first+second, first, second, first_mouth, first_closed,
                          second_closed, second_mouth, qfirst, qsecond,
                          *first_output, *second_output)


def ripole_radiation_pressure(frequency_hz: float, first_power_w: float,
                              second_power_w: float, first_mouth_flow: complex,
                              second_mouth_flow: complex, space_factor: float = 2.0,
                              spacing_cm: float = 0.0, sound_speed_cm_s: float = 34400.0,
                              density_g_cm3: float = 0.001205) -> float:
    """0x116cbdf..0x116cfe5: OD3 combined RMS pressure in Pa.

    First is the already signed rear mouth, second the front mouth. Native
    correlation uses cylinder output volume-velocity phases, without a cancellation
    sentinel for equal/opposite phasors. Powers are the corresponding face
    acoustic powers; flow phasors only need consistent relative units.
    """
    from hornresp_math import complex_phase
    k, _ = _frequency_constants(frequency_hz, sound_speed_cm_s, density_g_cm3)
    if (not isfinite(space_factor) or space_factor <= 0 or not isfinite(spacing_cm)
            or not all(isfinite(p) and p >= 0 for p in (first_power_w, second_power_w))):
        raise ValueError("Use nonnegative finite powers, finite spacing and positive space factor")
    scale = density_g_cm3*1000*sound_speed_cm_s/100/(pi*space_factor)
    first, second = sqrt(scale*first_power_w), sqrt(scale*second_power_w)
    delta = complex_phase(1j*second_mouth_flow)-complex_phase(1j*first_mouth_flow)
    correlation = cos(delta)
    if spacing_cm != 0:
        correlation *= sin(k*spacing_cm)/(k*spacing_cm)
    return sqrt(abs(first**2+second**2+2*first*second*correlation))


@dataclass(frozen=True)
class CompoundHornLoad:
    """CH family: independent front and rear horns on opposite driver faces.

    Each path is normalized to outward flow on its own face. The rear path
    has negative physical polarity relative to front driver volume velocity.
    Flow fractions include optional chambers and the front neck; multiply each
    path state by its corresponding fraction for unit driver volume velocity.
    """

    driver_impedance: complex
    front_impedance: complex
    rear_impedance: complex
    front_path: HornLoad | OffsetHornLoad
    rear_path: HornLoad | OffsetHornLoad
    front_path_flow_fraction: complex = 1+0j
    rear_path_flow_fraction: complex = 1+0j


def compound_horn_load(segments, frequency_hz: float, mode: str = "CH",
                       space_factor: float = 2.0,
                       sound_speed_cm_s: float = 34400.0,
                       density_g_cm3: float = 0.001205, *,
                       front_chamber_volume_cm3: float = 0.0,
                       front_chamber_area_cm2: float = 0.0,
                       front_chamber_lumped: bool = False,
                       front_neck: NativeHornSegment | None = None,
                       rear_chamber_volume_litres: float = 0.0,
                       rear_chamber_depth_cm: float = 0.0,
                       rear_chamber_lumped: bool = False) -> CompoundHornLoad:
    """0x10c0d20 + 0x10d8070: CH independent outward branches and chambers.

    CH: one to three front segments, then one rear. CH1: two or three front
    segments with offset at S2, then one rear.
    CH2: first two offset at S2, last two rear serial. CH3: both pairs offset.
    Each segment keeps its own entered areas; adjacent areas need not coincide.
    """
    segments = tuple(segments)
    counts = {"CH": (2, 3, 4), "CH1": (3, 4), "CH2": (4,), "CH3": (4,)}
    if len(segments) not in counts.get(mode, ()):
        raise ValueError("CH needs one to three front segments and CH1 needs two or three; "
                         "both need one rear segment. CH2/CH3 need two segments per side")
    if any(s.profile not in ("Con", "Exp", "Par", "Cyl") for s in segments):
        raise ValueError("Compound native dispatch is recovered for Con/Exp/Par/Cyl")
    common = (frequency_hz, space_factor, sound_speed_cm_s, density_g_cm3)
    split = len(segments)-1 if mode in ("CH", "CH1") else 2
    front = (horn_load(segments[:split], *common) if mode == "CH" else
             offset_horn_load(segments[:split], 1, *common))
    rear = (offset_horn_load(segments[split:], 1, *common) if mode == "CH3" else
            horn_load(segments[split:], *common))
    zfront = front.throat_impedance if isinstance(front, HornLoad) else front.driver_impedance
    zrear = rear.throat_impedance if isinstance(rear, HornLoad) else rear.driver_impedance
    geometry = (front_chamber_volume_cm3, front_chamber_area_cm2,
                rear_chamber_volume_litres, rear_chamber_depth_cm)
    if not all(isfinite(x) and x >= 0 for x in geometry):
        raise ValueError("Chamber geometry must be nonnegative and finite")
    if rear_chamber_volume_litres and not rear_chamber_lumped and rear_chamber_depth_cm == 0:
        raise ValueError("Distributed compound rear chamber requires positive depth")
    k, rho_c = _frequency_constants(frequency_hz, sound_speed_cm_s, density_g_cm3)
    front_fraction = rear_fraction = 1+0j
    active_front = front_chamber_volume_cm3*front_chamber_area_cm2 != 0
    if (active_front and rear_chamber_volume_litres != 0
            and front_chamber_lumped != rear_chamber_lumped):
        raise ValueError("Native compound chambers share one lumped/distributed selector")
    if front_neck is not None:
        if front_neck.profile not in ("Con", "Exp", "Par", "Cyl"):
            raise ValueError("Native compound neck is reconstructed only for Con/Exp/Par/Cyl")
        if mode != "CH" and front_neck.profile != "Cyl":
            raise ValueError("Native CH1/CH2/CH3 force a cylindrical front neck")
        throat = segments[0 if mode == "CH" else 1].throat_area_cm2
        if front_neck.profile != "Cyl" and front_neck.mouth_area_cm2 != throat:
            raise ValueError("Compound neck must end at the front entry area")
        if active_front:
            matrix = segment_transfer(front_neck, k, rho_c)
            zfront = transform_impedance(matrix, zfront)
            front_fraction, _ = propagate_pair(matrix, 1+0j, zfront)
    for is_front, volume, area, depth, lumped in (
            (True, front_chamber_volume_cm3, front_chamber_area_cm2,
             front_chamber_volume_cm3/front_chamber_area_cm2 if active_front else 0,
             front_chamber_lumped),
            (False, 1000*rear_chamber_volume_litres,
             1000*rear_chamber_volume_litres/rear_chamber_depth_cm if rear_chamber_depth_cm else 0,
             rear_chamber_depth_cm, rear_chamber_lumped)):
        if (is_front and not active_front) or volume == 0 or (area == 0 and not lumped):
            continue
        load = zfront if is_front else zrear
        if lumped:
            from hornresp_chambers import chamber_load
            result = chamber_load(frequency_hz, load, volume/(density_g_cm3*sound_speed_cm_s**2))
            fraction = result/load
        else:
            matrix = cylindrical_transfer(area, depth, k, rho_c)
            result = transform_impedance(matrix, load)
            fraction, _ = propagate_pair(matrix, 1+0j, result)
        if is_front:
            zfront, front_fraction = result, front_fraction*fraction
        else:
            zrear, rear_fraction = result, fraction
    return CompoundHornLoad(zfront+zrear, zfront, zrear, front, rear,
                            front_fraction, rear_fraction)


@dataclass(frozen=True)
class ParaflexHornLoad:
    """PH1–PH4 coupled acoustic loads for unit driver volume velocity."""

    driver_impedance: complex
    first_face_load: complex
    second_face_load: complex
    mouth_path: HornLoad
    mouth_path_flow_fraction: complex
    mouth_volume_velocity_ratio: complex
    mouth_pressure_per_driver_volume_velocity: complex
    throat_flow_ratio: complex = 0j
    throat_pressure_per_driver_volume_velocity: complex = 0j


def _matrix_product(first, second):
    (a, b), (c, d) = first
    (e, f), (g, h) = second
    return ((a*e+b*g, a*f+b*h), (c*e+d*g, c*f+d*h))


def paraflex_horn_load(segments, loop_segments, frequency_hz: float,
                       mode: str = "PH1", space_factor: float = 2.0,
                       sound_speed_cm_s: float = 34400.0,
                       density_g_cm3: float = 0.001205,
                       *, infinite: bool = False) -> ParaflexHornLoad:
    """0x1140b20/0x1149590/0x1151c20/0x115ac70 acoustic prefixes.

    Four main segments retain the native entered direction. Three loop pieces
    run from native field28 to the driver, then field29, then field30; their
    lengths are fields31/32/33. The first two share the profile split by native
    0x1148ff0. Driver/source physics and chamber options are outside this load.
    """
    segments, loop_segments = tuple(segments), tuple(loop_segments)
    if mode not in ("PH1", "PH2", "PH3", "PH4") or len(segments) != 4 or len(loop_segments) != 3:
        raise ValueError("PH1–PH4 need four main segments and three loop pieces")
    if any(s.profile not in ("Con", "Exp", "Par", "Cyl") for s in segments+loop_segments):
        raise ValueError("Paraflex native dispatch is recovered for Con/Exp/Par/Cyl")
    k, rho_c = _frequency_constants(frequency_hz, sound_speed_cm_s, density_g_cm3)
    common = (frequency_hz, space_factor, sound_speed_cm_s, density_g_cm3)
    def reverse(s):
        return NativeHornSegment(s.profile, s.mouth_area_cm2, s.throat_area_cm2, s.length_cm)
    def matrix(s):
        return segment_transfer(s, k, rho_c)
    closed = complex(1e99, 1e99)
    main_closed = horn_load([reverse(segments[0])], *common,
                            terminal_impedance=closed).throat_impedance
    mouth_path = horn_load([segments[3]], *common, infinite=infinite)
    mouth = mouth_path.throat_impedance
    loop_closed = horn_load([reverse(loop_segments[0])], *common,
                            terminal_impedance=closed).throat_impedance
    main = _matrix_product(matrix(segments[1]), matrix(segments[2]))
    if mode in ("PH1", "PH2"):
        if mode == "PH1":
            first, second = main, _matrix_product(matrix(reverse(loop_segments[2])),
                                                  matrix(reverse(loop_segments[1])))
            left, right, reference = main_closed, mouth, loop_closed
        else:
            first = _matrix_product(matrix(loop_segments[1]), matrix(loop_segments[2]))
            second = main
            left, right, reference = loop_closed, main_closed, mouth
        (a, b), (c, d) = first
        (e, f), (g, h) = second
        u, v, w, x = d-b/left, c-a/left, h-f/right, g-e/right
        p, q = u*w+f*v, b*w+f*a
        r, s = u*x+e*v, b*x+e*a
        mouth_coefficient, mouth_constant = (u, b) if mode == "PH1" else (p, q)
    else:
        first = matrix(loop_segments[2])
        if mode == "PH3":
            second, third = main, matrix(reverse(loop_segments[1]))
            left, right, reference = main_closed, mouth, loop_closed
        else:
            second, third = matrix(loop_segments[1]), main
            left, right, reference = loop_closed, main_closed, mouth
        (a, b), (c, d) = first
        (e, f), (g, h) = second
        (j, l), (m, n) = third
        u, v, w, x = c-d/left, a-b/left, g-h/right, e-f/right
        y, z = h*n+l*w, n*f+l*x
        p, q = d*y+u*z, b*y+v*z
        y, z = h*m+j*w, f*m+j*x
        r, s = d*y+u*z, b*y+v*z
        mouth_coefficient, mouth_constant = ((d*h+f*u, h*b+f*v) if mode == "PH3"
                                               else (p, q))
    first_face = (s-q/reference-1)/(p/reference-r)
    second_face = -q-first_face*p
    mouth_input_pressure = first_face*mouth_coefficient+mouth_constant
    mouth_flow = mouth_input_pressure/mouth
    output_index = 0 if infinite else -1
    mouth_pressure = mouth_flow*mouth_path.pressure_per_throat_volume_velocity[output_index]
    # S2 is the inlet of the main middle duct in every PH orientation.
    if mode == "PH1":
        throat_pressure = first_face
        throat_flow = 1-first_face/left
    elif mode == "PH2":
        upstream_flow, throat_pressure = propagate_pair(first,1-first_face/left,first_face)
        # PH2 uses propagated OUTLET pressure to recover Qin through the main B coefficient.
        throat_flow = (mouth_pressure-main[1][1]*throat_pressure)/(main[0][1] or 1e-99)
    else:
        upstream_flow, throat_pressure = propagate_pair(first,1,first_face)
        throat_flow = upstream_flow-throat_pressure/left
        if mode == "PH4":
            upstream_flow, throat_pressure = propagate_pair(second,throat_flow,throat_pressure)
            throat_flow = upstream_flow-throat_pressure/right
    return ParaflexHornLoad(first_face+second_face, first_face, second_face, mouth_path,
                            mouth_flow, mouth_flow*mouth_path.volume_velocity_ratios[output_index],
                            mouth_pressure, throat_flow_ratio=throat_flow,
                            throat_pressure_per_driver_volume_velocity=throat_pressure)
