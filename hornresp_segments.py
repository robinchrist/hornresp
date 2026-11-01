"""Segment calculations recovered from Hornresp 60.60 native instructions.

Parameters use the values already supplied to the native routine; UI unit
conversion and construction of the global propagation arrays are separate.
"""

from math import cos, exp, log, pi, sin, sqrt

from hornresp_math import complex_cos, complex_sin, complex_sqrt
from hornresp_special import complex_bessel
from hornresp_special import real_bessel_j0, real_bessel_j1, real_bessel_y0, real_bessel_y1
from hornresp_special import real_bessel_sequence


def cylindrical_transfer(area: float, length: float, wavenumber: complex,
                         native_impedance: complex) -> tuple[tuple[complex, complex], tuple[complex, complex]]:
    """0x01110ea0: four complex coefficients, in native output order.

    area and native_impedance must be nonzero. The sign of native_impedance
    follows the stored native array, not an assumed textbook convention.
    """
    angle = wavenumber * length
    diagonal = complex_cos(angle)
    sine = complex_sin(angle)
    upper = -1j * native_impedance / area * sine
    lower = -1j * area / native_impedance * sine
    return ((diagonal, upper), (lower, diagonal))


def exponential_transfer(throat_area: float, mouth_area: float, length: float,
                         wavenumber: complex, native_impedance: complex) -> tuple[tuple[complex, complex], tuple[complex, complex]]:
    """0x011116a0: exponential segment, with its exact equal-area dispatch.

    This preserves the native square-root branch behavior. A zero propagation
    root is singular here; caller-side preparation is not yet reconstructed.
    """
    if throat_area == mouth_area:
        return cylindrical_transfer(throat_area, length, wavenumber, native_impedance)
    ratio = mouth_area / throat_area
    flare = log(ratio) / (2 * length)
    propagation = complex_sqrt(wavenumber * wavenumber - flare * flare)
    sine = complex_sin(propagation * length)
    cosine = complex_cos(propagation * length)
    scale = exp(-flare * length)
    slope = flare / propagation * sine
    coupling = scale * wavenumber / propagation * sine
    upper = -1j * native_impedance / throat_area * coupling
    lower = -1j * mouth_area / native_impedance * coupling
    return ((ratio * scale * (cosine - slope), upper),
            (lower, scale * (cosine + slope)))


def lossless_exponential_transfer(throat_area: float, mouth_area: float, length: float,
                                  wavenumber: float, native_impedance: float) -> tuple[tuple[complex, complex], tuple[complex, complex]]:
    """0x010ca3b0: real-wavenumber path, including its finite cutoff branch.

    native_impedance is rho*c. At exact cutoff the original uses signed flare
    for the coupling, including a narrowing horn; keep that branch intact.
    """
    if throat_area == mouth_area:
        return cylindrical_transfer(throat_area, length, wavenumber, native_impedance)
    ratio = mouth_area / throat_area
    flare = log(ratio) / (2 * length)
    flare_length = flare * length
    scale = exp(-flare_length)
    if wavenumber == abs(flare):
        a = scale * (1 - flare_length)
        coupling = scale * flare_length
        d = scale * (1 + flare_length)
    else:
        root = sqrt(abs(wavenumber * wavenumber - flare * flare))
        angle = root * length
        if wavenumber < abs(flare):
            sine = (exp(angle) - exp(-angle)) / 2
            cosine = (exp(angle) + exp(-angle)) / 2
        else:
            sine, cosine = sin(angle), cos(angle)
        a = scale * (cosine + (-flare / root) * sine)
        coupling = (scale * wavenumber / root) * sine
        d = scale * (cosine + (flare / root) * sine)
    return ((ratio * a, -1j * native_impedance / throat_area * coupling),
            (-1j * mouth_area / native_impedance * coupling, d))


def conical_transfer(throat_area: float, mouth_area: float, length: float,
                     wavenumber: complex, native_impedance: complex) -> tuple[tuple[complex, complex], tuple[complex, complex]]:
    """0x0110f950: conical segment, retaining the native radius-equality test."""
    throat_radius = sqrt(throat_area / pi)
    mouth_radius = sqrt(mouth_area / pi)
    if throat_radius == mouth_radius:
        return cylindrical_transfer(throat_area, length, wavenumber, native_impedance)
    angle = wavenumber * length
    throat_phase = angle * throat_radius / (mouth_radius - throat_radius)
    mouth_phase = angle * mouth_radius / (mouth_radius - throat_radius)
    sine, cosine = complex_sin(angle), complex_cos(angle)
    area_scale = pi * throat_radius * mouth_radius
    a = mouth_radius / throat_radius * (cosine - sine / mouth_phase)
    b = -1j * native_impedance / area_scale * sine
    c = -1j * area_scale / native_impedance * (
        (1 + 1 / (throat_phase * mouth_phase)) * sine
        - cosine / throat_phase + cosine / mouth_phase
    )
    d = throat_radius / mouth_radius * (cosine + sine / throat_phase)
    return ((a, b), (c, d))


def parabolic_transfer(throat_area: float, mouth_area: float, length: float,
                       wavenumber: complex, native_impedance: complex) -> tuple[tuple[complex, complex], tuple[complex, complex]]:
    """0x01112b30: Bessel transfer with native cylinder/cone fallbacks."""
    if throat_area == mouth_area:
        return cylindrical_transfer(throat_area, length, wavenumber, native_impedance)
    slope = (sqrt(mouth_area / pi) - sqrt(throat_area / pi)) / length
    if abs(slope) < 0.007:
        return conical_transfer(throat_area, mouth_area, length, wavenumber, native_impedance)
    small, large = min(throat_area, mouth_area), max(throat_area, mouth_area)
    origin = length / (large / small - 1)
    near, far = wavenumber * origin, wavenumber * (origin + length)
    j0a, j1a, y0a, y1a = complex_bessel(near)
    j0b, j1b, y0b, y1b = complex_bessel(far)
    cross01 = j0a * y1b - y0a * j1b
    cross00 = j0a * y0b - y0a * j0b
    cross11 = j1a * y1b - y1a * j1b
    cross10 = j1a * y0b - y1a * j0b
    # Native Variant stores round each product before the following scale/divide.
    a = (-pi / 2) * (cross01 * far)
    pressure = -native_impedance * (cross00 * far)
    b = (pi / (2 * large)) * complex(-pressure.imag, pressure.real)
    flow = cross11 * far
    norm = native_impedance.real * native_impedance.real + native_impedance.imag * native_impedance.imag
    scale = small * pi / 2
    real = (scale * (-native_impedance.real * flow.real - native_impedance.imag * flow.imag)) / norm
    imag = (scale * (-native_impedance.real * flow.imag + native_impedance.imag * flow.real)) / norm
    c = complex(-imag, real)
    d = (small * pi / (2 * large)) * (cross10 * far)
    if throat_area > mouth_area:
        a, d = d, a
    return ((a, b), (c, d))


def lossless_parabolic_transfer(throat_area: float, mouth_area: float, length: float,
                                wavenumber: float, native_impedance: float) -> tuple[tuple[complex, complex], tuple[complex, complex]]:
    """0x010f67f0: real Bessel path; no small-slope conical fallback here."""
    if throat_area == mouth_area:
        return cylindrical_transfer(throat_area, length, wavenumber, native_impedance)
    small, large = min(throat_area, mouth_area), max(throat_area, mouth_area)
    origin = length / (large / small - 1)
    near, far = wavenumber * origin, wavenumber * (origin + length)
    j0a, j1a, y0a, y1a = real_bessel_j0(near), real_bessel_j1(near), real_bessel_y0(near), real_bessel_y1(near)
    j0b, j1b, y0b, y1b = real_bessel_j0(far), real_bessel_j1(far), real_bessel_y0(far), real_bessel_y1(far)
    cross01 = j0a * y1b - y0a * j1b
    cross00 = j0a * y0b - y0a * j0b
    cross11 = j1a * y1b - y1a * j1b
    cross10 = j1a * y0b - y1a * j0b
    a = (-pi / 2 * far) * cross01
    b = -1j * ((native_impedance / large * pi / 2) * far) * cross00
    c = -1j * ((small / native_impedance * pi / 2) * far) * cross11
    d = ((small / large * pi / 2) * far) * cross10
    if throat_area > mouth_area:
        a, d = d, a
    return ((a, b), (c, d))


def lossless_power_law_transfer(throat_area: float, mouth_area: float, length: float,
                                area_exponent: float, wavenumber: float,
                                native_impedance: float) -> tuple[tuple[complex, complex], tuple[complex, complex]]:
    """0x0112d3c0: finite fractional-order matrix, with native area sorting.

    Equal areas and a zero exponent are singular here; no cylinder fallback is
    present. Exponents between -1 and zero would use a negative native index.
    """
    if -1 < area_exponent < 0:
        raise ValueError('Native previous-order array index would be negative')
    small, large = min(throat_area, mouth_area), max(throat_area, mouth_area)
    origin = length / ((large / small)**(1 / area_exponent) - 1)
    end = origin + length
    signed_order = (area_exponent - 1) / 2
    scale = (end / origin)**signed_order
    order = abs(signed_order)
    index = int(order)
    near, far = origin * wavenumber, end * wavenumber
    pairs = []
    for argument in (near, far):
        j_values, y_values = real_bessel_sequence(order, abs(argument) if area_exponent < 0 else argument)
        j, y = j_values[index], y_values[index]
        if area_exponent < 0:
            adjacent_j, adjacent_y = j_values[index - 1], y_values[index - 1]
            if order != index:
                j, y, adjacent_j, adjacent_y = y, j, adjacent_y, adjacent_j
        else:
            j_values, y_values = real_bessel_sequence(order + 1, argument)
            adjacent_j, adjacent_y = j_values[index + 1], y_values[index + 1]
        pairs.append((j, y, adjacent_j, adjacent_y))
    ja, ya, jpa, ypa = pairs[0]
    jb, yb, jpb, ypb = pairs[1]
    cross01 = ja * ypb - ya * jpb
    cross00 = ja * yb - ya * jb
    cross11 = jpa * ypb - ypa * jpb
    cross10 = jpa * yb - ypa * jb
    a = (-pi / 2 * far) * cross01
    b = -1j * ((native_impedance / large * pi / 2) * far) * cross00
    c = -1j * ((small / native_impedance * pi / 2) * far) * cross11
    d = ((small / large * pi / 2) * far) * cross10
    if throat_area > mouth_area:
        a, d = d, a
    return ((a * scale, b * scale), (c * scale, d * scale))


def transform_impedance(matrix: tuple[tuple[complex, complex], tuple[complex, complex]],
                        load: complex) -> complex:
    """0x1114a80 / 0x1114f20 / 0x11153c0: update the native load value.

    The parabolic wrapper also records its frequency index at 0x1187318 before
    dividing by an exactly zero denominator; that diagnostic global is not
    represented by this numeric API.
    """
    (a, b), (c, d) = matrix
    return (a * load - b) / (d - c * load)


def propagate_pair(matrix: tuple[tuple[complex, complex], tuple[complex, complex]],
                   first: complex, second: complex) -> tuple[complex, complex]:
    """0x1115900 / 0x1115e90 / 0x1116420: native row-vector propagation."""
    (a, b), (c, d) = matrix
    return a * first + c * second, b * first + d * second
