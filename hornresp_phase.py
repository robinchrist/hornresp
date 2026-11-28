"""Hornresp 60.60 phase-derived outputs, preserving native sampling quirks."""
from dataclasses import dataclass
from math import isfinite, pi

from hornresp_math import complex_phase


def phase_outputs(volume_velocity: complex, drive_reference: complex = 1+0j,
                  *, zero_phase_reference: float | None = None) -> tuple[float, float]:
    """0x010d8070: (display degrees, group-delay reference radians).

    Front output uses its mouth Q. Combined output uses front Q minus the
    native rear Q and passes filter phase as zero_phase_reference: only that
    branch substitutes filter phase when the computed phase is exactly zero.
    drive_reference is the main solver's unfiltered voltage reference (real in
    ordinary voltage mode), not the filtered terminal voltage.
    """
    if not all(isfinite(v) for v in (volume_velocity.real, volume_velocity.imag,
                                     drive_reference.real, drive_reference.imag)):
        raise ValueError('Flow and source reference must be finite')
    if zero_phase_reference is not None and not isfinite(zero_phase_reference):
        raise ValueError('Zero-phase reference must be finite')
    phase = complex_phase(1j * volume_velocity) - complex_phase(drive_reference)
    if abs(phase) > pi:
        phase -= ((phase > 0) - (phase < 0)) * 2 * pi
    reference = zero_phase_reference if phase == 0 and zero_phase_reference is not None else phase
    return phase / pi * 180, reference


def frequency_grid(frequency_scale: float = 10) -> tuple[float, ...]:
    """0x007aff60..0x007b0534: 545 samples, native indices -10 through 534.

    The last two guard samples deliberately differ from the logarithmic grid.
    Returned position 11 is native index 1 (the first logarithmic sample).
    """
    if not isfinite(frequency_scale) or frequency_scale <= 0:
        raise ValueError('Frequency scale must be positive and finite')
    return tuple(v * frequency_scale / 10 for v in (.8, .9, *range(1, 10))) + tuple(
        frequency_scale * 10 ** ((i - 1) / 161) for i in range(1, 533)
    ) + (20000 * frequency_scale / 10, 20000.1 * frequency_scale / 10)


def clean_group_delay(samples) -> tuple[float, ...]:
    """0x010f2cb0: sequential chart-column-6 cleanup, including guard samples.

    Input spans native -10 through right+2. Only -8 through right+1 change;
    each iteration sees replacements made by earlier iterations.
    """
    values = list(samples)
    if len(values) < 4 or not all(isfinite(v) for v in values):
        raise ValueError('Require at least four finite samples including guards')
    for i in range(2, len(values) - 1):
        difference = abs(values[i] - values[i - 2])
        residual = abs((values[i] + values[i - 1]) + values[i + 1] - values[i - 2] * 3)
        if residual < difference * 1.2000000000000002 and difference > 50:
            values[i] = values[i - 1]
    return tuple(values)


def unwrap_phase(samples) -> tuple[float, ...]:
    """0x010fa925..0x010faaba: native fixed-360 chart phase, in degrees.

    Input spans native -10 through right+1; output starts at -8. Exact +/-180
    jumps are unchanged, and each larger jump changes the winding only once.
    This is separate from the extrapolated, rtcRound-dependent phase series.
    """
    values = tuple(samples)
    if len(values) < 3 or not all(isfinite(v) for v in values):
        raise ValueError('Require at least three finite samples including guards')
    winding = 0
    result = []
    for i in range(2, len(values)):
        jump = values[i] - values[i - 1]
        if jump > 180:
            winding += 1
        if jump < -180:
            winding -= 1
        result.append(values[i] - 360 * winding)
    return tuple(result)


def group_delay(frequency_hz: float, phase_at_frequency, frequency_scale: float = 10):
    """0x010ee6f0: return the two native group-delay outputs in milliseconds.

    phase_at_frequency(f) supplies (display_phase_degrees, reference_phase_radians),
    the native globals 0x1187740 and 0x118745c. Their upstream conventions are
    caller-dependent; these are not arbitrary textbook transfer-function phases.
    The reference output uses a fixed 0.2-Hz divisor even when scale differs
    from its default 10. Only an upward jump exceeding 270 degrees is adjusted.
    """
    if not isfinite(frequency_hz) or not isfinite(frequency_scale) or frequency_scale <= 0:
        raise ValueError("Frequency must be finite and frequency scale positive and finite")
    low_frequency = frequency_hz - (frequency_scale * .1) / 10
    high_frequency = low_frequency + (frequency_scale * .2) / 10
    if low_frequency <= 0:
        raise ValueError("The native difference interval must stay above zero frequency")
    low, reference_low = phase_at_frequency(low_frequency)
    high, reference_high = phase_at_frequency(high_frequency)
    reference_low = reference_low / pi * 180
    reference_high = reference_high / pi * 180
    if high - low > 270:
        high -= 360
    delay = (-(high - low) / ((frequency_scale * .2) / 10)) * 1000 / 360
    if reference_high - reference_low > 270:
        reference_high -= 360
    reference_delay = (-(reference_high - reference_low) / .2) * 1000 / 360
    return delay, reference_delay



@dataclass(frozen=True)
class DelayChart:
    frequencies_hz: tuple[float, ...]
    delay: tuple[float, ...]
    one_period_limit: tuple[float, ...]
    futtrup_limit: tuple[float, ...]
    propagation_delay_ms: float
    per_period: bool
    sound_speed_cm_s: float = 34400


def delay_chart(frequencies_hz, group_delay_ms, *, per_period=False, sound_speed_cm_s=34400):
    """0x8fd640 chart and its 1/f and Futtrup guides, in ms or periods."""
    frequencies, delays = tuple(frequencies_hz), tuple(group_delay_ms)
    if (len(frequencies) != 532 or len(delays) != 532 or not all(map(isfinite, delays))
            or not all(isfinite(f) and f > 0 for f in frequencies)):
        raise ValueError('Use the 532 positive chart frequencies and their group delays')
    if not isfinite(sound_speed_cm_s) or sound_speed_cm_s <= 0:
        raise ValueError('Chart sound speed must be finite and positive')
    offset = sorted(delays[482:532])[24]  # 0x1185210 lower median of indices 483..532
    knee = 1160.6 / (5.6413 * 1000**.81511 - 1000) - 1
    simple, futtrup, values = [], [], []
    for f, delay in zip(frequencies, delays):
        scale = f/1000 if per_period else 1
        one_period = 1000/f
        threshold = 1160.6/(5.6413*f**.81511-f) if f < 1000 else one_period + knee
        values.append(delay*scale)
        simple.append((one_period+offset)*scale)
        futtrup.append((threshold+offset)*scale)
    return DelayChart(frequencies, tuple(values), tuple(simple), tuple(futtrup), offset, per_period, sound_speed_cm_s)
