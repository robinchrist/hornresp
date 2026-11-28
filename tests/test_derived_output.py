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


class PowerTests(unittest.TestCase):
    def test_native_power_selectors_array_and_capture(self):
        from hornresp import DriverParameters, RearChamber, calculate_horn
        driver = DriverParameters(200,65,.00023,6.4,15,3,.9,effective_driver_counts=(2,1,1,3))
        horn = [NativeHornSegment('Con',100,500,35)]
        chamber = RearChamber(12, port_area_cm2=15, port_length_cm=12)
        for selector, op in [('front',381),('rear',382),('combined',383),('combined',384)]:
            point = calculate_horn(100,horn,driver,chamber,radiation=selector,series_count=2,parallel_count=3)
            m, report = point.main_driver, point.power_report
            expected = original(op,m.front_acoustic_power,m.rear_acoustic_power,2,3,abs(m.system_current),
                                m.system_electrical_impedance.real)
            for actual,value in zip((report.acoustic_output_w,report.electrical_input_w,report.efficiency_percent),expected):
                self.assertAlmostEqual(actual,value)
            self.assertEqual(report.driver_count,36)
            self.assertAlmostEqual(report.driver_input_w,expected[1]/36)
        # At zero excitation original __vbaVarDiv reaches its zero divisor.
        with self.assertRaises(subprocess.CalledProcessError) as error:
            original(381,0,0,1,1,0,6)
        self.assertEqual(error.exception.returncode,93)
        self.assertIsNone(calculate_horn(100,horn,driver,voltage=0).power_report.efficiency_percent)

    def test_filter_angular_and_enclosure_power(self):
        from hornresp import calculate_horn
        from test_calculator_enclosures import selection, parameters, DRIVER
        horn = [NativeHornSegment('Con',100,500,35)]
        point = calculate_horn(100,horn,DRIVER)
        filtered = calculate_horn(100,horn,DRIVER,filter_response=.25j,angle_degrees=30)
        self.assertAlmostEqual(filtered.power_report.efficiency_percent,point.power_report.efficiency_percent)
        self.assertAlmostEqual(filtered.power_report.driver_input_w,point.power_report.driver_input_w/16)
        design = selection('ABC',parameters(100,leakage=.06))
        for i,selector in enumerate(('front','port1','port2','combined')):
            sample = calculate_horn(100,design,DRIVER,radiation=selector)
            powers = [r.acoustic_power for r in sample.radiators]
            self.assertEqual(sample.power_report.acoustic_output_w,sum(powers) if i==3 else powers[i])
        sweep = calculate_sweep(horn,DRIVER)
        for name in ('efficiency','acoustic_power','electrical_power','driver_power'):
            chart = sweep.power_chart(name)
            self.assertEqual(len(chart.values),532)
            self.assertEqual(chart.frequencies_hz[0],sweep.responses[11].frequency_hz)
