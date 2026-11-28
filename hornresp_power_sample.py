"""Detail rows for the Hornresp 60.60 Acoustical Power Sample dialog."""
from dataclasses import dataclass
from decimal import Decimal, ROUND_HALF_UP
from math import atan, exp, isfinite, log, pi, sqrt

from hornresp_derived import PowerReport
from hornresp_driver_conversion import _canonical_decimal
from hornresp_profiles import _profile_radius_unchecked, le_cleach_profile, profile_volume
from hornresp_resize import _format_parameter
from hornresp_rounding import round_r8
from hornresp_topologies import NativeHornSegment


_LIMITS = (
    'LIMITED BY AMPLIFIER OUTPUT POWER',
    'LIMITED BY AMPLIFIER OUTPUT VOLTAGE',
    'LIMITED BY AMPLIFIER OUTPUT CURRENT',
    'LIMITED BY DRIVER INPUT POWER',
    'LIMITED BY DIAPHRAGM DISPLACEMENT',
)


@dataclass(frozen=True)
class MaximumOutputSample:
    """Maximum SPL and enabled constraint rows, rounded as displayed."""

    spl_db: float
    limit_label: str
    amplifier_output_power_w: float | None
    amplifier_output_voltage_v: float | None
    amplifier_output_current_a: float | None
    driver_input_power_w: float | None
    diaphragm_displacement_mm: float | None


@dataclass(frozen=True)
class SecondHarmonicDistortion:
    """Native unformatted percentage and its optional four-decimal readout."""

    raw_percent: float
    percent: float | None

    @property
    def above_100_percent(self):
        return self.percent is None


@dataclass(frozen=True)
class PowerSampleReport:
    frequency_hz: float
    spl_db: float
    power: PowerReport
    thermal_compression_db: float | None = None
    maximum: MaximumOutputSample | None = None
    second_harmonic: SecondHarmonicDistortion | None = None


def _harmonic_hypex_factor(parameter):
    if parameter == 1:
        return 1.
    q = sqrt(abs(parameter**2 - 1))
    initial, end = parameter / q, (parameter + 1) / q
    if parameter < 1:
        return 2 * (atan(end) - atan(initial)) / q
    return (log(abs((1 - end) / (1 + end))) - log(abs((1 - initial) / (1 + initial)))) / q


def _distortion_volume(profile, throat, mouth, length, parameter=None, **options):
    volume, _ = profile_volume(profile, throat, mouth, length, parameter=parameter, **options)
    return _rounded_litres(volume)


def _rounded_litres(volume):
    return float(_canonical_decimal(volume).quantize(Decimal('.001'), rounding=ROUND_HALF_UP))


def _profile_distortion_geometry(segment, sound_speed, stored_volume):
    """Supply the saved mouth and the original volume dispatcher inputs."""
    profile, parameter = segment.profile, segment.parameter
    throat, mouth, length = segment.throat_area_cm2, segment.mouth_area_cm2, segment.length_cm
    cutoff = segment.cutoff_hz
    capped_area = None
    if profile == 'Lec':
        shape = le_cleach_profile(throat, mouth, cutoff, parameter, sound_speed=sound_speed,
                                 mouth_tangent_angle=segment.mouth_tangent_angle)
        points, selected, maximum = shape['coordinates'], shape['mouth_index'], shape['maximum_x_index']
        if mouth == 0:
            mouth = _format_parameter(pi * points[selected - 1][1]**2, 2)
        capped_area = pi * points[maximum - 1][1]**2
        if stored_volume is None:
            end = min(selected, maximum)
            cubic_cm = sum((x1 - x0) * (pi * ((r0 + r1) / 2)**2)
                           for (x0, r0), (x1, r1) in zip(points[:end - 1], points[1:end]))
            stored_volume = _rounded_litres(cubic_cm / 1000)
    elif profile == 'Sph' and mouth == 0:
        radius = _profile_radius_unchecked(profile, throat, mouth, length, length, parameter=parameter,
                                           cutoff_hz=cutoff, sound_speed=sound_speed)
        mouth = _format_parameter(pi * radius**2, 2)
    if stored_volume is None and profile not in ('Exp', 'Hyp'):
        stored_volume = _distortion_volume(profile, throat, mouth, length, parameter,
                                           cutoff_hz=cutoff, sound_speed=sound_speed)
    return throat, mouth, length, parameter, stored_volume, capped_area


def second_harmonic_distortion(frequency_hz, segment, acoustic_power_w, *,
                               sound_speed_cm_s=34400, density_g_cm3=.001205,
                               infinite=False, second_horn=False, volume_litres=None):
    """Calculate the original Sample distortion for an analytic or sampled segment.

    Acoustic power is the selected horn's single-system solver store, prior to
    the speaker-array multiplier. An explicit volume is the stored litres
    value for the subject horn when prepared upstream.
    """
    from hornresp import ProfileHorn

    if not isinstance(segment, (NativeHornSegment, ProfileHorn)):
        raise TypeError('Supply the prepared horn segment')
    if (not all(isfinite(v) and v > 0 for v in (frequency_hz, sound_speed_cm_s, density_g_cm3))
            or not isfinite(acoustic_power_w) or acoustic_power_w < 0
            or volume_litres is not None and (not isfinite(volume_litres) or volume_litres < 0)):
        raise ValueError('Sample frequency and air must be positive, power and volume nonnegative')
    if second_horn and infinite:
        raise ValueError('The second horn Sample row uses finite propagation')
    profile = segment.profile
    if isinstance(segment, ProfileHorn):
        throat, mouth, length, parameter, volume_litres, cap = _profile_distortion_geometry(
            segment, sound_speed_cm_s, volume_litres)
    else:
        throat, mouth, length = segment.throat_area_cm2, segment.mouth_area_cm2, segment.length_cm
        parameter, cap = segment.profile_parameter, None
    pressure = sqrt(1e5 * sound_speed_cm_s * density_g_cm3 * acoustic_power_w / throat)
    scale = (120.15 / 1.403) * pressure / 101300
    flare = log((min(mouth, cap) if cap is not None else mouth) / throat) / length
    if flare == 0:
        ratio = scale * frequency_hz / .001 if infinite else scale * 2*pi*frequency_hz*length/sound_speed_cm_s
    elif second_horn and profile not in ('Exp', 'Con', 'Par'):
        ratio = scale
    else:
        cutoff = sound_speed_cm_s * flare / (4*pi)
        ratio = scale * frequency_hz / cutoff
        if not infinite:
            ratio *= 1 - exp(-flare * length / 2)
        if profile in ('Con', 'Par') or (profile == 'Hyp' and parameter > 10):
            if volume_litres is None:
                volume_litres = _distortion_volume(profile, throat, mouth, length, parameter,
                                                  sound_speed=sound_speed_cm_s)
            surrogate = _distortion_volume('Hyp', throat, mouth, length, 10, sound_speed=sound_speed_cm_s)
            ratio *= _harmonic_hypex_factor(10) * surrogate / (volume_litres or 1e-6)
        elif profile == 'Hyp':
            ratio *= _harmonic_hypex_factor(parameter)
        elif profile != 'Exp':
            if volume_litres is None:
                volume_litres = _distortion_volume(profile, throat, mouth, length, parameter,
                                                  sound_speed=sound_speed_cm_s)
            surrogate = _distortion_volume('Exp', throat, mouth, length, sound_speed=sound_speed_cm_s)
            ratio *= surrogate / (volume_litres or 1e-6)
    percentage = ratio / sqrt(2)
    return SecondHarmonicDistortion(
        percentage, None if percentage > 100 else _format_parameter(percentage, 4))


def _thermal_compression(reference_spl_db, heated_spl_db):
    return _format_parameter(round_r8(reference_spl_db, 4) - round_r8(heated_spl_db, 4), 4)


def power_sample_report(response, *, drive_limits=None, reference_response=None, second_harmonic=None):
    """Read the selected Power sample row from a solved point (0xCC2A40).

    Supply the same DriveLimits used for the point in maximum-output mode.
    In thermal mode, supply the unheated solve as the reference response.
    """
    if response.power_report is None:
        raise ValueError('The response must include an acoustical power report')
    maximum = compression = None
    main = response.main_driver
    spl_db = _format_parameter(response.spl, 4)
    if main.limiting_constraint is not None:
        from hornresp_drivers import DriveLimits

        if not isinstance(drive_limits, DriveLimits):
            raise ValueError('Supply the enabled DriveLimits from the maximum output solve')
        if reference_response is not None:
            raise ValueError('Thermal compression and maximum output are separate report modes')
        number = main.limiting_constraint
        rows = tuple(_format_parameter(limit if number == index else calculated, 4)
                     if limit is not None else None
                     for index, (limit, calculated) in enumerate((
                         (drive_limits.input_power, main.electrical_power),
                         (drive_limits.terminal_voltage, main.terminal_voltage_magnitude),
                         (drive_limits.source_current, abs(main.system_current)),
                         (drive_limits.driver_power, response.power_report.driver_input_w),
                         (drive_limits.peak_displacement_mm, main.peak_displacement_mm),
                     ), 1))
        maximum = MaximumOutputSample(spl_db, _LIMITS[number - 1], *rows)
    elif drive_limits is not None:
        raise ValueError('DriveLimits require a maximum output response')
    elif reference_response is not None:
        if reference_response.frequency_hz != response.frequency_hz:
            raise ValueError('The reference solve must use the same sample frequency')
        compression = _thermal_compression(reference_response.spl, response.spl)
        spl_db = _format_parameter(round_r8(response.spl, 4), 4)
    return PowerSampleReport(response.frequency_hz, spl_db, response.power_report, compression, maximum,
                             second_harmonic)


def calculate_power_sample(frequency_hz, segments, driver, **options):
    """Recalculate an exact Acoustical Power Sample frequency with native options."""
    from hornresp import ProfileHorn, _SampledHypex, _repeatable_geometry, calculate_horn

    segments = _repeatable_geometry(segments, options)
    point = calculate_horn(frequency_hz, segments, driver, **options)
    reference = None
    if options.get('temperature_c') is not None:
        reference = calculate_horn(frequency_hz, segments, driver, **{**options, 'temperature_c': 20})
    distortion = None
    topology, radiation = options.get('topology', 'normal'), options.get('radiation', 'front')
    if isinstance(segments, _SampledHypex):
        segments = (segments.segment,)
    if isinstance(segments, ProfileHorn):
        segments = (segments,)
    if isinstance(segments, tuple) and segments:
        if topology in ('normal', 'CH', 'CH1') and radiation == 'front':
            subject = segments[0]
            power = point.main_driver.front_acoustic_power
        elif topology in ('CH', 'CH1') and radiation == 'rear':
            subject = segments[-1]
            power = point.main_driver.rear_acoustic_power
        else:
            subject = None
        if subject is not None:
            distortion = second_harmonic_distortion(
                frequency_hz, subject, power, sound_speed_cm_s=options.get('sound_speed_cm_s', 34400),
                density_g_cm3=options.get('density_g_cm3', .001205), infinite=options.get('infinite', False),
                second_horn=radiation == 'rear')
    return power_sample_report(point, drive_limits=options.get('drive_limits'), reference_response=reference,
                               second_harmonic=distortion)
