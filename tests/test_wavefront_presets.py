"""Original frmWavefront preset rasters and picker."""
from hashlib import sha256
import struct
import unittest

from analysis.recovery.wavefront.generate_presets import PRESETS, original
from hornresp_wavefront import WavefrontDesign, WavefrontSimulation
from hornresp_wavefront_view import WAVEFRONT_PRESET_NAMES, plot_wavefront, wavefront_preset


CALLS = []


class WavefrontPresetTests(unittest.TestCase):
    def test_every_supplied_raster_and_resolution_against_x86(self):
        self.assertEqual(WAVEFRONT_PRESET_NAMES, tuple(name for name, _ in PRESETS))
        for kind, (name, resolutions) in enumerate(PRESETS):
            for resolution in resolutions:
                with self.subTest(name=name, resolution=resolution):
                    design = wavefront_preset(name, resolution=resolution)
                    grid = bytearray([4]) * (resolution * resolution)
                    for x, y in design.walls:
                        grid[y * resolution + x] |= 1
                    for x, y in design.markers:
                        grid[y * resolution + x] |= 2
                    for (x, y), source in design.sources.items():
                        index = y * resolution + x
                        grid[index] = (grid[index] & 3) | ((source.side + 1) << 2)
                    packet, expected = original(kind, resolution)
                    output_hash = sha256(expected).hexdigest()
                    CALLS.append(dict(operation=361, input_hex=packet.hex(), exit_code=0,
                                      output_sha256=output_hash))
                    self.assertEqual(sha256(struct.pack('<d', design.element_size_cm) + grid).hexdigest(),
                                     output_hash)
        with self.assertRaisesRegex(ValueError, '81, 135'):
            wavefront_preset('Bessel Horn', resolution=27)

    def test_matplotlib_preset_picker_rebuilds_geometry(self):
        import matplotlib
        matplotlib.use('Agg')
        from matplotlib import pyplot
        from matplotlib.backend_bases import MouseEvent

        ax = plot_wavefront(WavefrontSimulation(WavefrontDesign(27), 700))
        self.addCleanup(pyplot.close, ax.figure)
        editor = ax.wavefront_editor
        picker_button, picker = editor.controls[-2:]
        canvas = ax.figure.canvas
        canvas.draw()
        position = picker_button.ax.transAxes.transform((.5, .5))
        for event in ('button_press_event', 'button_release_event'):
            MouseEvent(event, canvas, *position, button=1)._process()
        self.assertTrue(picker.ax.get_visible())
        name = 'Hyperbolic-Exponential Horn'
        picker.set_active(WAVEFRONT_PRESET_NAMES.index(name))
        self.assertFalse(picker.ax.get_visible())
        self.assertEqual(editor.preset_name, name)
        self.assertEqual(editor.simulation.frequency_hz, 700)
        self.assertEqual(editor.simulation.design.to_wfs(), wavefront_preset(name).to_wfs())
        editor.set_resolution(135)
        self.assertEqual(editor.simulation.design.to_wfs(),
                         wavefront_preset(name, resolution=135).to_wfs())
        editor.set_window_size(270)
        self.assertIsNone(editor.preset_name)
        editor.set_resolution(81)
        self.assertEqual(editor.simulation.design.element_size_cm, 2)
