"""VT_R8 rounding recovered from the six supplied KB924053 OLEAUT32 builds."""
from math import copysign, isfinite, trunc


def round_r8(value: float, digits: int = 0) -> float:
    """Original VarR8Round under VB's nearest/53-bit x87 environment.

    The supplied VB reset initializes x87 then selects 53-bit precision. Each
    OLEAUT build multiplies by 10**digits, stores binary64, rounds to an integer
    using FRNDINT, stores again, then divides. Exact scaled ties choose even;
    this is a different operation from rounding a binary float as decimal text.
    Digits outside0..22 raise ValueError here (native HRESULT E_INVALIDARG).
    NaN/infinities, signed zero and magnitudes>=1e16 retain native behavior.
    """
    if not isinstance(digits, int) or isinstance(digits, bool) or not 0 <= digits <= 22:
        raise ValueError('OLEAUT R8 rounding requires integer digits from0 through22')
    value = float(value)
    if not isfinite(value) or abs(value) >= 1e16:
        return value
    scale = float(10 ** digits)
    scaled = value * scale
    whole = trunc(scaled)
    remainder = abs(scaled - whole)
    if remainder > .5 or (remainder == .5 and whole & 1):
        whole += 1 if scaled > 0 else -1
    result = whole / scale
    return copysign(result, value) if result == 0 else result


def prepare_temperature_c(value: float) -> float:
    """Original numeric temperature formatting with literal0, then R8 coercion.

    The formatter first canonicalizes R8 to15 significant decimal digits and
    rounds halfway magnitudes upward; this differs from rtcRound's even ties.
    Formatted zero loses a negative sign, as in the supplied original runtime.
    """
    value = float(value)
    if not isfinite(value):
        raise ValueError('Temperature must be finite')
    if value == 0:
        return 0.0
    from decimal import ROUND_HALF_UP
    from hornresp_driver_conversion import _canonical_decimal

    rounded = _canonical_decimal(abs(value)).to_integral_value(rounding=ROUND_HALF_UP)
    return copysign(float(rounded), value) if rounded else 0.0
