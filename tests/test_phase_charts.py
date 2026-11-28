"""Sweep phase chart modes and the original display-column writer."""

from dataclasses import replace
from math import isclose, isnan, pi
from struct import unpack
import unittest

from hornresp import DirectRadiator, calculate_sweep, plot_phase
from hornresp_rounding import round_r8
from test_filter_wizard_impulse import ACTIVE, BOX, DRIVER
from test_time_domain import native


def original_phase_chart(sweep, offset, squared, centered):
    frequencies = (p.frequency_hz for p in sweep.responses[2:-1])
    axes = zip(frequencies, sweep.phase_degrees[2:-1], sweep.extrapolated_phase_radians[2:])
    payload = [v for row in axes for v in row]
    result = native(9, (532, offset, squared, centered), payload)
    display_and_continuous = tuple(zip(*[unpack('<2d', result[i:i+16]) for i in range(0, len(result), 16)]))
    display, continuous = (column[9:-1] for column in display_and_continuous)
    return display, tuple(value/pi*180 for value in continuous)


class PhaseChartTests(unittest.TestCase):
    @classmethod
    def setUpClass(cls):
        cls.ordinary = calculate_sweep(DirectRadiator(), DRIVER, BOX, phase_processing='ordinary')
        cls.alternate = calculate_sweep(DirectRadiator(), DRIVER, BOX,
                                        active_filter=ACTIVE, phase_processing='alternate', frequency_scale=1)

    def assert_series(self, actual, expected):
        self.assertEqual(len(actual), len(expected))
        for i, (a, b) in enumerate(zip(actual, expected)):
            if not isclose(a, b, rel_tol=2e-13, abs_tol=2e-12):
                self.fail(f'Row {i}: {a!r} versus {b!r}')

    def test_wrapped_and_unwrapped_chart_indices(self):
        sweep = self.ordinary
        wrapped, unwrapped = sweep.phase_chart(), sweep.phase_chart('unwrapped')
        self.assertEqual(len(wrapped.values), 532)
        self.assertEqual(wrapped.frequencies_hz, tuple(p.frequency_hz for p in sweep.responses[11:-2]))
        self.assertEqual(unwrapped.values, sweep.unwrapped_phase_degrees[9:-1])
        self.assertEqual(wrapped.unwrapped_degrees, unwrapped.values)
        self.assertEqual(unwrapped.wrapped_degrees, wrapped.values)
        self.assertEqual(wrapped.values, original_phase_chart(sweep, -.1, 0, 0)[0])

    def test_corrected_chart_at_fitted_delay_and_user_offset(self):
        for sweep in (self.ordinary, self.alternate):
            fitted = sweep.excess_phase
            for requested, effective in ((None, fitted.delay_ms), (12.24, 12.2),
                                         (round_r8(fitted.delay_ms, 1), fitted.delay_ms)):
                with self.subTest(scale=sweep.responses[11].frequency_hz, offset=requested):
                    chart = sweep.phase_chart('corrected', offset_delay_ms=requested)
                    self.assertEqual(chart.offset_delay_ms, effective)
                    display, continuous = original_phase_chart(
                        sweep, effective, fitted.squared_sum, fitted.centered_absolute_squared_sum)
                    self.assert_series(chart.values, display)
                    self.assert_series(chart.corrected_unwrapped_degrees, continuous)
        unprepared = replace(self.ordinary, excess_phase=None, extrapolated_phase_radians=None)
        self.assertEqual(unprepared.phase_chart('corrected'), self.ordinary.phase_chart('corrected'))

    def test_polarity_branch_at_exact_wrap(self):
        sweep = self.alternate
        zeros = replace(sweep, extrapolated_phase_radians=(0.0,)*544)
        for squared, centered, expected in ((2, 1, 180), (1, 1, 0), (1, 2, 0)):
            with self.subTest(squared=squared, centered=centered):
                fitted = replace(zeros.excess_phase, delay_ms=0,
                                 squared_sum=squared, centered_absolute_squared_sum=centered)
                prepared = replace(zeros, excess_phase=fitted)
                chart = prepared.phase_chart('corrected')
                display, continuous = original_phase_chart(prepared, 0, squared, centered)
                self.assertEqual(chart.values, (expected,)*532)
                self.assert_series(chart.values, display)
                self.assert_series(chart.corrected_unwrapped_degrees, continuous)

    def test_plot_breaks_phase_wrap_and_shows_readouts(self):
        import matplotlib
        matplotlib.use('Agg')
        from matplotlib import pyplot

        corrected = self.alternate.phase_chart('corrected', offset_delay_ms=25)
        ax = plot_phase(corrected, previous=self.alternate.phase_chart())
        try:
            self.assertEqual(ax.get_xscale(), 'log')
            self.assertTrue(any(isnan(v) for v in ax.lines[0].get_ydata()))
            text = ax.format_coord(corrected.frequencies_hz[0], 0)
            self.assertIn(f'wrapped {corrected.wrapped_degrees[0]:.4f}°', text)
            self.assertIn(f'unwrapped {corrected.unwrapped_degrees[0]:.4f}°', text)
            self.assertIn(f'corrected {corrected.values[0]:.4f}°', text)
            self.assertEqual([item.get_text() for item in ax.get_legend().get_texts()], ['Current', 'Previous'])
            from matplotlib.backend_bases import KeyEvent
            KeyEvent('key_press_event', ax.figure.canvas, 'f4')._process()
            previous = next(line for line in ax.lines if line.get_label() == 'Previous')
            self.assertFalse(previous.get_visible())
        finally:
            pyplot.close(ax.figure)

    def test_rejects_invalid_offset_and_mode(self):
        for mode, offset in (('offset', None), ('wrapped', 1), ('unwrapped', 0),
                             ('corrected', -.1), ('corrected', float('nan'))):
            with self.subTest(mode=mode, offset=offset), self.assertRaises(ValueError):
                self.ordinary.phase_chart(mode, offset_delay_ms=offset)
