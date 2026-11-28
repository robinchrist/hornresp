"""Loudness and additional result charts recovered from Hornresp 60.60."""
from bisect import bisect_right
from dataclasses import dataclass
from decimal import Decimal, localcontext
from math import isfinite, log, nan, prod

from hornresp_math import real_log10


# frmMain 0xa0ac00 constructs these four arrays on each call.
_FREQUENCIES = (20, 25, 31.5, 40, 50, 63, 80, 100, 125, 160, 200, 250, 315, 400,
                500, 630, 800, 1000, 1250, 1600, 2000, 2500, 3150, 4000, 5000,
                6300, 8000, 10000, 12500)
_ALPHA = (.635, .602, .569, .537, .509, .482, .456, .433, .412, .391, .373, .357,
          .343, .33, .32, .311, .303, .3, .295, .292, .29, .29, .289, .289,
          .289, .293, .303, .323, .354)
_GAIN = (-31.5, -27.2, -23.1, -19.3, -16.1, -13.1, -10.4, -8.2, -6.3, -4.6,
         -3.2, -2.1, -1.2, -.5, 0, .4, .5, 0, -2.7, -4.2, -1.2, 1.4, 2.3, 1,
         -2.3, -7.2, -11.2, -10.9, -3.5)
_THRESHOLD = (78.1, 68.7, 59.5, 51.1, 44, 37.5, 31.5, 26.5, 22.1, 17.9, 14.4,
              11.4, 8.6, 6.2, 4.4, 3, 2.2, 2.4, 3.5, 1.7, -1.3, -4.2, -6, -5.4,
              -1.5, 6, 12.6, 13.9, 12.3)


@dataclass(frozen=True)
class Loudness:
    phon: float
    sone: float
    within_contour_limits: bool


def loudness(frequency_hz, spl_db):
    """Invert the two adjacent native contours, then interpolate in log frequency."""
    if not isfinite(frequency_hz) or frequency_hz <= 0 or not isfinite(spl_db):
        raise ValueError('Loudness needs a positive finite frequency and a finite SPL')
    if frequency_hz < _FREQUENCIES[0]:
        return Loudness(nan,nan,False)
    i = bisect_right(_FREQUENCIES, frequency_hz)-1
    def contour(j):
        a, g = _ALPHA[j], _GAIN[j]
        excitation = 10**(a*(spl_db+g)/10) - 10**(a*(_THRESHOLD[j]+g)/10)
        argument = excitation/(4e-10)**(.3-a) + 10**.072
        if argument <= 0:
            return nan
        # The x87 log retains its numerator until division by the stored double ln(10).
        # Rounding the numerator first can cross the native 40-phon sone branch.
        with localcontext() as ctx:
            ctx.prec = 36
            return (100/3)*float(Decimal(argument).ln()/Decimal(log(10.0)))
    phon = contour(i)
    if i+1 < len(_FREQUENCIES):
        high = contour(i+1)
        x0, x1 = real_log10(_FREQUENCIES[i]), real_log10(_FREQUENCIES[i+1])
        phon += (high-phon)/(x1-x0)*(real_log10(frequency_hz)-x0)
    sone = (phon/40)**2.86-.005 if 20 < phon < 40 else 2**(.1*phon-4)
    return Loudness(phon, sone, frequency_hz <= 12500 and 20 <= phon <= (90 if frequency_hz <= 4000 else 80))


@dataclass(frozen=True)
class DerivedChart:
    frequencies_hz: tuple[float, ...]
    values: tuple[float, ...]
    quantity: str
    informative_only: tuple[bool, ...] = ()


@dataclass(frozen=True)
class PowerReport:
    electrical_input_w: float
    acoustic_output_w: float
    efficiency_percent: float | None
    driver_input_w: float
    driver_count: int
    terminal_voltage_rms: float
    limiting_constraint: int | None


def power_report(main, outlet_watts, radiation, speaker_count, effective_counts):
    """frmMain 0x10d8070. Combined watts sum before interference and spacing."""
    if radiation == 'combined':
        watts = sum(outlet_watts)
    else:
        index = int(radiation[-1]) if radiation in ('port1','port2') else int(radiation == 'rear')
        watts = outlet_watts[index]
    watts *= speaker_count
    electrical = main.electrical_power
    count = speaker_count * prod(effective_counts)
    return PowerReport(electrical, watts, 100*watts/electrical if electrical else None,
                       electrical/count, count, main.terminal_voltage_magnitude, main.limiting_constraint)


def power_chart(sweep, quantity='efficiency'):
    fields = {'efficiency': ('efficiency_percent', 'Efficiency (%)'),
              'driver_power': ('driver_input_w', 'Driver power (W)'),
              'electrical_power': ('electrical_input_w', 'Electrical input power (W)'),
              'acoustic_power': ('acoustic_output_w', 'Acoustical output power (W)')}
    if quantity not in fields:
        raise ValueError('Choose efficiency, driver_power, electrical_power or acoustic_power')
    field, label = fields[quantity]
    points = sweep.responses[11:-2]
    def chart_value(point):
        if quantity == 'efficiency':
            # Efficiency excludes filter gain. The Band Pass driver-power display
            # applies gain once, while terminal watts and radiated watts scale together.
            driver = point.main_driver
            terminal_watts = abs(driver.system_current)**2 * driver.system_electrical_impedance.real
            return 100*point.power_report.acoustic_output_w/terminal_watts if terminal_watts else None
        return getattr(point.power_report, field)

    values = (chart_value(point) for point in points)
    return DerivedChart(tuple(point.frequency_hz for point in points),
                        tuple(nan if value is None else value for value in values), label)


def loudness_chart(sweep, unit='phon'):
    if unit not in ('phon', 'sone'):
        raise ValueError('Choose phon or sone')
    points = sweep.responses[60:495]  # frmMain locks native chart rows 50 through 484.
    levels = tuple(loudness(p.frequency_hz, p.spl - p.directivity_correction_db) for p in points)
    return DerivedChart(tuple(p.frequency_hz for p in points), tuple(getattr(x, unit) for x in levels),
                        f'Loudness ({unit})',
                        tuple(not 20 <= x.phon <= (90 if i < 420 else 80)
                              for i,x in enumerate(levels,50)))


def plot_derived_chart(chart, *, previous=None, ax=None):
    """Plot a result, retaining chart comparisons as the caller changes the design."""
    from hornresp_charts import _axes, _sample_cursor
    ax = _axes(ax)
    current, = ax.semilogx(chart.frequencies_hz, chart.values)
    outside, = ax.plot([], [], '.', color='red', markersize=3)
    comparison, = ax.plot([], [], '--', color='0.5')
    active = chart
    last = previous
    captured = None
    visible = True
    def draw():
        current.set_data(active.frequencies_hz, active.values)
        points = [(x,y) for x,y,flag in zip(active.frequencies_hz,active.values,active.informative_only) if flag]
        outside.set_data([p[0] for p in points],[p[1] for p in points])
        other = captured if captured is not None else last
        show = visible and other is not None and other.quantity == active.quantity
        comparison.set_data(other.frequencies_hz if show else (),other.values if show else ())
        ax.set(xlabel='Frequency (Hz)',ylabel=active.quantity)
        ax.relim(visible_only=True)
        ax.autoscale_view()
        ax.figure.canvas.draw_idle()
    def update(new):
        nonlocal active, last
        last, active = active, new
        replace_axis(active.frequencies_hz)
        draw()
    def control(event):
        nonlocal visible, captured
        if event.key == 'f4':
            visible = not visible
        elif event.key == 'ctrl+c':
            captured, visible = active, True
        elif event.key == 'ctrl+r':
            captured = None
        else:
            return
        draw()
    def mouse(event):
        nonlocal captured, visible
        if event.inaxes == ax and event.button == 3:
            captured = active if captured is None else None
            visible = True
            draw()
    def readout(i, _):
        return f'{active.frequencies_hz[i]:.2f} Hz   {active.quantity}  {active.values[i]:.4f}'

    replace_axis = _sample_cursor(ax, active.frequencies_hz, readout)
    ax.figure.canvas.mpl_connect('key_press_event',control)
    ax.figure.canvas.mpl_connect('button_press_event',mouse)
    ax.update_derived_chart = update
    draw()
    return ax
