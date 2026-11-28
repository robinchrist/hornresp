from math import isclose, isnan
from pathlib import Path
import struct
import subprocess
import unittest

from hornresp import DriverParameters, NativeHornSegment, calculate_sweep, loudness
from hornresp_derived import _FREQUENCIES

NATIVE = Path(__file__).resolve().parents[1]/'analysis/recovery/derived-output/native'


def original(operation, *args):
    reply = subprocess.run([NATIVE/name for name in ('oracle','image.bin','helpers.bin')],
                           input=struct.pack('<I12d',operation,*args,*([0.]*(12-len(args)))),
                           capture_output=True, check=True, timeout=5)
    return struct.unpack('<10d',reply.stdout)


class LoudnessTests(unittest.TestCase):
    def test_original_contours_interpolation_and_sone_thresholds(self):
        cases = [(f, 67) for f in _FREQUENCIES if f <= 10000]
        cases.extend(((1000,19.9999),(1000,20),(1000,20.0001),(1000,30),(1000,39.9999),
                      (1000,40),(1000,40.0001),(224,80),(9550,100),(101,0),(1000,-990)))
        for f,db in cases:
            with self.subTest(f=f,db=db):
                p,s = original(380,f,db)[:2]
                result = loudness(f,db)
                for a,b in ((p,result.phon),(s,result.sone)):
                    self.assertTrue(isclose(a,b,abs_tol=1e-10) or isnan(a) and isnan(b),(a,b))
        self.assertTrue(loudness(1000,60).within_contour_limits)
        self.assertFalse(loudness(5000,100).within_contour_limits)

    def test_chart_uses_sweep_sound_pressure(self):
        response = calculate_sweep([NativeHornSegment('Con',100,500,35)],DriverParameters(200,65,.00023,6.4,15,3,.9))
        chart = response.loudness_chart('sone')
        self.assertEqual(len(chart.values),435)
        self.assertEqual(len(chart.values),len(chart.informative_only))
        for p in response.responses:
            if p.frequency_hz in (100,1000,10000):
                self.assertEqual(chart.values[chart.frequencies_hz.index(p.frequency_hz)],loudness(p.frequency_hz,p.spl).sone)

    def test_display_capture_previous_and_reliability_overlay(self):
        from hornresp import DerivedChart, plot_derived_chart
        from matplotlib import pyplot
        from matplotlib.backend_bases import KeyEvent
        a = DerivedChart((100,200),(12,36),'Loudness (phon)',(True,False))
        b = DerivedChart((150,250),(25,37),'Loudness (phon)',(False,False))
        ax = plot_derived_chart(a,previous=b)
        canvas = ax.figure.canvas
        self.assertEqual(tuple(ax.lines[1].get_xdata()),(100,))
        for key in ('ctrl+c','f4','f4'):
            canvas.callbacks.process('key_press_event',KeyEvent('key_press_event',canvas,key))
        ax.update_derived_chart(b)
        ax.update_derived_chart(a)
        self.assertEqual(tuple(ax.lines[2].get_ydata()),a.values)
        canvas.callbacks.process('key_press_event',KeyEvent('key_press_event',canvas,'ctrl+r'))
        self.assertEqual(tuple(ax.lines[2].get_ydata()),b.values)
        pyplot.close(ax.figure)
