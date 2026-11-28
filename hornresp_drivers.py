"""Hornresp 60.60 electromechanical core, traced to 0x00a1feb0.

These functions consume already-selected acoustic loads and driver parameters.
They do not claim to reconstruct the main form's topology/multiple-driver UI.
"""
from dataclasses import dataclass
from math import isfinite, log, log10, pi, sqrt

from hornresp_math import complex_divide, complex_phase


@dataclass(frozen=True)
class DriverResponse:
    mechanical_impedance: complex  # N*s/m
    electrical_impedance: complex  # ohm, excluding source resistance
    current: complex               # A RMS
    velocity: complex              # m/s RMS
    volume_velocity: complex       # m^3/s RMS
    displacement: complex          # m RMS
    front_acoustic_power: float    # W
    pressure: float                # Pa RMS at native reference distance
    spl: float                    # dB re 20 uPa, native -990 sentinel


def thermal_resistance_multiplier(temperature_c: float | None = None) -> float:
    """0x83c4cc..0x83c656: resistance relative to the native 20°C reference.

    None disables temperature preparation. Enabled 20°C also yields one but
    retains the native thermal-mode flag; its caller bypasses active filters
    and clears maximum-output mode. This arithmetic does not change UI state.
    Temperature is the already-prepared numeric value; the UI's prior "0"
    formatting and fractional-degree tie handling are outside this function.
    """
    if temperature_c is None:
        return 1.0
    if not isfinite(temperature_c):
        raise ValueError('temperature must be finite, or None to disable preparation')
    change = temperature_c - 20
    return 1 + .00393 * change + 6e-7 * change**2


def thermal_driver_resistance(resistance: float, temperature_c: float | None = None) -> float:
    """Main 0x10df309/0x10df402: Re or advanced-coil R0 BEFORE rtcRound(...,2).

    The reference resistance is at 20°C. This returns the unrounded thermal
    product; main_driver_network still requires independently prepared decimal
    resistance. Actual VB rounding and tie handling remain unverified.
    """
    if not isfinite(resistance) or resistance < 0:
        raise ValueError('reference resistance must be nonnegative and finite')
    return resistance * thermal_resistance_multiplier(temperature_c)


def mechanical_impedance(frequency: float, moving_mass_g: float,
                         compliance: float, resistance: float,
                         acoustic_load: complex = 0j,
                         loss_compliance: float | None = None) -> complex:
    """0xa20a2c..0xa20c84; acoustic_load is already reflected to N*s/m.

    loss_compliance enables the native complex-compliance model. It is the
    second compliance component, in m/N, not a Q value or a damping resistance.
    The branch preserves its divisions, including the zero-component poles.
    """
    omega = 2 * pi * frequency
    if loss_compliance is None:
        real = resistance
        imaginary = omega * (moving_mass_g / 1000) - 1 / (omega * compliance)
    else:
        real = resistance + 1 / (omega * (compliance**2 / loss_compliance + loss_compliance))
        imaginary = omega * (moving_mass_g / 1000) - 1 / (
            omega * (loss_compliance**2 / compliance + compliance))
    return complex(real + acoustic_load.real, imaginary + acoustic_load.imag)


def voice_coil_impedance(frequency: float, resistance: float, inductance_mh: float,
                         lossy: tuple[float, float, float, float, float] | None = None) -> complex:
    """0xa20d96..0xa211e6: simple Le, or the lossy/semi-inductance model.

    lossy=(R0,Ls,Lp,K,Rp), in SI internal units, replaces Re/Le.
    Z=R0+j*w*Ls + 1/(1/Rp + 1/(j*w*Lp) + 1/((1+j)*K*sqrt(w/2))).
    Native complex division's independent zero-component adjustment is kept.
    """
    omega = 2 * pi * frequency
    if lossy is None:
        return complex(resistance, omega * (inductance_mh / 1000))
    r0, ls, lp, k, rp = lossy
    semi = k * sqrt(omega / 2)
    semi_admittance = complex_divide(1 + 0j, complex(semi, semi))[0]
    admittance = complex(1 / rp, -1 / (omega * lp)) + semi_admittance
    branch = complex_divide(1 + 0j, admittance)[0]
    return complex(r0, omega * ls) + branch


def driver_network(frequency: float, area_cm2: float, moving_mass_g: float,
                   compliance: float, resistance: float, force_factor: float,
                   mechanical_resistance: float, inductance_mh: float,
                   front_load: complex, rear_load: complex = 0j,
                   voltage: float = 2.83, source_resistance: float = 0,
                   space_factor: float = 2, sound_speed: float = 34400,
                   density: float = 0.001205,
                   loss_compliance: float | None = None,
                   lossy_coil: tuple[float, float, float, float, float] | None = None,
                   drive_mode: str = 'voltage', lossy_inductance: bool = False) -> DriverResponse:
    """0xa1feb0: driver coupled to two acoustic loads.

    Loads are native g/(cm^4*s); driver mass is Mmd (without air load).
    Cms is m/N, Bl N/A, Re ohm, Rms N*s/m, Le mH. The caller supplies effective
    aggregate driver values when using several drivers. voltage is the native
    drive magnitude: V RMS in voltage mode, m/s in velocity mode, or m/s^2 in
    acceleration mode. Forced-motion modes choose a real velocity reference.
    """
    force_factor *= lossy_inductance_factor(resistance, inductance_mh, lossy_inductance)
    omega = 2 * pi * frequency
    area = area_cm2 * 1e-4
    front_si, rear_si = front_load * 1e5, rear_load * 1e5
    reflected_load = area**2 * (front_si + rear_si)
    mechanical = mechanical_impedance(frequency, moving_mass_g, compliance,
                                      mechanical_resistance, reflected_load, loss_compliance)
    motional = complex_divide(complex(force_factor**2), mechanical)[0]
    electrical = voice_coil_impedance(frequency, resistance, inductance_mh, lossy_coil) + motional
    if drive_mode == 'voltage':
        current = complex_divide(complex(voltage), electrical + source_resistance)[0]
        induced_voltage = current * motional
        volume_velocity = induced_voltage * area / force_factor
        velocity = volume_velocity / area
    elif drive_mode in ('velocity', 'acceleration'):
        velocity = complex(voltage if drive_mode == 'velocity' else voltage / omega)
        volume_velocity = velocity * area
        current = mechanical * velocity / force_factor
    else:
        raise ValueError('drive_mode must be voltage, velocity or acceleration')
    speed = sqrt(velocity.real**2 + velocity.imag**2)
    acoustic_power = (area * speed)**2 * front_si.real
    spreading = (4 * pi * space_factor) / 4
    pressure = sqrt((density * 1000) * acoustic_power * (sound_speed / 100) / spreading)
    spl = 20 * log10(pressure / 0.00002) if pressure > 0 else -990
    if spl < -200:
        spl = -990
    return DriverResponse(mechanical, electrical, current, velocity, volume_velocity,
                          velocity / (1j * omega), acoustic_power, pressure, spl)


def scale_driver_parameters(area_cm2: float, moving_mass_g: float, compliance: float,
                            resistance: float, force_factor: float,
                            mechanical_resistance: float, inductance_mh: float,
                            fixed_area_series: int = 1, fixed_area_parallel: int = 1,
                            area_series: int = 1, area_parallel: int = 1,
                            coil_mode: int = 0) -> tuple[float, ...]:
    """0xa1e61a..0xa1e9f9: the two native count-scaling stages.

    Returns (Sd,Mmd,Cms,Re,Bl,Rms,Le), in the supplied units. The first counts
    (0x11874a4/0x118749c) leave Sd unchanged; the second counts
    (0x1187960/0x1187704) scale Sd. These names describe the proven arithmetic;
    the Nd UI labels for the two stages are not reconstructed by this API.
    coil_mode 1 doubles Bl/Re/Le; mode 2 halves Re/Le; others leave them alone.
    """
    counts = (fixed_area_series, fixed_area_parallel, area_series, area_parallel)
    if any(not isinstance(n, int) or isinstance(n, bool) or n < 1 for n in counts):
        raise ValueError('all configuration counts must be positive integers')
    if coil_mode == 1:
        force_factor *= 2
        inductance_mh *= 2
        resistance *= 2
    elif coil_mode == 2:
        inductance_mh /= 2
        resistance /= 2
    compliance /= fixed_area_series * fixed_area_parallel
    moving_mass_g = moving_mass_g * fixed_area_series * fixed_area_parallel
    resistance = resistance * fixed_area_series / fixed_area_parallel
    force_factor *= fixed_area_series
    mechanical_resistance = mechanical_resistance * fixed_area_series * fixed_area_parallel
    inductance_mh = inductance_mh * fixed_area_series / fixed_area_parallel
    area_cm2 = area_cm2 * area_series * area_parallel
    compliance /= area_series * area_parallel
    moving_mass_g = moving_mass_g * area_series * area_parallel
    resistance = resistance * area_series / area_parallel
    force_factor *= area_series
    mechanical_resistance = mechanical_resistance * area_series * area_parallel
    inductance_mh = inductance_mh * area_series / area_parallel
    return (area_cm2, moving_mass_g, compliance, resistance, force_factor,
            mechanical_resistance, inductance_mh)


def lossy_inductance_factor(resistance: float, inductance_mh: float,
                            enabled: bool = True) -> float:
    """0xa1e9f9..0xa1ebb3 / 0x10d8070 prefix: empirical Bl multiplier.

    Enabled only for positive Le; otherwise returns one. The main solver
    multiplies Bl by this factor in both motional impedance and source motion.
    This simple Lossy Le flag is separate from the advanced semi-inductance
    circuit and its five SI parameters.
    """
    factor = .7234 - .07820000000000001 * log(inductance_mh / resistance) if enabled and inductance_mh > 0 else 1
    return min(1, max(.5, factor))


def combined_radiation_pressure(frequency: float, front_power: float, rear_power: float,
                                 front_flow: complex, rear_flow: complex,
                                 space_factor: float = 2, spacing_cm: float = 0,
                                 sound_speed: float = 34400, density: float = .001205) -> float:
    """0x10e13e1..0x10e1990: combined front/rear RMS pressure in Pa.

    Powers are W; both complex mouth flows must use the same units and the
    native outward propagation convention. Rear radiation gets the opposite
    driver-face sign. Nonzero spacing uses the native sin(k*d)/(k*d) factor.
    This is the app's power-based combined output, not a complex far-field sum.
    Exact equal flows with zero spacing select the original cancellation
    sentinel branch; zero Pa here corresponds to the caller's -990 dB.
    """
    from math import cos, sin
    from hornresp_math import complex_phase
    if front_flow == rear_flow and spacing_cm == 0:
        return 0.0
    front = sqrt(density * 1000 * sound_speed / 100 * front_power / (pi * space_factor))
    rear = sqrt(density * 1000 * sound_speed / 100 * rear_power / (pi * space_factor))
    phase = complex_phase(1j * front_flow) - complex_phase(-1j * rear_flow)
    correlation = cos(phase)
    if spacing_cm != 0:
        distance_phase = 2 * pi * frequency / sound_speed * spacing_cm
        correlation *= sin(distance_phase) / distance_phase
    return sqrt(abs(front**2 + rear**2 + 2 * front * rear * correlation))


@dataclass(frozen=True)
class DriveLimits:
    """Five native maximum-output constraints; None disables a constraint.

    driver_count is the product of both earlier parameter-scaling count stages,
    separate from the additional main solver's series_count/parallel_count.
    """
    input_power: float | None = None
    terminal_voltage: float | None = None
    source_current: float | None = None
    driver_power: float | None = None
    peak_displacement_mm: float | None = None
    driver_count: float = 1

    def __post_init__(self):
        for value in (self.input_power, self.terminal_voltage, self.source_current,
                      self.driver_power, self.peak_displacement_mm):
            if value is not None and (not isfinite(value) or value < 0):
                raise ValueError('drive limits must be nonnegative and finite, or None')
        if not isfinite(self.driver_count) or self.driver_count <= 0:
            raise ValueError('driver_count must be positive and finite')


@dataclass(frozen=True)
class MainDriverResponse:
    mechanical_impedance: complex
    unit_electrical_impedance: complex
    system_electrical_impedance: complex
    system_current: complex
    branch_current: complex
    volume_velocity: complex
    velocity: complex
    peak_displacement_mm: float
    terminal_voltage_magnitude: float
    electrical_power: float
    front_acoustic_power: float
    rear_acoustic_power: float
    total_acoustic_power: float
    limiting_constraint: int | None = None
    branch_current_limits: tuple[float, ...] | None = None
    input_electrical_impedance: complex | None = None
    drive_reference: complex = 1+0j
    filter_response: complex = 1+0j
    filter_phase_radians: float = 0.0


def main_driver_network(frequency: float, area_cm2: float, moving_mass_g: float,
                        compliance: float, prepared_resistance: float, force_factor: float,
                        mechanical_resistance: float, inductance_mh: float,
                        front_load: complex, rear_load: complex = 0j,
                        voltage: float = 2.83, source_resistance: float = 0,
                        series_count: float = 1, parallel_count: float = 1,
                        filter_response: complex = 1+0j, bl_multiplier: float = 1,
                        loss_compliance: float | None = None,
                        lossy_coil: tuple[float,float,float,float,float] | None = None,
                        leakage_resistance: float = 0,
                        drive_mode: str = 'voltage',
                        rear_radiation_fraction: float = 1,
                        drive_limits: DriveLimits | None = None,
                        passive_branches=None, le_cleach_components=None,
                        filter_phase_radians: float | None = None) -> MainDriverResponse:
    """0x10de729..0x10e122d: main solver after acoustic-load preparation.

    prepared_resistance is AFTER thermal scaling and rtcRound(...,2); when an
    advanced coil is supplied its R0 must likewise already be rounded. This
    API does not approximate the unverified VB6 decimal-round implementation.
    Driver parameters are already scaled by scale_driver_parameters; these
    series/parallel counts are the ADDITIONAL array globals 1187970/1187714.
    filter_response binds globals amplitude11889a8 and phase11889e0; this API
    covers their voltage-drive path, with passive-network transformation off.
    Outputs are SI except the explicitly named peak displacement in mm.
    Forced modes supply speed or acceleration in voltage, with real flow
    reference; the native current/power display then uses branch current even
    with additional parallel counts. Filters do not change forced motion.
    rear_radiation_fraction is Re(PR piston load)/Re(PR total mechanical load)
    for a passive radiator, or one for a port/other rear termination.
    drive_limits selects maximum output before the ordinary drive-mode branch.
    Returned constraint is 1..5 in DriveLimits field order; ties select first.
    passive_branches or le_cleach_components selects the corresponding loaded
    native filter network, mutually exclusive with filter_response. Its transfer
    includes Rg; input_electrical_impedance returns its separate unscaled Zi.
    """
    omega = 2 * pi * frequency
    area_si = area_cm2 * 1e-4
    front_si, rear_si = front_load * 1e5, rear_load * 1e5
    mechanical = mechanical_impedance(frequency,moving_mass_g,compliance,
                                      mechanical_resistance,
                                      (front_si+rear_si)*area_si**2,loss_compliance)
    bl = force_factor * bl_multiplier
    motional = bl**2 / mechanical
    if lossy_coil is None:
        coil = complex(prepared_resistance, omega * inductance_mh / 1000)
    else:
        r0, ls, lp, k, rp = lossy_coil
        semi = k * sqrt(omega / 2)
        # Main solver uses explicit divisions, without A1feb0's zero adjustment.
        coil = complex(r0, omega * ls) + 1 / (complex(1 / rp, -1 / (omega * lp)) + 1 / complex(semi, semi))
    unit_electrical = coil + motional
    system_electrical = unit_electrical * series_count / parallel_count
    passive = passive_branches is not None or le_cleach_components is not None
    input_electrical = system_electrical
    if passive:
        if (passive_branches is not None and le_cleach_components is not None) or filter_response != 1:
            raise ValueError('select only one active or passive filter mode')
        if drive_mode != 'voltage':
            raise ValueError('passive filter binding requires voltage drive')
        from hornresp_filters import passive_filter_response, le_cleach_filter_response
        from cmath import rect
        if passive_branches is not None:
            magnitude, phase, input_electrical = passive_filter_response(frequency, unit_electrical,
                                                                        passive_branches, source_resistance)
        else:
            magnitude, phase, input_electrical = le_cleach_filter_response(frequency, unit_electrical,
                                                                         le_cleach_components, source_resistance)
        filter_response = rect(magnitude, phase)
        filter_phase_radians = phase
    if filter_phase_radians is None:
        filter_phase_radians = complex_phase(filter_response)
    limiting_constraint = None
    current_limits = None
    if drive_limits is not None:
        limits = drive_limits
        current_limits = (
            sqrt(limits.input_power / (series_count * parallel_count * unit_electrical.real)) if limits.input_power is not None else 1e99,
            limits.terminal_voltage / (series_count * abs(unit_electrical)) if limits.terminal_voltage is not None else 1e99,
            limits.source_current / parallel_count if limits.source_current is not None else 1e99,
            sqrt(limits.driver_power * limits.driver_count / unit_electrical.real) if limits.driver_power is not None else 1e99,
            (omega * limits.peak_displacement_mm / (sqrt(2) * 1000)) / sqrt(motional.real / mechanical.real) if limits.peak_displacement_mm is not None else 1e99,
        )
        limiting_constraint = min(range(5), key=current_limits.__getitem__) + 1
        velocity = complex(sqrt(motional.real / mechanical.real) * current_limits[limiting_constraint - 1])
        flow = velocity * area_si
        branch_current = mechanical * velocity / bl
        current = branch_current * parallel_count
    elif drive_mode == 'voltage':
        current = voltage * filter_response / (system_electrical + (0 if passive else source_resistance))
        branch_current = current / parallel_count
        flow = branch_current * motional * area_si / bl
        velocity = flow / area_si
    elif drive_mode in ('velocity', 'acceleration'):
        velocity = complex(voltage if drive_mode == 'velocity' else voltage / omega)
        flow = velocity * area_si
        current = branch_current = mechanical * velocity / bl
    else:
        raise ValueError('drive_mode must be voltage, velocity or acceleration')
    front_power = abs(flow)**2 * front_si.real
    rear_power = abs(flow)**2 * rear_si.real
    if leakage_resistance > 0:
        rear_power -= abs(flow*rear_si)**2 / (leakage_resistance*1e5)
    rear_power *= rear_radiation_fraction
    drive_reference = ((system_electrical + source_resistance) * current
                       if drive_limits is not None or drive_mode != 'voltage' else complex(voltage))
    return MainDriverResponse(mechanical,unit_electrical,system_electrical,current,
                              branch_current,flow,velocity,sqrt(2)*abs(velocity)/omega*1000,
                              abs(system_electrical)*abs(current),
                              abs(current)**2*system_electrical.real,front_power,rear_power,
                              (front_power+rear_power)*series_count*parallel_count,
                              limiting_constraint,current_limits,input_electrical,drive_reference,filter_response,filter_phase_radians)
