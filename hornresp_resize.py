"""Original Resize Current Design arithmetic (0x843f16–0x84ad83).

This prepared numeric boundary uses the original input-control indices, not a
DAT record layout. Values are before the subsequent UI formatter and writes.
"""
from dataclasses import dataclass
from math import isfinite, sqrt
from typing import Mapping


@dataclass(frozen=True)
class ResizeResult:
    values: dict[int, float]
    factor: float
    limit_flags: int


# The numeric input controls read by 0x8414b0, in original evaluation order.
RESIZE_FIELDS = (1, 2, 4, 5, 8, 9, 12, 13, 16, 17, 6, 10, 14, 18,
                 7, 11, 15, 20, 21, 22, 23, 24, 25, 26, 28, 31, 29, 32, 30, 33)


def resize_parameters_numeric(values: Mapping[int, float], captions: Mapping[int, str],
                              factor: float | None = None, *, new_area_cm2: float | None = None,
                              new_resistance: float | None = None) -> ResizeResult:
    """Compute native candidate values and six limit flags, before UI formatting.

    Require all RESIZE_FIELDS, with numeric prepared inputs in original units.
    Field 28 is the original prepared buffer value (already /1000 when its
    caller selects the non-volume branch). Captions are the original labels;
    profile/port/chamber selectors change scaling. Exactly one of factor or
    new_area_cm2 is required. New Sd selects sqrt(new Sd / old Sd).

    Flag bits: 0/1 factor too small/large; 2/3 factor or Re too small/large;
    4/5 new Re too small/large. Nonzero flags preserve a rejected native
    candidate; callers must not apply it. Values absent from the result are
    untouched by the selected branch. Text parsing/display formatting is separate.
    """
    if set(values) != set(RESIZE_FIELDS):
        raise ValueError('Require exactly the prepared RESIZE_FIELDS')
    if not all(isfinite(v) and v >= 0 for v in values.values()):
        raise ValueError('Prepared parameters must be finite and nonnegative')
    if values[20] <= 0 or values[23] <= 0:
        raise ValueError('Original Sd and Re must be positive')
    if (factor is None) == (new_area_cm2 is None):
        raise ValueError('Specify exactly one resize factor or new driver area')
    entered = new_area_cm2 if factor is None else factor
    if not isfinite(entered) or entered <= 0:
        raise ValueError('Resize input must be positive and finite')
    if new_area_cm2 is not None:
        factor = sqrt(new_area_cm2 / values[20])
    resistance = values[23] if new_resistance is None else new_resistance
    if not isfinite(resistance) or resistance <= 0:
        raise ValueError('New Re must be positive and finite')
    if values[22] == 0 or values[25] == 0:
        raise ZeroDivisionError('Original resize lower-bound calculation divides by Mmd/Rms')
    result = {}
    flags = 0
    maximum = 99999.99000000001

    def store(field, value, *, lower=.01, upper=maximum, allow_zero=True,
              low_bit=0, high_bit=1):
        nonlocal flags
        result[field] = value
        if (not allow_zero or values[field] > 0) and value < lower:
            flags |= 1 << low_bit
        if value > upper:
            flags |= 1 << high_bit

    def scale(field, power, **options):
        store(field, values[field] * factor**power, **options)

    for field, label in ((4, 'Vc1'), (8, 'Vc2'), (12, 'Vc3')):
        scale(field, 3 if captions.get(field) == label else 2)
    scale(5, 1 if captions.get(5) == 'Lc1' else 2,
          upper=999999.9 if captions.get(5) != 'Lc1' and captions.get(6) in ('Hyp', 'Lec') else maximum)
    scale(9, 1 if captions.get(9) == 'Lc2' else 2)
    scale(13, 1 if captions.get(13) in ('Lc3', 'Lo1') else 2)
    scale(16, 2)
    scale(17, 1 if captions.get(17) == 'Lo2' else 2)
    for field, label in ((6, 'Ap1'), (10, 'Ap2'), (14, 'Ap3')):
        scale(field, 2 if captions.get(field) == label else 1)
    scale(18, 1)
    if captions.get(6) in ('Lec', 'Sph', 'Tra'):
        store(7, values[7] / factor)
    elif captions.get(7) == 'Lp1':
        scale(7, 1)
    if captions.get(6) == 'Rad' or captions.get(11) == 'Lp2':
        scale(11, 1)
    if captions.get(15) == 'Lp3':
        scale(15, 1)
    scale(20, 2, allow_zero=False)
    store(24, (values[24] * factor) * sqrt(resistance / values[23]),
          allow_zero=False, low_bit=2, upper=float('inf'))
    # Native Bl upper check reads the still-empty voltage candidate, so does not flag Bl.
    store(21, values[21] / factor, lower=9.99e-99, upper=9.99e99,
          allow_zero=False)
    scale(25, 2, allow_zero=False)
    scale(22, 3, allow_zero=False)
    store(26, ((values[26] * factor) * resistance) / values[23],
          lower=0, high_bit=3)
    scale(28, 3 if captions.get(29) == 'Vrc' else 2)
    scale(31, 1)
    if captions.get(29) == 'Fr':
        result[29] = values[29]
    else:
        scale(29, 2)
    if captions.get(32) == 'Cmp':
        store(32, values[32] / factor, lower=9.99e-99, upper=9.99e99,
              allow_zero=False)
    else:
        scale(32, 1)
    scale(30, 2 if captions.get(30) == 'S9' else 3,
          upper=maximum if captions.get(30) == 'S9' else 999999.9)
    scale(33, 2 if captions.get(33) in ('Atc', 'Rmp') else 1)
    store(1, values[1] * sqrt(resistance / values[23]), low_bit=4, high_bit=5)
    store(2, (values[2] * resistance) / values[23], low_bit=4, high_bit=5)
    result[23] = resistance
    return ResizeResult(result, factor, flags)


def _format_parameter(value, pattern):
    from decimal import Decimal, ROUND_HALF_UP, localcontext
    from hornresp_driver_conversion import _canonical_decimal, _scientific_compliance
    if pattern == 3:
        return _scientific_compliance(value)[1]
    if value == 0:
        return 0.0
    with localcontext() as context:
        context.prec = 100
        rounded = _canonical_decimal(abs(value)).quantize(Decimal(1).scaleb(-pattern), rounding=ROUND_HALF_UP)
    return float(rounded) * (-1 if value < 0 and rounded else 1)


def resize_parameters(values: Mapping[int, float], captions: Mapping[int, str],
                      factor: float | None = None, *, new_area_cm2: float | None = None,
                      new_resistance: float | None = None) -> dict[int, float]:
    """Return the original formatted numeric field updates for a prepared design.

    Controls use RESIZE_FIELDS indices and the original captions, including
    system selector 27 (BP6/BP8/DBR/ABC). Unwritten controls are absent. Reject
    native limit failures before returning updates; the input mapping is unchanged.
    This boundary does not run the Windows dialog or persist a DAT record.
    """
    from hornresp_rounding import round_r8
    candidate = resize_parameters_numeric(values, captions, factor,
        new_area_cm2=new_area_cm2, new_resistance=new_resistance)
    entered = new_area_cm2 if factor is None else factor
    resistance = values[23] if new_resistance is None else new_resistance
    if candidate.limit_flags or not .01 <= entered <= 99999.99000000001 or not .01 <= resistance <= 99999.99000000001:
        raise ValueError(f'Resize violates native limits (flags={candidate.limit_flags})')
    updates = dict(candidate.values)
    if captions.get(6) != 'Rad' and captions.get(27) not in ('BP6', 'BP8', 'DBR', 'ABC'):
        updates.pop(11, None)
    elif 11 not in updates:
        updates[11] = 0.0
    if captions.get(27) not in ('BP8', 'ABC'):
        updates.pop(15, None)
    elif 15 not in updates:
        updates[15] = 0.0
    if captions.get(6) in ('Lec', 'Tra') and candidate.factor > 1:
        updates[7] = round_r8(updates[7], 2) - .01
    for field, value in updates.items():
        pattern = 3 if field == 21 or (field == 32 and captions.get(32) == 'Cmp') else 2
        if field in (5, 30) and value > 99999.99000000001:
            pattern = 1
        updates[field] = _format_parameter(value, pattern)
    return updates
