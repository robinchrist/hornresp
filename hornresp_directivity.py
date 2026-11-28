"""Hornresp's integer-degree angular patterns, directivity and level corrections.

The calculations use the prepared native profile geometry and acoustic units.
"""

from dataclasses import dataclass
from functools import lru_cache
from math import atan, cos, exp, floor, isfinite, log, pi, sin, sqrt, tan

from hornresp_math import inverse_sine, real_log10
from hornresp_profiles import le_cleach_profile
from hornresp_special import real_bessel_j1


def _integrated_correction(pattern: list[float], step: int, scale: float) -> float:
    total = 0.0
    for angle in range(1, len(pattern), step):
        ratio = pattern[angle] / pattern[0]
        total += sin((angle / 180) * pi) * (ratio * ratio)
    return 10 * real_log10((360 / step) / (total * scale))


def cosine_directivity(angle: int, maximum_angle: int, step: int) -> tuple[list[float], float]:
    """0x0111b4a0: absolute-cosine pattern and correction at an indexed angle."""
    if not 0 <= angle <= maximum_angle or step <= 0:
        raise ValueError('Require 0 <= angle <= maximum_angle and positive step')
    pattern = [1.0] + [min(1.0, abs(cos((i / 180) * pi)))
                       for i in range(1, maximum_angle + 1)]
    correction = _integrated_correction(pattern, step, pi + pi)
    correction += 20 * real_log10(pattern[angle] / pattern[0])
    return pattern, correction


def piston_directivity(frequency: float, internal_area: float, sound_speed: float,
                       angle: int, maximum_angle: int, step: int,
                       radiation_mode: float) -> tuple[list[float], float]:
    """0x0111b8f0: 2*J1(u)/u pattern; mode 4 replaces the integrated index.

    Use frequency in Hz, sound_speed in cm/s and internal_area in cm². The
    native caller selects driver Sd (0x1187950) or prepared PR Sd (0x1188534).
    """
    if not 0 <= angle <= maximum_angle or step <= 0:
        raise ValueError('Require 0 <= angle <= maximum_angle and positive step')
    radius = sqrt(internal_area / pi)
    ka = radius * (((pi + pi) * frequency) / sound_speed)
    pattern = _piston_pattern(ka, maximum_angle)
    correction = _integrated_correction(pattern, step, pi)
    if radiation_mode == 4:
        correction = 10 * real_log10(1 + ka * ka)
    correction += 20 * real_log10(pattern[angle] / pattern[0])
    return pattern, correction


def _piston_pattern(ka, maximum_angle):
    pattern = [1.0]
    for i in range(1, maximum_angle + 1):
        u = ka * sin((i / 180) * pi)
        pattern.append(min(1.0, abs((2 * real_bessel_j1(u)) / u)))
    return pattern


def directivity_grid(radiation_mode: float) -> tuple[int, int]:
    """0x0079a390: default (maximum integer degree, integration stride).

    Radiation mode is the entered space multiplier (.5, 1, 2 or 4).
    """
    try:
        return {.5: (41, 1), 1: (60, 2), 2: (90, 2), 4: (90, 2)}[radiation_mode]
    except KeyError:
        raise ValueError('Radiation mode must be .5, 1, 2 or 4') from None


def piston_output(frequency_hz: float, driver_area_cm2: float, sound_speed_cm_s: float,
                  angle_degrees: int = 0, radiation_mode: float = 2,
                  rear_port_area_cm2: float | None = None) -> tuple[list[float], float]:
    """Bind the native L12 piston branch to its area and angular defaults.

    An explicit area override keeps the historical wrapper's behavior. The
    native piston branch supplies either driver Sd or prepared passive radiator
    Sd. The correction applies to the power-reference SPL.
    """
    maximum, step = directivity_grid(radiation_mode)
    area = driver_area_cm2 if rear_port_area_cm2 is None else rear_port_area_cm2
    if (not all(isfinite(v) and v > 0 for v in (frequency_hz, area, sound_speed_cm_s))
            or not isinstance(angle_degrees, int) or not 0 <= angle_degrees <= maximum):
        raise ValueError('Require positive finite frequency, area and sound speed, and an integer angle in range')
    return piston_directivity(frequency_hz, area, sound_speed_cm_s, angle_degrees,
                              maximum, step, radiation_mode)


@dataclass(frozen=True)
class DirectivityResponse:
    """Native pattern, on-axis index, selected correction, and polar scale."""

    pattern: tuple[float, ...]
    directivity_index_db: float
    correction_db: float
    peak_amplitude: float


def _first_lobe(pattern):
    for angle in range(1, len(pattern)):
        if pattern[angle] > pattern[angle-1]:
            pattern[angle-1:] = [1e-20]*(len(pattern)-angle+1)
            break


def _exponential_radius(mouth_radius, wavenumber, flare):
    if flare == 0:
        return mouth_radius
    lower, upper = 0.0, mouth_radius
    while True:
        radius = (lower+upper)/2
        if radius == lower or radius == upper:
            return radius
        if inverse_sine(2.215/(wavenumber*radius)) > atan(radius*flare/2):
            lower = radius
        else:
            upper = radius
        if upper-lower < 1e-5:
            return radius


def _curved_pattern(phase_radius, half_angle, maximum, stride, selected_angle):
    # 0x10ccf20 uses at least two samples per degree per side at low frequency.
    angle_degrees = half_angle/pi*180
    count = max(floor(angle_degrees*2*(phase_radius/360))+1, floor(2*angle_degrees))
    increment = pi*(angle_degrees/count/180)
    wavefront = tuple(i*increment for i in range(-count, count+1))

    def amplitude(angle):
        radians = (angle/180)*pi
        real = imag = 0.0
        for position in wavefront:
            phase = phase_radius*cos(position+radians)
            real += cos(phase)
            imag += sin(phase)
        return sqrt(real*real+imag*imag)*(1/len(wavefront))

    pattern = [0.0]*(maximum+1)
    pattern[0] = amplitude(0)
    for angle in range(1, maximum+1, stride):
        pattern[angle] = amplitude(angle)
    peak = max(pattern[0], *pattern[1::stride])
    pattern[round(selected_angle)] = amplitude(selected_angle)
    return pattern, peak


def _effective_radius(limit, angle_at_radius, upper, lower=0.0):
    if upper*angle_at_radius(upper)/pi*180 < limit:
        return upper
    while True:
        radius = (lower+upper)/2
        if radius == lower or radius == upper:
            return radius
        if radius*angle_at_radius(radius)/pi*180 > limit:
            upper = radius
        else:
            lower = radius
        if upper-lower < 1e-5:
            return radius


def _power_law_aperture(throat_radius, mouth_radius, length, exponent, limit):
    origin = length/((mouth_radius/throat_radius)**(2/exponent)-1)

    def axial(radius):
        return origin*((radius/throat_radius)**(2/exponent)-1)

    def angle(radius):
        return atan(exponent/2*radius/(axial(radius)+origin))

    radius = _effective_radius(limit, angle, mouth_radius)
    return radius, angle(radius), length-axial(radius)


def _hyperbolic_aperture(throat_radius, mouth_radius, length, parameter, limit):
    def profile_rate_times_position(radius):
        ratio = 2*radius/throat_radius
        return log((ratio+sqrt(ratio*ratio-4*(1+parameter)*(1-parameter)))/(2*(1+parameter)))

    rate = profile_rate_times_position(mouth_radius)/length

    def angle(radius):
        u = profile_rate_times_position(radius)
        return atan(throat_radius/2*rate*((1+parameter)*exp(u)-(1-parameter)*exp(-u)))

    if 0 < parameter < 1 and limit < throat_radius*angle(throat_radius)/pi*180:
        slope_ratio = rate*parameter
        radius = _effective_radius(limit, lambda r: atan(r*slope_ratio), throat_radius)
        return radius, atan(radius*slope_ratio), 0
    radius = _effective_radius(limit, angle, mouth_radius, throat_radius if parameter < 1 else 0)
    return radius, angle(radius), length-profile_rate_times_position(radius)/rate


def _radial_aperture(throat_radius, mouth_radius, length, curvature_radius, limit):
    span = mouth_radius-throat_radius
    half_chord = sqrt(span*span+length*length)/2
    offset = sqrt(curvature_radius**2-half_chord**2)
    center_x = length/2-offset*span/(2*half_chord)
    center_y = (throat_radius+mouth_radius)/2+offset*length/(2*half_chord)
    ratio = curvature_radius*min(span, length)/(4*half_chord*half_chord)
    weight = min(1, max(0, (ratio-2)/3))

    def angle(radius):
        return atan(sqrt(curvature_radius**2-(center_y-radius)**2)/(center_y-radius))

    mouth_angle = inverse_sine((length-center_x)/curvature_radius)
    if mouth_radius*mouth_angle/pi*180 < limit:
        return mouth_radius, mouth_angle, 0, weight
    throat_angle = inverse_sine(-center_x/curvature_radius)
    if ratio < 1 and limit < throat_radius*throat_angle/pi*180:
        tangent = tan(throat_angle)/throat_radius
        radius = _effective_radius(limit, lambda r: atan(r*tangent), throat_radius)
        return radius, atan(radius*tangent), 0, weight
    radius = _effective_radius(limit, angle, mouth_radius, throat_radius if ratio < 1 else 0)
    axial = center_x+sqrt(curvature_radius**2-(center_y-radius)**2)
    return radius, angle(radius), length-axial, weight


@lru_cache(maxsize=16)
def _spherical_apertures(throat_area, length, parameter, cutoff, speed):
    steps = (factor*10**power for power in range(1, 5) for factor in (1, 2, 5))
    step = next((value/100 for value in steps if length <= value), 1000)
    rate = 4*pi*cutoff/speed
    sphere = 4/rate*parameter
    sag = sphere-sqrt(sphere*sphere-throat_area/pi)
    upper = log(1/(rate*sag))/rate
    if upper+sag-sag*exp(upper*rate) < length:
        raise ValueError('Spherical directivity length extends beyond its forward contour')

    def point(axial):
        height = sag*exp(axial*rate)
        return axial+sag-height, sqrt(2*sphere*height-height*height)

    samples = []
    for i in range(1, floor(length/step)+2):
        target = min(i*step, length)
        low, high = target, upper
        for _ in range(256):
            axial = (low+high)/2
            x, radius = point(axial)
            if abs(x-target) < 1e-6:
                break
            if x < target:
                low = axial
            else:
                high = axial
        else:
            raise ValueError('Spherical directivity has no convergent native contour sample')
        before_x, before_radius = point(axial-1e-6)
        angle = atan((radius-before_radius)/(x-before_x))/pi*180
        samples.append((radius, angle))
        if target == length:
            break
    return tuple(samples)


@lru_cache(maxsize=16)
def _le_cleach_apertures(throat_area, mouth_area, tangent, parameter, cutoff, speed):
    geometry = le_cleach_profile(throat_area, mouth_area, cutoff, parameter,
                                 mouth_tangent_angle=tangent, sound_speed=speed)
    end = min(geometry['mouth_index'], geometry['maximum_x_index'])
    return tuple((r, atan(slope)/pi*180) for (_, r), slope in
                 zip(geometry['coordinates'][:end], geometry['slopes'][:end]))


def _sampled_aperture(samples, limit):
    last_radius, last_angle = samples[-1]
    if last_radius*last_angle < limit:
        return last_radius
    first_radius, first_angle = samples[0]
    if limit < first_radius*first_angle:
        tangent_per_cm = tan(first_angle*pi/180)/first_radius
        return _effective_radius(limit, lambda r: atan(r*tangent_per_cm), first_radius)
    for (r0, angle0), (r1, angle1) in zip(reversed(samples[:-1]), reversed(samples[1:])):
        if r0*angle0 < limit:
            if angle1 == angle0:
                return limit/angle0
            difference = angle1-angle0
            intercept_scaled = (angle0*r1-angle1*r0)
            return (sqrt(intercept_scaled**2+4*difference*limit*(r1-r0))-intercept_scaled)/(2*difference)
    return first_radius


def _blended_pattern(ka, curved, weight, maximum):
    planar = _piston_pattern(ka, maximum) if weight != 1 else [0.0]*(maximum+1)
    unmasked = [weight*a+(1-weight)*b for a,b in zip(curved, planar)]
    _first_lobe(planar)
    masked = [weight*a+(1-weight)*b for a,b in zip(curved, planar)]
    return unmasked, masked


def horn_directivity(frequency_hz: float, profile: str, throat_area_cm2: float,
                     mouth_area_cm2: float, length_cm: float, *,
                     angle_degrees: float = 0, radiation_mode: float = 2,
                     sound_speed_cm_s: float = 34400, polar: bool = False,
                     parameter: float | None = None,
                     cutoff_hz: float | None = None,
                     mouth_tangent_angle: float = 90) -> DirectivityResponse:
    """Native angular response. Areas use cm² and length and sound speed use cm.

    Integer indices store the amplitude pattern. Fractional selected angles use
    the native nearest-even slot. Curved apertures evaluate that angle before
    storing its sample. Set polar=True for the one-degree curved-mouth grid.
    The directivity index integrates before sidelobe suppression.
    """
    maximum, step = directivity_grid(radiation_mode)
    if isinstance(angle_degrees, bool) or not isfinite(angle_degrees) or not 0 <= angle_degrees <= maximum:
        raise ValueError('Observation angle must be finite and in the native angular range')
    angle_index = round(angle_degrees)
    if not all(isfinite(v) and v > 0 for v in (frequency_hz, sound_speed_cm_s)):
        raise ValueError('Frequency and sound speed must be positive and finite')
    if profile == 'Cosine':
        pattern, correction = cosine_directivity(angle_index, maximum, step)
        index = _integrated_correction(pattern, step, pi+pi)
        return DirectivityResponse(tuple(pattern), index, correction, 1)
    if not isfinite(mouth_area_cm2) or mouth_area_cm2 < 0 or (mouth_area_cm2 == 0 and profile not in ('Lec', 'Sph')):
        raise ValueError('Mouth area must be positive and finite, or zero for a computed Lec/Sph mouth')
    if profile not in ('Piston', 'Cyl', 'Con', 'Exp', 'Par', 'Obl', 'Bes', 'Hyp', 'Rad', 'Sph', 'Lec', 'Tra'):
        raise ValueError(f'Unsupported directivity profile {profile!r}')
    if profile in ('Con', 'Exp', 'Obl', 'Bes', 'Hyp', 'Rad') and (
            not isfinite(throat_area_cm2) or not 0 <= throat_area_cm2 <= mouth_area_cm2
            or not isfinite(length_cm) or length_cm <= 0):
        raise ValueError('Require an expanding horn with positive length for this directivity profile')
    if profile in ('Obl', 'Bes', 'Hyp', 'Rad', 'Sph', 'Lec') and (
            parameter is None or not isfinite(parameter) or parameter < 0):
        raise ValueError('Require a nonnegative finite profile parameter')
    if profile in ('Lec', 'Sph', 'Tra') and (cutoff_hz is None or not isfinite(cutoff_hz) or cutoff_hz <= 0):
        raise ValueError('Require positive cutoff frequency for this directivity profile')
    if profile == 'Sph' and not (isfinite(throat_area_cm2) and throat_area_cm2 > 0
                                 and isfinite(length_cm) and length_cm > 0 and parameter > 0):
        raise ValueError('Spherical directivity requires positive throat area, length and T')
    if profile in ('Obl', 'Rad') and throat_area_cm2 == mouth_area_cm2:
        raise ValueError('A curved oblate or radial mouth requires strictly expanding areas')
    if profile == 'Bes':
        profile = {0:'Exp', 1:'Par', 2:'Con', 99999:'Exp'}.get(parameter, profile)
    if profile == 'Hyp':
        profile = {1:'Exp', 99999.99:'Con', 99999.99000000001:'Con'}.get(parameter, profile)
    if profile in ('Bes', 'Hyp') and not 0 < throat_area_cm2 < mouth_area_cm2:
        raise ValueError('Require positive, strictly expanding areas for the power-law or hyperbolic aperture')
    radius = sqrt(mouth_area_cm2/pi)
    throat_radius = sqrt(throat_area_cm2/pi) if profile in ('Con', 'Obl', 'Bes', 'Hyp', 'Rad') else 0
    k = (2*pi*frequency_hz)/sound_speed_cm_s
    ka = k*radius
    limit = 24*sound_speed_cm_s/frequency_hz
    stride = 1 if polar else step
    if profile == 'Obl' or (profile == 'Con' and throat_radius != radius):
        if profile == 'Obl':
            entrance = tan(parameter/180*pi)
            slope_squared = (mouth_area_cm2-throat_area_cm2-2*pi*throat_radius*length_cm*entrance)/(pi*length_cm**2)
            if slope_squared < 0:
                raise ValueError('Oblate area and entry angle require a real flare')
            half_angle = atan((entrance*throat_radius+slope_squared*length_cm)/radius)
        else:
            half_angle = atan((radius-throat_radius)/length_cm)
        pattern, peak = _curved_pattern(ka/sin(half_angle), half_angle, maximum,
            stride, angle_degrees)
        index = _integrated_correction(pattern, step, pi)
        if radiation_mode == 4:
            index = min(index, 10*real_log10(1+ka*ka))
    elif profile in ('Bes', 'Hyp', 'Rad'):
        if profile == 'Bes':
            effective, half_angle, offset = _power_law_aperture(throat_radius, radius, length_cm, parameter, limit)
            weight = max(0, (12-parameter)/10)
        elif profile == 'Hyp':
            effective, half_angle, offset = _hyperbolic_aperture(throat_radius, radius, length_cm, parameter, limit)
            weight = min(1, max(0, (parameter-2)/3))
        else:
            effective, half_angle, offset, weight = _radial_aperture(
                throat_radius, radius, length_cm, parameter, limit)
        if weight:
            phase_radius = k*(effective/tan(half_angle)+offset)/cos(half_angle)
            curved, _ = _curved_pattern(phase_radius, half_angle, maximum, stride, angle_degrees)
        else:
            curved = [0.0]*(maximum+1)
        unmasked, pattern = _blended_pattern(k*effective, curved, weight, maximum)
        index = _integrated_correction(unmasked, step, pi)
        if radiation_mode == 4:
            index = min(index, 10*real_log10(1+ka*ka))
        peak = max(pattern)
    else:
        if profile == 'Exp' and 0 < throat_area_cm2 < mouth_area_cm2:
            flare = log(mouth_area_cm2/throat_area_cm2)/length_cm
            ka = k*_exponential_radius(radius, k, flare)
        elif profile == 'Tra':
            maximum_area = floor(pi*(sound_speed_cm_s/(2*pi*cutoff_hz))**2*100)/100
            cutoff_radius = sqrt(maximum_area/pi)
            effective = _effective_radius(limit, lambda r: inverse_sine(r/cutoff_radius), radius)
            ka = k*effective
        elif profile == 'Sph':
            samples = _spherical_apertures(throat_area_cm2, length_cm, parameter, cutoff_hz, sound_speed_cm_s)
            ka = k*_sampled_aperture(samples, limit)
        elif profile == 'Lec':
            samples = _le_cleach_apertures(throat_area_cm2, mouth_area_cm2, mouth_tangent_angle,
                                          parameter, cutoff_hz, sound_speed_cm_s)
            ka = k*_sampled_aperture(samples, limit)
        pattern = _piston_pattern(ka, maximum)
        peak = 1
        index = _integrated_correction(pattern, step, pi)
        if radiation_mode == 4:
            index = 10*real_log10(1+ka*ka)
        if profile != 'Piston':
            _first_lobe(pattern)
    correction = index+20*real_log10(pattern[angle_index]/pattern[0])
    return DirectivityResponse(tuple(pattern), index, correction, peak)
