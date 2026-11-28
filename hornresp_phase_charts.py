"""Hornresp phase chart display modes and offset-delay correction."""

from dataclasses import dataclass
from math import isfinite, nan, pi

from hornresp_charts import _axes, _previous_trace, _sample_cursor
from hornresp_phase_processing import excess_phase, extrapolated_phase
from hornresp_rounding import round_r8


@dataclass(frozen=True)
class PhaseChart:
    frequencies_hz: tuple[float, ...]
    values: tuple[float, ...]
    quantity: str
    mode: str
    wrapped_degrees: tuple[float, ...]
    unwrapped_degrees: tuple[float, ...]
    offset_delay_ms: float | None = None
    corrected_unwrapped_degrees: tuple[float, ...] | None = None


def phase_chart(sweep, mode='wrapped', *, offset_delay_ms=None) -> PhaseChart:
    """0x60cbc0 display column plus standard wrapped and unwrapped readouts."""
    if mode not in ('wrapped', 'unwrapped', 'corrected'):
        raise ValueError('Phase chart mode must be wrapped, unwrapped, or corrected')
    if offset_delay_ms is not None and (
            mode != 'corrected' or not isfinite(offset_delay_ms) or offset_delay_ms < 0):
        raise ValueError('A nonnegative finite offset delay requires corrected phase mode')

    frequencies = tuple(point.frequency_hz for point in sweep.responses[11:-2])
    wrapped = sweep.phase_degrees[11:-2]
    unwrapped = sweep.unwrapped_phase_degrees[9:-1]
    if mode == 'wrapped':
        return PhaseChart(frequencies, wrapped, 'Wrapped phase (°)', mode, wrapped, unwrapped)
    if mode == 'unwrapped':
        return PhaseChart(frequencies, unwrapped, 'Unwrapped phase (°)', mode, wrapped, unwrapped)

    fitted = sweep.excess_phase
    extrapolated = sweep.extrapolated_phase_radians
    if fitted is None or extrapolated is None:
        frequencies_with_guards = tuple(point.frequency_hz for point in sweep.responses[:-1])
        raw = sweep.phase_degrees[:-1]
        fitted = excess_phase(frequencies_with_guards, raw, (point.spl for point in sweep.responses[:-1]))
        extrapolated = extrapolated_phase(frequencies_with_guards, raw)
    delay = fitted.delay_ms
    if offset_delay_ms is not None:
        selected = round_r8(offset_delay_ms, 1)
        if selected != round_r8(delay, 1):
            delay = selected
    radians_per_hz = (2*delay)*pi/1000
    polarity = pi if fitted.centered_absolute_squared_sum < fitted.squared_sum else 0
    raw = tuple((angle + radians_per_hz*f) + polarity
                for f, angle in zip(frequencies, extrapolated[11:-1]))
    corrected = tuple((angle - round_r8(angle/(2*pi), 0)*(2*pi))/pi*180 for angle in raw)
    continuous = tuple(angle/pi*180 for angle in raw)
    return PhaseChart(frequencies, corrected, 'Offset delay corrected phase (°)', mode,
                      wrapped, unwrapped, delay, continuous)


def plot_phase(chart: PhaseChart, *, previous: PhaseChart | None = None, ax=None):
    """Plot phase with branch-cut breaks and the two standard cursor readings."""
    ax = _axes(ax)
    series = ((chart, 'Current'),) if previous is None else ((chart, 'Current'), (previous, 'Previous'))
    for curve, label in series:
        frequencies = curve.frequencies_hz
        if curve.mode == 'unwrapped':
            ax.semilogx(frequencies, curve.values, label=label)
            continue
        xs, ys = [frequencies[0]], [curve.values[0]]
        for f0, a, f1, b in zip(frequencies, curve.values, frequencies[1:], curve.values[1:]):
            if (a < -90 and b > 90) or (a > 90 and b < -90):
                edge = 180 if a > 0 else -180
                length = b + 2*edge - a
                fraction = (edge-a)/length if length else .5
                crossing = f0*(f1/f0)**fraction
                xs.extend((crossing, nan, crossing))
                ys.extend((edge, nan, -edge))
            xs.append(f1)
            ys.append(b)
        ax.semilogx(xs, ys, label=label)
    ax.set(xlabel='Frequency (Hz)', ylabel=chart.quantity)
    if previous is not None:
        _previous_trace(ax, ax.lines[-1])

    def sample(i, _):
        readout = (f'{chart.frequencies_hz[i]:.2f} Hz, wrapped {chart.wrapped_degrees[i]:.4f}°, '
                   f'unwrapped {chart.unwrapped_degrees[i]:.4f}°')
        if chart.mode == 'corrected':
            readout += f', corrected {chart.values[i]:.4f}°'
        return readout

    _sample_cursor(ax, chart.frequencies_hz, sample)
    return ax
