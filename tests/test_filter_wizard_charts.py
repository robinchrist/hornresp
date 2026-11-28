"""Standalone Filter Wizard curves against the original chart arithmetic."""

from dataclasses import replace
from math import isclose, pi
from struct import unpack
import unittest
from unittest.mock import patch

from hornresp import (ActiveFilter, DirectRadiator, EqualizerBand, calculate_filter_chart, calculate_horn,
                      calculate_sweep)
from hornresp_filters import le_cleach_filter_response, passive_filter_response
from hornresp_phase import frequency_grid
from test_filter_wizard_impulse import ACTIVE, BOX, CROSSOVER, DRIVER, EQ, LE_CLEACH, PASSIVE
from test_time_domain import native


def original_filter_chart(rows, *, wrap=False, passive=False, clean=True):
    output = native(8, (len(rows), wrap, passive, clean), [value for row in rows for value in row])
    return tuple(zip(*[unpack('<3d', output[i:i+24]) for i in range(0, len(output), 24)]))


class FilterWizardChartTests(unittest.TestCase):
    def assert_series(self, actual, expected, abs_tol=3e-11):
        self.assertEqual(len(actual), len(expected))
        for i, (a, b) in enumerate(zip(actual, expected)):
            if not isclose(a, b, rel_tol=3e-12, abs_tol=abs_tol):
                self.fail(f'Row {i}: {a!r} versus {b!r}')

    def assert_chart(self, chart, expected):
        self.assertEqual([curve.quantity for curve in (chart.gain, chart.phase, chart.delay)],
                         ['Filter gain (dB)', 'Filter phase (°)', 'Filter group delay (ms)'])
        for curve, values in zip((chart.gain, chart.phase, chart.delay), expected):
            self.assertEqual(curve.frequencies_hz, chart.gain.frequencies_hz)
            self.assert_series(curve.values, values)

    def test_active_eq_and_passive_curves(self):
        def load(f):
            return 7+4j*f/(100+f)

        cases = (
            (dict(active_filter=ACTIVE), ACTIVE.response, True, False, 10),
            (dict(active_filter=EQ), EQ.response, False, False, 1),
            (dict(active_filter=ActiveFilter(CROSSOVER)), CROSSOVER.response, False, False, 10),
            (dict(passive_branches=PASSIVE, load=load), passive_filter_response, False, True, 1),
            (dict(le_cleach_components=LE_CLEACH, load=load), le_cleach_filter_response, False, True, 10),
        )
        for settings, equation, wrap, passive, scale in cases:
            with self.subTest(settings=settings, scale=scale):
                chart = calculate_filter_chart(frequency_scale=scale, **settings)
                frequencies = frequency_grid(scale)[11:-2]
                self.assertEqual(chart.gain.frequencies_hz, frequencies)

                def response(f, load_frequency):
                    if passive:
                        components = settings.get('passive_branches', LE_CLEACH)
                        return equation(f, load(load_frequency), components)[:2]
                    return equation(f)

                rows = []
                for f in frequencies:
                    gain, phase = response(f, f)
                    lower = response(f-.1, f-scale*.01)[1]
                    upper = response(f-.1+.2, f-scale*.01+scale*.02)[1]
                    rows.append((gain, phase/pi*180, lower/pi*180, upper/pi*180))
                self.assert_chart(chart, original_filter_chart(rows, wrap=wrap, passive=passive))

    def test_native_wrap_delay_threshold_and_cleanup(self):
        # Active crossover plus EQ reaches all these phase branches on different settings.
        phases = (190, 180, 540, -210, -180, -540, 20, 20)
        jumps = (0, 0, -72, 0, 90, 90.1, -90, -90.1)
        rows = [(1, phase, 0, jump) for phase, jump in zip(phases, jumps)]
        _, chart_phase, chart_delay = original_filter_chart(rows, wrap=True, clean=False)
        self.assertEqual(chart_phase, (-170, 180, -180, 150, -180, 180, 20, 20))
        self.assert_series(chart_delay, (0, 0, 1000, 0, -1250, 1248.611111111111, 1250, -1248.611111111111))
        _, _, cleaned_delay = original_filter_chart(rows, wrap=True)
        self.assertEqual(cleaned_delay[2], 0)
        self.assertEqual(cleaned_delay[4], 0)

    def test_prepared_sweep_uses_dry_offset_impedances(self):
        spectrum = calculate_sweep(DirectRadiator(), DRIVER, BOX, frequency_scale=1)
        chart = calculate_filter_chart(passive_branches=PASSIVE, load=spectrum)

        def load(f):
            return calculate_horn(f, DirectRadiator(), DRIVER, BOX).main_driver.system_electrical_impedance

        independent = calculate_filter_chart(passive_branches=PASSIVE, load=load, frequency_scale=1)
        self.assert_chart(chart, (independent.gain.values, independent.phase.values, independent.delay.values))
        with self.assertRaisesRegex(ValueError, 'delay impedances'):
            calculate_filter_chart(passive_branches=PASSIVE, load=replace(spectrum, impedance_at_delay_offsets=None))
        with self.assertRaisesRegex(ValueError, 'scale must match'):
            calculate_filter_chart(passive_branches=PASSIVE, load=spectrum, frequency_scale=10)

    def test_phase_wrap_uses_saved_eq_switch(self):
        # Hold the computed phase fixed to isolate the standalone chart's
        # switch test from the numeric EQ bypass for a zero-frequency band.
        with patch.object(ActiveFilter, 'response', return_value=(1, 200/180*pi)):
            for kind, frequency, expected in ((-6, 200, 200), (2, 200, 200), (-11, 0, -160)):
                with self.subTest(kind=kind, frequency=frequency):
                    filter_settings = ActiveFilter(CROSSOVER, (EqualizerBand(kind, frequency),))
                    phase = calculate_filter_chart(active_filter=filter_settings).phase
                    self.assertAlmostEqual(phase.values[0], expected)

    def test_bypass_and_validation(self):
        chart = calculate_filter_chart()
        for curve in (chart.gain, chart.phase, chart.delay):
            self.assertEqual(curve.values, (0.0,)*532)
        with self.assertRaisesRegex(ValueError, 'electrical load'):
            calculate_filter_chart(passive_branches=PASSIVE)
        with self.assertRaisesRegex(ValueError, 'finite and nonzero'):
            calculate_filter_chart(le_cleach_components=LE_CLEACH, load=0)
        with self.assertRaisesRegex(ValueError, 'Select one'):
            calculate_filter_chart(active_filter=ACTIVE, passive_branches=PASSIVE, load=8)
