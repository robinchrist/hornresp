"""Calculator-to-chart binding, with original synthesis and headless rendering."""

import math
from pathlib import Path
from tempfile import TemporaryDirectory
import unittest
from unittest.mock import patch

from hornresp import (ActiveFilter, Crossover, DirectRadiator, DriverParameters, EqualizerBand,
                      RearChamber, approximate_hypex, calculate_directivity, calculate_sweep, plot_hypex_approximation,
                      impulse_spectrogram, plot_curve, plot_delay, plot_impulse, plot_pattern,
                      plot_polar_map, plot_spectrogram)
from test_time_domain import original_chart

DRIVER = DriverParameters(500, 80, .0003, 6, 15, 2, .5)
BOX = RearChamber(40, depth_cm=45)
FILTER = ActiveFilter(Crossover(2,40,300,2,4), (EqualizerBand(-11,200,.7,3),))


class CalculatorCharts(unittest.TestCase):
    def test_native_impulse_from_filtered_and_angular_sweeps(self):
        for angle in (None, 30):
            curve = calculate_sweep(DirectRadiator(), DRIVER, BOX, active_filter=FILTER, angle_degrees=angle)
            impulse = curve.impulse_response()
            chart = curve.responses[11:-2]
            levels = [r.spl for r in chart]
            magnitudes = [r.pressure if angle is None else 10**(r.spl/20) for r in chart]
            native = original_chart(1, [r.frequency_hz for r in chart], magnitudes,
                curve.reference_phase_radians[11:-2],curve.reference_group_delay_ms[11:-1],levels)
            self.assertEqual((len(impulse.samples), impulse.spectrogram_stride), tuple(native[:2]))
            native_raw = native[2:20003]
            peak = max(map(abs,native_raw))
            self.assertLess(max(abs(a-b) for a,b in zip(impulse.raw_samples,native_raw)), peak*2e-12)
            self.assertEqual(len(impulse.to_wav(bits=32)), 44+20001*4)

    def test_delay_periods_and_native_high_frequency_guide(self):
        sweep = calculate_sweep(DirectRadiator(), DRIVER, BOX)
        ms, periods = sweep.delay_chart(), sweep.delay_chart(per_period=True)
        offset = sorted(sweep.group_delay_ms[493:543])[24]
        self.assertEqual(ms.propagation_delay_ms, offset)
        for i in (0,161,322,531):
            f = ms.frequencies_hz[i]
            self.assertAlmostEqual(ms.one_period_limit[i],1000/f+offset)
            if f < 1000:
                expected = 1160.6/(5.6413*f**.81511 - f)
            else:
                expected = 1160.6/(5.6413*1000**.81511-1000)-1+1000/f
            self.assertAlmostEqual(ms.futtrup_limit[i],expected+offset)
            self.assertAlmostEqual(periods.futtrup_limit[i],ms.futtrup_limit[i]*f/1000)
            self.assertAlmostEqual(periods.delay[i],ms.delay[i]*f/1000)

    def test_render_charts_and_cursor_readouts(self):
        import matplotlib
        matplotlib.use('Agg')
        from matplotlib import pyplot
        charts = calculate_directivity(DirectRadiator(),DRIVER,BOX)
        sweep = calculate_sweep(DirectRadiator(),DRIVER,BOX)
        impulse = sweep.impulse_response()
        spectrum = impulse_spectrogram(impulse)
        approx = approximate_hypex(100,800,50,.75,('Con','Exp','Par'))
        with patch.object(type(sweep), 'impulse_response', return_value=impulse):
            self.assertEqual(spectrum, sweep.spectrogram())
        axes = (plot_curve(charts.beam_widths()),plot_pattern(charts.pattern(1000),decibels=True),
                plot_pattern(charts.pattern(1000),rectangular=True),
                plot_polar_map(charts.polar_map(normalized=True)),
                plot_impulse(impulse, compare=impulse),plot_spectrogram(spectrum),plot_delay(sweep.delay_chart()),
                plot_hypex_approximation(approx))
        try:
            self.assertIn('0.00 dB',axes[3].format_coord(100,0))
            self.assertIn('ms',axes[4].format_coord(0,0))
            self.assertIn('Hz',axes[5].format_coord(0,100))
            from matplotlib.backend_bases import MouseEvent, KeyEvent
            impulse_ax = axes[4]
            canvas = impulse_ax.figure.canvas
            canvas.draw()
            px, py = impulse_ax.transData.transform((0, 0))
            MouseEvent('button_press_event', canvas, px, py, button=1)._process()
            selected = impulse_ax.texts[-1]
            self.assertTrue(selected.get_visible())
            cursor_before = selected.get_text()
            KeyEvent('key_press_event', canvas, 'right')._process()
            self.assertNotEqual(cursor_before, selected.get_text())
            KeyEvent('key_press_event', canvas, 'escape')._process()
            self.assertFalse(selected.get_visible())
            previous = next(line for line in impulse_ax.lines if line.get_label() == 'Previous')
            KeyEvent('key_press_event', canvas, 'f4')._process()
            self.assertFalse(previous.get_visible())
            delay_ax = axes[6]
            delay_canvas = delay_ax.figure.canvas
            self.assertIn('cm', delay_ax.format_coord(100, 0))
            for expected in ((True, False), (True, True), (False, True), (False, False)):
                KeyEvent('key_press_event', delay_canvas, 'l')._process()
                self.assertEqual(tuple(line.get_visible() for line in delay_ax.lines[1:3]), expected)
            px, py = delay_ax.transAxes.transform((.5,.5))
            MouseEvent('button_press_event', delay_canvas, px, py, button=1, dblclick=True)._process()
            self.assertEqual(delay_ax.get_ylim(), (0, 1))
            bounds = delay_ax.yaxis.get_tightbbox(delay_canvas.get_renderer())
            MouseEvent('button_press_event', delay_canvas, bounds.x0+bounds.width/2,
                       bounds.y0+bounds.height/2, button=1, dblclick=True)._process()
            self.assertEqual(delay_ax.get_ylim(), (0, 2))
            schematic = axes[-1]
            self.assertAlmostEqual(schematic.lines[0].get_ydata()[-1], math.sqrt(800/math.pi))
            schematic.figure.canvas.draw()
            bounds = schematic.title.get_window_extent()
            MouseEvent('button_press_event', schematic.figure.canvas, bounds.x0+bounds.width/2,
                       bounds.y0+bounds.height/2, button=1, dblclick=True)._process()
            self.assertIn(approx.volume_difference_text(percent=True), schematic.get_title())
            with TemporaryDirectory() as tmp:
                for i, ax in enumerate(axes):
                    path = Path(tmp)/f'chart{i}.png'
                    ax.figure.savefig(path)
                    self.assertGreater(path.stat().st_size,2000)
        finally:
            for ax in axes:
                pyplot.close(ax.figure)
