"""Portable charts and schematic for the Multiple Entry Horn Wizard."""
from math import floor, sqrt, pi

from hornresp_charts import _axes, _sample_cursor
from hornresp_geometry_tools import plot_horn_schematic, schematic_profile
from hornresp_multiple_entry import MultipleEntryMemory


def plot_multiple_entry_schematic(wizard, *, ax=None):
    ax = plot_horn_schematic(schematic_profile(wizard.segments,
        sound_speed_cm_s=wizard.sound_speed_cm_s), ax=ax)
    for name, index in zip(('Nd', 'ME1', 'ME2'), wizard.entry_indices):
        length = sum(s.length_cm for s in wizard.segments[:index])
        radius = sqrt(wizard.segments[index].throat_area_cm2/pi)
        ax.annotate(name, (length, -radius), xytext=(0, -16), textcoords='offset points',
                    ha='center', va='top', arrowprops={'arrowstyle': '->'})
    ax.set_title('Multiple Entry schematic')
    return ax


def plot_multiple_entry(session, kind='power', *, entry=None, frequencies_hz=None, ax=None):
    """Plot a wizard session. Use update_multiple_entry to change the chart after an edit."""
    if not isinstance(session, MultipleEntryMemory):
        session = MultipleEntryMemory(session)
    from matplotlib.ticker import AutoLocator, FixedLocator

    ax = _axes(ax)
    frequencies = None if frequencies_hz is None else tuple(frequencies_hz)
    if frequencies is not None and (not frequencies or any(a >= b for a,b in zip(frequencies,frequencies[1:]))):
        raise ValueError('Select ascending chart frequencies')
    current, = ax.semilogx([], [], label='Current')
    baseline, = ax.semilogx([], [], color='.45', linestyle='--', label='Baseline')
    previous, = ax.semilogx([], [], color='.65', linestyle=':', label='Previous')
    captured, = ax.semilogx([], [], color='seagreen', label='Captured')
    marker = ax.axvline(1, color='green', lw=.8, visible=False)
    chart = None
    compare_previous = False
    schematic = None
    canvas = ax.figure.canvas

    def readout(i, _):
        return f'{chart.frequencies_hz[i]:.2f} Hz   {chart.values[i]:.2f} {chart.quantity}'

    replace_axis = _sample_cursor(ax, (), readout)

    def draw():
        nonlocal chart
        chart = session.chart(kind, entry=entry, frequencies_hz=frequencies)
        base = session.baseline_chart(kind, entry=entry, frequencies_hz=frequencies)
        current.set_data(chart.frequencies_hz, chart.values)
        baseline.set_data(base.frequencies_hz, base.values)
        if compare_previous and session.previous is not None:
            prior = session.previous.chart(kind, entry=entry, frequencies_hz=chart.frequencies_hz)
            previous.set_data(prior.frequencies_hz, prior.values)
            previous.set_visible(True)
        else:
            previous.set_visible(False)
        show = kind == 'power' and session.show_capture and session.captured is not None
        captured.set_visible(show)
        if show:
            captured.set_data(session.captured.frequencies_hz, session.captured.values)
        position = session.marker_frequency_hz
        marker.set_visible(position is not None and kind == 'power')
        if position is not None:
            marker.set_xdata((position, position))
        replace_axis(chart.frequencies_hz)
        ax.set(xlabel='Frequency (Hz)', ylabel=chart.quantity)
        ax.relim(visible_only=True)
        ax.autoscale(enable=True)
        if frequencies is None:
            ax.set_xlim(session.frequency_bounds_hz)
        if kind == 'power':
            bottom = max(-995, min(945, 5*floor((max(chart.values)+15)/5)-50))
            step = session.spl_step_db
            divisions = {3:16, 5:10, 6:8}[step]
            ticks = tuple(bottom+i*step for i in range(divisions+1))
            ax.yaxis.set_major_locator(FixedLocator(ticks))
            ax.set_ylim(ticks[0], ticks[-1])
        else:
            ax.yaxis.set_major_locator(AutoLocator())
        handles = [line for line in (current, baseline, previous, captured) if line.get_visible()]
        ax.legend(handles=handles)
        canvas.draw_idle()

    def update(kind_selected=None, entry_selected=None, *, previous_visible=None):
        nonlocal kind, entry, compare_previous
        if kind_selected is not None:
            kind, entry = kind_selected, entry_selected
        if previous_visible is not None:
            compare_previous = bool(previous_visible)
        draw()

    def key(event):
        nonlocal schematic
        if event.inaxes not in (None, ax, schematic):
            return
        if event.key == 'f5':
            session.reset_filters()
        elif event.key == 'alt+b':
            session.restore_baseline()
        elif event.key == 'ctrl+alt+b':
            session.save_baseline()
        elif event.key == 'ctrl+c' and kind == 'power':
            session.capture(entry=entry, frequencies_hz=frequencies)
        elif event.key == 'ctrl+v' and kind == 'power':
            session.toggle_capture()
        elif event.key == 'escape':
            session.marker_frequency_hz = None
        elif event.key in ('f1', 'f2', 'f3', 'f4'):
            session.store(int(event.key[-1]))
        elif event.key in ('ctrl+f1', 'ctrl+f2', 'ctrl+f3', 'ctrl+f4'):
            try:
                session.recall(int(event.key[-1]))
            except ValueError:
                return
        elif event.key == 'v' and schematic is None:
            schematic = ax.inset_axes([0, 0, 1, 1], zorder=10)
            plot_multiple_entry_schematic(session.design, ax=schematic)
            canvas.draw_idle()
            return
        else:
            return
        draw()

    def release(event):
        nonlocal schematic
        if event.key == 'v' and schematic is not None:
            schematic.remove()
            schematic = None
            canvas.draw_idle()

    def double_click(event):
        if not event.dblclick or schematic is not None:
            return
        renderer = canvas.get_renderer()
        if frequencies is None and ax.xaxis.label.get_window_extent(renderer).contains(event.x, event.y):
            session.toggle_frequency_range()
        elif kind == 'power' and ax.yaxis.get_tightbbox(renderer).contains(event.x, event.y):
            session.cycle_spl_scale()
        else:
            return
        draw()

    canvas.mpl_connect('key_press_event', key)
    canvas.mpl_connect('key_release_event', release)
    canvas.mpl_connect('button_press_event', double_click)
    ax.update_multiple_entry = update
    draw()
    return ax
