"""Exercise the plotted angular samples with Matplotlib mouse and key events."""
from dataclasses import replace
from math import pi, radians, sqrt
import unittest
from unittest.mock import patch

from hornresp import (
    DirectRadiator, DriverParameters, NativeHornSegment, PassiveRadiator, RearChamber,
    calculate_directivity, plot_curve, plot_pattern, plot_polar_map,
)
from hornresp_polar import DirectivityCurve, PolarMap


DRIVER = DriverParameters(500, 80, .0003, 6, 15, 2, .5)


class PolarControlsTests(unittest.TestCase):
    def setUp(self):
        import matplotlib
        matplotlib.use('Agg')
        from matplotlib import pyplot
        self.addCleanup(pyplot.close, 'all')

    @staticmethod
    def mouse(ax, x, y, *, name='button_press_event', button=1):
        from matplotlib.backend_bases import MouseEvent
        canvas = ax.figure.canvas
        x_pixel, y_pixel = ax.transData.transform((x, y))
        MouseEvent(name, canvas, x_pixel, y_pixel, button=button)._process()

    @staticmethod
    def key(ax, key):
        from matplotlib.backend_bases import KeyEvent
        KeyEvent('key_press_event', ax.figure.canvas, key)._process()

    def cursor_text(self, ax):
        labels = [a.get_text() for a in ax.texts if a.get_visible()]
        self.assertEqual(len(labels), 1)
        return labels[0]

    def test_pattern_ka_label_uses_driver_area_even_for_rear_pr(self):
        frequency, speed = 1800, 34000
        charts = calculate_directivity(DirectRadiator(), DRIVER, sound_speed_cm_s=speed)
        pattern = charts.pattern(frequency)
        self.assertAlmostEqual(pattern.ka, 2*pi*frequency/speed*sqrt(500/pi))
        angle = -30
        i = pattern.angles_degrees.index(angle)
        rectangular = plot_pattern(pattern, rectangular=True)
        polar = plot_pattern(pattern, decibels=True)
        self.assertIn(f'{pattern.amplitudes[i]:.3f} amplitude', rectangular.format_coord(angle, .5))
        self.assertIn(f'DI {pattern.directivity_indices_db[i]:.2f} dB', polar.format_coord(radians(angle), -20))
        self.assertIn(f'ka = {pattern.ka:.1f}', polar.format_coord(radians(angle % 360), -20))
        self.assertIn('ka = 1.3', plot_pattern(replace(pattern, ka=1.25)).format_coord(0, .5))
        horn = calculate_directivity((NativeHornSegment('Exp', 100, 1800, 40),), DRIVER)
        aperture = horn.pattern(frequency)
        self.assertIsNone(aperture.ka)
        self.assertIn('< −40 dB', plot_pattern(aperture, decibels=True).format_coord(radians(90), -20))
        chamber = RearChamber(40, passive_radiator=PassiveRadiator(800, 80, .0003, 2))
        rear = calculate_directivity(DirectRadiator(), DRIVER, chamber,
                                     radiation='rear', sound_speed_cm_s=speed)
        self.assertEqual(rear.source.mouth_area_cm2, 800)
        self.assertAlmostEqual(rear.pattern(frequency).ka, pattern.ka)
        open_baffle = calculate_directivity(DirectRadiator('flat_baffle', 900), DRIVER)
        self.assertIsNone(open_baffle.pattern(frequency).ka)

    def test_polar_pattern_drag_and_key_select_signed_bins(self):
        pattern = calculate_directivity(DirectRadiator(), DRIVER).pattern(1000)
        ax = plot_pattern(pattern)
        ax.figure.canvas.draw()
        self.mouse(ax, radians(-20), .6)
        self.assertIn('-20°', self.cursor_text(ax))
        self.mouse(ax, radians(18), .6, name='motion_notify_event')
        self.assertIn('18°', self.cursor_text(ax))
        self.key(ax, 'right')
        self.assertIn('19°', self.cursor_text(ax))
        self.key(ax, 'home')
        self.assertIn('-90°', self.cursor_text(ax))
        self.key(ax, 'end')
        self.assertIn('90°', self.cursor_text(ax))
        self.key(ax, 'escape')
        self.assertFalse(any(a.get_visible() for a in ax.texts))

    def test_map_and_curve_cursors_use_their_native_samples(self):
        from matplotlib.backend_bases import NavigationToolbar2

        frequencies = (80, 100, 120)
        angles = (-.5, 0, .5)
        for normalized, rows, limits in (
                (True, ((-8, 0, -8), (-12, 0, -12), (-55, 0, -55)), (-40, 0)),
                (True, ((2, 0, 2), (-12, 0, -12), (-55, 0, -55)), (-36, 4)),
                (False, ((90, 100, 90), (80, 94, 80), (50, 89, 50)), (41, 101))):
            ax = plot_polar_map(PolarMap(frequencies, angles, rows, normalized))
            self.assertEqual(ax.collections[0].get_clim(), limits)
            self.assertIn(f'{rows[1][1]:.2f} dB', ax.format_coord(99, .02))
            ax.figure.canvas.draw()
            toolbar = NavigationToolbar2(ax.figure.canvas)
            with patch.object(toolbar, 'set_message') as output:
                self.mouse(ax, 100, 0, name='motion_notify_event', button=None)
                output.assert_called_with(f'100.00 Hz, 0°, {rows[1][1]:.2f} dB')
            self.mouse(ax, 100, 0)
            self.key(ax, 'up')
            self.assertIn(f'100.00 Hz, 0.5°, {rows[1][2]:.2f} dB', self.cursor_text(ax))
            self.key(ax, 'right')
            self.assertIn(f'120.00 Hz, 0.5°, {rows[2][2]:.2f} dB', self.cursor_text(ax))

        curve = DirectivityCurve(frequencies, (2, 4, 6), 'Directivity index (dB)', angle_degrees=15)
        ax = plot_curve(curve)
        self.assertIn('100.00 Hz, 15°, Directivity index 4.00 dB', ax.format_coord(100, 4))
        ax.figure.canvas.draw()
        self.mouse(ax, 100, 4)
        self.key(ax, 'left')
        self.assertIn('80.00 Hz, 15°, Directivity index 2.00 dB', self.cursor_text(ax))
