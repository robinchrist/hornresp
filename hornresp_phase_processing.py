"""Hornresp10fa3b0 phase extrapolation and amplitude-window time correction."""
from dataclasses import dataclass
from math import isfinite, pi

from hornresp_math import real_log10
from hornresp_rounding import round_r8


def extrapolated_phase(frequencies, phase_degrees, alternate: bool = False) -> tuple[float, ...]:
    """Return native1188838 radians, spanning native-10 through right+1.

    The first two samples seed a frequency-based linear extrapolation. Each
    later raw phase is shifted by the nearest integer multiple of2*pi (or pi
    when native flag1188428 is set). rtcRound uses the qualified supplied-runtime
    nearest53 behavior. This is independent of the fixed360-degree phase series.
    """
    frequencies, phases = tuple(frequencies), tuple(phase_degrees)
    if (len(frequencies) != len(phases) or len(phases) < 3
            or not all(isfinite(v) for v in frequencies+phases)
            or frequencies[0] <= 0
            or any(a >= b for a,b in zip(frequencies,frequencies[1:]))):
        raise ValueError('Require matching finite phase/frequency series with at least three increasing positive frequencies')
    result = [phases[0]/180*pi, phases[1]/180*pi]
    period = pi * (1 if alternate else 2)
    for i in range(2,len(phases)):
        slope = (result[i-1]-result[i-2]) / (frequencies[i-1]-frequencies[i-2])
        predicted = result[i-1] + (frequencies[i]-frequencies[i-1]) * slope
        raw = phases[i]/180*pi
        winding = round_r8((predicted-raw)/period,0)
        result.append(raw + winding*period)
    return tuple(result)


@dataclass(frozen=True)
class ExcessPhase:
    delay_ms: float
    phase_radians: tuple[float, ...]  # native-8 through right+1
    band_start: int                  # positions in the supplied series, inclusive
    band_stop: int
    squared_sum: float
    centered_absolute_squared_sum: float


def excess_phase(frequencies, phase_degrees, spl_db, alternate: bool = False) -> ExcessPhase:
    """0x10faaba..0x10fb1c7: time correction and native phase sums.

    Inputs include the two native-10/-9 phase guards and end at right+1. The
    ordinary path uses the full SPL peak and last sample above peak-20log10(4).
    alternate uses the first drop below that band, also selecting pi-period
    extrapolation through flag1188428. Return processed phases starting at-8.
    Reject missing/degenerate band endpoints instead of reading outside arrays
    as the native unguarded index fallback can do on such prepared inputs.
    """
    frequencies, phases, levels = tuple(frequencies), tuple(phase_degrees), tuple(spl_db)
    unwrapped = extrapolated_phase(frequencies,phases,alternate)
    if len(levels) != len(phases) or not all(isfinite(v) for v in levels):
        raise ValueError('SPL must match the finite phase/frequency series')
    threshold = 20 * real_log10(4)
    peak = -999.0
    if alternate:
        upper = None
        for i in range(2,len(levels)):
            if peak-levels[i] > threshold:
                upper = i
                break
            if peak < levels[i]:
                peak = levels[i]
        if upper is None:
            raise ValueError('Alternate native phase window requires a falling SPL band crossing')
    else:
        peak = max(peak,*levels[2:])
        upper = next((i for i in range(len(levels)-1,1,-1) if levels[i] > peak-threshold),None)
    lower = next((i for i in range(2,len(levels)) if levels[i] > peak-threshold),None)
    if lower is None or upper is None:
        raise ValueError('Native phase window has no valid SPL band endpoints')
    if frequencies[upper]-frequencies[lower] == 0:
        upper += 1
    if upper >= len(phases) or upper < lower:
        raise ValueError('Native phase window extends beyond the supplied series')
    slope = -(unwrapped[upper]-unwrapped[lower]) / (frequencies[upper]-frequencies[lower])
    if slope < 0:
        slope = 0.0
    delay = min(slope*1000/(pi+pi),100)
    correction = delay*(pi+pi)/1000
    excess = tuple(unwrapped[i]+correction*frequencies[i] for i in range(2,len(phases)))
    squared = centered = 0.0
    for i in range(lower,upper+1):
        value = excess[i-2]
        squared += value**2
        centered += (abs(value)-pi*.75)**2
    return ExcessPhase(delay,excess,lower,upper,squared,centered)
