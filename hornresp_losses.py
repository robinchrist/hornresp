"""Propagation-array preparation recovered from 0x00aee890–0x00aefa66.

Sound speed is in cm/s and density in g/cm³. The additional density is in
kg/m³. The material parameter at object field +2824 remains to be identified.
"""

from math import pi

from hornresp_math import complex_sqrt, _sqrt_one_plus_imaginary


def propagation_values(frequency: float, sound_speed: float, density: float,
                       density_si: float, material_parameter: float,
                       enabled: bool) -> tuple[complex, complex]:
    """Return k, Z as stored by the native prefix (array element 2).

    density_si is the numeric Variant at 0x1187054, initialized as 1000*density.
    material_parameter is element 1 of the array at object field +2824; its
    UI identity and units remain unverified. Defaults are 34400, .001205, 1.205
    for sound_speed, density and density_si respectively.
    """
    omega = 2 * pi * frequency
    reference_k = omega / sound_speed
    if not enabled:
        return complex(reference_k), complex(density * sound_speed)
    thermal_root = _sqrt_one_plus_imaginary(-omega * (3.1 * density_si / material_parameter))
    viscous_root = _sqrt_one_plus_imaginary(-omega * (2.1 * density_si / material_parameter))
    # Preserve the native scalar divisions; complex division changes amplified ulps.
    norm = thermal_root.real * thermal_root.real + thermal_root.imag * thermal_root.imag
    thermal = complex(1 + (0.403 * thermal_root.real) / norm,
                      (-0.403 * thermal_root.imag) / norm)
    norm = viscous_root.real * viscous_root.real + viscous_root.imag * viscous_root.imag
    viscous = complex(1 - viscous_root.real / norm, viscous_root.imag / norm)
    product = thermal * viscous
    norm = product.real * product.real + product.imag * product.imag
    reciprocal = complex(product.real / norm, -product.imag / norm)
    impedance = density * sound_speed * complex_sqrt(reciprocal).conjugate()
    norm = viscous.real * viscous.real + viscous.imag * viscous.imag
    quotient = complex((viscous.real * thermal.real + viscous.imag * thermal.imag) / norm,
                       (viscous.real * thermal.imag - viscous.imag * thermal.real) / norm)
    wavenumber = reference_k * complex_sqrt(quotient).conjugate()
    return wavenumber, impedance
