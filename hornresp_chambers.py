"""Acoustic chamber and port cores transcribed from Hornresp 60.60.

Acoustic impedances use g/(cm^4*s), areas cm^2 and lengths cm. This module
implements the numeric paths at 0xa1feb0 and 0x10c01f0; topology selection and
UI defaults remain the caller's responsibility.
"""
from math import isfinite, pi
from dataclasses import dataclass

from hornresp_radiation import piston_radiation_impedance
from hornresp_segments import cylindrical_transfer, propagate_pair, transform_impedance


def chamber_compliance(volume_litres: float, sound_speed: float = 34400,
                       density: float = 0.001205) -> float:
    """0xa1dac0: volume/(rho*c^2), with litres converted to cm^3."""
    return volume_litres * 1000 / (density * sound_speed**2)


def chamber_load(frequency: float, port_load: complex, compliance: float,
                 leakage_resistance: float = 0) -> complex:
    """0xa1feb0: compliance and optional positive leakage shunt a port.

    compliance is in native cm^5*s^2/g. A zero/nonpositive leakage value
    disables that branch. The original reciprocal is singular at zero load.
    """
    admittance = 1 / port_load + 1j * (2 * pi * frequency) * compliance
    load = 1 / admittance
    if leakage_resistance > 0:
        load = 1 / (1 / load + 1 / leakage_resistance)
    return load


def cylindrical_port_load(frequency: float, area: float, length: float,
                          space_factor: float = 2, sound_speed: float = 34400,
                          density: float = 0.001205,
                          added_length: float = 0) -> complex:
    """0xa1feb0 -> 0x10d78c0 -> 0x10c01f0: radiating cylinder input.

    added_length represents the already-calculated 0x11872dc correction when
    its enabling flag is set. Its design/UI calculation is not inferred here.
    """
    wavenumber = (2 * pi * frequency) / sound_speed
    termination = piston_radiation_impedance(area, space_factor, wavenumber,
                                            sound_speed, density)
    matrix = cylindrical_transfer(area, length + added_length, wavenumber,
                                  density * sound_speed)
    return transform_impedance(matrix, termination)


def sealed_chamber_load(frequency: float, volume_litres: float,
                        sound_speed: float = 34400, density: float = 0.001205) -> complex:
    """0x10d8070 Unlined lumped branch: -i/(omega*Cac)."""
    return complex(0, -1 / ((2 * pi * frequency) * chamber_compliance(volume_litres, sound_speed, density)))


def passive_radiator_load(frequency: float, area_cm2: float, moving_mass_g: float,
                          compliance: float, mechanical_resistance: float,
                          added_mass_g: float = 0, count: int = 1,
                          space_factor: float = 2, sound_speed: float = 34400,
                          density: float = 0.001205) -> complex:
    """0x10db9c7..0x10dbbeb: PR radiation plus reflected mechanical impedance.

    Inputs describe one radiator; added mass is per radiator in grams.
    Count scaling follows 0x79a390: area/mass/Rms multiply, Cms divides.
    Returned cgs impedance can be supplied as chamber_load's port_load.
    """
    if not isinstance(count, int) or isinstance(count, bool) or count < 1:
        raise ValueError('count must be a positive integer')
    area_cm2 *= count
    area_si = area_cm2 * 1e-4
    mass_kg = moving_mass_g * 1e-3 * count
    compliance /= count
    mechanical_resistance *= count
    omega = 2 * pi * frequency
    radiation = piston_radiation_impedance(area_cm2, space_factor, omega / sound_speed,
                                           sound_speed, density)
    real = radiation.real + (mechanical_resistance / area_si**2) * 1e-5
    imaginary = radiation.imag + (
        omega * (mass_kg + added_mass_g * count * 1e-3) - 1 / (omega * compliance)
    ) / area_si**2 * 1e-5
    return complex(real, imaginary)


def port_end_corrections(area_cm2: float, space_factor: float,
                         extra_enabled: bool = False) -> tuple[float, float]:
    """0xa1f022..0xa1f1a8: radiation and optional extra length, in cm.

    This returns the values BEFORE rtcRound(extra,2). The extra length used
    by the application is rounded to two decimals; runtime rounding is still
    unverified. The first value is used for tuning estimates, not added again
    to the exact piston-radiation load in cylindrical_port_load.
    """
    from math import sqrt
    space = 4 if space_factor == 0 else space_factor
    radius = sqrt(area_cm2 / pi)
    radiation = (8 / (pi * 3)) * sqrt(2 / space) * radius
    extra = pi * .1952 * sqrt(2 / space) * radius if extra_enabled else 0
    return radiation, extra


def coupled_tap_loads(inter_entry: tuple[float, float, float, float],
                      front_path: tuple[float, float, float, float],
                      rear_path: tuple[float, float, float, float],
                      upstream_load: complex, downstream_load: complex
                      ) -> tuple[complex, complex, complex, complex]:
    """0x10e8404..0x10e8f76: tapped-horn two-face coupling elimination.

    Matrices contain native real (A,B,C,D), representing ((A,iB),(iC,D)).
    inter_entry connects the two driver entries; front/rear_path describe the
    corresponding chamber/duct paths. The loads terminate the upstream and
    downstream branches. Return (first_face_load, second_face_load, P, Q).
    Both loads are cgs and their SUM reflects into the driver's mechanics.
    P/Q retain the native intermediate pair; geometry/output binding belongs
    to the topology caller. Zero branch loads and the elimination pole remain
    singular, as in the original explicit squared-magnitude divisions.
    """
    al, bl, cl, dl = inter_entry
    am, bm, cm, dm = front_path
    ar, br, cr, dr = rear_path
    alpha = dl - 1j * bl / upstream_load
    beta = -al / upstream_load + 1j * cl
    gamma = dr - 1j * br / downstream_load
    delta = -ar / downstream_load + 1j * cr
    u = alpha * dm - bl * cm
    v = 1j * (alpha * bm + bl * am)
    w = beta * dm + 1j * al * cm
    t = 1j * beta * bm + al * am
    first = (1 - v * delta - t * ar) / (u * delta + w * ar)
    p = u * first + v
    q = w * first + t
    second = -gamma * p - 1j * br * q
    return first, second, p, q


def lined_chamber_load(frequency: float, compliance: float, lining_resistance: float,
                       normalization: float, thickness_cm: float, area_cm2: float,
                       depth_cm: float, driver_area_cm2: float,
                       slow_transition: bool = False, sound_speed: float = 34400,
                       density: float = .001205) -> complex:
    """0x10db568..0x10db967: distributed lined rear chamber, native cgs.

    compliance, lining_resistance and normalization are the already-prepared
    globals 118717c, 118786c and 1187128. This low-level API deliberately keeps
    their setup separate. The alternate lumped Lined branch uses pure chamber
    compliance instead. slow_transition corresponds to word 118728a.
    """
    from math import tan
    omega = 2 * pi * frequency
    k = omega / sound_speed
    start = sound_speed / (20 * thickness_cm)
    blend = min(1, max(0, (frequency - start) / (start * (3 if slow_transition else 1))))
    radiation = piston_radiation_impedance(driver_area_cm2, 2, k, sound_speed, density)
    resistance = lining_resistance / ((omega * compliance * lining_resistance)**2 + normalization)
    tangent = tan(k * depth_cm)
    if tangent == 0:
        tangent = 1e-36
    reactance = -density * sound_speed / (area_cm2 * tangent)
    return blend * radiation + (1 - blend) * complex(resistance, reactance)


def front_chamber_load(frequency: float, horn_load: complex, volume_cm3: float,
                       area_cm2: float, lumped: bool = False,
                       sound_speed: float = 34400, density: float = .001205) -> complex:
    """0x10d8e06..0x10d90e3: front chamber between driver and horn.

    Volume is cm^3 (Vtc), unlike the rear chamber litre convenience API.
    Zero volume or area bypasses the chamber as the main caller does.
    Other caller bypass flags (Cmp, compound modes, 118728a) must be resolved
    by topology selection before calling this component.
    """
    if volume_cm3 * area_cm2 == 0:
        return horn_load
    if lumped:
        return chamber_load(frequency, horn_load, volume_cm3 / (density * sound_speed**2))
    matrix = cylindrical_transfer(area_cm2, volume_cm3 / area_cm2,
                                  2 * pi * frequency / sound_speed, density * sound_speed)
    return transform_impedance(matrix, horn_load)


@dataclass(frozen=True)
class LinedChamberParameters:
    compliance: float
    area_cm2: float
    lining_volume_cm3: float
    lining_resistance: float
    normalization: float
    shape_correction: float


def lined_chamber_parameters(volume_litres: float, depth_cm: float,
                              thickness_cm: float, driver_area_cm2: float,
                              flow_resistivity_native: float,
                              sound_speed: float = 34400, density: float = .001205
                              ) -> LinedChamberParameters:
    """0x7acd72..0x7ad96d: prepare distributed lined rear-chamber globals.

    flow_resistivity_native is the application's Fr input, retained without an
    inferred unit conversion: native arithmetic divides it by 1000. The
    driver's aperture changes the lining volume at one end of the chamber.
    Reject geometries for which the original distributed branch displays its
    thickness/filled-volume error. UI/string handling is outside this function.
    """
    from math import sqrt
    volume = volume_litres * 1000
    area = volume / depth_cm
    inner_length = max(depth_cm - 2 * thickness_cm, 0)
    inner_radius = max(sqrt(area / pi) - thickness_cm, 0)
    cap_length = (depth_cm - inner_length) / 2
    aperture_radius = min(inner_radius, sqrt(driver_area_cm2 / pi))
    lining_volume = volume - pi * (inner_length * inner_radius**2 + cap_length * aperture_radius**2)
    if lining_volume == volume or thickness_cm >= depth_cm:
        raise ValueError('lining thickness fills the distributed chamber')
    ratio = volume / (1.4 * lining_volume)
    normalization = 1 + ratio + ratio**2
    resistance = (flow_resistivity_native / 1000 * thickness_cm) / (3 * lining_volume / thickness_cm)
    shape = (depth_cm / 3) * sqrt(pi / driver_area_cm2) * (driver_area_cm2 / area)**2
    shape += 8 / (3 * pi) * (1 - driver_area_cm2 / area)
    return LinedChamberParameters(volume / (density * sound_speed**2), area,
                                  lining_volume, resistance, normalization, shape)


def distributed_closed_chamber_load(frequency: float, volume_litres: float, depth_cm: float,
                                      sound_speed: float = 34400, density: float = .001205) -> complex:
    """0x10db3e1..0x10db4df: Unlined finite-depth closed rear chamber.

    Native tan(k*depth)==0 is replaced by 1e-36. Near tube poles the Python
    libm tangent and original x87 FPTAN can differ; pole parity is not claimed.
    """
    from math import tan
    area = volume_litres * 1000 / depth_cm
    tangent = tan(2 * pi * frequency / sound_speed * depth_cm)
    if tangent == 0:
        tangent = 1e-36
    return complex(0, -density * sound_speed / (area * tangent))


def normal_rear_chamber_load(frequency: float, volume_litres: float, depth_cm: float = 0,
                             *, port_load: complex | None = None, lumped: bool = True,
                             leakage_resistance: float = 0, sound_speed: float = 34400,
                             density: float = .001205) -> complex:
    """0x10db376..0x10dc23c: ordinary Unlined or Vented driver-side load.

    port_load is the prepared cgs port/PR termination, before chamber transform.
    A distributed chamber uses area=1000*Vrc/Lrc. Positive leakage shunts the
    transformed Vented load; Unlined jumps past that branch and accepts none.
    Added port length belongs in port_load and must not be applied again here.
    """
    if not all(isfinite(v) and v > 0 for v in (frequency, volume_litres, sound_speed, density)):
        raise ValueError('Frequency, volume, sound speed and density must be positive and finite')
    if not isfinite(depth_cm) or depth_cm < 0 or (not lumped and depth_cm == 0):
        raise ValueError('Distributed rear chambers require positive finite depth')
    if not isfinite(leakage_resistance):
        raise ValueError('Leakage resistance must be finite')
    if port_load is None:
        if leakage_resistance != 0:
            raise ValueError('Native sealed rear chamber branches do not apply leakage')
        return (sealed_chamber_load(frequency, volume_litres, sound_speed, density) if lumped else
                distributed_closed_chamber_load(frequency, volume_litres, depth_cm, sound_speed, density))
    if not isfinite(port_load.real) or not isfinite(port_load.imag) or port_load == 0:
        raise ValueError('Port load must be finite and nonzero')
    if lumped:
        return chamber_load(frequency, port_load, chamber_compliance(volume_litres, sound_speed, density),
                            leakage_resistance)
    matrix = cylindrical_transfer(volume_litres * 1000 / depth_cm, depth_cm,
                                  2 * pi * frequency / sound_speed, density * sound_speed)
    load = transform_impedance(matrix, port_load)
    return 1 / (1 / load + 1 / leakage_resistance) if leakage_resistance > 0 else load


def distributed_lined_chamber_load(frequency: float, volume_litres: float, depth_cm: float,
                                   thickness_cm: float, driver_area_cm2: float,
                                   flow_resistivity_native: float, slow_transition: bool = False,
                                   sound_speed: float = 34400, density: float = .001205) -> complex:
    """Prepare and evaluate the native sealed Lined branch, in cgs units.

    Lined and Vented are separate native selectors; this is not an absorption
    layer to combine with a port or leakage. Lumped Lined uses plain compliance
    instead. Fr is the original entered value; no inferred unit conversion.
    """
    if (not all(isfinite(v) and v > 0 for v in
                (frequency, volume_litres, depth_cm, thickness_cm, driver_area_cm2, sound_speed, density))
            or not isfinite(flow_resistivity_native) or flow_resistivity_native < 0):
        raise ValueError('Require positive finite chamber dimensions and nonnegative finite Fr')
    parameters = lined_chamber_parameters(volume_litres, depth_cm, thickness_cm, driver_area_cm2,
                                          flow_resistivity_native, sound_speed, density)
    return lined_chamber_load(frequency, parameters.compliance, parameters.lining_resistance,
                              parameters.normalization, thickness_cm, parameters.area_cm2,
                              depth_cm, driver_area_cm2, slow_transition, sound_speed, density)


def rear_chamber_output(frequency: float, driver_flow: complex, driver_load: complex,
                        volume_litres: float, depth_cm: float = 0, lumped: bool = True,
                        leakage_resistance: float = 0, sound_speed: float = 34400,
                        density: float = .001205) -> tuple[complex, complex]:
    """0x10b6367..0x10b64f3: rear chamber to port/PR throat flow and pressure.

    driver_flow is m³/s, driver_load and leakage resistance are native cgs.
    Return (flow in m³/s, pressure in Pa), before port propagation. A PR uses
    this throat flow directly. A distributed chamber requires nonzero depth.
    The caller must supply the already-calculated driver-side acoustic load.
    """
    flow, pressure = driver_flow, driver_flow * driver_load
    if leakage_resistance > 0:
        flow -= pressure / leakage_resistance
    if lumped:
        flow -= 2j * pi * frequency * chamber_compliance(volume_litres, sound_speed, density) * pressure
    else:
        matrix = cylindrical_transfer(volume_litres * 1000 / depth_cm, depth_cm,
                                      2 * pi * frequency / sound_speed, density * sound_speed)
        flow, pressure = propagate_pair(matrix, flow, pressure)
    return flow, pressure * 1e5


def vented_rear_output(frequency: float, driver_flow: complex, driver_load: complex,
                       volume_litres: float, port_area_cm2: float, port_length_cm: float,
                       port_added_length_cm: float = 0, depth_cm: float = 0,
                       lumped: bool = True, leakage_resistance: float = 0,
                       sound_speed: float = 34400, density: float = .001205
                       ) -> tuple[complex, complex]:
    """0x10b6367..0x10b8914: normal vented rear chamber to port-mouth Q/P.

    Return outward flow in m³/s and mouth pressure in Pa, without a rear-face
    sign inversion. Combined radiation applies that sign separately. Added
    length is the already-selected native correction (zero when disabled),
    including any prior decimal rounding; piston radiation is not added again.
    driver_load must use the same chamber, leakage and effective port length.
    """
    flow, pressure = rear_chamber_output(frequency, driver_flow, driver_load, volume_litres,
                                         depth_cm, lumped, leakage_resistance, sound_speed, density)
    port = cylindrical_transfer(port_area_cm2, port_length_cm + port_added_length_cm,
                                2 * pi * frequency / sound_speed, density * sound_speed)
    flow, pressure = propagate_pair(port, flow, pressure / 1e5)
    return flow, pressure * 1e5
