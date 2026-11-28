"""Draw recovered chart data with Matplotlib. Each function returns its axes."""

from bisect import bisect_left
from decimal import Decimal, ROUND_HALF_UP
from math import floor, pi, radians, sqrt

from hornresp_driver_conversion import _canonical_decimal
from hornresp_rounding import prepare_temperature_c as _format_native_integer


def _axes(ax, *, polar=False):
    if ax is None:
        from matplotlib import pyplot
        _, ax = pyplot.subplots(subplot_kw={'projection': 'polar'} if polar else {})
    return ax


def _nearest(axis, value):
    right = min(bisect_left(axis, value), len(axis)-1)
    return right-1 if right and value-axis[right-1] < axis[right]-value else right


def _sample_cursor(ax, x_values, readout, *, y_values=None):
    """Snap the pointer and keyboard selection to the actual chart bins."""
    canvas = ax.figure.canvas
    vertical = ax.axvline(x_values[0] if len(x_values) else 1, color='firebrick', lw=.8, visible=False)
    horizontal = (ax.axhline(y_values[0], color='firebrick', lw=.8, visible=False)
                  if y_values is not None else None)
    label = ax.text(.02, .98, '', va='top', transform=ax.transAxes,
                    bbox=dict(facecolor='white', alpha=.85, edgecolor='none'), visible=False)
    selected = None

    def indices(x, y):
        if ax.name == 'polar':
            x = (x + pi) % (2*pi) - pi
        return _nearest(x_values, x), _nearest(y_values, y) if y_values is not None else None

    def show(i, j):
        nonlocal selected
        selected = i, j
        vertical.set_xdata((x_values[i], x_values[i]))
        vertical.set_visible(True)
        if horizontal is not None:
            horizontal.set_ydata((y_values[j], y_values[j]))
            horizontal.set_visible(True)
        label.set_text(readout(i, j))
        label.set_visible(True)
        canvas.draw_idle()

    def pointer(event):
        if len(x_values) and event.inaxes is ax and event.button == 1 and event.xdata is not None:
            show(*indices(event.xdata, event.ydata))

    def clear():
        nonlocal selected
        selected = None
        vertical.set_visible(False)
        if horizontal is not None:
            horizontal.set_visible(False)
        label.set_visible(False)

    def navigate(event):
        if selected is None or (event.inaxes is not None and event.inaxes is not ax):
            return
        i, j = selected
        key = event.key
        if key == 'escape':
            clear()
            canvas.draw_idle()
        elif key in ('left', 'right', 'up', 'down', 'home', 'end'):
            if key in ('home', 'end'):
                i = 0 if key == 'home' else len(x_values)-1
            elif j is not None and key in ('up', 'down'):
                j = max(0, min(len(y_values)-1, j + (1 if key == 'up' else -1)))
            else:
                i = max(0, min(len(x_values)-1, i + (1 if key in ('up', 'right') else -1)))
            show(i, j)

    def replace_axis(values):
        nonlocal x_values
        clear()
        x_values = values

    ax.format_coord = lambda x, y: readout(*indices(x, y)) if len(x_values) else ''
    canvas.mpl_connect('button_press_event', pointer)
    canvas.mpl_connect('motion_notify_event', pointer)
    canvas.mpl_connect('key_press_event', navigate)
    return replace_axis


def plot_pattern(pattern, *, rectangular=False, decibels=False, ax=None):
    ax = _axes(ax, polar=not rectangular)
    values = pattern.levels_db if decibels else pattern.amplitudes
    angles = pattern.angles_degrees
    coordinates = angles if rectangular else tuple(map(radians, angles))
    if rectangular:
        ax.set(xlabel='Off-axis angle (°)', ylabel='Relative level (dB)' if decibels else 'Pressure ratio')
    else:
        ax.set_theta_zero_location('N')
        ax.set_theta_direction(-1)
        ax.set_rlim(-40 if decibels else 0, 0 if decibels else 1)
        ax.set_thetamin(angles[0])
        ax.set_thetamax(angles[-1])
    ax.plot(coordinates, values)
    title = f'{pattern.frequency_hz:g} Hz'
    if pattern.beam_width_degrees is not None:
        title += f'   ·   −6 dB beam width {pattern.beam_width_degrees:.1f}°'
    ax.set_title(title)
    ka_label = ''
    if pattern.ka is not None:
        ka = _canonical_decimal(pattern.ka).quantize(Decimal('.1'), rounding=ROUND_HALF_UP)
        ka_label = f'   ·   ka = {ka}'

    def readout(i, _):
        if decibels:
            level = '< −40 dB' if pattern.amplitudes[i] < .01 else f'{values[i]:.2f} dB'
        else:
            level = f'{values[i]:.3f} amplitude'
        return f'{angles[i]:g}°   ·   {level}   ·   DI {pattern.directivity_indices_db[i]:.2f} dB{ka_label}'

    _sample_cursor(ax, coordinates, readout)
    return ax


def plot_polar_map(polar_map, *, ax=None):
    ax = _axes(ax)
    frequencies, angles, rows = polar_map.frequencies_hz, polar_map.angles_degrees, polar_map.levels_db
    peak = max(map(max, rows))
    if polar_map.normalized:
        half_peak = peak/2
        # 0xc33bf0 has a distinct branch when the relative peak is already even.
        display_top = 2*(peak if half_peak == floor(half_peak) else floor(half_peak)+1)
        display_range = 40
    else:
        # The native map uses the same literal "0" formatter as the temperature field.
        display_top = _format_native_integer(peak+.5)
        display_range = 60
    mesh = ax.pcolormesh(frequencies, angles, tuple(zip(*rows)), shading='nearest',
                         vmin=display_top-display_range, vmax=display_top)
    ax.set(xscale='log', xlabel='Frequency (Hz)', ylabel='Off-axis angle (°)')
    ax.figure.colorbar(mesh, ax=ax, label='Relative to on axis (dB)' if polar_map.normalized else 'SPL (dB)')
    _sample_cursor(ax, frequencies, lambda i, j: f'{frequencies[i]:.2f} Hz, {angles[j]:g}°, {rows[i][j]:.2f} dB',
                   y_values=angles)
    return ax


def _previous_trace(ax, previous):
    ax.legend()
    def toggle(event):
        if event.key == 'f4' and event.inaxes in (None, ax):
            previous.set_visible(not previous.get_visible())
            ax.figure.canvas.draw_idle()
    ax.figure.canvas.mpl_connect('key_press_event', toggle)


def plot_impulse(response, *, compare=None, ax=None):
    ax = _axes(ax)
    ax.plot(response.times_ms, response.samples, label='Current')
    if compare is not None:
        previous, = ax.plot(compare.times_ms, compare.samples, label='Previous')
        _previous_trace(ax, previous)
    ax.set(xlabel='Time (ms)', ylabel='Normalized impulse pressure', ylim=(-1,1))
    _sample_cursor(ax, response.times_ms, lambda i, _: f'{response.times_ms[i]:.3f} ms, {response.samples[i]:.5f}')
    return ax


def plot_spectrogram(spectrum, *, ax=None):
    ax = _axes(ax)
    frequencies, times, rows = spectrum.frequencies_hz, spectrum.times_ms, spectrum.levels_db
    mesh = ax.pcolormesh(times, frequencies, rows, shading='nearest', vmin=-40, vmax=0)
    ax.set(yscale='log', xlabel='Time (ms)', ylabel='Frequency (Hz)')
    ax.figure.colorbar(mesh, ax=ax, label='Normalized amplitude (dB)')
    _sample_cursor(ax, times, lambda j, i: f'{times[j]:.3f} ms, {frequencies[i]:.2f} Hz, {rows[i][j]:.2f} dB',
                   y_values=frequencies)
    return ax


def plot_curve(curve, *, ax=None):
    ax = _axes(ax)
    ax.semilogx(curve.frequencies_hz, curve.values)
    ax.set(xlabel='Frequency (Hz)', ylabel=curve.quantity)
    quantity, separator, unit = curve.quantity.rpartition(' (')
    if separator:
        unit = ' ' + unit.rstrip(')')
    else:
        quantity, unit = curve.quantity, ''
    selected_angle = getattr(curve, 'angle_degrees', None)
    angle = '' if selected_angle is None else f', {selected_angle:g}°'
    frequencies, values = curve.frequencies_hz, curve.values
    if hasattr(curve, 'valid'):
        frequencies = tuple(f for f, valid in zip(frequencies, curve.valid) if valid)
        values = tuple(v for v, valid in zip(values, curve.valid) if valid)
    _sample_cursor(ax, frequencies, lambda i, _: f'{frequencies[i]:.2f} Hz{angle}, '
                   f'{quantity} {values[i]:.2f}{unit}')
    return ax


def plot_delay(chart, *, limits=False, ax=None):
    """L cycles the two guides. Double-click the chart to switch units."""
    ax = _axes(ax)
    frequencies = chart.frequencies_hz
    rows = (chart.delay, chart.one_period_limit, chart.futtrup_limit)
    trace, = ax.semilogx(frequencies, chart.delay, label='Group delay')
    simple, = ax.plot(frequencies, chart.one_period_limit, color='green', label='1/f')
    futtrup, = ax.plot(frequencies, chart.futtrup_limit, color='firebrick', label='Claus Futtrup')
    lines = trace, simple, futtrup
    periods = chart.per_period
    guide_state = 2 if limits else 0
    period_limits = (1, 2, 5, 10, 20)
    scale_index = 0

    def update():
        simple.set_visible(guide_state in (1, 2))
        futtrup.set_visible(guide_state in (2, 3))
        for line, row in zip(lines, rows):
            if periods == chart.per_period:
                line.set_ydata(row)
            elif periods:
                line.set_ydata([y*f/1000 for y, f in zip(row, frequencies)])
            else:
                line.set_ydata([y*1000/f for y, f in zip(row, frequencies)])
        if ax.get_legend() is not None:
            ax.get_legend().remove()
        if guide_state:
            ax.legend(handles=[line for line in lines if line.get_visible()])
        ax.set(xlabel='Frequency (Hz)', ylabel='Group delay (cycles)' if periods else 'Group delay (ms)')
        if periods:
            ax.set_ylim(0, period_limits[scale_index])
        else:
            ax.relim(visible_only=True)
            ax.autoscale(enable=True, axis='y')

    def change_view(event):
        nonlocal periods, scale_index, guide_state
        if event.name == 'key_press_event':
            if event.key not in ('l', 'L') or event.inaxes not in (None, ax):
                return
            guide_state = (guide_state+1) % 4
        elif not event.dblclick:
            return
        elif event.inaxes is ax:
            periods = not periods
        elif periods and ax.yaxis.get_tightbbox(ax.figure.canvas.get_renderer()).contains(event.x, event.y):
            scale_index = (scale_index+1) % len(period_limits)
        else:
            return
        update()
        ax.figure.canvas.draw_idle()

    def readout(i, _):
        f = frequencies[i]
        delay_ms = chart.delay[i] * (1000/f if chart.per_period else 1)
        return (f'{f:.2f} Hz, {delay_ms:.3f} ms, {delay_ms*chart.sound_speed_cm_s/1000:.2f} cm, '
                f'{delay_ms*f/1000:.4f} cycles')

    update()
    ax.figure.canvas.mpl_connect('key_press_event', change_view)
    ax.figure.canvas.mpl_connect('button_press_event', change_view)
    _sample_cursor(ax, frequencies, readout)
    return ax


def plot_hypex_approximation(approximation, *, percent=False, ax=None):
    """Overlay the original contour and the Approximator's preview sections."""
    from hornresp_profiles import profile_coordinates
    ax = _axes(ax)
    length = approximation.source_geometry[2]
    positions = tuple(length * (i / 160) for i in range(161))
    radii = tuple(sqrt(approximation.source_area_at(x)/pi) for x in positions)
    ax.plot(positions, radii, color='black', label='Original Hyp')
    ax.plot(positions, [-r for r in radii], color='black')
    start = 0
    for number, segment in enumerate(approximation.schematic_segments, 1):
        coordinates = profile_coordinates(segment.profile, segment.throat_area_cm2,
                                          segment.mouth_area_cm2, segment.length_cm)
        xs, rs = zip(*((start+x, r) for x, r in coordinates))
        line, = ax.plot(xs, rs, '--', label=f'{number} {segment.profile}')
        ax.plot(xs, [-r for r in rs], '--', color=line.get_color())
        start += segment.length_cm
    def caption(as_percent):
        difference = approximation.volume_difference_text(percent=as_percent)
        ax.set_title(f'Volume difference {difference}' + ('' if as_percent else ' L'))
    caption(percent)
    def switch_units(event):
        nonlocal percent
        if event.dblclick and ax.title.contains(event)[0]:
            percent = not percent
            caption(percent)
            ax.figure.canvas.draw_idle()
    ax.figure.canvas.mpl_connect('button_press_event', switch_units)
    ax.set(xlabel='Axial position (cm)', ylabel='Radius (cm)', aspect='equal')
    ax.legend()
    return ax
