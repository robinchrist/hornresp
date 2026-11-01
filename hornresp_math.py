"""Recovered Hornresp 60.60 numerical primitives; see analysis/equations.md.

These reproduce the mathematical expressions for finite numeric inputs, not
VB6 Variant coercion, runtime exceptions, or x87 bit-level rounding.
"""

from decimal import Decimal, localcontext, ROUND_HALF_EVEN
from math import atan, cos, exp, frexp, log, pi, sin, sqrt


def _extended(value):
    """Round a Decimal to the x87 register's 64 significant binary bits."""
    if not value:
        return value
    exponent = frexp(float(value))[1]
    if abs(value) < Decimal(2) ** (exponent - 1):
        exponent -= 1
    unit = Decimal(2) ** (exponent - 64)
    return (value / unit).to_integral_value(rounding=ROUND_HALF_EVEN) * unit


def _sqrt_one_plus_imaginary(imaginary):
    """AEE890/C05FB0 keep both nested roots in registers before the spill."""
    with localcontext() as context:
        context.prec = 85
        magnitude = _extended(Decimal(1 + imaginary * imaginary).sqrt())
        real = float(_extended((_extended(magnitude + 1) / 2).sqrt()))
        imag = float(_extended((_extended(magnitude - 1) / 2).sqrt()))
    return complex(real, ((imaginary > 0) - (imaginary < 0)) * imag)


def _extended_complex_trig(z):
    """1116AF0/1117010 register arithmetic for cancellation-sensitive Bessel.

    Exponentials spill to binary64 first; the trig value, sum and product keep
    64 binary significant bits until the final component store.
    """
    positive, negative = exp(z.imag), exp(-z.imag)
    with localcontext() as context:
        context.prec = max(85, Decimal(z.real).adjusted() + 85)
        # Additional digits only support reduction of large finite arguments.
        circle_pi = Decimal('3.141592653589793238462643383279502884197169399375105820974944592307816406286')
        angle = Decimal(z.real) % (2 * circle_pi)
        if angle > circle_pi:
            angle -= 2 * circle_pi
        if angle < -circle_pi:
            angle += 2 * circle_pi
        sine = sine_term = angle
        cosine = cosine_term = Decimal(1)
        for n in range(1, 100):
            sine_term *= -angle * angle / ((2 * n) * (2 * n + 1))
            cosine_term *= -angle * angle / ((2 * n - 1) * (2 * n))
            sine += sine_term
            cosine += cosine_term
            if abs(sine_term) < Decimal('1e-75') and abs(cosine_term) < Decimal('1e-75'):
                break
        sine, cosine = _extended(sine), _extended(cosine)
        total = _extended(Decimal(positive) + Decimal(negative))
        difference = _extended(Decimal(positive) - Decimal(negative))
        return (complex(float(_extended(cosine * total) / 2),
                        float(_extended(-sine * difference) / 2)),
                complex(float(_extended(sine * total) / 2),
                        float(_extended(cosine * difference) / 2)))


def inverse_sine(x: float) -> float:
    """0x010b0c00: atan ratio below 1; inputs >= 1 return pi/2.

    The native expression is singular at -1; no symmetric clamp is added.
    """
    return atan(x / sqrt(1 - x * x)) if x < 1 else pi / 2


def inverse_cosine(x: float) -> float:
    """0x010b0dd0: atan ratio with pi/2 at zero, without quadrant correction.

    Negative inputs produce a nonpositive angle, unlike the usual acos branch.
    """
    return pi / 2 if x == 0 else atan(sqrt(1 - x * x) / x)


def complex_cos(z: complex) -> complex:
    """0x01116af0: cosine of x + i*y, with x in radians."""
    positive = exp(z.imag)
    negative = exp(-z.imag)
    return complex(
        cos(z.real) * (negative + positive) / 2.0,
        -sin(z.real) * (positive - negative) / 2.0,
    )


def complex_sin(z: complex) -> complex:
    """0x01117010: sine of x + i*y, with x in radians."""
    positive = exp(z.imag)
    negative = exp(-z.imag)
    return complex(
        sin(z.real) * (negative + positive) / 2.0,
        cos(z.real) * (positive - negative) / 2.0,
    )


def real_cosh(x: float) -> float:
    """0x0111b240: explicit exponential definition of hyperbolic cosine."""
    return (exp(x) + exp(-x)) / 2.0


def real_sinh(x: float) -> float:
    """0x0111b370: explicit exponential definition of hyperbolic sine."""
    return (exp(x) - exp(-x)) / 2.0


def real_log10(x: float) -> float:
    """0x010b25e0: natural logarithm divided by the stored log(10)."""
    return log(x) / log(10.0)


def complex_phase(z: complex) -> float:
    """0x010ee450: quadrant-corrected phase, with phase(0)=0 and phase(-x)=pi.

    Preserve atan(imag/real) and explicit axis branches; signed zero does not
    select the negative-pi side of the branch cut in the original code.
    """
    real, imaginary = z.real, z.imag
    sign = (imaginary > 0) - (imaginary < 0)
    if real < 0 and imaginary == 0:
        return pi
    if real == 0:
        return sign * pi / 2
    angle = atan(imaginary / real)
    if real < 0:
        angle += sign * pi
    return angle


def complex_sqrt(z: complex) -> complex:
    """0x011171d0, including its zero result on the negative real axis.

    The native routine multiplies the imaginary magnitude by VB Sgn(imag).
    Unlike cmath.sqrt, Sgn(0) makes the negative-real-axis result zero.
    """
    magnitude = sqrt(z.real * z.real + z.imag * z.imag)
    sign = (z.imag > 0) - (z.imag < 0)
    return complex(sqrt((magnitude + z.real) / 2),
                   sign * sqrt((magnitude - z.real) / 2))


def complex_divide(numerator: complex, denominator: complex) -> tuple[complex, complex]:
    """0x011344a0 / 0x01134720: return quotient and mutated denominator.

    Each zero denominator component is independently replaced by 10**-99.
    Returning the adjusted value explicitly preserves the native by-reference
    side effect without attempting to mutate an immutable Python complex.
    """
    c = denominator.real if denominator.real != 0 else 1e-99
    d = denominator.imag if denominator.imag != 0 else 1e-99
    a, b = numerator.real, numerator.imag
    divisor = c * c + d * d
    return complex((a * c + b * d) / divisor, (b * c - a * d) / divisor), complex(c, d)


def complex_magnitude(z: complex) -> float:
    """0x011169b0: explicit squared sum, without hypot's overflow protection."""
    return sqrt(z.real ** 2 + z.imag ** 2)


def complex_log(z: complex) -> complex:
    """0x01116cb0: log magnitude and atan(y/x), without quadrant correction.

    The real component must be nonzero; this deliberately differs from cmath.
    """
    return complex(log(complex_magnitude(z)), atan(z.imag / z.real))


def complex_real_power(z: complex, exponent: float) -> complex:
    """0x01116e00: real power using the native uncorrected atan(y/x) angle."""
    magnitude = sqrt(z.real * z.real + z.imag * z.imag) ** exponent
    angle = exponent * atan(z.imag / z.real)
    return magnitude * complex(cos(angle), sin(angle))
