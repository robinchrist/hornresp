"""Raster boundaries from the original form and Matplotlib editor events."""
from pathlib import Path
import re
from tempfile import TemporaryDirectory
import unittest

from hornresp_topologies import NativeHornSegment
from hornresp_wavefront import WavefrontDesign, WavefrontSimulation, WavefrontSource
from hornresp_wavefront_view import (
    WAVEFRONT_FREQUENCIES, WAVEFRONT_PALETTE, plot_wavefront, wavefront_from_horn,
    wavefront_piston_in_baffle, wavefront_pixels,
)


class WavefrontViewTests(unittest.TestCase):
    def test_render_palette_equals_original_256_rgb_entries(self):
        image = (Path(__file__).resolve().parents[1]/'analysis/initial/extracted/Hornresp.exe').read_bytes()
        # 0x10f2fc0 loads rtcRgb into ESI, pushes B, G, R and calls ESI 256 times.
        routine = image[0xCF2FC0:0xCF55C0]
        init_stack = bytes.fromhex('c7 44 24 18 00 00 00 00')
        routine = routine.replace(init_stack, b'', 1)
        push_color = rb'(\x68.\x00\x00\x00|\x6a.)'
        pushes = re.findall(push_color * 3 + rb'\xff\xd6', routine, re.DOTALL)
        original = tuple((r[1], g[1], b[1]) for b, g, r in pushes)
        self.assertEqual(WAVEFRONT_PALETTE,original)
        self.assertEqual(WAVEFRONT_FREQUENCIES[:11],tuple(range(100,1100,100))+(2000,))
        self.assertEqual(WAVEFRONT_FREQUENCIES[-1],20000)
        design = WavefrontDesign()
        design.point_source((1,1))
        design.set_wall((3,2))
        frame = WavefrontSimulation(design).frame()
        pixels = wavefront_pixels(design,frame)
        self.assertEqual(pixels[1][1],(255,0,255))
        self.assertEqual(pixels[2][3],(128,128,128))
        self.assertEqual(pixels[0][0],WAVEFRONT_PALETTE[128])
        self.assertEqual(wavefront_pixels(design,frame,show_sources=False)[1][1],(255,255,255))

    def test_native_import_dimension_branches_and_piston_preset(self):
        horn = NativeHornSegment('Con',100,1000,100)
        for resolution, limit in ((81,51),(135,85)):
            design = wavefront_from_horn((horn,),resolution=resolution)
            center = resolution//2
            self.assertAlmostEqual(design.element_size_cm,100/limit)
            self.assertEqual(max(x for x,y in design.walls),limit-1)
            self.assertIn((0,center),design.sources)
            self.assertEqual(design.sources[0,center].side,1)
            self.assertNotIn((limit-1,center),design.walls)
            closed = wavefront_from_horn((horn,),resolution=resolution,closed_mouth=True)
            self.assertIn((limit-1,center),closed.walls)
        with self.assertRaisesRegex(ValueError,'stepped'):
            wavefront_from_horn((horn,NativeHornSegment('Par',900,2000,30)))
        for resolution,radius,baffle in ((45,2,17),(81,4,31),(135,7,52)):
            preset = wavefront_piston_in_baffle(resolution)
            center = resolution//2
            self.assertAlmostEqual(preset.window_size_cm,100)
            self.assertIn((center,center-baffle),preset.walls)
            self.assertEqual(preset.sources[center+1,center-radius].side,1)
            self.assertEqual(preset.sources[center-1,center+radius].side,-1)

    def test_matplotlib_edit_navigation_and_wfs_load(self):
        import matplotlib
        matplotlib.use('Agg')
        from matplotlib import pyplot
        from matplotlib.backend_bases import KeyEvent, MouseEvent

        design = WavefrontDesign(45,2)
        ax = plot_wavefront(WavefrontSimulation(design,1000), iterations_per_frame=2)
        self.addCleanup(pyplot.close,ax.figure)
        canvas = ax.figure.canvas
        canvas.draw()
        editor = ax.wavefront_editor

        def mouse(x,y,key=None,name='button_press_event'):
            MouseEvent(name,canvas,*ax.transData.transform((x,y)),button=1,key=key)._process()

        def key(name):
            KeyEvent('key_press_event',canvas,name)._process()

        mouse(5,6,'shift')
        mouse(10,9,'shift')
        self.assertTrue({(5,6),(10,9)} <= design.walls)
        mouse(12,12,'control')
        mouse(17,17,'control')
        self.assertIn((13,12),design.walls)
        self.assertNotIn((13,13),design.walls)
        editor.set_source(power_db=6,delay=2,delay_unit='cm',reverse=True)
        mouse(25,20,'alt')
        mouse(25,20,'alt')
        self.assertEqual(design.sources[25,20],WavefrontSource(6,2,'cm',True,1))
        self.assertIn('Reverse polarity · +6 dB · Delay 2 cm',ax.format_coord(25,20))
        mouse(25,20)
        self.assertNotIn((25,20),design.sources)
        mouse(25,20,'alt')
        mouse(25,24,'alt')
        self.assertIn((26,22),design.sources)
        mouse(25,20)
        mouse(25,24,name='motion_notify_event')
        mouse(25,24,name='button_release_event')
        self.assertFalse(design.sources)
        mouse(30,30)
        mouse(33,32,name='motion_notify_event')
        mouse(33,32,name='button_release_event')
        key('right')
        self.assertIn((34,32),design.walls)
        key('enter')
        self.assertEqual(editor.simulation.iterations,2)
        key(' ')
        self.assertTrue(editor.running)
        key('escape')
        self.assertFalse(editor.running)
        editor.set_resolution(27)
        self.assertAlmostEqual(editor.simulation.design.window_size_cm,54)
        editor.set_resolution(45)
        self.assertEqual(editor.simulation.design.walls,design.walls)
        with TemporaryDirectory() as tmp:
            file = Path(tmp)/'editor.wfs'
            editor.save(file)
            editor.clear_waves()
            editor.open(file)
        self.assertEqual(editor.simulation.design.walls,design.walls)
        self.assertEqual(editor.simulation.frame().time_seconds,0)
        editor.clear_walls()
        self.assertFalse(editor.simulation.design.walls)
