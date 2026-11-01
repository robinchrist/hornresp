"""Callable Hornresp reconstruction: horn loading and electromechanics.

The component equations are traced to the supplied 60.60 executable. This is
the supported numeric network paths, not the complete topology/UI dispatcher.
"""
from dataclasses import dataclass
from math import isfinite, log10, pi, sqrt

from hornresp_chambers import (
    cylindrical_port_load, front_chamber_load, normal_rear_chamber_load, distributed_lined_chamber_load,
    passive_radiator_load, port_end_corrections, rear_chamber_output, vented_rear_output,
)
from hornresp_drivers import (
    DriveLimits, DriverResponse, MainDriverResponse, combined_radiation_pressure,
    lossy_inductance_factor, main_driver_network, scale_driver_parameters, thermal_driver_resistance,
)
from hornresp_segments import cylindrical_transfer, propagate_pair
from hornresp_profile_losses import acoustic_profile_samples
from hornresp_phase import clean_group_delay, frequency_grid, group_delay, phase_outputs, unwrap_phase
from hornresp_directivity import piston_output
from hornresp_math import complex_phase
from hornresp_radiation import piston_radiation_impedance
from hornresp_driver_conversion import (
    electromechanical_to_thiele_small_numeric, thiele_small_to_electromechanical_numeric,
    electromechanical_to_thiele_small, thiele_small_to_electromechanical,
)
from hornresp_rounding import prepare_temperature_c, round_r8
from hornresp_phase_processing import ExcessPhase, excess_phase, extrapolated_phase
from hornresp_topologies import (
    CompoundHornLoad, HornFilling, HornLoad, NativeHornSegment, OffsetHornLoad, ParaflexHornLoad, RipoleHornLoad, SampledHornResponse,
    StubbedHornLoad, TappedHornLoad, compound_horn_load, horn_load, offset_horn_load,
    paraflex_horn_load, ripole_horn_load, ripole_radiation_pressure,
    sampled_horn_response, stubbed_horn_load, tapped_horn_load,
)


@dataclass(frozen=True)
class ProfileHorn:
    """One finite horn using the original acoustic sampler, not drawing points.

    Supports Bes/Exp/Hyp/Obl/Rad/Sph/Tra/Lec. parameter has the native profile's
    meaning; cutoff is required for Obl/Sph/Tra/Lec. For straight-wavefront
    Exp/Hyp, use NativeHornSegment instead of the bypassed native sampler.
    """

    profile: str
    throat_area_cm2: float
    mouth_area_cm2: float
    length_cm: float
    parameter: float | None = None
    cutoff_hz: float | None = None
    curved_wavefront: bool = True


@dataclass(frozen=True)
class DriverParameters:
    """One effective driver; Mmd excludes air mass, Cms uses m/N.

    Re and advanced-coil R0 must already be prepared to two decimal places,
    matching the main solver's post-rounding numeric boundary.
    """

    area_cm2: float
    moving_mass_g: float
    compliance: float
    resistance: float
    force_factor: float
    mechanical_resistance: float
    inductance_mh: float
    loss_compliance: float | None = None
    lossy_coil: tuple[float, float, float, float, float] | None = None
    lossy_inductance: bool = False

    def __post_init__(self):
        for name in ("area_cm2", "moving_mass_g", "compliance", "resistance", "force_factor"):
            value = getattr(self, name)
            if not isfinite(value) or value <= 0:
                raise ValueError(f"{name} must be positive and finite")
        for name in ("mechanical_resistance", "inductance_mh"):
            value = getattr(self, name)
            if not isfinite(value) or value < 0:
                raise ValueError(f"{name} must be nonnegative and finite")
        if self.loss_compliance is not None and (not isfinite(self.loss_compliance) or self.loss_compliance <= 0):
            raise ValueError("Loss compliance must be positive and finite")
        if self.lossy_coil is not None:
            if (len(self.lossy_coil) != 5 or not all(isfinite(v) for v in self.lossy_coil)
                    or min(self.lossy_coil[:2]) < 0 or min(self.lossy_coil[2:]) <= 0):
                raise ValueError("Lossy coil requires finite R0/Ls >= 0 and Lp/K/Rp > 0 in SI units")
        for value in (self.resistance, *((self.lossy_coil[0],) if self.lossy_coil else ())):
            if round(value, 2) != value:
                raise ValueError("Re/R0 must already be prepared to two decimal places; VB6 rounding is not reconstructed")


@dataclass(frozen=True)
class FrontChamber:
    """Vtc in cm³ and Atc in cm²; lumped compliance or distributed cylinder."""

    volume_cm3: float
    area_cm2: float
    lumped: bool = False

    def __post_init__(self):
        if not all(isfinite(v) and v >= 0 for v in (self.volume_cm3, self.area_cm2)):
            raise ValueError("Front chamber volume and area must be nonnegative and finite")


@dataclass(frozen=True)
class HornDuct:
    """TH/TH1 cylindrical duct; its coupled path determines chamber order."""

    area_cm2: float
    length_cm: float

    def __post_init__(self):
        if not all(isfinite(v) and v >= 0 for v in (self.area_cm2, self.length_cm)):
            raise ValueError("Duct area and length must be nonnegative and finite")


FrontDuct = HornDuct


@dataclass(frozen=True)
class DistributedRearChamber:
    """TH/CH rear cylinder of area 1000*volume/depth in cm²; zero volume bypasses."""

    volume_litres: float
    depth_cm: float

    def __post_init__(self):
        if not all(isfinite(v) and v >= 0 for v in (self.volume_litres, self.depth_cm)):
            raise ValueError("Distributed rear volume and depth must be nonnegative and finite")


@dataclass(frozen=True)
class PassiveRadiator:
    """Parameters of one passive radiator; added mass is per radiator, in grams."""

    area_cm2: float
    moving_mass_g: float
    compliance: float
    mechanical_resistance: float
    added_mass_g: float = 0
    count: int = 1

    def __post_init__(self):
        if not all(isfinite(v) and v > 0 for v in (self.area_cm2, self.moving_mass_g, self.compliance)):
            raise ValueError('Passive radiator area, mass and compliance must be positive and finite')
        if not all(isfinite(v) and v >= 0 for v in (self.mechanical_resistance, self.added_mass_g)):
            raise ValueError('Passive radiator resistance and added mass must be nonnegative and finite')
        if not isinstance(self.count, int) or isinstance(self.count, bool) or self.count < 1:
            raise ValueError('Passive radiator count must be a positive integer')

    def impedance(self, frequency_hz, space_factor=2, sound_speed_cm_s=34400, density_g_cm3=.001205):
        return passive_radiator_load(frequency_hz, self.area_cm2, self.moving_mass_g,
            self.compliance, self.mechanical_resistance, self.added_mass_g, self.count,
            space_factor, sound_speed_cm_s, density_g_cm3)


@dataclass(frozen=True)
class RearChamber:
    """Sealed or vented chamber; positive depth selects a distributed cylinder.

    A missing port area selects a sealed chamber. Leakage resistance uses the
    native acoustic units g/(cm^4*s); zero disables leakage. End correction is
    an explicit added length, not an inferred UI default.
    """

    volume_litres: float
    port_area_cm2: float | None = None
    port_length_cm: float = 0
    port_added_length_cm: float = 0
    leakage_resistance: float = 0
    depth_cm: float = 0
    lining_thickness_cm: float = 0
    lining_flow_resistivity_native: float = 0
    passive_radiator: PassiveRadiator | None = None
    port_extra_correction: bool = False

    def __post_init__(self):
        if not isfinite(self.volume_litres) or self.volume_litres <= 0:
            raise ValueError("Chamber volume must be positive and finite")
        if self.port_area_cm2 is not None and (
                not isfinite(self.port_area_cm2) or self.port_area_cm2 <= 0):
            raise ValueError("Port area must be positive and finite")
        for name in ("port_length_cm", "port_added_length_cm", "leakage_resistance", "depth_cm",
                     "lining_thickness_cm", "lining_flow_resistivity_native"):
            value = getattr(self, name)
            if not isfinite(value) or value < 0:
                raise ValueError(f"{name} must be nonnegative and finite")
        if self.port_area_cm2 is None and (self.port_length_cm or self.port_added_length_cm):
            raise ValueError("Port lengths require a port area")
        if not isinstance(self.port_extra_correction, bool):
            raise ValueError('Port extra correction must be a boolean')
        if self.port_extra_correction and (self.port_area_cm2 is None or self.port_added_length_cm):
            raise ValueError('Automatic extra correction requires a port and no explicit added length')
        if self.passive_radiator is not None and not isinstance(self.passive_radiator, PassiveRadiator):
            raise ValueError('passive_radiator must be a PassiveRadiator')
        if self.passive_radiator is not None and self.port_area_cm2 is not None:
            raise ValueError('Select a port or a passive radiator')
        if self.port_area_cm2 is None and self.passive_radiator is None and self.leakage_resistance:
            raise ValueError("Native sealed and lined chamber branches do not apply leakage")
        if self.lining_thickness_cm and (not self.depth_cm or self.port_area_cm2 is not None
                                         or self.passive_radiator is not None):
            raise ValueError("Lining requires a distributed sealed chamber")
        if self.lining_flow_resistivity_native and not self.lining_thickness_cm:
            raise ValueError("Lining resistivity requires lining thickness")

    def added_port_length(self, space_factor=2):
        """Selected extra length, after original R8 rounding; radiation is separate."""
        if self.port_extra_correction:
            return round_r8(port_end_corrections(self.port_area_cm2, space_factor, True)[1], 2)
        return self.port_added_length_cm

    def impedance(self, frequency_hz, space_factor=2, sound_speed_cm_s=34400,
                  density_g_cm3=.001205, *, driver_area_cm2=None):
        if self.lining_thickness_cm:
            if driver_area_cm2 is None:
                raise ValueError("Lined chamber loading requires the driver area")
            return distributed_lined_chamber_load(frequency_hz, self.volume_litres, self.depth_cm,
                self.lining_thickness_cm, driver_area_cm2, self.lining_flow_resistivity_native,
                sound_speed=sound_speed_cm_s, density=density_g_cm3)
        port = None if self.port_area_cm2 is None else cylindrical_port_load(
            frequency_hz, self.port_area_cm2, self.port_length_cm, space_factor,
            sound_speed_cm_s, density_g_cm3, self.added_port_length(space_factor))
        if self.passive_radiator is not None:
            port = self.passive_radiator.impedance(frequency_hz, space_factor, sound_speed_cm_s, density_g_cm3)
        return normal_rear_chamber_load(frequency_hz, self.volume_litres, self.depth_cm,
            port_load=port, lumped=self.depth_cm == 0, leakage_resistance=self.leakage_resistance,
            sound_speed=sound_speed_cm_s, density=density_g_cm3)


@dataclass(frozen=True)
class HornResponse:
    frequency_hz: float
    driver: DriverResponse
    horn: CompoundHornLoad | HornLoad | OffsetHornLoad | ParaflexHornLoad | RipoleHornLoad | SampledHornResponse | StubbedHornLoad | TappedHornLoad
    rear_impedance: complex  # independent rear load in native units; TH coupled load is in horn
    mouth_volume_velocity: complex  # m^3/s RMS
    mouth_pressure: complex  # Pa RMS at the mouth plane, not far-field pressure
    rear_mouth_volume_velocity: complex | None  # CH/normal port outward; OD3 signed first mouth
    rear_mouth_pressure: complex | None
    pressure: float  # selected native power-derived reference output, Pa RMS
    spl: float
    main_driver: MainDriverResponse


def _mouth_ratios(path):
    if isinstance(path, ParaflexHornLoad):
        return path.mouth_volume_velocity_ratio, path.mouth_pressure_per_driver_volume_velocity
    if isinstance(path, (OffsetHornLoad, TappedHornLoad)):
        flow, pressure = _mouth_ratios(path.mouth_path)
        return flow * path.mouth_path_flow_fraction, pressure * path.mouth_path_flow_fraction
    if isinstance(path, StubbedHornLoad):
        return path.main_volume_velocity_ratios[-1], path.main_pressure_per_driver_volume_velocity[-1]
    return path.volume_velocity_ratios[-1], path.pressure_per_throat_volume_velocity[-1]


def calculate_horn(frequency_hz: float, segments, driver: DriverParameters,
                   rear_chamber: RearChamber | DistributedRearChamber | None = None, *, voltage: float = 2.83,
                   source_resistance: float = 0, space_factor: float = 2,
                   sound_speed_cm_s: float = 34400, density_g_cm3: float = .001205,
                   infinite: bool = False, topology: str = "normal",
                   stub: NativeHornSegment | None = None,
                   stub_neck: NativeHornSegment | None = None,
                   front_chamber: FrontChamber | None = None,
                   front_neck: NativeHornSegment | None = None,
                   front_duct: HornDuct | None = None,
                   front_expansion: NativeHornSegment | None = None,
                   rear_duct: HornDuct | None = None,
                   fillings=None,
                   loop_segments=None,
                   radiation: str = "front", spacing_cm: float = 0,
                   filter_response: complex = 1+0j,
                   series_count: int = 1, parallel_count: int = 1,
                   drive_mode: str = "voltage", drive_limits: DriveLimits | None = None,
                   passive_branches=None, le_cleach_components=None,
                   temperature_c: float | None = None) -> HornResponse:
    """Calculate supported horn loads, mouth states and electromechanics.

    Use a comprehension for a frequency sweep. driver.spl is the native
    power-derived reference SPL; mouth_pressure is a different, complex local
    quantity. radiation selects front/rear/combined output for supported paths. space_factor
    is Hornresp's numeric radiation factor, not a solid angle in steradians.
    topology selects normal, OD..OD3, TH/TH1, SH1..SH4, CH/CH1..CH3 or PH1..PH4. Stubbed horns
    require a separate stub segment. Tapped horns accept distributed front/rear
    chambers and front/rear ducts; their coupled load sum drives the mechanical system.
    SH accepts an optional stub_neck in the original junction-to-stub orientation.
    CH supports front/rear chambers and a front neck; both chambers share one
    lumped/distributed selector. OD3 supports front/rear/combined radiation.
    Normal horns with a vented RearChamber also support rear/combined output.
    OD3 front is its second mouth; rear is the already signed first mouth.
    PH requires three loop_segments and four main segments, without chambers;
    its reported front power is derived at the native mouth/reference plane.
    filter_response is the active/EQ complex voltage transfer. Alternatively,
    passive_branches or le_cleach_components supplies the loaded passive network.
    Additional series/parallel counts follow already prepared driver parameters;
    reference SPL and mouth states describe one effective radiator, not an array.
    voltage holds the native drive level: V RMS, m/s RMS for velocity mode, or
    m/s² RMS for acceleration mode. drive_limits selects maximum output first.
    fillings supplies one HornFilling or None per finite normal analytic segment.
    Native main front reference power includes filling absorption; transmitted
    mouth power is Re(mouth_pressure * conj(mouth_volume_velocity)).
    """
    if not isfinite(voltage):
        raise ValueError("Drive voltage must be finite")
    if drive_mode not in ("voltage", "velocity", "acceleration"):
        raise ValueError("Drive mode must be voltage, velocity or acceleration")
    if drive_mode != "voltage" and voltage < 0:
        raise ValueError("Forced motion magnitude must be nonnegative")
    if any(not isinstance(n, int) or isinstance(n, bool) or n < 1 for n in (series_count, parallel_count)):
        raise ValueError("Series and parallel counts must be positive integers")
    if drive_limits is not None and not isinstance(drive_limits, DriveLimits):
        raise ValueError("Maximum output requires DriveLimits")
    if passive_branches is not None:
        passive_branches = tuple(tuple(branch) for branch in passive_branches)
        if len(passive_branches) != 4 or any(
                len(branch) != 4 or branch[0] not in ("S", "P") or
                any(not isfinite(v) or v < 0 for v in branch[1:]) for branch in passive_branches):
            raise ValueError("Passive ladder requires four S/P branches with finite nonnegative R/C/L")
    if le_cleach_components is not None:
        le_cleach_components = tuple(le_cleach_components)
        if len(le_cleach_components) != 12 or any(not isfinite(v) or v < 0 for v in le_cleach_components):
            raise ValueError("Le Cleac'h filter requires twelve finite nonnegative components")
    filter_response = complex(filter_response)
    if not isfinite(filter_response.real) or not isfinite(filter_response.imag):
        raise ValueError("Filter voltage transfer must be finite")
    if not isfinite(source_resistance) or source_resistance < 0:
        raise ValueError("Source resistance must be nonnegative and finite")
    if not all(isfinite(value) and value > 0 for value in (frequency_hz, space_factor, sound_speed_cm_s, density_g_cm3)):
        raise ValueError("Frequency, radiation factor, sound speed and density must be positive and finite")
    if isinstance(segments, ProfileHorn) and (topology != "normal" or infinite):
        raise ValueError("ProfileHorn sampling is integrated only for finite normal horns")
    if fillings is not None and (topology != "normal" or infinite or isinstance(segments, ProfileHorn)):
        raise ValueError("Filling is integrated only for finite normal analytic horns")
    if topology not in ("normal", "OD", "OD1", "OD2", "OD3", "TH", "TH1", "SH1", "SH2", "SH3", "SH4",
                         "CH", "CH1", "CH2", "CH3", "PH1", "PH2", "PH3", "PH4"):
        raise ValueError(f"Unreconstructed calculator topology: {topology}")
    is_compound = topology in ("CH", "CH1", "CH2", "CH3")
    is_ripole = topology == "OD3"
    is_paraflex = topology in ("PH1", "PH2", "PH3", "PH4")
    is_tapped = topology in ("TH", "TH1")
    resistance, lossy_coil = driver.resistance, driver.lossy_coil
    if temperature_c is not None:
        if isinstance(temperature_c, bool) or not isfinite(temperature_c):
            raise ValueError('Temperature must be finite Celsius')
        if (topology != 'normal' or drive_mode != 'voltage' or drive_limits is not None
                or filter_response != 1 or passive_branches is not None or le_cleach_components is not None):
            raise ValueError('Thermal binding requires a normal horn with voltage drive and filters/limits disabled')
        temperature_c = prepare_temperature_c(temperature_c)
        if lossy_coil is None:
            resistance = round_r8(thermal_driver_resistance(resistance, temperature_c), 2)
            if resistance <= 0:
                raise ValueError('Prepared thermal resistance must be positive')
        else:
            r0 = round_r8(thermal_driver_resistance(lossy_coil[0], temperature_c), 2)
            if r0 < 0:
                raise ValueError('Prepared thermal R0 must be nonnegative')
            lossy_coil = (r0, *lossy_coil[1:])
    if topology != 'normal' and isinstance(rear_chamber, RearChamber) and (
            rear_chamber.lining_thickness_cm or rear_chamber.passive_radiator is not None):
        raise ValueError("Lined rear chambers and passive radiators are integrated only for normal horns")
    if not (is_tapped or is_compound) and isinstance(rear_chamber, DistributedRearChamber):
        raise ValueError("Distributed rear chambers are integrated only for TH/CH")
    if not is_tapped and (front_duct is not None or rear_duct is not None):
        raise ValueError("Ducts are integrated only for TH/TH1")
    if front_expansion is not None and not is_tapped:
        raise ValueError('Front expansion is integrated only for TH/TH1')
    if front_neck is not None and not is_compound:
        raise ValueError("A front neck is integrated only for CH modes")
    if is_paraflex != (loop_segments is not None):
        raise ValueError("Three loop segments are required only for PH1..PH4")
    has_rear_mouth = is_compound or is_ripole
    is_vented = (topology == "normal" and isinstance(rear_chamber, RearChamber)
                 and rear_chamber.port_area_cm2 is not None)
    is_passive = (topology == 'normal' and isinstance(rear_chamber, RearChamber)
                  and rear_chamber.passive_radiator is not None)
    if radiation not in ("front", "rear", "combined"):
        raise ValueError("Radiation output must be front, rear or combined")
    if not (has_rear_mouth or is_vented or is_passive) and radiation != "front":
        raise ValueError("Rear/combined output requires CH, OD3 or a normal port/passive radiator")
    if not isfinite(spacing_cm) or spacing_cm < 0:
        raise ValueError("Radiator spacing must be nonnegative and finite")
    if spacing_cm and radiation != "combined":
        raise ValueError("Radiator spacing applies only to combined output")
    is_stubbed = topology in ("SH1", "SH2", "SH3", "SH4")
    if is_stubbed != (stub is not None):
        raise ValueError("A stub segment is required only for SH1..SH4")
    if stub_neck is not None and not is_stubbed:
        raise ValueError("A stub neck is integrated only for SH1..SH4")
    if topology != "normal":
        if infinite and not is_paraflex:
            raise ValueError("Infinite continuation is integrated only for normal and PH horns")
        if is_paraflex:
            if rear_chamber is not None or front_chamber is not None:
                raise ValueError("Additional PH chambers are not integrated")
            horn = paraflex_horn_load(segments, loop_segments, frequency_hz, topology,
                                      space_factor, sound_speed_cm_s, density_g_cm3, infinite=infinite)
        elif has_rear_mouth:
            if is_ripole:
                if rear_chamber is not None or front_chamber is not None:
                    raise ValueError("Additional OD3 chambers are not integrated")
                horn = ripole_horn_load(segments, frequency_hz, space_factor,
                                        sound_speed_cm_s, density_g_cm3)
            else:
                if isinstance(rear_chamber, RearChamber) and (
                        rear_chamber.port_area_cm2 is not None or rear_chamber.leakage_resistance):
                    raise ValueError("Compound rear chambers do not accept a separate port or leakage")
                horn = compound_horn_load(segments, frequency_hz, topology, space_factor,
                    sound_speed_cm_s, density_g_cm3,
                    front_chamber_volume_cm3=front_chamber.volume_cm3 if front_chamber else 0,
                    front_chamber_area_cm2=front_chamber.area_cm2 if front_chamber else 0,
                    front_chamber_lumped=front_chamber.lumped if front_chamber else False,
                    front_neck=front_neck,
                    rear_chamber_volume_litres=rear_chamber.volume_litres if rear_chamber else 0,
                    rear_chamber_depth_cm=rear_chamber.depth_cm if rear_chamber else 0,
                    rear_chamber_lumped=isinstance(rear_chamber, RearChamber) and rear_chamber.depth_cm == 0)
        elif is_stubbed:
            horn = stubbed_horn_load(segments, stub, int(topology[-1]) - 1, frequency_hz,
                                     space_factor, sound_speed_cm_s, density_g_cm3, stub_neck=stub_neck)
        elif is_tapped:
            if rear_chamber is not None and not isinstance(rear_chamber, DistributedRearChamber):
                raise ValueError("Tapped horns require DistributedRearChamber, not a lumped rear chamber")
            if front_chamber is not None and front_chamber.lumped:
                raise ValueError("Tapped horns require a distributed front chamber")
            horn = tapped_horn_load(segments, frequency_hz, topology, space_factor,
                                    sound_speed_cm_s, density_g_cm3,
                                    front_chamber_volume_cm3=front_chamber.volume_cm3 if front_chamber else 0,
                                    front_chamber_area_cm2=front_chamber.area_cm2 if front_chamber else 0,
                                    front_duct_area_cm2=front_duct.area_cm2 if front_duct else 0,
                                    front_duct_length_cm=front_duct.length_cm if front_duct else 0,
                                    rear_chamber_volume_litres=rear_chamber.volume_litres if rear_chamber else 0,
                                    rear_chamber_depth_cm=rear_chamber.depth_cm if rear_chamber else 0,
                                    rear_duct_area_cm2=rear_duct.area_cm2 if rear_duct else 0,
                                    rear_duct_length_cm=rear_duct.length_cm if rear_duct else 0,
                                    front_expansion=front_expansion)
        else:
            entry_index = {"OD": 1, "OD1": 2, "OD2": 3}[topology]
            horn = offset_horn_load(segments, entry_index, frequency_hz, space_factor,
                                    sound_speed_cm_s, density_g_cm3)
        if is_ripole:
            front_load = horn.second_face_load
            mouth_flow_ratio = horn.second_mouth_volume_velocity_ratio
            mouth_pressure_ratio = horn.second_mouth_pressure_per_driver_volume_velocity
            rear_flow_ratio = horn.first_mouth_volume_velocity_ratio
            rear_pressure_ratio = horn.first_mouth_pressure_per_driver_volume_velocity
        elif is_compound:
            front_load = horn.front_impedance
            mouth_flow_ratio, mouth_pressure_ratio = _mouth_ratios(horn.front_path)
            rear_flow_ratio, rear_pressure_ratio = _mouth_ratios(horn.rear_path)
            mouth_flow_ratio *= horn.front_path_flow_fraction
            mouth_pressure_ratio *= horn.front_path_flow_fraction
            rear_flow_ratio *= horn.rear_path_flow_fraction
            rear_pressure_ratio *= horn.rear_path_flow_fraction
        else:
            front_load = horn.driver_impedance
            mouth_flow_ratio, mouth_pressure_ratio = _mouth_ratios(horn)
    else:
        if isinstance(segments, ProfileHorn):
            samples = acoustic_profile_samples(segments.profile, segments.throat_area_cm2,
                                                segments.mouth_area_cm2, segments.length_cm,
                                                parameter=segments.parameter, cutoff_hz=segments.cutoff_hz,
                                                sound_speed=sound_speed_cm_s, radiation_angle=space_factor,
                                                curved_wavefront=segments.curved_wavefront)
            horn = sampled_horn_response(samples["areas"], samples["lengths"][1:],
                                         samples["forward_areas"], samples["forward_lengths"][1:],
                                         frequency_hz, segments.throat_area_cm2, sound_speed_cm_s, density_g_cm3)
        else:
            horn = horn_load(segments, frequency_hz, space_factor, sound_speed_cm_s,
                             density_g_cm3, infinite=infinite, fillings=fillings)
        front_load = horn.throat_impedance
        mouth_flow_ratio, mouth_pressure_ratio = _mouth_ratios(horn)
    if (not (is_tapped or is_compound) and front_chamber is not None
            and front_chamber.volume_cm3 * front_chamber.area_cm2 != 0):
        throat_load = front_load
        front_load = front_chamber_load(frequency_hz, throat_load, front_chamber.volume_cm3,
                                        front_chamber.area_cm2, front_chamber.lumped,
                                        sound_speed_cm_s, density_g_cm3)
        if front_chamber.lumped:
            chamber_flow_ratio = front_load / throat_load
        else:
            matrix = cylindrical_transfer(front_chamber.area_cm2,
                                           front_chamber.volume_cm3 / front_chamber.area_cm2,
                                           2 * pi * frequency_hz / sound_speed_cm_s,
                                           density_g_cm3 * sound_speed_cm_s)
            chamber_flow_ratio, _ = propagate_pair(matrix, 1+0j, front_load)
        mouth_flow_ratio *= chamber_flow_ratio
        mouth_pressure_ratio *= chamber_flow_ratio
    rear = (horn.first_face_load if is_ripole else horn.rear_impedance if is_compound else 0j if is_tapped or rear_chamber is None else
            rear_chamber.impedance(frequency_hz, space_factor, sound_speed_cm_s, density_g_cm3,
                                   driver_area_cm2=driver.area_cm2))
    rear_radiation_fraction = 1
    if is_passive:
        passive = rear_chamber.passive_radiator
        radiation_load = piston_radiation_impedance(passive.area_cm2*passive.count, space_factor,
            2*pi*frequency_hz/sound_speed_cm_s, sound_speed_cm_s, density_g_cm3)
        rear_radiation_fraction = radiation_load.real / passive.impedance(
            frequency_hz, space_factor, sound_speed_cm_s, density_g_cm3).real
    main = main_driver_network(frequency_hz, driver.area_cm2, driver.moving_mass_g,
                                driver.compliance, resistance, driver.force_factor,
                                driver.mechanical_resistance, driver.inductance_mh,
                                front_load, rear, voltage, source_resistance,
                                series_count=series_count, parallel_count=parallel_count,
                                filter_response=filter_response,
                                drive_mode=drive_mode, drive_limits=drive_limits,
                                passive_branches=passive_branches, le_cleach_components=le_cleach_components,
                                bl_multiplier=lossy_inductance_factor(driver.resistance, driver.inductance_mh,
                                                                     driver.lossy_inductance),
                                loss_compliance=driver.loss_compliance, lossy_coil=lossy_coil,
                                rear_radiation_fraction=rear_radiation_fraction,
                                leakage_resistance=rear_chamber.leakage_resistance if isinstance(rear_chamber, RearChamber) else 0)
    front_power = main.front_acoustic_power
    if is_paraflex:
        reference = horn.mouth_path.throat_impedance if infinite else horn.mouth_path.mouth_radiation_impedance
        front_power = reference.real * abs(main.volume_velocity * mouth_flow_ratio)**2 * 1e5
    pressure = sqrt(density_g_cm3 * 1000 * sound_speed_cm_s / 100 * front_power / (pi * space_factor))
    front_spl = 20 * log10(pressure / .00002) if pressure > 0 else -990
    if front_spl < -200:
        front_spl = -990
    result = DriverResponse(main.mechanical_impedance, main.input_electrical_impedance,
                            main.system_current, main.velocity, main.volume_velocity,
                            main.velocity / (1j * 2 * pi * frequency_hz),
                            front_power, pressure, front_spl)
    mouth_driver_flow = result.volume_velocity
    if is_ripole:
        # OD3 stores mouth states before its later count/forced/limit/passive branch.
        early = main_driver_network(frequency_hz, driver.area_cm2, driver.moving_mass_g,
            driver.compliance, driver.resistance, driver.force_factor,
            driver.mechanical_resistance, driver.inductance_mh, front_load, rear,
            voltage, source_resistance, filter_response=filter_response,
            bl_multiplier=lossy_inductance_factor(driver.resistance, driver.inductance_mh,
                                                 driver.lossy_inductance),
            loss_compliance=driver.loss_compliance, lossy_coil=driver.lossy_coil)
        mouth_driver_flow = early.volume_velocity
    mouth_flow = mouth_driver_flow * mouth_flow_ratio
    mouth_pressure = mouth_driver_flow * mouth_pressure_ratio * 1e5
    rear_flow = mouth_driver_flow * rear_flow_ratio if has_rear_mouth else None
    rear_pressure = mouth_driver_flow * rear_pressure_ratio * 1e5 if has_rear_mouth else None
    if is_vented:
        rear_flow, rear_pressure = vented_rear_output(
            frequency_hz, result.volume_velocity, rear, rear_chamber.volume_litres,
            rear_chamber.port_area_cm2, rear_chamber.port_length_cm,
            rear_chamber.added_port_length(space_factor), depth_cm=rear_chamber.depth_cm,
            lumped=rear_chamber.depth_cm == 0, leakage_resistance=rear_chamber.leakage_resistance,
            sound_speed=sound_speed_cm_s, density=density_g_cm3)
    elif is_passive:
        rear_flow, rear_pressure = rear_chamber_output(frequency_hz, result.volume_velocity, rear,
            rear_chamber.volume_litres, rear_chamber.depth_cm, rear_chamber.depth_cm == 0,
            rear_chamber.leakage_resistance, sound_speed_cm_s, density_g_cm3)
    pressure = result.pressure
    if radiation != "front":
        rear_power = main.rear_acoustic_power
        if radiation == "rear":
            pressure = sqrt(density_g_cm3 * 1000 * sound_speed_cm_s / 100 * rear_power / (pi * space_factor))
        elif is_ripole:
            pressure = ripole_radiation_pressure(frequency_hz, rear_power, result.front_acoustic_power,
                                                 rear_flow, mouth_flow, space_factor, spacing_cm,
                                                 sound_speed_cm_s, density_g_cm3)
        else:
            pressure = combined_radiation_pressure(frequency_hz, result.front_acoustic_power, rear_power,
                                                    mouth_flow, rear_flow, space_factor, spacing_cm,
                                                    sound_speed_cm_s, density_g_cm3)
    spl = 20 * log10(pressure / .00002) if pressure > 0 else -990
    if spl < -200:
        spl = -990
    return HornResponse(frequency_hz, result, horn, rear, mouth_flow, mouth_pressure,
                        rear_flow, rear_pressure, pressure, spl, main)


@dataclass(frozen=True)
class HornSweep:
    """Native grid including guards; unwrapped phase spans indices -8..533."""

    responses: tuple[HornResponse, ...]  # native indices -10..534
    phase_degrees: tuple[float, ...]
    reference_phase_radians: tuple[float, ...]
    group_delay_ms: tuple[float, ...]
    reference_group_delay_ms: tuple[float, ...]
    unwrapped_phase_degrees: tuple[float, ...]
    extrapolated_phase_radians: tuple[float, ...] | None = None  # native -10..533
    excess_phase: ExcessPhase | None = None


def calculate_sweep(segments, driver: DriverParameters,
                    rear_chamber: RearChamber | DistributedRearChamber | None = None,
                    *, frequency_scale: float = 10, phase_processing: str | None = None,
                    **options) -> HornSweep:
    """Connect the native grid, front/combined phase and group-delay arithmetic.

    Phase uses the recovered drive reference and actual loaded filter response.
    Ordinary rear-only phase negates outward Q; OD3 retains signed first-mouth Q.
    phase_processing selects the native extrapolated/excess phase and time offset;
    degenerate native SPL windows are rejected when that processing is requested.
    """
    if phase_processing not in (None, 'ordinary', 'alternate'):
        raise ValueError('Phase processing must be None, ordinary or alternate')
    radiation = options.get('radiation', 'front')
    is_ripole = options.get('topology') == 'OD3'
    if not isinstance(segments, ProfileHorn):
        segments = tuple(segments)
    for name in ('fillings', 'loop_segments', 'le_cleach_components'):
        if options.get(name) is not None:
            options[name] = tuple(options[name])
    if options.get('passive_branches') is not None:
        options['passive_branches'] = tuple(tuple(branch) for branch in options['passive_branches'])
    frequencies = frequency_grid(frequency_scale)

    def response_at(frequency):
        return calculate_horn(frequency, segments, driver, rear_chamber, **options)

    def phase(response):
        flow = response.mouth_volume_velocity
        if radiation == 'rear':
            flow = response.rear_mouth_volume_velocity * (1 if is_ripole else -1)
        elif radiation == 'combined':
            flow += response.rear_mouth_volume_velocity if is_ripole else -response.rear_mouth_volume_velocity
        return phase_outputs(flow, response.main_driver.drive_reference,
            zero_phase_reference=complex_phase(response.main_driver.filter_response) if radiation == 'combined' else None)

    responses = tuple(response_at(f) for f in frequencies)
    phases, references = zip(*(phase(response) for response in responses))
    delays, reference_delays = zip(*(group_delay(f, lambda at: phase(response_at(at)), frequency_scale)
                                    for f in frequencies))
    extrapolated = processed = None
    if phase_processing is not None:
        alternate = phase_processing == 'alternate'
        extrapolated = extrapolated_phase(frequencies[:-1], phases[:-1], alternate)
        processed = excess_phase(frequencies[:-1], phases[:-1],
                                 tuple(response.spl for response in responses[:-1]), alternate)
    return HornSweep(responses, phases, references, clean_group_delay(delays), reference_delays,
                     unwrap_phase(phases[:-1]), extrapolated, processed)
