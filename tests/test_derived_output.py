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
                      (1000,40),(1000,40.0001),(224,80),(9550,100),(101,0),(1000,-990),(2,60),(11000,45),(12500,60),(16000,80)))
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

    def test_low_range_uses_original_chart_slots(self):
        from hornresp import calculate_sweep
        sweep = calculate_sweep([NativeHornSegment('Con',100,500,35)],
                                DriverParameters(200,65,.00023,6.4,15,3,.9),frequency_scale=1)
        chart = sweep.loudness_chart()
        self.assertEqual(len(chart.values),435)
        self.assertEqual(chart.frequencies_hz[-1],1000)
        self.assertTrue(isnan(chart.values[0]))
        self.assertTrue(chart.informative_only[0])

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
        self.assertIn('200.00 Hz', ax.format_coord(190, 0))
        from matplotlib.backend_bases import MouseEvent
        x, y = ax.transData.transform((100, 12))
        canvas.callbacks.process('button_press_event', MouseEvent('button_press_event', canvas, x, y, button=1))
        canvas.callbacks.process('key_press_event', KeyEvent('key_press_event', canvas, 'end'))
        self.assertIn('200.00 Hz', ax.texts[-1].get_text())
        ax.update_derived_chart(DerivedChart((), (), 'Loudness (phon)'))
        self.assertEqual(ax.format_coord(150, 0), '')
        self.assertFalse(ax.texts[-1].get_visible())
        ax.update_derived_chart(b)
        self.assertIn('150.00 Hz', ax.format_coord(151, 0))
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
        # frmBandPass uses a single gain for displayed driver watts. Efficiency
        # uses the terminal current, so its chart is invariant under the filter.
        bp = selection('BP4', parameters(100))
        dry = calculate_sweep(bp, DRIVER)
        wet = calculate_sweep(bp, DRIVER, filter_response=.25j)
        for i in (0, 192, 531):
            self.assertAlmostEqual(wet.power_chart().values[i], dry.power_chart().values[i])
            self.assertAlmostEqual(wet.power_chart('driver_power').values[i],
                                   .25*dry.power_chart('driver_power').values[i])
            wet_sample = wet.responses[i+11].power_report
            self.assertAlmostEqual(wet_sample.efficiency_percent, .25*wet.power_chart().values[i])
        sweep = calculate_sweep(horn,DRIVER)
        for name in ('efficiency','acoustic_power','electrical_power','driver_power'):
            chart = sweep.power_chart(name)
            self.assertEqual(len(chart.values),532)
            self.assertEqual(chart.frequencies_hz[0],sweep.responses[11].frequency_hz)


class LocalChartTests(unittest.TestCase):
    def test_peak_pressure_velocity_at_native_planes(self):
        from hornresp import DriverParameters, RearChamber, calculate_horn
        driver = DriverParameters(200,65,.00023,6.4,15,3,.9)
        segments = [NativeHornSegment('Con',200,100,22),NativeHornSegment('Con',100,450,33)]
        chamber = RearChamber(18,port_area_cm2=22,port_length_cm=16,depth_cm=24)
        for radiation in ('front','rear'):
            point = calculate_horn(137,segments,driver,chamber,radiation=radiation)
            names = ('throat','minimum_area','mouth') if radiation == 'front' else ('port_inlet','port_outlet')
            for name in names:
                s = point.station(name)
                flow, pressure = s.flow_rms_m3_s*1e6, s.pressure_rms_pa*10
                velocity, pascal = original(385,flow.real,flow.imag,pressure.real,pressure.imag,s.area_cm2)[:2]
                self.assertAlmostEqual(velocity,s.peak_velocity_m_s)
                self.assertAlmostEqual(pascal,s.peak_pressure_pa)
            if radiation=='front':
                self.assertEqual(point.station('minimum_area').area_cm2,100)
            else:
                from hornresp_chambers import rear_chamber_output
                flow,pressure = rear_chamber_output(137,point.main_driver.volume_velocity,point.rear_impedance,
                                                     18,depth_cm=24,lumped=False)
                self.assertAlmostEqual(point.station('port_inlet').pressure_rms_pa,pressure)
                self.assertAlmostEqual(point.station('port_inlet').flow_rms_m3_s,flow)
                self.assertGreater(point.station('port_outlet').strouhal(137),0)
        combined=calculate_horn(137,segments,driver,chamber,radiation='combined')
        with self.assertRaises(ValueError):
            combined.station('mouth')
        self.assertAlmostEqual(combined.diaphragm.peak_force_n(),combined.diaphragm.peak_pressure_pa()*.02)

    def test_mechanical_sweeps_and_ch2_location(self):
        from hornresp import calculate_horn
        from math import pi, sqrt
        driver = DriverParameters(200,65,.00023,6.4,15,3,.9)
        segments = [NativeHornSegment('Con',a,b,20) for a,b in zip((100,125,200,180),(125,200,180,450))]
        point = calculate_horn(230,segments,driver,topology='CH2',radiation='rear')
        self.assertEqual(point.station('S4').area_cm2,180)
        sweep = calculate_sweep(segments,driver)
        p = sweep.responses[11]
        for name,expected in (('velocity',sqrt(2)*abs(p.driver.velocity)),
                ('acceleration',2*pi*p.frequency_hz*sqrt(2)*abs(p.driver.velocity)),
                ('impedance_phase',p.diaphragm.impedance_phase_degrees),
                ('diaphragm_pressure',p.diaphragm.peak_pressure_pa()),
                ('diaphragm_force',p.diaphragm.peak_force_n()),
                ('sound_pressure',p.station().peak_pressure_pa),
                ('particle_velocity',p.station().peak_velocity_m_s)):
            chart = sweep.mechanical_chart(name)
            self.assertEqual(len(chart.values),532)
            self.assertAlmostEqual(chart.values[0],expected)

    def test_port_limit_and_strouhal_switch(self):
        from hornresp import RearChamber, plot_port_velocity_chart
        from matplotlib import pyplot
        from matplotlib.backend_bases import KeyEvent, MouseEvent
        sweep = calculate_sweep([NativeHornSegment('Con',200,440,25)],
            DriverParameters(200,65,.00023,6.4,15,3,.9),RearChamber(12,15,12),radiation='rear')
        ax = plot_port_velocity_chart(sweep)
        canvas = ax.figure.canvas
        self.assertFalse(ax.lines[-1].get_visible())
        for key in ('l','+','+','+'):
            canvas.callbacks.process('key_press_event',KeyEvent('key_press_event',canvas,key))
        self.assertTrue(ax.lines[-1].get_visible())
        x,y=ax.transAxes.transform((.5,.5))
        canvas.callbacks.process('button_press_event',MouseEvent('button_press_event',canvas,x,y,
                                  button=1,key='control',dblclick=True))
        self.assertEqual(ax.get_ylabel(),'Port outlet Strouhal number')
        limits={v for line in ax.lines[-2:] for v in line.get_ydata() if v==v}
        self.assertEqual(limits,{2.})
        pyplot.close(ax.figure)


class ImpedanceSampleTests(unittest.TestCase):
    def test_original_outward_impedance_and_normalization(self):
        from hornresp import calculate_horn
        from test_topologies import native
        from math import sqrt
        sections = [NativeHornSegment('Con',a,b,l) for a,b,l in
                    zip((100,200,400,500),(200,400,500,600),(30,25,50,40))]
        split = (sqrt(150)+(sqrt(300)-sqrt(150))*20/45)**2
        loop = [NativeHornSegment('Con',150,split,20),NativeHornSegment('Con',split,300,25),
                NativeHornSegment('Con',300,250,35)]
        driver = DriverParameters(100,80,.00025,6.25,15,2,.5)
        for f in (40,100,400):
            for i,mode in enumerate(('normal','OD','OD1','OD2')):
                expected = native(111,i,100,200,400,500,600,30,25,50,40,f,2)
                point = calculate_horn(f,sections,driver,topology=mode)
                self.assertLess(abs(point.throat_impedance.normalized-complex(*expected[2:4])),1e-10)
            for i,mode in enumerate(('PH1','PH2','PH3','PH4','OD3')):
                expected = original(386+i,f,80,.00025,6.25,15,2,.5,2.83,.1,0,1,0)
                point = calculate_horn(f,sections,driver,topology=mode,loop_segments=loop if i<4 else None)
                self.assertLess(abs(point.throat_impedance.normalized-complex(*expected[:2])),1e-10)
                self.assertLess(abs(point.station('throat').pressure_rms_pa/
                                    point.station('throat').flow_rms_m3_s-point.throat_impedance.acoustic_ohms),1e-7)


class ChartSamplingTests(unittest.TestCase):
    def test_point_and_delay_at_arbitrary_frequency(self):
        from hornresp import calculate_chart_sample
        from hornresp import calculate_horn, RearChamber
        driver = DriverParameters(200,65,.00023,6.4,15,3,.9)
        segments = [NativeHornSegment('Con',100,500,35)]
        chamber = RearChamber(12,port_area_cm2=15,port_length_cm=12)
        for output in ('front','rear','combined'):
            sweep = calculate_sweep(segments,driver,chamber,radiation=output,frequency_scale=1)
            i = 165
            f = sweep.responses[i].frequency_hz
            sample = calculate_chart_sample(f,iter(segments),driver,chamber,radiation=output,frequency_scale=1)
            self.assertAlmostEqual(sample.phase_degrees,sweep.phase_degrees[i])
            self.assertAlmostEqual(sample.group_delay_ms,sweep.group_delay_ms[i])
            self.assertAlmostEqual(sample.reference_group_delay_ms,sweep.reference_group_delay_ms[i])
            sample = calculate_chart_sample(157.364,segments,driver,chamber,radiation=output)
            exact = calculate_horn(157.364,segments,driver,chamber,radiation=output)
            self.assertEqual(sample.response.power_report,exact.power_report)
            self.assertAlmostEqual(sample.delay_wavelengths,sample.delay_distance_cm*157.364/34400)
