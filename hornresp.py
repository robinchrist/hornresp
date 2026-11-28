"""Callable Hornresp reconstruction: horn loading and electromechanics.

The component equations are traced to the supplied 60.60 executable. This is
the supported numeric network paths, not the complete topology/UI dispatcher.
"""
from cmath import rect
from dataclasses import dataclass, replace
from math import cos, isfinite, log10, pi, sin, sqrt

from hornresp_multiple_entry import (EntryDriver, EntryNetworkResponse, MultipleEntryChart, MultipleEntryFilter, MultipleEntryMemory,
                                     MultipleEntryPoint, MultipleEntryRecords, MultipleEntryWizard, solve_entry_network)
from hornresp_multiple_entry_view import plot_multiple_entry, plot_multiple_entry_schematic
from hornresp_loudspeaker_controls import WizardChamberControls, WizardDriverControls, WizardPortControl
from hornresp_loudspeaker_session import LoudspeakerWizardChart, LoudspeakerWizardSession, plot_loudspeaker_wizard
from hornresp_wizard_baffle import WizardBafflePressure, calculate_wizard_baffle_pressure
from hornresp_loudspeaker_boxplan import BoxplanWizardImport, import_boxplan_wizard
from hornresp_loudspeaker_wizard import (DualOffsetAcousticResponse, DualOffsetDriveLimits, DualOffsetTLChart, DualOffsetTLResponse, DualOffsetTLWizard,
                                         LoudspeakerWizard, UFrameCardioid, u_frame_cardioid, WizardRecordUpdate, WizardFilterOverlay,
                                         export_loudspeaker_wizard_chart, wizard_filter_available, loudspeaker_wizard_filter_overlay,
                                         calculate_dual_offset_tl, calculate_dual_offset_tl_sweep,
                                         calculate_dual_offset_tl_chart, loudspeaker_wizard_calculator_inputs, solve_dual_offset_acoustics)
from hornresp_derived import DerivedChart, Loudness, PowerReport, loudness, loudness_chart, plot_derived_chart, power_chart, power_report
from hornresp_power_sample import (MaximumOutputSample, PowerSampleReport, SecondHarmonicDistortion, calculate_power_sample,
                                 power_sample_report, second_harmonic_distortion)
from hornresp_chart_export import export_chart_data, export_directivity_index, export_displacement_chart
from hornresp_chart_sample import ChartSample, calculate_chart_sample, response_phase
from hornresp_room_gain import RoomGainChart, RoomGainProfile, room_gain_chart
from hornresp_dat import CURRENT_DAT_LAYOUT, DAT_LAYOUTS, DatDatabase, DatLayout, DatRecord
from hornresp_record_exchange import (
    HornrespRecord, LegacyHornrespRecord, default_exchange_record, export_record_exchange,
    load_record_exchange, parse_record_exchange, record_exchange_from_dat, record_exchange_to_dat,
    save_record_exchange, upgrade_legacy_record,
)
from hornresp_record_calculator import RecordCalculatorInputs, prepare_record_calculator
from hornresp_stations import AcousticStation, DiaphragmReport, ThroatImpedance, mechanical_chart, plot_port_velocity_chart
from hornresp_driver_front_volume import DriverFrontVolume, driver_front_volume
from hornresp_geometry_tools import (DipolePath, HornProfileRow, HornSchematic, HornSchematicPanel, HornSystemVolume, HornWireframe, RectangularPortTube,
                                     ThroatAdaptor, acoustic_path_length, design_throat_adaptor,
                                     design_tube_length, dipole_path_length, exact_le_cleach_profile, offset_path_length,
                                     horn_wireframe, plot_horn_panel, plot_horn_schematic, plot_horn_wireframe, rectangular_port_tube, schematic_profile, schematic_system_volume,
                                     tube_tuning_frequency)
from hornresp_wavefront import WavefrontDesign, WavefrontFrame, WavefrontSimulation, WavefrontSource
from hornresp_wavefront_view import (WAVEFRONT_PRESET_NAMES, plot_wavefront, wavefront_from_horn,
                                     wavefront_piston_in_baffle, wavefront_preset)
from hornresp_charts import (plot_curve, plot_delay, plot_hypex_approximation, plot_impulse,
                             plot_pattern, plot_polar_map, plot_spectrogram)
from hornresp_chambers import (
    cylindrical_port_load, front_chamber_load, normal_rear_chamber_load, distributed_lined_chamber_load,
    passive_radiator_load, port_end_corrections, rear_chamber_output, vented_rear_output,
)
from hornresp_drivers import (
    DriveLimits, DriverResponse, MainDriverResponse, combined_radiation_pressure,
    lossy_inductance_factor, main_driver_network, scale_driver_parameters, thermal_driver_resistance,
)
from hornresp_segments import cylindrical_transfer, propagate_pair, transform_impedance
from hornresp_profile_losses import acoustic_profile_samples
from hornresp_phase import delay_chart, clean_group_delay, frequency_grid, group_delay, phase_outputs, unwrap_phase
from hornresp_directivity import directivity_grid, horn_directivity, piston_output
from hornresp_polar import AngularSource, DirectivityCharts, DirectivityCurve, PolarMap, PolarPattern, beam_width
from hornresp_time_domain import ImpulseResponse, ImpulseSpectrogram, impulse_response, impulse_spectrogram, impulse_wav
from hornresp_direct_radiators import (
    DirectRadiator, DirectRadiatorLoad, _direct_radiator_angular_source, direct_radiator_directivity, direct_radiator_load,
)
from hornresp_design import (
    AlignmentFactors, BassReflexDesign, ClosedBoxDesign, bass_reflex_alignment,
    design_bass_reflex, design_closed_box, design_driver_parameters,
    find_reflex_port_tuning, hypex_area_at, prepare_reflex_leakage,
)
from hornresp_tl_design import TransmissionLineDesign, TransmissionLineDesignError, design_transmission_line
from hornresp_hypex_approximator import HypexApproximation, approximate_hypex
from hornresp_hypex_design import HypexDesign, design_hypex_from_specifications, design_hypex_with_driver
from hornresp_enclosures import (
    EnclosureChamber, EnclosurePort, EnclosureLoad, EnclosureRadiator, enclosure_load,
    bandpass_driver_network, bandpass_lossy_inductance_display, bandpass_lossy_inductance_factor,
)
from hornresp_filter_settings import ActiveFilter, Crossover, EqualizerBand, LinkwitzTransform
from hornresp_math import complex_phase
from hornresp_radiation import piston_radiation_impedance
from hornresp_driver_conversion import (
    electromechanical_to_thiele_small_numeric, thiele_small_to_electromechanical_numeric,
    electromechanical_to_thiele_small, thiele_small_to_electromechanical,
)
from hornresp_rounding import prepare_temperature_c, round_r8
from hornresp_resize import RESIZE_FIELDS, ResizeResult, resize_parameters, resize_parameters_numeric
from hornresp_special_offset import (
    SpecialOffset, SpecialOffsetClassification, SpecialOffsetControls, SpecialOffsetLoad, SpecialOffsetOutput, SpecialOffsetPort,
    classify_special_offset_controls, prepare_special_offset_selection, special_offset_load, special_offset_output,
)
from hornresp_special_offset_coupled import SpecialOffsetCoupled, special_offset_coupled_load
from hornresp_phase_processing import ExcessPhase, excess_phase, extrapolated_phase
from hornresp_phase_charts import PhaseChart, phase_chart, plot_phase
from hornresp_topologies import (
    CompoundHornLoad, HornFilling, HornLoad, NativeHornSegment, OffsetHornLoad, ParaflexHornLoad, RipoleHornLoad, SampledHornResponse,
    StubbedHornLoad, TappedHornLoad, compound_horn_load, horn_load, offset_horn_load,
    paraflex_horn_load, ripole_horn_load, ripole_radiation_pressure,
    sampled_horn_load, sampled_horn_response, segment_transfer, stubbed_horn_load, tapped_horn_load,
)


@dataclass(frozen=True)
class ProfileHorn:
    """One finite horn using the original acoustic sampler, not drawing points.

    Supports Bes/Exp/Hyp/Obl/Rad/Sph/Tra/Lec. parameter has the native profile's
    meaning; cutoff is required for Obl/Sph/Tra/Lec. For straight-wavefront
    Exp/Hyp, use NativeHornSegment instead of the bypassed native sampler.
    A zero Lec mouth area selects mouth_tangent_angle. A zero Sph mouth area
    uses the radius computed from the entered length, throat, cutoff and T.
    """

    profile: str
    throat_area_cm2: float
    mouth_area_cm2: float
    length_cm: float
    parameter: float | None = None
    cutoff_hz: float | None = None
    curved_wavefront: bool = True
    mouth_tangent_angle: float = 90


@dataclass(frozen=True)
class DriverParameters:
    """One effective driver; Mmd excludes air mass, Cms uses m/N.

    Re and advanced-coil R0 must already be prepared to two decimal places,
    matching the main solver's post-rounding numeric boundary.
    effective_driver_counts records the four Nd stages already absorbed into
    these parameters, in fixed-area series/parallel then area series/parallel order.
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
    effective_driver_counts: tuple[int, int, int, int] = (1, 1, 1, 1)

    def __post_init__(self):
        counts = tuple(self.effective_driver_counts)
        if len(counts) != 4 or any(type(n) is not int or n < 1 for n in counts):
            raise ValueError("Effective driver counts must be four positive integers")
        object.__setattr__(self, "effective_driver_counts", counts)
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
class EnclosureSelection:
    """Prepared distributed enclosure geometry; numbering follows its native model."""
    mode: str
    chambers: tuple[EnclosureChamber, ...]
    ports: tuple[EnclosurePort, ...] = ()
    passive_radiator: PassiveRadiator | None = None
    passive_port_index: int | None = None
    augmented_area_cm2: float | None = None
    spacing_group: int = 1

    def __post_init__(self):
        object.__setattr__(self, 'chambers', tuple(self.chambers))
        object.__setattr__(self, 'ports', tuple(self.ports))
        if any(not isinstance(c, EnclosureChamber) for c in self.chambers) or any(not isinstance(p, EnclosurePort) for p in self.ports):
            raise ValueError('Require EnclosureChamber and EnclosurePort geometry')
        if not isinstance(self.spacing_group, int) or isinstance(self.spacing_group, bool) or self.spacing_group not in (1,2,3) or (self.mode != 'ABC' and self.spacing_group != 1):
            raise ValueError('Spacing groups 1..3 apply only to ABC')
        if self.passive_radiator is not None and not isinstance(self.passive_radiator, PassiveRadiator):
            raise ValueError('Require a PassiveRadiator value')


@dataclass(frozen=True)
class RearAirLoad:
    """Native exposed rear diaphragm: piston air load at the effective Sd."""

    def impedance(self, frequency_hz, space_factor=2, sound_speed_cm_s=34400,
                  density_g_cm3=.001205, *, driver_area_cm2):
        return piston_radiation_impedance(driver_area_cm2, space_factor,
            2*pi*frequency_hz/sound_speed_cm_s, sound_speed_cm_s, density_g_cm3)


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

    @classmethod
    def from_design(cls, design, *, distributed=False, space_factor=2,
                    sound_speed_cm_s=34400, density_g_cm3=.001205):
        """Bind recovered box dimensions and native Ql/port preparation.

        Use the same air/space constants for design and subsequent calculation.
        distributed selects the original lumped/distributed chamber preparation.
        """
        if not isinstance(distributed, bool):
            raise ValueError('Distributed selection must be boolean')
        if isinstance(design, ClosedBoxDesign):
            return cls(design.volume_litres, depth_cm=design.depth_cm if distributed else 0)
        if not isinstance(design, BassReflexDesign):
            raise ValueError('Require a recovered closed-box or bass-reflex design')
        leakage = prepare_reflex_leakage(design.volume_litres, design.port_area_cm2,
            design.port_length_cm, design.leakage_q,
            enclosure_depth_cm=design.depth_cm if distributed else None,
            space_factor=space_factor, sound_speed_cm_s=sound_speed_cm_s, density_g_cm3=density_g_cm3)
        return cls(design.volume_litres, design.port_area_cm2, design.port_length_cm,
            port_added_length_cm=leakage.extra_length_cm,
            leakage_resistance=leakage.leakage_resistance,
            depth_cm=design.depth_cm if distributed else 0)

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
                  density_g_cm3=.001205, *, driver_area_cm2=None, slow_transition=False):
        if self.lining_thickness_cm:
            if driver_area_cm2 is None:
                raise ValueError("Lined chamber loading requires the driver area")
            return distributed_lined_chamber_load(frequency_hz, self.volume_litres, self.depth_cm,
                self.lining_thickness_cm, driver_area_cm2, self.lining_flow_resistivity_native,
                slow_transition=slow_transition, sound_speed=sound_speed_cm_s, density=density_g_cm3)
        port = None if self.port_area_cm2 is None else cylindrical_port_load(
            frequency_hz, self.port_area_cm2, self.port_length_cm, space_factor,
            sound_speed_cm_s, density_g_cm3, self.added_port_length(space_factor))
        if self.passive_radiator is not None:
            port = self.passive_radiator.impedance(frequency_hz, space_factor, sound_speed_cm_s, density_g_cm3)
        return normal_rear_chamber_load(frequency_hz, self.volume_litres, self.depth_cm,
            port_load=port, lumped=self.depth_cm == 0, leakage_resistance=self.leakage_resistance,
            sound_speed=sound_speed_cm_s, density=density_g_cm3)


@dataclass(frozen=True)
class _SampledHypex:
    segment: NativeHornSegment
    areas: tuple[float, ...]
    lengths: tuple[float, ...]

    def load(self, frequency, speed, density):
        # 0x10c0d20 samples the reverse load; 0x10b3460 still propagates forward with 0x10fb560.
        throat = sampled_horn_load(self.areas, self.lengths, frequency, self.segment.throat_area_cm2, speed, density)
        matrix = segment_transfer(self.segment, 2*pi*frequency/speed, speed*density)
        flow, pressure = propagate_pair(matrix, 1+0j, throat)
        return SampledHornResponse(throat, (1+0j, flow), (throat, pressure))


def hypex_calculator_inputs(design: HypexDesign, *, inductance_mh: float, distributed: bool) -> dict:
    """Bind a committed Hypex design and the retained record settings."""
    if not isinstance(design, HypexDesign):
        raise ValueError('Use a Hypex design')
    if not isinstance(distributed, bool):
        raise ValueError('Select the shared chamber model with a boolean value')
    infinite = design.space_factor == 0
    segment = NativeHornSegment('Hyp', design.throat_area_cm2, design.mouth_area_cm2, design.length_cm, design.parameter)
    geometry = (segment,)
    if not infinite and design.curved_wavefront:
        samples = acoustic_profile_samples('Hyp', design.throat_area_cm2, design.mouth_area_cm2,
            design.length_cm, parameter=design.parameter, sound_speed=design.sound_speed_cm_s,
            radiation_angle=design.space_factor)
        geometry = _SampledHypex(segment, tuple(samples['areas']), tuple(samples['lengths'][1:]))
    sd, mass, cms, re, bl, rms, le = scale_driver_parameters(design.sd_cm2, design.mmd_grams,
        design.cms_m_per_n, design.re_ohm, design.bl_tm, design.rms_ns_per_m, inductance_mh,
        *design.driver_counts)
    return dict(
        segments=geometry,
        driver=DriverParameters(sd, mass, cms, round_r8(re, 2), bl, rms, le,
                                effective_driver_counts=design.driver_counts),
        front_chamber=FrontChamber(design.front_volume_cm3, design.front_area_cm2, lumped=not distributed),
        rear_chamber=RearChamber(design.rear_volume_litres, depth_cm=design.rear_depth_cm if distributed else 0),
        infinite=infinite, space_factor=design.space_factor or 4,
        sound_speed_cm_s=design.sound_speed_cm_s, density_g_cm3=design.density_g_cm3,
    )


@dataclass(frozen=True)
class EnclosureRadiatorResponse:
    radiator: EnclosureRadiator
    volume_velocity: complex
    pressure: complex
    acoustic_power: float


@dataclass(frozen=True)
class HornResponse:
    frequency_hz: float
    driver: DriverResponse
    horn: CompoundHornLoad | DirectRadiatorLoad | EnclosureLoad | HornLoad | OffsetHornLoad | ParaflexHornLoad | RipoleHornLoad | SampledHornResponse | SpecialOffsetLoad | StubbedHornLoad | TappedHornLoad
    rear_impedance: complex  # independent rear load in native units; TH coupled load is in horn
    mouth_volume_velocity: complex  # m^3/s RMS
    mouth_pressure: complex  # Pa RMS at the mouth plane, not far-field pressure
    rear_mouth_volume_velocity: complex | None  # CH/normal port outward; OD3 signed first mouth
    rear_mouth_pressure: complex | None
    pressure: float  # selected native power-derived reference output, Pa RMS
    spl: float
    main_driver: MainDriverResponse
    directivity_correction_db: float = 0
    radiators: tuple[EnclosureRadiatorResponse, ...] = ()
    special_offset_output: SpecialOffsetOutput | None = None
    power_reference_pressure: float | None = None  # Pa before selecting the angular chart
    power_report: PowerReport | None = None
    throat_impedance: ThroatImpedance | None = None
    diaphragm: DiaphragmReport | None = None
    acoustic_stations: tuple[AcousticStation, ...] = ()
    display_stations: tuple[AcousticStation, ...] | None = None

    def station(self, name=None):
        if name is None and self.acoustic_stations:
            return self.acoustic_stations[0]
        for station in self.acoustic_stations:
            if name == station.name:
                return station
        raise ValueError(f'Acoustic station {name!r} unavailable for this output')


def _mouth_ratios(path):
    if isinstance(path, ParaflexHornLoad):
        return path.mouth_volume_velocity_ratio, path.mouth_pressure_per_driver_volume_velocity
    if isinstance(path, (OffsetHornLoad, TappedHornLoad)):
        flow, pressure = _mouth_ratios(path.mouth_path)
        return flow * path.mouth_path_flow_fraction, pressure * path.mouth_path_flow_fraction
    if isinstance(path, StubbedHornLoad):
        return path.main_volume_velocity_ratios[-1], path.main_pressure_per_driver_volume_velocity[-1]
    return path.volume_velocity_ratios[-1], path.pressure_per_throat_volume_velocity[-1]


def _throat_impedance(horn, geometry, topology, driver_area, rho_c):
    # The OD chart samples the outgoing horn at the entry, after the branch split.
    if isinstance(horn, SpecialOffsetLoad):
        index = getattr(geometry,'entry_index',1)
        load,area = horn.downstream_impedance,geometry.segments[index].throat_area_cm2
    elif isinstance(horn, EnclosureLoad):
        load,area = horn.input_impedance,driver_area
    elif isinstance(horn, DirectRadiatorLoad):
        load,area = horn.front_impedance,driver_area
    elif isinstance(horn, TappedHornLoad):
        q,p = horn.inter_entry_volume_velocity_ratios[0],horn.inter_entry_pressure_per_driver_volume_velocity[0]
        load,area = p/q if q else complex(1e99,1e99),geometry[1].throat_area_cm2
    elif isinstance(horn, RipoleHornLoad):
        load,area = horn.second_radiating_path.throat_impedance,geometry[-1].throat_area_cm2
    elif isinstance(horn, ParaflexHornLoad):
        q, p = horn.throat_flow_ratio, horn.throat_pressure_per_driver_volume_velocity
        load,area = p/q if q else complex(1e99,1e99),geometry[1].throat_area_cm2
    else:
        path = horn.front_path if isinstance(horn,CompoundHornLoad) else horn
        if isinstance(path,OffsetHornLoad):
            i = {'OD1':2,'OD2':3}.get(topology,1)
            load,area = path.mouth_path.throat_impedance,geometry[i].throat_area_cm2
        else:
            load = path.driver_impedance if isinstance(path,StubbedHornLoad) else path.throat_impedance
            section = geometry.segment if isinstance(geometry,_SampledHypex) else (
                geometry if isinstance(geometry,ProfileHorn) else geometry[0])
            area = section.throat_area_cm2
    return ThroatImpedance(load*1e5,load*area/rho_c)


def _port_stations(area, length, flow, pressure, k, rho_c, throat_area=None, matrix=None):
    """Recover the port entry from its measured exit using the inverse transfer."""
    if matrix is None:
        matrix = cylindrical_transfer(area, length, k, rho_c)
    (a,b),(c,d) = matrix
    det = a*d-b*c
    inlet_flow = (d*flow-c*pressure/1e5)/det
    inlet_pressure = (a*pressure-b*flow*1e5)/det
    return (AcousticStation('port_inlet', throat_area or area, inlet_flow, inlet_pressure),
            AcousticStation('port_outlet', area, flow, pressure))


def _outlet_stations(selection, response, radiation, k, rho_c, *, native=False):
    if radiation == 'combined':
        return ()
    coupled = isinstance(selection, SpecialOffsetCoupled)
    index = int(radiation[-1]) if radiation in ('port1','port2') else int(
        radiation == 'rear' or native and coupled)
    source = response.radiators[index]
    r = source.radiator
    flow, pressure = source.volume_velocity, source.pressure
    if isinstance(selection, EnclosureSelection):
        if (r.port_index is not None and r.port_index == selection.passive_port_index
                or selection.mode == 'APR' and r.side == 'rear'):
            return (AcousticStation('passive_radiator',r.area_cm2,flow,pressure),)
        if r.port_index is None:
            return (AcousticStation('radiator',r.area_cm2,flow,pressure),)
        port = selection.ports[r.port_index-1]
        return _port_stations(r.area_cm2,port.length_cm+port.added_length_cm,flow,pressure,k,rho_c)
    if radiation == 'front' and not (native and coupled):
        if coupled:
            segment = selection.segments[-1]
            (a,b),(c,d) = segment_transfer(segment,k,rho_c)
            det = a*d-b*c
            return (AcousticStation('throat',segment.throat_area_cm2,(d*flow-c*pressure/1e5)/det,
                                    (a*pressure-b*flow*1e5)/det),
                    AcousticStation('mouth',r.area_cm2,flow,pressure))
        return (AcousticStation('radiator',r.area_cm2,flow,pressure),)
    if isinstance(selection, SpecialOffset) and selection.passive_radiator is not None:
        return (AcousticStation('passive_radiator',r.area_cm2,flow,pressure),)
    port = selection.port
    inlet = port.throat_area_cm2 or r.area_cm2
    matrix = None
    if inlet != r.area_cm2:
        matrix = segment_transfer(NativeHornSegment(port.profile,inlet,r.area_cm2,port.length_cm),k,rho_c)
    stations = _port_stations(r.area_cm2,port.length_cm+response.horn.added_length_cm,
                              flow,pressure,k,rho_c,inlet,matrix)
    if native:
        # 0x1135b80 uses the outlet denominator for both side-port velocities.
        first, last = stations
        if coupled and radiation == 'rear':
            return (replace(first,name='throat',area_cm2=r.area_cm2,display_label='Horn 2 Throat'),
                    replace(last,name='mouth',display_label='Horn 2 Mouth'))
        return (replace(first,area_cm2=r.area_cm2,display_label='Port Inlet'),
                replace(last,display_label='Port Outlet'))
    return stations


def _horn_stations(segments, horn, topology, radiation, drive_flow, chamber_ratio, outlet,
                   rear_chamber, frequency, space, speed, density, driver_area, profile_mouth,
                   front_chamber=None, front_duct=None, front_expansion=None, front_neck=None):
    if radiation == 'combined':
        return ()
    flow, pressure = outlet
    if radiation == 'rear' and isinstance(rear_chamber, RearChamber):
        if rear_chamber.port_area_cm2:
            return _port_stations(rear_chamber.port_area_cm2, rear_chamber.port_length_cm+
                rear_chamber.added_port_length(space),flow,pressure,2*pi*frequency/speed,density*speed)
        if rear_chamber.passive_radiator:
            pr = rear_chamber.passive_radiator
            return (AcousticStation('passive_radiator',pr.area_cm2*pr.count,flow,pressure),)
    if isinstance(segments,DirectRadiator):
        path = horn.front_path if radiation == 'front' else horn.rear_path
        depth = segments.front_depth_cm if radiation == 'front' else segments.rear_depth_cm
        if depth <= .1:
            return (AcousticStation('radiator',driver_area,flow,pressure),)
        return (AcousticStation('throat',segments.area_cm2,drive_flow,drive_flow*path.throat_impedance*1e5),
                AcousticStation('mouth',segments.area_cm2,flow,pressure))
    if isinstance(segments,_SampledHypex):
        segments = (segments.segment,)
    if isinstance(segments,ProfileHorn):
        segments = (segments,)
    path = horn
    fraction = chamber_ratio
    device_exit = None
    if isinstance(horn,CompoundHornLoad):
        split = len(segments)-1 if topology in ('CH','CH1') else 2
        if radiation == 'front':
            segments,path,fraction = segments[:split],horn.front_path,horn.front_path_flow_fraction
        else:
            segments,path,fraction = segments[split:],horn.rear_path,horn.rear_path_flow_fraction
    if isinstance(path,OffsetHornLoad):
        if radiation == 'front' and front_chamber and front_chamber.volume_cm3 * front_chamber.area_cm2:
            exit_name = 'throat_port_exit' if front_neck else 'throat_chamber_exit'
            exit_area = front_neck.mouth_area_cm2 if front_neck else front_chamber.area_cm2
            chamber_flow = drive_flow*fraction
            device_exit = AcousticStation(exit_name,exit_area,chamber_flow,
                                          chamber_flow*path.driver_impedance*1e5)
        index = {'OD':1,'OD1':2,'OD2':3}.get(topology,1)
        segments = segments[index:]
        fraction *= path.mouth_path_flow_fraction
        path = path.mouth_path
    elif isinstance(path,TappedHornLoad):
        flow_ratio = path.inter_entry_volume_velocity_ratios[0]
        local_pressure = drive_flow*path.inter_entry_pressure_per_driver_volume_velocity[0]*1e5
        throat = AcousticStation('throat',segments[1].throat_area_cm2,drive_flow*flow_ratio,local_pressure)
        mouth = AcousticStation('mouth',segments[-1].mouth_area_cm2,flow,pressure)
        if front_chamber and front_chamber.volume_cm3 * front_chamber.area_cm2 != 0:
            # 0x10e4180 reports the device exit before its flow splits at S2.
            flow_ratio += path.closed_path_flow_fraction
            area = front_chamber.area_cm2
            exit_name = 'throat_chamber_exit'
            if front_duct and front_duct.area_cm2 * front_duct.length_cm != 0:
                area = front_expansion.mouth_area_cm2 if front_expansion else front_duct.area_cm2
                exit_name = 'throat_port_exit'
            return throat,mouth,AcousticStation(exit_name,area,drive_flow*flow_ratio,local_pressure)
        return throat,mouth
    elif isinstance(path,RipoleHornLoad):
        if radiation == 'front':
            segments,path,fraction = segments[-1:],horn.second_radiating_path,horn.second_radiating_flow_fraction
        else:
            # The first radiating branch runs from the driver toward entered S1.
            return (AcousticStation('throat',segments[0].mouth_area_cm2,
                        drive_flow*horn.first_radiating_flow_fraction,-drive_flow*horn.first_face_load*1e5),
                    AcousticStation('mouth',segments[0].throat_area_cm2,flow,pressure))
    elif isinstance(path,ParaflexHornLoad):
        return (AcousticStation('throat',segments[1].throat_area_cm2,drive_flow*horn.throat_flow_ratio,
                                drive_flow*horn.throat_pressure_per_driver_volume_velocity*1e5),
                AcousticStation('mouth',segments[-1].mouth_area_cm2,flow,pressure))
    if isinstance(path,StubbedHornLoad):
        flows,pressures = path.main_volume_velocity_ratios,path.main_pressure_per_driver_volume_velocity
    else:
        flows,pressures = path.volume_velocity_ratios,path.pressure_per_throat_volume_velocity
    def station(name,area,index):
        return AcousticStation(name,area,drive_flow*fraction*flows[index],drive_flow*fraction*pressures[index]*1e5)
    result = [station('throat',segments[0].throat_area_cm2,0),
              AcousticStation('mouth',profile_mouth or segments[-1].mouth_area_cm2,flow,pressure)]
    if device_exit is not None:
        result.append(device_exit)
    if len(segments)>1 and topology in ('normal','CH','CH1','CH2','CH3') and all(
            a.mouth_area_cm2 == b.throat_area_cm2 for a,b in zip(segments,segments[1:])):
        areas = (segments[0].throat_area_cm2, *(s.mouth_area_cm2 for s in segments))
        minimum = min(range(len(areas)),key=areas.__getitem__)
        result.append(station('minimum_area',areas[minimum],minimum))
        if topology == 'CH2' and radiation == 'rear':
            result.append(station('S4',areas[1],1))
    return tuple(result)


def _angular_source(segments, driver, rear, radiation, topology, infinite, counts, load,
                    drive_limits, temperature_c, front_adaptor=False):
    """Resolve the selected outlet for the directivity tools (frmMain 0x8d2bf0)."""
    if infinite or counts != 1 or drive_limits is not None or temperature_c is not None:
        raise ValueError('Directivity requires finite radiation without additional speakers, maximum output or thermal mode')
    if radiation == 'front' and front_adaptor:
        raise ValueError('Front directivity requires a single eligible horn without an active throat adaptor')

    def require_single_driver():
        if driver.effective_driver_counts != (1, 1, 1, 1):
            raise ValueError('Diaphragm directivity requires the single-driver Nd setting')

    def passive(pr):
        if pr.count != 1:
            raise ValueError('Directivity requires a single passive radiator')
        return AngularSource('Piston', pr.area_cm2, pr.area_cm2, 0)

    def piston(area):
        require_single_driver()
        return AngularSource('Piston', area, area, 0)

    def port(area, length):
        return AngularSource('Cyl', area, area, length)

    if radiation == 'combined' and not isinstance(segments, DirectRadiator):
        raise ValueError('Combined directivity requires an open-baffle direct radiator')
    if isinstance(segments, EnclosureSelection):
        index = int(radiation[-1]) if radiation in ('port1','port2') else int(radiation == 'rear')
        if index >= len(load.radiators):
            raise ValueError('The selected enclosure has no radiating outlet on that side')
        outlet = load.radiators[index]
        if (segments.mode == 'APR' and radiation == 'rear' or
                outlet.port_index is not None and outlet.port_index == segments.passive_port_index):
            return passive(segments.passive_radiator)
        if outlet.port_index is None:
            return piston(outlet.area_cm2)
        return port(outlet.area_cm2, segments.ports[outlet.port_index-1].length_cm)
    segment = None
    if isinstance(segments, (SpecialOffset, SpecialOffsetCoupled)):
        if radiation == 'front':
            if isinstance(segments, SpecialOffsetCoupled):
                segment = segments.segments[-1]
            elif segments.sealed_front_chamber is None:
                return piston(driver.area_cm2)
            else:
                raise ValueError('The front chamber has no radiating outlet')
        else:
            if isinstance(segments, SpecialOffset) and segments.passive_radiator is not None:
                return passive(segments.passive_radiator)
            outlet = segments.port
            if outlet.throat_area_cm2 in (0, outlet.mouth_area_cm2):
                return port(outlet.mouth_area_cm2, outlet.length_cm)
            segment = NativeHornSegment(outlet.profile, outlet.throat_area_cm2,
                                        outlet.mouth_area_cm2, outlet.length_cm)
    elif radiation == 'rear' and isinstance(rear, RearChamber) and topology == 'normal':
        if rear.passive_radiator is not None:
            return passive(rear.passive_radiator)
        if rear.port_area_cm2 is not None:
            return port(rear.port_area_cm2, rear.port_length_cm)
    if isinstance(segments, DirectRadiator):
        source = _direct_radiator_angular_source(segments, driver.area_cm2, radiation)
        if source.profile == 'Piston':
            require_single_driver()
        return source
    if radiation == 'rear' and isinstance(load, CompoundHornLoad) and topology in ('CH', 'CH1'):
        segment = segments[-1]
    if radiation == 'front' and topology == 'normal':
        if isinstance(segments, _SampledHypex):
            segment = segments.segment
        elif isinstance(segments, ProfileHorn):
            segment = segments
        elif isinstance(segments, (tuple, list)) and len(segments) == 1:
            segment = segments[0]
    if segment is None:
        raise ValueError('Directivity requires a single eligible horn, port or diaphragm on the selected side')
    throat, mouth = segment.throat_area_cm2, segment.mouth_area_cm2
    computed_mouth = segment.profile == 'Sph' or (segment.profile == 'Lec' and mouth == 0)
    if mouth < throat and not computed_mouth:
        raise ValueError('Horn directivity requires a nonnegative flare')
    if isinstance(segment, ProfileHorn):
        profile_options = (('parameter', segment.parameter), ('cutoff_hz', segment.cutoff_hz),
                           ('mouth_tangent_angle', segment.mouth_tangent_angle))
    else:
        profile_options = (('parameter', segment.profile_parameter),)
    return AngularSource(segment.profile, throat, mouth, segment.length_cm, profile_options)


def closed_box_resonance(driver, rear_chamber, *, chamber_depth_cm=None, volume_in_cm3=False,
                         frequency_scale=10, space_factor=2, sound_speed_cm_s=34400,
                         density_g_cm3=.001205):
    """Filter Wizard natural (fc, Qtc) for the closed-box Linkwitz transform.

    Supply the entered chamber depth separately for a masked (lumped) load.
    volume_in_cm3 selects the original Qtc routine's second volume conversion.
    """
    if not isinstance(rear_chamber, RearChamber) or rear_chamber.port_area_cm2 is not None or rear_chamber.passive_radiator is not None:
        raise ValueError('The natural Linkwitz parameters require a closed rear chamber')
    depth_cm = rear_chamber.depth_cm if chamber_depth_cm is None else chamber_depth_cm
    if not isfinite(depth_cm) or depth_cm <= 0:
        raise ValueError('The closed-box Qtc calculation needs the entered chamber depth')
    if not isinstance(volume_in_cm3, bool):
        raise ValueError('The chamber volume unit selector must be boolean')
    if not all(isfinite(v) and v > 0 for v in (sound_speed_cm_s, density_g_cm3)):
        raise ValueError('Closed-box air density and sound speed must be finite and positive')
    area = driver.area_cm2 * 1e-4
    depth = depth_cm / 100
    volume = rear_chamber.volume_litres * (.000001 if volume_in_cm3 else .001)
    radius = sqrt(area/pi)
    density = density_g_cm3 * 1000
    ratio = area / (volume/depth)
    shape = depth/3 * sqrt(pi/area)*ratio**2 + 8/(3*pi)*(1-ratio)
    mass = driver.moving_mass_g * .001/area**2 + density/(pi*radius) * (shape + 8/(3*pi))
    stiffness = density*(sound_speed_cm_s/100)**2/volume + 1/(driver.compliance*area**2)
    bl = driver.force_factor * lossy_inductance_factor(driver.resistance, driver.inductance_mh, driver.lossy_inductance)
    resistance = (driver.mechanical_resistance + bl**2/driver.resistance)/area**2
    qtc = round_r8(sqrt(mass*stiffness)/resistance, 2)
    # 0x79a390 detects the first maximum of the motional impedance (1188c18).
    previous = before = 0.0
    frequencies = frequency_grid(frequency_scale)
    for i, frequency in enumerate(frequencies):
        response = calculate_horn(frequency, DirectRadiator(), driver, rear_chamber,
            space_factor=space_factor, sound_speed_cm_s=sound_speed_cm_s, density_g_cm3=density_g_cm3)
        impedance = abs(bl**2/response.main_driver.mechanical_impedance)
        if before <= previous and impedance < previous:
            # Original converts the stored chart index back to frequency, including guards.
            return round_r8(frequency_scale * 10**((i-12)/161), 1), qtc
        before, previous = previous, impedance
    raise ValueError('No closed-box impedance peak in the selected chart range')


def design_closed_box_transform(driver, rear_chamber, target_hz, target_q, *, c2_uf=.047, **options):
    natural_hz, natural_q = closed_box_resonance(driver, rear_chamber, **options)
    return LinkwitzTransform.design(natural_hz, target_hz, natural_q, target_q, c2_uf=c2_uf)


def _repeatable_geometry(segments, options):
    if isinstance(segments, HypexApproximation):
        segments = segments.segments
    if not isinstance(segments, (ProfileHorn, _SampledHypex, DirectRadiator, EnclosureSelection,
                                 SpecialOffset, SpecialOffsetCoupled, TransmissionLineDesign)):
        segments = tuple(segments)
    for name in ('fillings', 'loop_segments', 'le_cleach_components'):
        if options.get(name) is not None:
            options[name] = tuple(options[name])
    if options.get('passive_branches') is not None:
        options['passive_branches'] = tuple(tuple(branch) for branch in options['passive_branches'])
    return segments


def calculate_directivity(segments, driver, rear_chamber=None, **options):
    """Bind the selected calculator outlet to pattern, angle, DI, beam and map charts."""
    if 'angle_degrees' in options:
        raise ValueError('Choose the observation angle on the directivity chart')
    space_factor = options.get('space_factor', 2)
    directivity_grid(space_factor)
    segments = _repeatable_geometry(segments, options)
    def response(f):
        return calculate_horn(f, segments, driver, rear_chamber, **options)
    reference = response(100)
    radiation = options.get('radiation', 'front')
    chamber = options.get('front_chamber')
    front_adaptor = (options.get('front_neck') is not None and chamber is not None
                     and chamber.volume_cm3 * chamber.area_cm2 != 0)
    selected = _angular_source(segments, driver, rear_chamber, radiation,
        options.get('topology','normal'), options.get('infinite',False),
        options.get('series_count',1) * options.get('parallel_count',1), reference.horn,
        options.get('drive_limits'), options.get('temperature_c'), front_adaptor)
    # frmPolar 0xc26380 enables the label for a direct front or regular rear PR.
    show_ka = (radiation == 'front' and isinstance(segments, DirectRadiator)
               and segments.mode == 'infinite_baffle') or (
        radiation == 'rear' and isinstance(rear_chamber, RearChamber)
        and rear_chamber.passive_radiator is not None)
    return DirectivityCharts(selected, space_factor, options.get('sound_speed_cm_s',34400),
                             lambda f: response(f).spl, driver.area_cm2 if show_ka else None)


def _filter_components(active_filter, passive_branches, le_cleach_components):
    if sum(v is not None for v in (active_filter, passive_branches, le_cleach_components)) > 1:
        raise ValueError('Select one active, passive, or Le Cleach filter')
    if active_filter is not None and not isinstance(active_filter, ActiveFilter):
        raise ValueError('Use ActiveFilter for crossover and EQ settings')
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
    return passive_branches, le_cleach_components


def calculate_horn(frequency_hz: float, segments, driver: DriverParameters,
                   rear_chamber: RearChamber | DistributedRearChamber | RearAirLoad | None = None, *, voltage: float = 2.83,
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
                   filter_response: complex = 1+0j, active_filter: ActiveFilter | None = None,
                   series_count: int = 1, parallel_count: int = 1,
                   drive_mode: str = "voltage", drive_limits: DriveLimits | None = None,
                   passive_branches=None, le_cleach_components=None,
                   temperature_c: float | None = None,
                   angle_degrees: int | None = None,
                   previous_special_offset: SpecialOffsetOutput | None = None) -> HornResponse:
    """Calculate supported horn loads, mouth states and electromechanics.

    Use a comprehension for a frequency sweep. driver.spl is the native
    power-derived reference SPL; mouth_pressure is a different, complex local
    quantity. radiation selects front/rear/combined output for supported paths. space_factor
    is Hornresp's numeric radiation factor, not a solid angle in steradians.
    topology selects normal, OD..OD3, TH/TH1, SH1..SH4, CH/CH1..CH3 or PH1..PH4. Stubbed horns
    require a separate stub segment. Tapped horns accept distributed front/rear
    chambers and front/rear ducts; their coupled load sum drives the mechanical system.
    SH accepts an optional stub_neck in the original junction-to-stub orientation.
    An active front_chamber enables front_neck on normal horns, OD/OD1/OD2, SH
    and CH. Offset adaptors are cylindrical. SH shares the adaptor controls with
    stub_neck. CH supports front/rear chambers with one lumped/distributed selector.
    OD3 supports front/rear/combined radiation.
    Normal horns with a vented RearChamber also support rear/combined output.
    OD3 front is its second mouth; rear is the already signed first mouth.
    PH requires three loop_segments and four main segments, without chambers;
    its reported front power is derived at the native mouth/reference plane.
    active_filter evaluates crossover/EQ settings at this frequency. filter_response
    accepts an already prepared complex voltage transfer. Alternatively,
    passive_branches or le_cleach_components supplies the loaded passive network.
    Additional series/parallel counts follow already prepared driver parameters;
    reference SPL and mouth states describe one effective radiator, not an array.
    voltage holds the native drive level: V RMS, m/s RMS for velocity mode, or
    m/s² RMS for acceleration mode. drive_limits selects maximum output first.
    fillings supplies one HornFilling or None per finite normal analytic segment.
    Native main front reference power includes filling absorption; transmitted
    mouth power is Re(mouth_pressure * conj(mouth_volume_velocity)).
    angle_degrees applies the selected outlet index and radiation-space correction to
    selected pressure/SPL; None retains the power reference. Local mouth states
    and driver.spl retain their original meanings.
    """
    if isinstance(segments, HypexApproximation):
        segments = segments.segments
    if isinstance(segments, TransmissionLineDesign):
        if topology not in ('normal', 'OD') or rear_chamber is not None or front_chamber is not None:
            raise ValueError('A TL design supplies its OD topology and exposed rear diaphragm')
        segments, topology, rear_chamber = segments.segments, 'OD', RearAirLoad()
    if isinstance(rear_chamber, RearAirLoad) and topology not in ('normal','OD','OD1','OD2','SH1','SH2','SH3','SH4'):
        raise ValueError('Rear air load requires an independent rear diaphragm')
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
    passive_branches, le_cleach_components = _filter_components(active_filter, passive_branches, le_cleach_components)
    filter_response = complex(filter_response)
    if not isfinite(filter_response.real) or not isfinite(filter_response.imag):
        raise ValueError("Filter voltage transfer must be finite")
    if not isfinite(source_resistance) or source_resistance < -9999.99:
        raise ValueError("Source resistance must be finite and at least −9999.99 ohms")
    if not all(isfinite(value) and value > 0 for value in (frequency_hz, space_factor, sound_speed_cm_s, density_g_cm3)):
        raise ValueError("Frequency, radiation factor, sound speed and density must be positive and finite")
    filter_phase = complex_phase(filter_response)
    if active_filter is not None:
        if filter_response != 1:
            raise ValueError('Select one prepared, active, or passive filter')
        if drive_mode == 'voltage' and temperature_c is None:
            gain, filter_phase = active_filter.response(frequency_hz)
            filter_response = rect(gain, filter_phase)
    is_direct = isinstance(segments, DirectRadiator)
    is_enclosure = isinstance(segments, EnclosureSelection)
    is_special_offset = isinstance(segments, (SpecialOffset, SpecialOffsetCoupled))
    if previous_special_offset is not None and not is_special_offset:
        raise ValueError('A saved special-offset chart requires a special-offset record')
    if is_special_offset:
        if topology != 'normal' or rear_chamber is not None or front_chamber is not None or infinite or fillings is not None:
            raise ValueError('SpecialOffset supplies its line, side termination and opposite driver face')
        if temperature_c is not None:
            raise ValueError('Thermal preparation is unavailable for special offset')
        if isinstance(segments, SpecialOffset) and segments.passive_radiator is not None and not isinstance(segments.passive_radiator, PassiveRadiator):
            raise ValueError('Special offset requires a prepared PassiveRadiator')
    if is_enclosure and (topology != 'normal' or rear_chamber is not None or front_chamber is not None
            or infinite or fillings is not None or series_count != 1 or parallel_count != 1
            or drive_mode != 'voltage' or drive_limits is not None or passive_branches is not None
            or le_cleach_components is not None or temperature_c is not None):
        raise ValueError('Enclosure models require their own geometry and the qualified voltage-source driver path')
    is_open_baffle = is_direct and segments.mode != 'infinite_baffle'
    if not (is_direct or is_enclosure or is_special_offset or
            isinstance(segments, (ProfileHorn, _SampledHypex))):
        segments = tuple(segments)
    if is_direct and (topology != 'normal' or infinite or fillings is not None or front_chamber is not None):
        raise ValueError('DirectRadiator requires normal selection without horn filling, continuation or front chamber')
    if is_open_baffle and (rear_chamber is not None or spacing_cm):
        raise ValueError('Open baffles have no chamber and use native automatic spacing')
    if isinstance(segments, (ProfileHorn, _SampledHypex)) and (topology != "normal" or infinite):
        raise ValueError("Profile sampling is integrated only for finite normal horns")
    if fillings is not None and (topology != "normal" or infinite or isinstance(segments, (ProfileHorn, _SampledHypex))):
        raise ValueError("Filling is integrated only for finite normal analytic horns")
    if topology not in ("normal", "OD", "OD1", "OD2", "OD3", "TH", "TH1", "SH1", "SH2", "SH3", "SH4",
                         "CH", "CH1", "CH2", "CH3", "PH1", "PH2", "PH3", "PH4"):
        raise ValueError(f"Unreconstructed calculator topology: {topology}")
    is_compound = topology in ("CH", "CH1", "CH2", "CH3")
    is_ripole = topology == "OD3"
    is_paraflex = topology in ("PH1", "PH2", "PH3", "PH4")
    is_tapped = topology in ("TH", "TH1")
    is_stubbed = topology in ("SH1", "SH2", "SH3", "SH4")
    is_offset = topology in ("OD", "OD1", "OD2")
    front_chamber_active = front_chamber is not None and front_chamber.volume_cm3 * front_chamber.area_cm2 != 0
    front_adaptor = front_neck is not None and front_chamber_active
    adaptor_entry = None
    chamber_flow_ratio = 1+0j
    profile_mouth = None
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
    if topology != 'normal' and isinstance(rear_chamber, RearChamber):
        if rear_chamber.passive_radiator is not None:
            raise ValueError('A rear passive radiator requires a normal horn')
        if rear_chamber.lining_thickness_cm and not (is_offset or is_stubbed):
            raise ValueError('Rear lining requires a normal, offset or stubbed horn')
    if not (is_tapped or is_compound) and isinstance(rear_chamber, DistributedRearChamber):
        raise ValueError("Distributed rear chambers are integrated only for TH/CH")
    if not is_tapped and (front_duct is not None or rear_duct is not None):
        raise ValueError("Ducts are integrated only for TH/TH1")
    if front_expansion is not None and not is_tapped:
        raise ValueError('Front expansion is integrated only for TH/TH1')
    if front_neck is not None and not is_compound:
        if not (is_offset or is_stubbed or topology == 'normal' and not (is_direct or is_enclosure or is_special_offset)):
            raise ValueError('A throat adaptor requires an ordinary, offset, stubbed or compound horn')
        if not isinstance(front_neck, NativeHornSegment) or front_neck.profile not in ('Con','Cyl','Exp','Par'):
            raise ValueError('A throat adaptor requires a Con, Cyl, Exp or Par NativeHornSegment')
        if front_adaptor and stub_neck is not None:
            raise ValueError('The throat adaptor and stub port share the native area and length controls')
        if front_adaptor and is_offset and front_neck.profile != 'Cyl':
            front_neck = NativeHornSegment('Cyl', front_neck.throat_area_cm2,
                                           front_neck.throat_area_cm2, front_neck.length_cm)
    if is_paraflex != (loop_segments is not None):
        raise ValueError("Three loop segments are required only for PH1..PH4")
    has_rear_mouth = (is_compound or is_ripole or is_open_baffle or
        isinstance(segments, SpecialOffsetCoupled) or (isinstance(segments, SpecialOffset) and segments.mode != 'closed') or
        (is_enclosure and segments.mode in ('BP6P','BPA','BPC','DBR','ABC','APR')))
    is_vented = (topology == "normal" and isinstance(rear_chamber, RearChamber)
                 and rear_chamber.port_area_cm2 is not None)
    is_passive = (topology == 'normal' and isinstance(rear_chamber, RearChamber)
                  and rear_chamber.passive_radiator is not None)
    if is_enclosure and segments.mode == 'ABC' and radiation == 'rear':
        raise ValueError('ABC selects front, port1, port2 or combined')
    if radiation not in (('front','port1','port2','combined') if is_enclosure and segments.mode == 'ABC' else ("front", "rear", "combined")):
        raise ValueError("Radiation output must be front, rear or combined")
    if not (has_rear_mouth or is_vented or is_passive) and radiation != "front":
        raise ValueError("Rear/combined output requires a radiating rear outlet")
    if not isfinite(spacing_cm) or spacing_cm < 0:
        raise ValueError("Radiator spacing must be nonnegative and finite")
    if spacing_cm and radiation != "combined":
        raise ValueError("Radiator spacing applies only to combined output")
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
    elif is_enclosure or is_special_offset:
        if is_special_offset:
            load = special_offset_coupled_load if isinstance(segments, SpecialOffsetCoupled) else special_offset_load
            horn = load(segments, frequency_hz, driver.area_cm2, space_factor, sound_speed_cm_s, density_g_cm3)
        else:
            horn = enclosure_load(frequency_hz, segments.mode, segments.chambers, segments.ports,
                driver_area_cm2=driver.area_cm2, passive_radiator=segments.passive_radiator,
                passive_port_index=segments.passive_port_index, augmented_area_cm2=segments.augmented_area_cm2,
                space_factor=space_factor, sound_speed_cm_s=sound_speed_cm_s, density_g_cm3=density_g_cm3)
        if len(horn.radiators) == 1 and radiation != 'front':
            raise ValueError('The effective enclosure mode has only one external radiator')
        throat_load = front_load = horn.first_face_impedance
        mouth_flow_ratio = mouth_pressure_ratio = 0j
    elif is_direct:
        horn = direct_radiator_load(segments, frequency_hz, driver.area_cm2,
                                   space_factor, sound_speed_cm_s, density_g_cm3)
        front_load = horn.front_impedance
        mouth_flow_ratio, mouth_pressure_ratio = _mouth_ratios(horn.front_path)
        if is_open_baffle:
            rear_flow_ratio, rear_pressure_ratio = _mouth_ratios(horn.rear_path)
            spacing_cm = horn.spacing_cm
    else:
        if isinstance(segments, _SampledHypex):
            horn = segments.load(frequency_hz, sound_speed_cm_s, density_g_cm3)
        elif isinstance(segments, ProfileHorn):
            samples = acoustic_profile_samples(segments.profile, segments.throat_area_cm2,
                                                segments.mouth_area_cm2, segments.length_cm,
                                                parameter=segments.parameter, cutoff_hz=segments.cutoff_hz,
                                                sound_speed=sound_speed_cm_s, radiation_angle=space_factor,
                                                curved_wavefront=segments.curved_wavefront,
                                                mouth_tangent_angle=segments.mouth_tangent_angle)
            profile_mouth = samples["forward_areas"][-1]
            horn = sampled_horn_response(samples["areas"], samples["lengths"][1:],
                                         samples["forward_areas"], samples["forward_lengths"][1:],
                                         frequency_hz, segments.throat_area_cm2, sound_speed_cm_s, density_g_cm3)
        else:
            horn = horn_load(segments, frequency_hz, space_factor, sound_speed_cm_s,
                             density_g_cm3, infinite=infinite, fillings=fillings)
        front_load = horn.throat_impedance
        mouth_flow_ratio, mouth_pressure_ratio = _mouth_ratios(horn)
    if not (is_tapped or is_compound) and front_chamber_active:
        chamber_termination = front_load
        wavenumber = 2*pi*frequency_hz / sound_speed_cm_s
        native_impedance = density_g_cm3 * sound_speed_cm_s
        if front_adaptor:
            if front_neck.profile != 'Cyl':
                primary = (segments.segment if isinstance(segments, _SampledHypex) else
                           segments if isinstance(segments, ProfileHorn) else segments[0])
                if front_neck.mouth_area_cm2 != primary.throat_area_cm2:
                    raise ValueError('A shaped throat adaptor must end at the horn throat area')
            neck_matrix = segment_transfer(front_neck, wavenumber, native_impedance)
            chamber_termination = transform_impedance(neck_matrix, chamber_termination)
        front_load = front_chamber_load(frequency_hz, chamber_termination, front_chamber.volume_cm3,
                                        front_chamber.area_cm2, front_chamber.lumped,
                                        sound_speed_cm_s, density_g_cm3)
        if front_chamber.lumped:
            chamber_flow_ratio = front_load / chamber_termination
        else:
            matrix = cylindrical_transfer(front_chamber.area_cm2,
                                           front_chamber.volume_cm3 / front_chamber.area_cm2,
                                           wavenumber, native_impedance)
            chamber_flow_ratio, _ = propagate_pair(matrix, 1+0j, front_load)
        if front_adaptor:
            adaptor_entry = (chamber_flow_ratio, chamber_flow_ratio * chamber_termination)
            chamber_flow_ratio, _ = propagate_pair(neck_matrix, *adaptor_entry)
        mouth_flow_ratio *= chamber_flow_ratio
        mouth_pressure_ratio *= chamber_flow_ratio
    rear_options = {'driver_area_cm2': driver.area_cm2}
    if isinstance(rear_chamber, RearChamber):
        rear_options['slow_transition'] = is_direct
    rear = (horn.second_face_impedance if is_enclosure or is_special_offset else horn.first_face_load if is_ripole else horn.rear_impedance if is_compound or is_open_baffle else
            horn.rear_impedance if is_direct and rear_chamber is None else 0j if is_tapped or rear_chamber is None else
            rear_chamber.impedance(frequency_hz, space_factor, sound_speed_cm_s, density_g_cm3,
                                   **rear_options))
    rear_radiation_fraction = 1
    if is_passive:
        passive = rear_chamber.passive_radiator
        radiation_load = piston_radiation_impedance(passive.area_cm2*passive.count, space_factor,
            2*pi*frequency_hz/sound_speed_cm_s, sound_speed_cm_s, density_g_cm3)
        rear_radiation_fraction = radiation_load.real / passive.impedance(
            frequency_hz, space_factor, sound_speed_cm_s, density_g_cm3).real
    inductance_factor = bandpass_lossy_inductance_factor if is_enclosure else lossy_inductance_factor
    bl_multiplier = inductance_factor(driver.resistance, driver.inductance_mh, driver.lossy_inductance)
    solve_driver = bandpass_driver_network if is_enclosure else main_driver_network
    main = solve_driver(frequency_hz, driver.area_cm2, driver.moving_mass_g,
                                driver.compliance, resistance, driver.force_factor,
                                driver.mechanical_resistance, driver.inductance_mh,
                                front_load, rear, voltage, source_resistance,
                                series_count=series_count, parallel_count=parallel_count,
                                filter_response=filter_response, filter_phase_radians=filter_phase,
                                drive_mode=drive_mode, drive_limits=drive_limits,
                                passive_branches=passive_branches, le_cleach_components=le_cleach_components,
                                bl_multiplier=bl_multiplier,
                                loss_compliance=driver.loss_compliance, lossy_coil=lossy_coil,
                                rear_radiation_fraction=rear_radiation_fraction,
                                leakage_resistance=rear_chamber.leakage_resistance if isinstance(rear_chamber, RearChamber) else 0)
    if is_enclosure and driver.lossy_inductance:
        display_impedance = bandpass_lossy_inductance_display(frequency_hz, horn, driver.area_cm2,
            driver.moving_mass_g, driver.compliance, resistance, driver.force_factor,
            driver.mechanical_resistance, driver.inductance_mh)
        main = replace(main, input_electrical_impedance=display_impedance)
    diaphragm_front, diaphragm_rear = front_load, rear
    if is_tapped or is_paraflex:
        diaphragm_front, diaphragm_rear = horn.first_face_load, horn.second_face_load
    if is_enclosure and segments.mode == 'DBR':
        diaphragm_front, diaphragm_rear = rear, front_load
    diaphragm = DiaphragmReport(frequency_hz,driver.area_cm2,main.velocity,main.volume_velocity*diaphragm_front*1e5,
                                -main.volume_velocity*diaphragm_rear*1e5,main.input_electrical_impedance)
    throat = _throat_impedance(horn,segments,topology,driver.area_cm2,sound_speed_cm_s*density_g_cm3)
    angular_correction = 0.0
    if angle_degrees is not None:
        source = _angular_source(segments, driver, rear_chamber, radiation, topology, infinite,
                                 series_count * parallel_count, horn, drive_limits, temperature_c, front_adaptor)
        index = source.response(frequency_hz, angle_degrees, space_factor, sound_speed_cm_s).correction_db
        angular_correction = index - 10 * log10(4 / space_factor)
    if is_enclosure or is_special_offset:
        flow = main.volume_velocity
        if horn.radiation_face_impedances is not None:
            early_front, early_rear = horn.radiation_face_impedances
            flow = solve_driver(frequency_hz, driver.area_cm2, driver.moving_mass_g,
                driver.compliance, resistance, driver.force_factor, driver.mechanical_resistance,
                driver.inductance_mh, early_front, early_rear, voltage, source_resistance,
                filter_response=filter_response, filter_phase_radians=filter_phase,
                bl_multiplier=bl_multiplier, loss_compliance=driver.loss_compliance,
                lossy_coil=lossy_coil).volume_velocity
        response = _enclosure_response(frequency_hz, segments, horn, main, flow, radiation,
            spacing_cm, space_factor, sound_speed_cm_s, density_g_cm3,previous_special_offset)
        report = power_report(main, tuple(r.acoustic_power for r in response.radiators), radiation,
                              series_count*parallel_count, driver.effective_driver_counts)
        stations = _outlet_stations(segments,response,radiation,2*pi*frequency_hz/sound_speed_cm_s,
                                    density_g_cm3*sound_speed_cm_s)
        display_stations = (_outlet_stations(segments,response,radiation,
                            2*pi*frequency_hz/sound_speed_cm_s,density_g_cm3*sound_speed_cm_s,native=True)
                            if is_special_offset else None)
        response = replace(response, power_report=report,throat_impedance=throat,diaphragm=diaphragm,
                           acoustic_stations=stations,display_stations=display_stations)
        if angle_degrees is not None:
            pressure = response.pressure * 10**(angular_correction/20)
            spl = response.spl + angular_correction
            response = replace(response, pressure=pressure, spl=spl, power_reference_pressure=response.pressure,
                               directivity_correction_db=angular_correction)
        return response
    front_power = main.front_acoustic_power
    rear_power = main.rear_acoustic_power
    if is_direct and segments.front_filling is not None:
        front_power = horn.front_path.mouth_radiation_impedance.real * abs(main.volume_velocity * mouth_flow_ratio)**2 * 1e5
    if is_direct and segments.rear_filling is not None:
        rear_power = horn.rear_path.mouth_radiation_impedance.real * abs(main.volume_velocity * rear_flow_ratio)**2 * 1e5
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
    baseline = pressure
    spl = 20 * log10(pressure / .00002) if pressure > 0 else -990
    if spl < -200:
        spl = -990
    if angle_degrees is not None:
        pressure *= 10 ** (angular_correction / 20)
        spl += angular_correction
    outlet = (rear_flow,rear_pressure) if radiation == 'rear' else (mouth_flow,mouth_pressure)
    stations = _horn_stations(segments,horn,topology,radiation,mouth_driver_flow,chamber_flow_ratio,outlet,
                              rear_chamber,frequency_hz,space_factor,sound_speed_cm_s,density_g_cm3,
                              driver.area_cm2,profile_mouth,front_chamber,front_duct,front_expansion,front_neck)
    if adaptor_entry is not None and radiation == 'front':
        entry_flow, entry_pressure = adaptor_entry
        stations += (AcousticStation('throat_adaptor_entry',front_neck.throat_area_cm2,
                                     mouth_driver_flow*entry_flow,mouth_driver_flow*entry_pressure*1e5),)
    display_stations = None
    if topology == 'CH2' and radiation == 'rear' and stations:
        labels = {'throat':'Horn 2 Throat','S4':'S4','mouth':'Horn 2 Mouth'}
        physical = {s.name:s for s in stations}
        display_stations = tuple(replace(physical[name],display_label=label)
                                 for name,label in labels.items() if name in physical)
    return HornResponse(frequency_hz, result, horn, rear, mouth_flow, mouth_pressure,
                        rear_flow, rear_pressure, pressure, spl, main, angular_correction,
                        power_reference_pressure=baseline if angle_degrees is not None else None,
                        throat_impedance=throat,diaphragm=diaphragm,acoustic_stations=stations,
                        display_stations=display_stations,
                        power_report=power_report(main, (front_power, rear_power), radiation,
                                                  series_count*parallel_count, driver.effective_driver_counts))


def _enclosure_response(frequency, selection, load, main, flow, radiation,
                        spacing, space, speed, density, previous=None):
    sealed_front = isinstance(selection, SpecialOffset) and selection.sealed_front_chamber is not None
    sources = tuple(EnclosureRadiatorResponse(r, flow*r.volume_velocity_ratio,
        flow*r.pressure_per_driver_volume_velocity*1e5,
        0.0 if sealed_front and r.side == 'front' else
        r.radiation_impedance.real*abs(flow*r.volume_velocity_ratio)**2*1e5)
        for r in load.radiators)
    spreading = density*1000*(speed/100)/(pi*space)
    levels = [sqrt(spreading*s.acoustic_power) for s in sources]
    front = sources[0]
    rear = sources[1] if len(sources)>1 else None
    front_spl = 20*log10(levels[0]/.00002) if levels[0]>0 else -990
    if front_spl < -200: front_spl = -990
    driver = DriverResponse(main.mechanical_impedance, main.input_electrical_impedance,
        main.system_current, main.velocity, main.volume_velocity,
        main.velocity/(1j*2*pi*frequency), front.acoustic_power, levels[0], front_spl)
    selected = None
    if isinstance(load, SpecialOffsetLoad):
        selected = special_offset_output(frequency, front.acoustic_power, rear.acoustic_power if rear else 0,
            front.volume_velocity, rear.volume_velocity if rear else 0j, main.drive_reference,
            main.filter_phase_radians, radiation=radiation, spacing_cm=spacing,
            space_factor=space, sound_speed_cm_s=speed, density_g_cm3=density,
            diaphragm_flow=main.volume_velocity, previous=previous, zero_drive=main.system_current == 0)
        pressure = selected.pressure
    elif radiation == 'combined':
        phasors = [level*(s.volume_velocity/abs(s.volume_velocity))*(1 if s.radiator.side == 'front' else -1)
                   if s.volume_velocity else 0j for s,level in zip(sources,levels)]
        isolated = selection.spacing_group-1 if selection.mode == 'ABC' else 0
        single = phasors[isolated]
        pair = sum(p for i,p in enumerate(phasors) if i != isolated)
        kd = 2*pi*frequency*spacing/speed
        correlation = sin(kd)/kd if kd else 1
        cross = (single*pair.conjugate()).real
        if selection.mode == 'ABC' and spacing:
            signed_flows = [s.volume_velocity*(1 if s.radiator.side == 'front' else -1) for s in sources]
            pair_flow = sum(q for i,q in enumerate(signed_flows) if i != isolated)
            # Native grouped phase uses raw flow; its exact-zero branch lacks the usual +90 degrees.
            pair_phase = complex_phase(pair_flow) if pair_flow else -pi/2
            cross = abs(single)*abs(pair)*cos(complex_phase(signed_flows[isolated])-pair_phase)
        pressure = (sqrt(abs(abs(single)**2+abs(pair)**2+2*cross*correlation))
                    if spacing else abs(sum(phasors)))
    else:
        index = int(radiation[-1]) if radiation in ('port1','port2') else 1 if radiation == 'rear' else 0
        pressure = levels[index]
    spl = selected.spl_db if selected is not None else (20*log10(pressure/.00002) if pressure>0 else -990)
    if spl < -200: spl = -990
    return HornResponse(frequency,driver,load,load.second_face_impedance,
        front.volume_velocity,front.pressure,rear.volume_velocity if rear else None,
        rear.pressure if rear else None,pressure,spl,main,radiators=sources,special_offset_output=selected)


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
    impedance_at_delay_offsets: tuple[tuple[complex, complex], ...] | None = None
    sound_speed_cm_s: float = 34400
    final_special_offset: SpecialOffsetOutput | None = None

    def impulse_response(self, *, room_gain_mode='excluded') -> ImpulseResponse:
        """Use the acoustic-power or angular-pressure chart with room gain excluded."""
        from hornresp_chart_sample import _require_dry_room_gain

        _require_dry_room_gain(room_gain_mode, 'Impulse Response')
        chart = self.responses[11:-2]
        levels = tuple(point.spl for point in chart)
        # Recalculating the angular chart at 0xc67020 writes ratios, not Pa.
        magnitudes = (tuple(point.pressure for point in chart) if chart[0].power_reference_pressure is None
                      else tuple(10**(level/20) for level in levels))
        return impulse_response((point.frequency_hz for point in chart), magnitudes,
            self.reference_phase_radians[11:-2], self.reference_group_delay_ms[11:-1], spl_db=levels)

    def spectrogram(self, *, room_gain_mode='excluded') -> ImpulseSpectrogram:
        return impulse_spectrogram(
            self.impulse_response(room_gain_mode=room_gain_mode), frequency_scale=self.responses[11].frequency_hz,
        )

    def export(self, chart='all', **options) -> bytes:
        return export_chart_data(self,chart,**options)

    def room_gain_chart(self, profile=None, *, mode='included', export_grid=False):
        """Select the acoustic power level, with the optional right-hand export bin."""
        points = self.responses[11:-1 if export_grid else -2]
        return room_gain_chart((p.frequency_hz for p in points),
                               (p.spl - p.directivity_correction_db for p in points),
                               profile=profile, mode=mode, frequency_scale=points[0].frequency_hz)

    def mechanical_chart(self, quantity, **options):
        return mechanical_chart(self, quantity, **options)

    def power_chart(self, quantity='efficiency'):
        return power_chart(self, quantity)

    def loudness_chart(self, unit='phon'):
        return loudness_chart(self, unit)

    def phase_chart(self, mode='wrapped', *, offset_delay_ms=None) -> PhaseChart:
        """Display standard wrapped, fixed unwrapped, or offset-corrected phase."""
        return phase_chart(self, mode, offset_delay_ms=offset_delay_ms)

    def delay_chart(self, *, per_period=False):
        return delay_chart(tuple(point.frequency_hz for point in self.responses[11:-2]),
                           self.group_delay_ms[11:-2], per_period=per_period, sound_speed_cm_s=self.sound_speed_cm_s)


def calculate_sweep(segments, driver: DriverParameters,
                    rear_chamber: RearChamber | DistributedRearChamber | RearAirLoad | None = None,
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
    segments = _repeatable_geometry(segments, options)
    frequencies = frequency_grid(frequency_scale)

    history = options.pop('previous_special_offset',None)
    def response_at(frequency):
        nonlocal history
        result = calculate_horn(frequency, segments, driver, rear_chamber, previous_special_offset=history, **options)
        history = result.special_offset_output
        return result

    offset_impedances = []
    def phase_at_offset(frequency):
        point = response_at(frequency)
        offset_impedances.append(point.main_driver.system_electrical_impedance)
        return response_phase(point,radiation,is_ripole)

    def sample(f):
        # Native 0xc68600 mutates the output latches at center, low, then high.
        center = response_at(f)
        return center, *response_phase(center,radiation,is_ripole), *group_delay(f, phase_at_offset, frequency_scale)

    responses, phases, references, delays, reference_delays = zip(*(sample(f) for f in frequencies))
    extrapolated = processed = None
    if phase_processing is not None:
        alternate = phase_processing == 'alternate'
        extrapolated = extrapolated_phase(frequencies[:-1], phases[:-1], alternate)
        processed = excess_phase(frequencies[:-1], phases[:-1],
                                 tuple(response.spl for response in responses[:-1]), alternate)
    return HornSweep(responses, phases, references, clean_group_delay(delays), reference_delays,
                     unwrap_phase(phases[:-1]), extrapolated, processed,
                     tuple(zip(offset_impedances[::2], offset_impedances[1::2])),
                     options.get('sound_speed_cm_s', 34400),history)


def calculate_filter_impulse(segments, driver, rear_chamber=None, *, active_filter=None,
                             passive_branches=None, le_cleach_components=None, room_gain=None, **options):
    """Filter Wizard Impulse button (0x6e2e80, 0x6bce20, 0x6c02f0).

    The wizard builds its own SPL-ratio spectrum and saves the dry reference
    delay before evaluating the next finite difference.
    """
    from hornresp_filters import le_cleach_filter_response, passive_filter_response
    from hornresp_math import real_log10

    prepared = complex(options.get('filter_response', 1))
    if not isfinite(prepared.real) or not isfinite(prepared.imag):
        raise ValueError('Filter voltage transfer must be finite')
    if (options.get('drive_mode', 'voltage') != 'voltage' or options.get('drive_limits') is not None
            or options.get('temperature_c') is not None or prepared != 1):
        raise ValueError('The Filter Wizard needs voltage drive and editable filter settings')
    passive_branches, le_cleach_components = _filter_components(active_filter, passive_branches, le_cleach_components)

    if room_gain is not None:
        raise ValueError('Exclude room gain to enable the Filter Wizard impulse response')
    base = calculate_sweep(segments, driver, rear_chamber, **options)
    chart = base.responses[11:-2]
    voltage = options.get('voltage', 2.83)
    rg = options.get('source_resistance', 0)
    phases, levels = [], []
    for point, phase in zip(chart, base.reference_phase_radians[11:-2]):
        f = point.frequency_hz
        gain, shift = 1.0, 0.0
        if active_filter is not None:
            gain, shift = active_filter.response(f)
        elif passive_branches is not None or le_cleach_components is not None:
            z = point.main_driver.system_electrical_impedance
            if passive_branches is not None:
                gain, shift, _ = passive_filter_response(f, z, passive_branches, rg)
            else:
                gain, shift, _ = le_cleach_filter_response(f, z, le_cleach_components, rg)
            dry_transfer = z / (z + rg)
            gain /= abs(dry_transfer)
            if voltage < 0:
                shift = complex_phase(-rect(1, shift)) - complex_phase(-dry_transfer)
            else:
                shift -= complex_phase(dry_transfer)
        levels.append(point.spl + 20*real_log10(gain))
        phases.append(phase + shift)
    return impulse_response((point.frequency_hz for point in chart), (10**(v/20) for v in levels),
                            phases, base.reference_group_delay_ms[10:-2], spl_db=levels)


@dataclass(frozen=True)
class FilterChart:
    """Standalone Filter Wizard frequency, phase and group-delay curves."""

    gain: DirectivityCurve
    phase: DirectivityCurve
    delay: DirectivityCurve


def calculate_filter_chart(*, active_filter=None, passive_branches=None, le_cleach_components=None,
                           load=None, frequency_scale=None) -> FilterChart:
    """Calculate the Filter Wizard's electrical Gain, Phase and Delay charts.

    A passive filter takes a fixed impedance in ohms, a callable impedance
    evaluated at the native dry frequencies, or a prepared HornSweep. Gain
    uses the network input voltage as its reference. Phase and delay use the
    network driven directly at that input. An empty filter gives unity gain.
    """
    from hornresp_filters import le_cleach_filter_response, passive_filter_response
    from hornresp_math import real_log10

    passive_branches, le_cleach_components = _filter_components(active_filter, passive_branches, le_cleach_components)
    passive_response = None
    if passive_branches is not None:
        components, passive_response = passive_branches, passive_filter_response
    elif le_cleach_components is not None:
        components, passive_response = le_cleach_components, le_cleach_filter_response
    if passive_response is not None and load is None:
        raise ValueError('A passive filter chart requires an electrical load in ohms')

    prepared = isinstance(load, HornSweep)
    if prepared and passive_response is not None:
        if load.impedance_at_delay_offsets is None:
            raise ValueError('Supply a calculated HornSweep with delay impedances or a load callable')
        sweep_scale = load.responses[11].frequency_hz
        if frequency_scale is not None and frequency_scale != sweep_scale:
            raise ValueError('Filter chart scale must match the prepared sweep')
        frequency_scale = sweep_scale
    frequency_scale = 10 if frequency_scale is None else frequency_scale
    frequencies = frequency_grid(frequency_scale)[11:-2]
    if frequency_scale <= .1:
        raise ValueError('Filter chart starts above the 0.1 Hz delay offset')

    def response(f, impedance):
        if passive_response is not None:
            z = complex(impedance)
            if not isfinite(z.real) or not isfinite(z.imag) or z == 0:
                raise ValueError('Passive filter chart load must be finite and nonzero')
            gain, phase, _ = passive_response(f, z, components)
        else:
            gain, phase = active_filter.response(f) if active_filter else (1, 0)
        return gain, phase / pi * 180

    gain_db, phase_degrees, delay_ms = [], [], []
    crossover = active_filter.crossover if active_filter is not None else None
    wrap_phase = (crossover is not None and active_filter.enabled and
                  (crossover.highpass_hz > 0 or crossover.lowpass_hz > 0) and
                  any(isinstance(band, LinkwitzTransform) or
                      isinstance(band, EqualizerBand) and band.kind <= -7 for band in active_filter.bands))
    offset = .1 * frequency_scale / 10
    for i, frequency in enumerate(frequencies, 11):
        center = lower = upper = load
        if passive_response is not None:
            if prepared:
                center = load.responses[i].main_driver.system_electrical_impedance
                lower, upper = load.impedance_at_delay_offsets[i]
            elif callable(load):
                center = load(frequency)
                lower = load(frequency - offset)
                upper = load((frequency - offset) + (.2 * frequency_scale) / 10)
        gain, phase = response(frequency, center)
        low_phase = response(frequency - .1, lower)[1]
        high_phase = response((frequency - .1) + .2, upper)[1]
        jump = high_phase - low_phase
        if jump > 90:
            high_phase -= 180
        elif jump < -90:
            high_phase += 180
        delay = (low_phase - high_phase) / .2 * 1000 / 360
        if passive_response is not None and abs(delay) < 1e-12:
            delay = 0.0
        gain_db.append(20*real_log10(gain))
        phase_degrees.append(phase - 360*round_r8(phase/360, 0) if wrap_phase else phase)
        delay_ms.append(delay)

    return FilterChart(DirectivityCurve(frequencies, tuple(gain_db), 'Filter gain (dB)'),
                       DirectivityCurve(frequencies, tuple(phase_degrees), 'Filter phase (°)'),
                       DirectivityCurve(frequencies, clean_group_delay(delay_ms), 'Filter group delay (ms)'))
