"""Piston radiation and infinite-horn loads recovered from native instructions.

Use the native units: area in cm², wavenumber in cm⁻¹, sound speed in cm/s and
density in g/cm³. space_factor is the original dimensionless numeric argument.
Positive finite physical inputs are the validated domain.
"""

from math import isfinite, log, pi, sqrt

from hornresp_special import real_bessel_j1, scaled_struve_h1
from hornresp_special import real_bessel_j0, real_bessel_y0, real_bessel_y1
from hornresp_special import real_bessel_sequence


def infinite_conical_impedance(throat_area: float, mouth_area: float, length: float,
                               wavenumber: float, sound_speed: float, density: float) -> complex:
    """0x010c6a50: retain the radius-equality dispatch to a cylindrical load."""
    throat_radius = sqrt(throat_area / pi)
    mouth_radius = sqrt(mouth_area / pi)
    if throat_radius == mouth_radius:
        resistance, reactance = 1.0, 0.0
    else:
        apex_distance = (length * throat_radius) / (mouth_radius - throat_radius)
        phase = apex_distance * wavenumber
        resistance = phase**2 / (phase**2 + 1)
        reactance = phase / (phase**2 + 1)
    scale = (sound_speed * density) / throat_area
    return complex(resistance * scale, reactance * scale)


def infinite_exponential_impedance(throat_area: float, mouth_area: float, length: float,
                                   wavenumber: float, sound_speed: float, density: float) -> complex:
    """0x010c6e10: below-cutoff reactance uses the native subtractive expression."""
    flare = log(mouth_area / throat_area) / (2 * length)
    propagation_squared = wavenumber * wavenumber - flare * flare
    if propagation_squared < 0:
        resistance = 0.0
        reactance = (flare - sqrt(-propagation_squared)) / wavenumber
    else:
        resistance = sqrt(propagation_squared) / wavenumber
        reactance = flare / wavenumber
    scale = (sound_speed * density) / throat_area
    return complex(resistance * scale, reactance * scale)


def infinite_parabolic_impedance(throat_area: float, mouth_area: float, length: float,
                                 wavenumber: float, sound_speed: float, density: float) -> complex:
    """0x010f58d0: real Bessel load with exact equal-area cylinder dispatch."""
    if throat_area == mouth_area:
        resistance, reactance = 1.0, 0.0
    else:
        origin = length / (mouth_area / throat_area - 1)
        argument = origin * wavenumber
        j0, j1 = real_bessel_j0(argument), real_bessel_j1(argument)
        y0, y1 = real_bessel_y0(argument), real_bessel_y1(argument)
        denominator = j1**2 + y1**2
        resistance = 2 / ((argument * pi) * denominator)
        reactance = (j0 * j1 + y0 * y1) / denominator
    scale = (sound_speed * density) / throat_area
    return complex(resistance * scale, reactance * scale)


def infinite_power_law_impedance(throat_area: float, mouth_area: float, length: float,
                                 area_exponent: float, wavenumber: float,
                                 sound_speed: float, density: float) -> complex:
    """0x0112c740: fractional-order Bessel load; caller profile binding is pending.

    The geometry implies S(z)=S1*(1+z/origin)**area_exponent. Positive exponents
    below three reach an unchecked negative native array index and are excluded.
    """
    order = abs((area_exponent - 1) / 2)
    index = int(order)
    if 0 < area_exponent < 3:
        raise ValueError('Native previous-order array index would be negative')
    origin = length / ((mouth_area / throat_area)**(1 / area_exponent) - 1)
    argument = abs(origin * wavenumber)
    j_values, y_values = real_bessel_sequence(order, argument)
    j, y = j_values[index], y_values[index]
    if area_exponent < 0:
        next_j, next_y = real_bessel_sequence(order + 1, argument)
        adjacent_j, adjacent_y = next_j[index + 1], next_y[index + 1]
    else:
        adjacent_j, adjacent_y = j_values[index - 1], y_values[index - 1]
    ratio = (2 * order) / argument
    denominator = (ratio * j - adjacent_j)**2 + (ratio * y - adjacent_y)**2
    resistance = (2 / (argument * pi)) / denominator
    reactance = (ratio * (j**2 + y**2) - (j * adjacent_j + y * adjacent_y)) / denominator
    scale = (sound_speed * density) / throat_area
    return complex(resistance * scale, reactance * scale)


def piston_radiation_impedance(area: float, space_factor: float, wavenumber: float,
                               sound_speed: float, density: float) -> complex:
    """Return resistance + i*reactance in g/(cm⁴*s); multiply by 1e5 for SI."""
    radius = sqrt(((2 * area) / space_factor) / pi)
    argument = radius * (2 * wavenumber)
    if argument < 10:
        order = 2.0
        total = term = argument / order
        while True:
            term = (-term * argument**2) / (order * (order + 2))
            if not isfinite(term):
                raise OverflowError('Nonfinite radiation series term')
            total += term
            order += 2
            if abs(term) < 1e-12:
                break
        j1 = total
        order = 3.0
        total = term = argument**3 / order
        while True:
            term = (-term * argument**2) / (order * (order + 2))
            if not isfinite(term):
                raise OverflowError('Nonfinite radiation series term')
            total += term
            order += 2
            if abs(term) < 1e-12:
                break
        scaled_h1 = total * (2 / pi)
    else:
        j1 = real_bessel_j1(argument)
        scaled_h1 = scaled_struve_h1(argument)
    ka = wavenumber * radius
    resistance = 1 - j1 / ka
    reactance = scaled_h1 / (2 * ka**2)
    scale = (density * sound_speed) / area
    return complex(scale * resistance, scale * reactance)
