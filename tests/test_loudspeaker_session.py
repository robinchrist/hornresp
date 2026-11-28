"""Portable wizard sessions backed by the native Width and output records."""
from dataclasses import replace
import unittest

from hornresp import DriverParameters, RearChamber, calculate_horn
from hornresp_direct_radiators import DirectRadiator
from hornresp_loudspeaker_session import LoudspeakerWizardSession, plot_loudspeaker_wizard
from hornresp_loudspeaker_wizard import DualOffsetTLWizard, LoudspeakerWizard
from hornresp_topologies import HornFilling, NativeHornSegment
from test_loudspeaker_wizard import native


DRIVER = DriverParameters(100, 25, .001, 6, 8, 2, 1.2)


class LoudspeakerWizardSessionTests(unittest.TestCase):
    def test_remaining_multisegment_routes_use_the_selection_in_the_wizard(self):
        from math import sqrt
        from hornresp import SpecialOffsetCoupled, SpecialOffsetPort
        line = tuple(NativeHornSegment('Con', a, b, length) for a, b, length in
                     ((100,200,30), (200,400,25), (400,500,50), (500,600,40)))
        split = (sqrt(150) + (sqrt(300)-sqrt(150))*20/45)**2
        loop = (NativeHornSegment('Con',150,split,20), NativeHornSegment('Con',split,300,25),
                NativeHornSegment('Con',300,250,35))
        for mode in ('CH2','CH3','TH','TH1','PH1','PH2','PH3','PH4'):
            with self.subTest(mode=mode):
                options = {'loop_segments':loop} if mode.startswith('PH') else {}
                wizard = LoudspeakerWizard(line, topology=mode)
                session = LoudspeakerWizardSession(wizard, DRIVER, **options)
                expected = calculate_horn(100, line, DRIVER, topology=mode, **options)
                self.assertAlmostEqual(session.chart(frequencies_hz=(100,)).values[0], expected.spl)
        coupled = SpecialOffsetCoupled(line, SpecialOffsetPort(80,13))
        wizard = LoudspeakerWizard(line, topology='CH1', closed_mouth=True, offset_selection=coupled)
        session = LoudspeakerWizardSession(wizard, DRIVER)
        self.assertAlmostEqual(session.chart(frequencies_hz=(100,),output='rear').values[0],
                               calculate_horn(100,coupled,DRIVER,radiation='rear').spl)

    def test_direct_enclosure_width_matches_original_zero_area_branch(self):
        box = RearChamber(70.123, 65, 17, depth_cm=30)
        geometry = DirectRadiator()
        for unit in (False, True):
            initial = LoudspeakerWizard(geometry, rear_volume_litres=box.volume_litres, volume_in_cc=unit)
            session = LoudspeakerWizardSession(initial, DRIVER, rear_chamber=box)
            session.set_width(22)
            self.assertEqual(session.wizard, initial)
            session.toggle_width_adjustment()
            for width in (19.95, 1, 300):
                edited = session.set_width(width)
                expected = native(1, int(unit), (0.,)*8+(22,session.width_cm,box.volume_litres))
                self.assertEqual(expected[:8], (0,)*8)
                self.assertAlmostEqual(edited.rear_volume_litres, expected[8], places=12)
                self.assertIs(edited.geometry, geometry)
                changed = session.chart(frequencies_hz=(100.,), output='combined_1')
                selected = calculate_horn(100,geometry,DRIVER,rear_chamber=replace(box,volume_litres=expected[8]),
                                          radiation='combined')
                self.assertAlmostEqual(changed.values[0], selected.spl, places=11)
            session.toggle_width_adjustment()
            self.assertFalse(session.width_adjustment_enabled)
            self.assertEqual(session.width_cm,22)
            self.assertAlmostEqual(session.wizard.rear_volume_litres,box.volume_litres)

    def test_dual_combined_one_uses_three_native_individual_outlet_rows(self):
        line = tuple(NativeHornSegment('Cyl',150,150,length) for length in (30,20,33))
        session = LoudspeakerWizardSession(DualOffsetTLWizard(line), DRIVER, source_resistance=.2)
        frequencies = (50., 112., 260.)
        combined = session.chart(output='combined_1',frequencies_hz=frequencies)
        self.assertEqual(combined.values,session.chart(output='combined',frequencies_hz=frequencies).values)
        self.assertEqual(tuple(name for name,_ in combined.components),('front','rear1','rear2'))
        individual = tuple(values for _,values in combined.components)
        for i,f in enumerate(frequencies):
            expected = native(8,8 | 3<<11,(f,2.83,.2,30,20,33,150,0,0,17,65,2))
            for actual, wanted in zip((*(values[i] for values in individual),combined.values[i],
                                       combined.phase_degrees[i]),expected):
                self.assertAlmostEqual(actual,wanted,places=8)
        displaced = session.chart('displacement',driver_index=1,frequencies_hz=frequencies)
        self.assertIsNone(displaced.phase_degrees)
        self.assertEqual(len(displaced.values),3)

    def test_serial_entry_path_and_compound_selector(self):
        sections = tuple(NativeHornSegment('Con',a,b,length) for a,b,length in (
            (100,170,30),(170,255,17),(255,320,22),(130,340,30)))
        session = LoudspeakerWizardSession(LoudspeakerWizard(sections,'CH1',path_length_cm=20),DRIVER)
        frequencies = (75., 136.)
        result = session.chart(frequencies_hz=frequencies,output='combined_1')
        for i,f in enumerate(frequencies):
            direct = calculate_horn(f,sections,DRIVER,topology='CH1',radiation='combined',spacing_cm=20)
            self.assertEqual(result.values[i],direct.spl)
            for outlet,values in result.components:
                self.assertEqual(values[i], calculate_horn(f,sections,DRIVER,topology='CH1',radiation=outlet).spl)

    def test_session_baseline_capture_previous_controls_and_plot(self):
        from matplotlib import pyplot
        from matplotlib.backend_bases import KeyEvent

        wizard = LoudspeakerWizard(DirectRadiator(),rear_volume_litres=35)
        rear = RearChamber(35,65,17)
        session = LoudspeakerWizardSession(wizard,DRIVER,rear_chamber=rear)
        frequencies = (75., 112.)
        ax = plot_loudspeaker_wizard(session,output='combined_1',frequencies_hz=frequencies,
                                     previous_visible=True)
        self.addCleanup(pyplot.close,ax.figure)
        self.assertEqual([line.get_label() for line in ax.lines[-2:]],['front','rear'])
        canvas = ax.figure.canvas

        def key(value):
            canvas.callbacks.process('key_press_event',KeyEvent('key_press_event',canvas,key=value))

        key('f1')
        session.update(wizard=replace(wizard,rear_volume_litres=40),voltage=4)
        ax.update_wizard_chart()
        self.assertTrue(ax.lines[2].get_visible())
        self.assertEqual(tuple(ax.lines[2].get_ydata()),tuple(ax.lines[1].get_ydata()))
        key('ctrl+c')
        self.assertFalse(ax.lines[3].get_visible())
        key('ctrl+v')
        self.assertEqual(tuple(ax.lines[3].get_ydata()),session.captured.values)
        session.restore_slider('source','voltage')
        self.assertEqual(session.design.options['voltage'],2.83)
        key('ctrl+alt+b')
        key('ctrl+f1')
        self.assertEqual(session.wizard,wizard)
        key('alt+b')
        self.assertEqual(session.wizard.rear_volume_litres,40)
        self.assertEqual(len(session.export(output='combined_1',file_format='frd').splitlines()),534)
        self.assertEqual(session.toggle_frequency_range(),(100,20000))
        self.assertEqual([session.cycle_spl_scale() for _ in range(3)],[6,3,5])

        filled = LoudspeakerWizard((NativeHornSegment('Cyl',130,130,20),),
                                   fillings=(HornFilling(1200,40),))
        session.update(wizard=filled,rear_chamber=None)
        self.assertEqual(session.frequency_bounds_hz,(10,2000))
        with self.assertRaisesRegex(ValueError,'disabled with filling'):
            session.toggle_frequency_range()
