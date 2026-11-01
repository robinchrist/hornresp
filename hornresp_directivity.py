"""Hornresp's integer-degree cosine and piston patterns and level corrections.

These reproduce internal calculations and the L12 piston caller's cm²/cm/s
binding. Singular numeric inputs raise Python errors.
"""

from math import cos, isfinite, pi, sin, sqrt

from hornresp_math import real_log10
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
    caller selects driver Sd (0x1187950) or rear vent Ap (0x1188534).
    """
    if not 0 <= angle <= maximum_angle or step <= 0:
        raise ValueError('Require 0 <= angle <= maximum_angle and positive step')
    radius = sqrt(internal_area / pi)
    ka = radius * (((pi + pi) * frequency) / sound_speed)
    pattern = [1.0]
    for i in range(1, maximum_angle + 1):
        u = ka * sin((i / 180) * pi)
        pattern.append(min(1.0, abs((2 * real_bessel_j1(u)) / u)))
    correction = _integrated_correction(pattern, step, pi)
    if radiation_mode == 4:
        correction = 10 * real_log10(1 + ka * ka)
    correction += 20 * real_log10(pattern[angle] / pattern[0])
    return pattern, correction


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

    A vented rear output uses Ap; otherwise this branch uses driver Sd. This
    branch is not a generic horn-mouth directivity model. The correction in dB
    adds to the caller's power-reference SPL, not its local mouth pressure.
    """
    maximum, step = directivity_grid(radiation_mode)
    area = driver_area_cm2 if rear_port_area_cm2 is None else rear_port_area_cm2
    if (not all(isfinite(v) and v > 0 for v in (frequency_hz, area, sound_speed_cm_s))
            or not isinstance(angle_degrees, int) or not 0 <= angle_degrees <= maximum):
        raise ValueError('Require positive finite frequency, area and sound speed, and an integer angle in range')
    return piston_directivity(frequency_hz, area, sound_speed_cm_s, angle_degrees,
                              maximum, step, radiation_mode)
