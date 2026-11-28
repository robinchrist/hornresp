"""Hornresp 60.60 main chart and directivity-index file exports."""

from decimal import Decimal, ROUND_HALF_UP, localcontext
from math import isfinite, pi, sqrt
from typing import Literal

from hornresp_geometry_tools import _construction_decimal
from hornresp_math import complex_phase
from hornresp_polar import DirectivityCurve


_HEADERS = {
    'all': ('Freq (hertz)', 'Ra (norm)', 'Xa (norm)', 'Za (norm)', 'SPL (dB)',
            'Ze (ohms)', 'Xd (mm) ', 'WPhase (deg)', 'UPhase (deg)', 'CPhase (deg)',
            'Delay (msec)', 'Efficiency (%)', 'Ein (volts)', 'Pin (watts)',
            'Iin (amps)', 'ZePhase (deg)'),
    'spl': ('Freq (hertz)', 'SPL (dB)', 'WPhase (deg)'),
    'ze': ('Freq (hertz)', 'Ze (ohms)', 'ZePhase (deg)'),
    'za': ('Freq (hertz)', 'Za (ohms)', 'ZaPhase (deg)'),
    'di': ('Freq (hertz)', 'DI'),
}
_FORMATS = {'all': ('txt', 'csv'), 'spl': ('txt', 'frd'), 'ze': ('txt', 'zma'),
            'za': ('txt', 'csv'), 'di': ('txt', 'csv')}


def _export_settings(chart, file_format, decimal):
    file_format = file_format.removeprefix('.').lower()
    if file_format not in _FORMATS[chart]:
        raise ValueError(f'{chart} export supports {" or ".join(_FORMATS[chart])}')
    if decimal not in ('.', ','):
        raise ValueError('Choose a decimal point or comma')
    delimiter = (';' if decimal == ',' else ',') if file_format == 'csv' else '\t'
    return file_format, delimiter


def _ascii_rows(delimiter, rows):
    return ''.join(delimiter.join(row) + '\r\n' for row in rows).encode('ascii')


def _chart_decimal(value, decimal, digits=6, width=0):
    if not isfinite(value):
        raise ValueError('Chart export requires finite sample values')
    text = _construction_decimal(value, '.')
    if digits != 6:
        with localcontext() as context:
            number = Decimal(text)
            context.prec = max(32, number.adjusted()+digits+3)
            number = number.quantize(Decimal(1).scaleb(-digits), rounding=ROUND_HALF_UP)
            text = format(number if number else abs(number), 'f')
    text = text.replace('.', decimal)
    return text[-width:].ljust(width) if width else text


def _za(point):
    if point.throat_impedance is None:
        raise ValueError('Acoustic impedance export requires prepared throat impedance samples')
    native = point.throat_impedance.normalized
    resistance = min(max(native.real, -990.0), 990.0)
    return complex(resistance, native.imag)


def _ze(point):
    impedance = point.main_driver.input_electrical_impedance
    if impedance is None:
        impedance = point.main_driver.system_electrical_impedance
    return abs(impedance), complex_phase(impedance)/pi*180


def _export_values(point, chart, wrapped, unwrapped, delay, valid):
    f = point.frequency_hz
    if chart == 'spl':
        return f, point.spl, unwrapped
    if chart == 'ze':
        return f, *_ze(point)
    za = _za(point)
    magnitude = sqrt(za.real**2 + za.imag**2)
    if chart == 'za':
        # 0xfcb840 passes Xa as the real argument to 0x10ee450.
        return f, magnitude, complex_phase(complex(za.imag, za.real))/pi*180
    ze, ze_phase = _ze(point)
    main = point.main_driver
    efficiency = point.power_report.efficiency_percent if point.power_report is not None else None
    # The original Print File argument order differs from several heading slots.
    return (f, za.imag, za.real, magnitude, point.spl if valid else ' '*8, ze,
            main.peak_displacement_mm, unwrapped, -unwrapped, wrapped, delay,
            0 if efficiency is None else efficiency, main.terminal_voltage_magnitude,
            main.electrical_power, abs(main.system_current), ze_phase)


def export_chart_data(sweep, chart: Literal['all', 'spl', 'ze', 'za'] = 'all', *,
                      file_format='txt', decimal='.', valid_samples=None) -> bytes:
    """Render a HornSweep in the original main chart file layout.

    Chart samples include native right+1. An optional visibility mask spans
    those 533 export samples and affects only the SPL cells or rows.
    """
    if chart not in ('all', 'spl', 'ze', 'za'):
        raise ValueError('Choose all, spl, ze or za')
    file_format, delimiter = _export_settings(chart, file_format, decimal)
    points = sweep.responses[11:-1]
    mask = (True,)*len(points) if valid_samples is None else tuple(valid_samples)
    if len(mask) != len(points) or any(type(valid) is not bool for valid in mask):
        raise ValueError('SPL mask must contain one Boolean per exported sample')
    rows = [_HEADERS[chart]]
    if chart == 'all':
        rows.append(())
    digits = {'all': (6,)*16, 'spl': (2,2,2), 'ze': (2,2,2), 'za': (2,3,2)}[chart]
    width = 0 if chart == 'all' or file_format == 'csv' else 8
    printed_decimal = decimal if width == 0 else '.'
    for i, (point, valid) in enumerate(zip(points, mask)):
        if chart == 'spl' and not valid:
            continue
        values = _export_values(point, chart, sweep.phase_degrees[i+11],
                                sweep.unwrapped_phase_degrees[i+9], sweep.group_delay_ms[i+11], valid)
        rows.append(tuple(value if isinstance(value, str)
                          else _chart_decimal(value, printed_decimal, precision, width)
                          for value, precision in zip(values, digits)))
    return _ascii_rows(delimiter, rows)


def export_directivity_index(curve: DirectivityCurve, *, file_format='txt', decimal='.') -> bytes:
    """Render the DI chart, including its native right+1 frequency."""
    _, delimiter = _export_settings('di', file_format, decimal)
    if curve.quantity != 'Directivity index (dB)' or len(curve.frequencies_hz) != len(curve.values):
        raise ValueError('Pass the Directivity Index curve from calculate_directivity')
    rows = [_HEADERS['di']]
    rows.extend((_chart_decimal(frequency, decimal, 2, 8), _chart_decimal(index, decimal, 4, 9))
                for frequency, index in zip(curve.frequencies_hz, curve.values))
    return _ascii_rows(delimiter, rows)
