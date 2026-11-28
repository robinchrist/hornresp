"""Prepared Loudspeaker Wizard chart data and editable session state."""
from __future__ import annotations

from collections.abc import Mapping
from dataclasses import dataclass, replace
from math import degrees, floor, isfinite
from types import MappingProxyType
from typing import TYPE_CHECKING

from hornresp_chart_sample import response_phase
from hornresp_direct_radiators import DirectRadiator
from hornresp_loudspeaker_wizard import (DualOffsetTLWizard, LoudspeakerWizard,
    _has_filling, calculate_dual_offset_tl, export_loudspeaker_wizard_chart,
    loudspeaker_wizard_calculator_inputs)
from hornresp_math import complex_phase
from hornresp_wizard_baffle import wizard_baffle_source
from hornresp_phase import frequency_grid
from hornresp_resize import _format_parameter
from hornresp_room_gain import RoomGainProfile

if TYPE_CHECKING:
    from hornresp import DriverParameters


@dataclass(frozen=True)
class LoudspeakerWizardChart:
    frequencies_hz: tuple[float, ...]
    values: tuple[float, ...]
    quantity: str
    phase_degrees: tuple[float, ...] | None = None
    components: tuple[tuple[str, tuple[float, ...]], ...] = ()


@dataclass(frozen=True)
class _Design:
    wizard: LoudspeakerWizard | DualOffsetTLWizard
    driver: DriverParameters
    options: Mapping[str, object]
    # The inactive Width caption edits the initial dimension without scaling.
    width_cm: float | None = None
    initial_width_cm: float | None = None
    original_width_geometry: tuple[object, float | None] | None = None


class LoudspeakerWizardSession:
    """Edit prepared designs and keep the baseline, four memories and power capture."""

    def __init__(self, wizard, driver, *, frequency_scale=10, room_gain=None, **options):
        self.design = self.baseline = self._design(wizard, driver, options)
        self.previous = None
        self._slots = {}
        self.captured = None
        self.show_capture = False
        if frequency_scale not in (1, 10):
            raise ValueError('Select a 1 or 10 Hz sweep')
        self.frequency_scale = frequency_scale
        if room_gain is not None and not isinstance(room_gain, RoomGainProfile):
            raise ValueError('Supply an imported room gain profile')
        self.room_gain = room_gain
        self.include_room_gain = False
        self.upper_frequency_window = False
        self.spl_step_db = 5

    @staticmethod
    def _design(wizard, driver, options):
        from hornresp import DriverParameters
        if not isinstance(wizard, (LoudspeakerWizard, DualOffsetTLWizard)) or not isinstance(driver, DriverParameters):
            raise ValueError('Select a prepared Wizard and driver')
        if 'radiation' in options:
            raise ValueError('Select the output when requesting a chart')
        return _Design(wizard, driver, MappingProxyType(options.copy()))

    @property
    def wizard(self):
        return self.design.wizard

    @property
    def width_cm(self):
        return self.design.width_cm

    @property
    def width_adjustment_enabled(self):
        return self.design.initial_width_cm is not None

    def _set(self, design):
        if design != self.design:
            self.previous, self.design = self.design, design
            if self.upper_frequency_window and self.frequency_scale == 10 and self._filled(design):
                self.upper_frequency_window = False
        return self.wizard

    def update(self, *, wizard=None, driver=None, **options):
        """Apply a prepared editor change and retain the previous design for comparison."""
        current = self.design
        design = self._design(current.wizard if wizard is None else wizard,
                              current.driver if driver is None else driver, dict(current.options, **options))
        if (isinstance(design.wizard, LoudspeakerWizard) and isinstance(current.wizard, LoudspeakerWizard)
                and design.wizard._width_reference == current.wizard._width_reference):
            design = replace(design, width_cm=current.width_cm, initial_width_cm=current.initial_width_cm,
                             original_width_geometry=current.original_width_geometry)
        return self._set(design)

    def store(self, slot):
        if type(slot) is not int or not 1 <= slot <= 4:
            raise ValueError('Select memory 1 through 4')
        self._slots[slot] = self.design

    def recall(self, slot):
        if type(slot) is not int or slot not in self._slots:
            raise ValueError('Select a stored memory from 1 through 4')
        return self._set(self._slots[slot])

    def save_baseline(self):
        self.baseline = self.design

    def restore_baseline(self):
        return self._set(self.baseline)

    def restore_slider(self, group, field, *, index=None):
        """Restore one prepared driver, wizard or source control's baseline value."""
        if group == 'wizard' and field in ('rear_volume_litres', 'path_length_cm', 'filling_enabled'):
            return self.update(wizard=replace(self.wizard, **{field: getattr(self.baseline.wizard, field)}))
        if group == 'driver' and field in ('area_cm2', 'moving_mass_g', 'compliance', 'resistance',
                                           'force_factor', 'mechanical_resistance', 'inductance_mh'):
            return self.update(driver=replace(self.design.driver, **{field: getattr(self.baseline.driver, field)}))
        if group == 'source' and field in ('voltage', 'source_resistance'):
            current = self.design.options.get('driver_controls')
            baseline = self.baseline.options.get('driver_controls')
            if field == 'voltage' and current is not None and baseline is not None:
                return self.update(driver_controls=replace(current, level=baseline.level))
            return self.update(**{field: self.baseline.options.get(field, 2.83 if field == 'voltage' else 0)})
        if group in ('segment', 'filling') and type(index) is int:
            if isinstance(self.wizard, LoudspeakerWizard) and isinstance(self.baseline.wizard, LoudspeakerWizard):
                current, baseline = self.wizard.geometry, self.baseline.wizard.geometry
                if (isinstance(current, tuple) and isinstance(baseline, tuple)
                        and 0 <= index < min(len(current), len(baseline))):
                    if group == 'segment' and field in ('throat_area_cm2', 'mouth_area_cm2', 'length_cm'):
                        value = getattr(baseline[index], field)
                        if field == 'length_cm':
                            wizard = self.wizard.edit_segment(index, replace(current[index], length_cm=value))
                        else:
                            endpoint = 'throat' if field == 'throat_area_cm2' else 'mouth'
                            wizard = self.wizard.edit_area(index, value, endpoint=endpoint)
                        return self.update(wizard=wizard)
                    if group == 'filling' and field in ('airflow_resistivity_mks', 'tal_percent'):
                        material = self.baseline.wizard.fillings[index]
                        value = getattr(material, field) if material is not None else 0
                        return self.update(wizard=self.wizard.edit_filling(index, **{field: value}))
        raise ValueError('Select a prepared baseline slider')

    def set_width(self, width_cm):
        """Set the initial width or adjust a captured width, like the native slider."""
        if not isinstance(self.wizard, LoudspeakerWizard):
            raise ValueError('Width applies to the ordinary Wizard')
        if not isfinite(width_cm):
            raise ValueError('Width must be finite')
        width = min(300., max(1., _format_parameter(width_cm, 1)))
        current = self.design
        wizard = self.wizard.with_width(width) if self.width_adjustment_enabled else self.wizard
        return self._set(replace(current, width_cm=width, wizard=wizard))

    def toggle_width_adjustment(self):
        """Capture the initial section heights, or reset to the initial width."""
        current = self.design
        if not isinstance(self.wizard, LoudspeakerWizard) or current.width_cm is None:
            raise ValueError('Set the initial Width first')
        if self.width_adjustment_enabled:
            initial = current.initial_width_cm
            geometry, volume = current.original_width_geometry
            wizard = replace(self.wizard, geometry=geometry, rear_volume_litres=volume, _width_reference=None)
            return self._set(replace(current, wizard=wizard, width_cm=initial, initial_width_cm=None,
                                     original_width_geometry=None))
        original = self.wizard.geometry, self.wizard.rear_volume_litres
        wizard = self.wizard.with_width(current.width_cm, initial_width_cm=current.width_cm)
        wizard = replace(wizard, geometry=original[0], rear_volume_litres=original[1])
        return self._set(replace(current, wizard=wizard, initial_width_cm=current.width_cm,
                                 original_width_geometry=original))

    @staticmethod
    def _filled(design):
        wizard = design.wizard
        if isinstance(wizard, LoudspeakerWizard) and isinstance(wizard.geometry, DirectRadiator):
            geometry = wizard._direct_geometry()
            return _has_filling((geometry.front_filling, geometry.rear_filling))
        return wizard.filling_enabled and _has_filling(wizard.fillings)

    @property
    def frequency_bounds_hz(self):
        start = self.frequency_scale * (10 if self.upper_frequency_window else 1)
        return start, 200*start

    def toggle_frequency_range(self):
        if not self.upper_frequency_window and self._filled(self.design) and self.frequency_scale == 10:
            raise ValueError('The 100–20000 Hz range is disabled with filling')
        self.upper_frequency_window = not self.upper_frequency_window
        return self.frequency_bounds_hz

    def cycle_spl_scale(self):
        self.spl_step_db = {5: 6, 6: 3, 3: 5}[self.spl_step_db]
        return self.spl_step_db

    def chart(self, kind='power', *, output='front', driver_index=0, frequencies_hz=None, reference='current',
              angle_degrees=None):
        if reference not in ('current', 'baseline', 'previous'):
            raise ValueError('Select current, baseline or previous')
        design = self.design if reference == 'current' else getattr(self, reference)
        if design is None:
            return None
        if frequencies_hz is None:
            start = 11+(161 if self.upper_frequency_window else 0)
            frequencies = frequency_grid(self.frequency_scale)[start:start+371]
        else:
            frequencies = tuple(frequencies_hz)
        if (not frequencies or not all(isfinite(f) and f > 0 for f in frequencies)
                or any(a >= b for a,b in zip(frequencies,frequencies[1:]))):
            raise ValueError('Supply ascending positive chart frequencies')
        chart = _calculate_chart(design, frequencies, kind, output, driver_index, angle_degrees)
        if not self.include_room_gain or kind != 'power':
            return chart
        gains = tuple(self.room_gain.gain_at(f) for f in frequencies)
        visible = [(i, gain) for i, gain in enumerate(gains) if gain is not None]
        def corrected(values):
            return tuple(values[i] + gain for i, gain in visible)
        return LoudspeakerWizardChart(tuple(frequencies[i] for i, _ in visible), corrected(chart.values),
                                      'Acoustical Power with Room Gain (dB)',
                                      tuple(chart.phase_degrees[i] for i, _ in visible),
                                      tuple((name, corrected(values)) for name, values in chart.components))

    def toggle_room_gain(self):
        """Include or exclude the imported profile on the Wizard power chart (F7)."""
        if self.room_gain is None or self.frequency_scale != 10:
            raise ValueError('F7 requires an imported room profile and the 10 Hz frequency scale')
        self.include_room_gain = not self.include_room_gain
        self.show_capture = False
        return self.include_room_gain

    def capture(self, *, output='front', frequencies_hz=None):
        if self.include_room_gain:
            raise ValueError('Exclude room gain before capturing a power chart')
        self.captured = self.chart(output=output, frequencies_hz=frequencies_hz)
        self.show_capture = False
        return self.captured

    def export(self, *, output='front', **options):
        """Return the prepared F9 selection in the native full-grid format."""
        prepared = {**self.design.options, **options}
        radiation = 'combined' if output == 'combined_1' else output
        scale = prepared.pop('frequency_scale', self.frequency_scale)
        return export_loudspeaker_wizard_chart(self.wizard, self.design.driver,
            frequency_scale=scale, radiation=radiation,
            room_gain=self.room_gain if self.include_room_gain else None, **prepared)

    def toggle_capture(self):
        self.show_capture = self.captured is not None and not self.include_room_gain and not self.show_capture
        return self.show_capture


def _calculate_chart(design, frequencies, kind, output, driver_index, angle_degrees):
    from hornresp import calculate_horn
    if kind not in ('power', 'pressure', 'impedance', 'displacement'):
        raise ValueError('Select power, pressure, impedance or displacement')
    wizard, driver, options = design.wizard, design.driver, dict(design.options)
    dual = isinstance(wizard, DualOffsetTLWizard)
    outlets = ('front', 'rear1', 'rear2') if dual else ('front', 'rear')
    if output not in (*outlets, 'combined', 'combined_1'):
        raise ValueError('Select an available radiation output')
    if type(driver_index) is not int or driver_index not in (range(2) if dual else range(1)):
        raise ValueError('Select an available driver')
    selected = 'combined' if output == 'combined_1' else output
    if dual:
        def at(frequency, outlet):
            return calculate_dual_offset_tl(frequency, wizard, driver, **options)
    else:
        prepared = {
            key: options.pop(key) for key in tuple(options) if key in (
                'rear_chamber', 'committed', 'driver_controls', 'chamber_controls',
                'chamber_tuning_hz', 'chamber_compliance_native', 'front_chamber', 'stub')}
        inputs_by_outlet = {}
        def at(frequency, outlet):
            if outlet not in inputs_by_outlet:
                inputs_by_outlet[outlet] = {**loudspeaker_wizard_calculator_inputs(
                    wizard, driver, radiation=outlet, **prepared), **options}
            return calculate_horn(frequency, **inputs_by_outlet[outlet])
    if kind == 'pressure':
        if dual or not isinstance(wizard.geometry, DirectRadiator):
            raise ValueError('Pressure requires a finite open baffle')
        stored_angle = options.pop('angle_degrees', 0)
        angle = stored_angle if angle_degrees is None else angle_degrees
        points = tuple(at(f, 'combined') for f in frequencies)
        inputs = inputs_by_outlet['combined']
        air = {key: inputs[key] for key in ('space_factor','sound_speed_cm_s','density_g_cm3') if key in inputs}
        levels = tuple(wizard_baffle_source(p, inputs['driver'].area_cm2, **air).spl(angle) for p in points)
        phases = tuple(response_phase(p, 'front', False)[0] for p in points)
        return LoudspeakerWizardChart(frequencies, levels, f'SPL at {angle:g}° (dB)', phases)
    if angle_degrees is not None:
        raise ValueError('Select Pressure to enter a baffle angle')
    samples = tuple(at(f, selected if kind == 'power' else 'front') for f in frequencies)
    if kind == 'impedance':
        impedances = tuple(p.electrical_impedance if dual else p.driver.electrical_impedance for p in samples)
        return LoudspeakerWizardChart(frequencies, tuple(map(abs, impedances)), 'Impedance (ohms)',
                                      tuple(degrees(complex_phase(z)) for z in impedances))
    if kind == 'displacement':
        values = tuple(p.driver_peak_displacements_mm[driver_index] if dual else p.main_driver.peak_displacement_mm
                       for p in samples)
        return LoudspeakerWizardChart(frequencies, values, 'Displacement (mm)')
    values = tuple(p.selected_spl_db(selected) if dual else p.spl for p in samples)
    phase = tuple(p.phase_degrees(selected) if dual else response_phase(p, selected, wizard.topology == 'OD3')[0]
                  for p in samples)
    components = ()
    if output == 'combined_1':
        components = tuple((outlet, tuple(p.selected_spl_db(outlet) for p in samples) if dual else
                            tuple(at(f, outlet).spl for f in frequencies)) for outlet in outlets)
    return LoudspeakerWizardChart(frequencies, values, 'SPL (dB)', phase, components)


def plot_loudspeaker_wizard(session, kind='power', *, output='front', driver_index=0,
                            frequencies_hz=None, previous_visible=False, angle_degrees=None, ax=None):
    """Draw current results, selected outlet traces and session comparisons."""
    from matplotlib.ticker import AutoLocator, FixedLocator
    from hornresp_charts import _axes, _sample_cursor

    ax = _axes(ax)
    frequencies = None if frequencies_hz is None else tuple(frequencies_hz)
    current, = ax.semilogx([], [], label='Current')
    baseline, = ax.semilogx([], [], '--', color='.45', label='Baseline')
    previous, = ax.semilogx([], [], ':', color='.65', label='Previous')
    captured, = ax.semilogx([], [], color='seagreen', label='Captured')
    component_lines = []
    data = None
    canvas = ax.figure.canvas
    replace_axis = _sample_cursor(ax, (), lambda i, _: f'{data.frequencies_hz[i]:.2f} Hz, '
                                                       f'{data.values[i]:.2f} {data.quantity}')

    def line_values(line, values):
        line.set_visible(values is not None)
        if values is not None:
            line.set_data(values.frequencies_hz, values.values)

    def draw():
        nonlocal data
        def view(reference):
            return session.chart(kind, output=output, driver_index=driver_index,
                                 frequencies_hz=frequencies, reference=reference, angle_degrees=angle_degrees)
        data = view('current')
        line_values(current, data)
        line_values(baseline, view('baseline'))
        line_values(previous, view('previous') if previous_visible else None)
        line_values(captured, session.captured if kind == 'power' and session.show_capture else None)
        for line in component_lines:
            line.remove()
        component_lines.clear()
        for name, values in data.components:
            line, = ax.semilogx(data.frequencies_hz, values, linewidth=.85, label=name)
            component_lines.append(line)
        replace_axis(data.frequencies_hz)
        ax.set(xlabel='Frequency (Hz)', ylabel=data.quantity)
        ax.relim(visible_only=True)
        ax.autoscale(enable=True)
        if frequencies is None:
            ax.set_xlim(session.frequency_bounds_hz)
        if kind in ('power', 'pressure') and data.values:
            lower = max(-995, min(945, 5*floor((max(data.values)+15)/5)-50))
            step = session.spl_step_db
            ticks = tuple(lower+i*step for i in range({3:17, 5:11, 6:9}[step]))
            ax.yaxis.set_major_locator(FixedLocator(ticks))
            ax.set_ylim(ticks[0], ticks[-1])
        else:
            ax.yaxis.set_major_locator(AutoLocator())
        ax.legend(handles=[line for line in (current, *component_lines, baseline, previous, captured)
                           if line.get_visible()])
        canvas.draw_idle()

    def update(kind_selected=None, *, output_selected=None, driver_selected=None, compare_previous=None):
        nonlocal kind, output, driver_index, previous_visible
        if kind_selected is not None:
            kind = kind_selected
        if output_selected is not None:
            output = output_selected
        if driver_selected is not None:
            driver_index = driver_selected
        if compare_previous is not None:
            previous_visible = compare_previous
        draw()

    def key(event):
        if event.inaxes not in (None, ax):
            return
        if event.key == 'f7' and kind == 'power' and session.room_gain is not None and session.frequency_scale == 10:
            session.toggle_room_gain()
        elif event.key == 'ctrl+c' and kind == 'power' and not session.include_room_gain:
            session.capture(output=output, frequencies_hz=frequencies)
        elif event.key == 'ctrl+v' and kind == 'power':
            session.toggle_capture()
        elif event.key == 'ctrl+alt+b':
            session.save_baseline()
        elif event.key == 'alt+b':
            session.restore_baseline()
        elif event.key in ('f1', 'f2', 'f3', 'f4'):
            session.store(int(event.key[-1]))
        elif event.key in ('ctrl+f1', 'ctrl+f2', 'ctrl+f3', 'ctrl+f4'):
            try:
                session.recall(int(event.key[-1]))
            except ValueError:
                return
        else:
            return
        draw()

    def click(event):
        if not event.dblclick:
            return
        renderer = canvas.get_renderer()
        if frequencies is None and ax.xaxis.label.get_window_extent(renderer).contains(event.x, event.y):
            try:
                session.toggle_frequency_range()
            except ValueError:
                return
        elif kind in ('power','pressure') and ax.yaxis.get_tightbbox(renderer).contains(event.x, event.y):
            session.cycle_spl_scale()
        else:
            return
        draw()

    canvas.mpl_connect('key_press_event', key)
    canvas.mpl_connect('button_press_event', click)
    ax.update_wizard_chart = update
    draw()
    return ax
