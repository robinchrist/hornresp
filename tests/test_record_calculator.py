"""Bind editable exchange records to the public calculator and native curves."""

from cmath import phase
from dataclasses import replace
from math import degrees, isclose
from pathlib import Path
import unittest

from hornresp import DirectRadiator, DistributedRearChamber, DriverParameters, FrontChamber, HornDuct
from hornresp import EnclosureSelection, HornFilling, NativeHornSegment, RearAirLoad, RearChamber
from hornresp import EntryDriver, MultipleEntryWizard, calculate_power_sample
from hornresp_dat import DatDatabase, DatRecord
from hornresp_record_calculator import prepare_record_calculator
from hornresp_record_exchange import load_record_exchange, parse_record_exchange
from hornresp_special_offset import SpecialOffset
from hornresp_wavefront_record import wavefront_from_horn


FIXTURES = Path(__file__).resolve().parents[1]/'analysis/recovery'
RECORDS = FIXTURES/'record-exchange'
EXAMPLES = FIXTURES/'dat/examples'


def record(**updates):
    fixture = load_record_exchange(RECORDS/'native-default.txt')
    fields = list(fixture.fields)
    for key, value in updates.items():
        index = int(key[1:])
        fields[index] = value if isinstance(value, tuple) else (fields[index][0], value)
    return replace(fixture, fields=tuple(fields))


class RecordCalculatorTests(unittest.TestCase):
    def test_multiple_entry_uses_native_companion_fields(self):
        folder = FIXTURES/'multiple-entry'
        me1, me2 = (load_record_exchange(folder/f'native-me{i}-record.txt') for i in (1,2))
        two = MultipleEntryWizard.from_records(record(), me1, me2)
        self.assertEqual(len(two.entries), 2)
        self.assertEqual(two.entry_indices, (0,1))
        nd = load_record_exchange(folder/'native-nd-record.txt')
        three = MultipleEntryWizard.from_records(nd, me1, me2)
        self.assertEqual(three.native_entry_selector, 8)
        self.assertEqual(three.entry_indices, (0,1,3))
        driver = DriverParameters(350,20,.0004,6,18,4,1)
        expected = MultipleEntryWizard(three.segments, (
            EntryDriver(driver, rear_chamber=RearChamber(14, depth_cm=16,
                        lining_thickness_cm=4, lining_flow_resistivity_native=40000),
                        duct=(NativeHornSegment('Cyl',350,350,900/350),)),
            EntryDriver(driver, 1.75,.21,13.5,1,RearChamber(14,depth_cm=24),
                        (NativeHornSegment('Cyl',108,108,200/108),
                         NativeHornSegment('Exp',26,34,8)), airflow_resistivity_mks=8400),
            EntryDriver(driver, 3.5,.42,27,-1,RearChamber(28,depth_cm=48),
                        (NativeHornSegment('Cyl',216,216,400/216),
                         NativeHornSegment('Par',52,68,16))),
        ), (0,1,3), space_factor=.5)
        self.assertEqual(three, expected)
        bank = DatDatabase.load(folder/'native-entry-records.dat')
        self.assertEqual(three, MultipleEntryWizard.from_records(*bank.records[1:]))
        for name, entry in (('total',None), ('nd',0), ('me1',1), ('me2',2)):
            with self.subTest(name=name):
                chart = three.chart('power', entry=entry)
                rows = (folder/f'native-entry-{name}-power.txt').read_text().splitlines()[1:]
                self.assertEqual(len(rows), 533)
                for values, row in zip(zip(chart.frequencies_hz, chart.values, chart.phase_degrees),
                                       rows, strict=True):
                    frequency, spl, native_phase = map(float,row.split())
                    self.assertLessEqual(abs(values[0]-frequency), .005)
                    self.assertLessEqual(abs(values[1]-spl), .005)
                    self.assertLessEqual(abs((values[2]-native_phase+180)%360-180), .005)
        with self.assertRaisesRegex(ValueError, 'open ME1 record'):
            MultipleEntryWizard.from_records(nd, me2)
        with self.assertRaisesRegex(ValueError, 'active ME1'):
            MultipleEntryWizard.from_records(nd, None, me2)

    def test_original_augmented_passive_radiator(self):
        bank = DatDatabase.load(RECORDS/'native-apr.dat')
        for index, mass in enumerate((500, 0), 1):
            with self.subTest(mass=mass):
                by_text = prepare_record_calculator(load_record_exchange(RECORDS/f'native-apr-{mass}.txt'))
                by_dat = prepare_record_calculator(bank.records[index])
                self.assertEqual(by_text.at(70), by_dat.at(70))
                self.assertEqual(by_text.segments.augmented_area_cm2, 127.8)
                self.assertEqual(by_text.segments.passive_radiator.added_mass_g, mass)

    def assert_original_chart(self, inputs, filename, phase_column):
        sweep = inputs.sweep()
        native = (FIXTURES/'dat'/filename).read_text().splitlines()[1:]
        rows = tuple(tuple(map(float, line.split())) for line in native if line.strip())
        self.assertEqual(len(rows), 533)
        for i, (point, row) in enumerate(zip(sweep.responses[11:-1], rows, strict=True), 11):
            throat = point.throat_impedance.normalized
            electrical = point.driver.electrical_impedance
            values = (point.frequency_hz, throat.real, throat.imag, abs(throat), point.spl, abs(electrical),
                      point.main_driver.peak_displacement_mm, sweep.phase_degrees[i], degrees(phase(electrical)))
            for j, (actual, expected) in enumerate(zip(values, (*row[:8], row[phase_column]), strict=True)):
                self.assertTrue(isclose(actual, expected, rel_tol=0, abs_tol=5.0002e-7),
                                (i,j,actual,expected))

    def test_entire_original_default_chart(self):
        inputs = prepare_record_calculator(record())
        self.assertEqual(inputs.segments, (NativeHornSegment('Con',80,350,60),
                                           NativeHornSegment('Exp',350,2400,75)))
        self.assertEqual(inputs.driver, DriverParameters(350,20,.0004,6,18,4,1))
        self.assertEqual(inputs.rear_chamber, RearChamber(14, depth_cm=16, lining_thickness_cm=4,
                                                         lining_flow_resistivity_native=40000))
        self.assertEqual(inputs.options['front_chamber'], FrontChamber(900,350))
        self.assertEqual(inputs.options['space_factor'], .5)
        self.assert_original_chart(inputs, 'native-default-acoustic.txt', 15)

    def test_original_wizard_design_charts(self):
        for name, case in (('CH', 'ch'), ('OD', 'od'), ('SH1', 'sh1'), ('PH1', 'ph1'), ('TH', 'th'),
                           ('front-loaded-bessel-horn-loudspeaker', 'bessel')):
            with self.subTest(name=name):
                inputs = prepare_record_calculator(load_record_exchange(EXAMPLES/f'{name}.txt'))
                self.assert_original_chart(inputs, f'native-{case}-acoustic.tsv', 8)

    def test_compact_compound_horn_selects_branch(self):
        inputs = prepare_record_calculator(load_record_exchange(EXAMPLES/'CH.txt'), radiation='rear')
        front, rear = inputs.segments
        self.assertEqual((front.throat_area_cm2, rear.throat_area_cm2), (200,100))
        on_axis = inputs.at(100)
        self.assertEqual({s.name:s.area_cm2 for s in on_axis.acoustic_stations},
                         {'throat':100, 'mouth':1000})
        self.assertNotEqual(inputs.at(100, angle_degrees=45).spl, on_axis.spl)
        sample = calculate_power_sample(100, inputs.segments, inputs.driver,
                                        rear_chamber=inputs.rear_chamber, **inputs.options)
        self.assertIsNotNone(sample.second_harmonic)
        self.assertEqual(wavefront_from_horn(inputs.segments, topology='CH').walls,
                         wavefront_from_horn((front,)).walls)

    def test_edited_dat_and_legacy_upgrade_solve(self):
        edited = load_record_exchange(RECORDS/'native-edited.txt')
        binary = DatRecord.from_bytes((RECORDS/'native-edited.dat').read_bytes())
        self.assertEqual(prepare_record_calculator(binary).at(100), prepare_record_calculator(edited).at(100))
        self.assertEqual(prepare_record_calculator(edited).options['source_resistance'], 1.25)

        current = record()
        order = (*range(21),22,24,26,21,23,25,27,36,38,40,37,39,41)
        text = '\n'.join(('ID=25.00', *(f'{current.fields[i][0]}={current.fields[i][1]}' for i in order),
                          'Co=Legacy lined-horn example'))
        old = prepare_record_calculator(parse_record_exchange(text), template=current)
        self.assertEqual(old.at(65), prepare_record_calculator(current).at(65))

    def test_volume_units_driver_counts_and_maximum_spl(self):
        units = prepare_record_calculator(record(f36='14000', f102='2'))
        self.assertEqual(units.at(80), prepare_record_calculator(record()).at(80))
        raw = record(f27='2s 3P', f21=('Bls','18.00'), f49='2000', f53='-35')
        prepared = prepare_record_calculator(raw,maximum_output=True)
        self.assertEqual(prepared.driver.area_cm2, 1050)
        self.assertEqual(prepared.driver.effective_driver_counts, (2,1,1,3))
        self.assertEqual(prepared.driver.force_factor, 72)
        self.assertEqual(prepared.driver.resistance, 8)
        self.assertEqual(prepared.options['fillings'], (HornFilling(2000,-35),None))
        limits = prepared.options['drive_limits']
        self.assertEqual((limits.driver_count,limits.driver_power,limits.peak_displacement_mm), (6,100,5))
        self.assertIsNone(limits.source_current)
        self.assertIn(prepared.at(80).main_driver.limiting_constraint, (4,5))

    def test_advanced_coil_damping_and_forced_motion(self):
        edited = record(f1=('Vel','0.035'), f28='5.3', f29='.2', f30='1.4', f31='.045', f32='24',
                        f33='3.6',f34='.00006',f103='1',f104='1')
        prepared = prepare_record_calculator(edited)
        self.assertEqual(prepared.driver.loss_compliance, .00006)
        self.assertEqual(prepared.driver.mechanical_resistance, 3.6)
        self.assertEqual(prepared.driver.lossy_coil, (5.3,.0002,.0014,.045,24))
        self.assertAlmostEqual(abs(prepared.at(100).main_driver.velocity), .035)

    def test_vented_and_front_adaptor_captions(self):
        vented = prepare_record_calculator(record(f3=('QL','5'),f38=('Ap','70'),f39=('Lpt','14')))
        self.assertEqual(vented.options['radiation'], 'combined')
        self.assertEqual(vented.rear_chamber.leakage_resistance,0)
        self.assertGreater(vented.rear_chamber.added_port_length(.5),0)
        self.assertIsNotNone(vented.at(100).rear_mouth_volume_velocity)
        lossless = prepare_record_calculator(record(f3=('Lossless','20.1'),f38=('Ap','70'),
                                                    f39=('Lpt','14'),f107='0'))
        self.assertEqual((lossless.rear_chamber.leakage_resistance,
                          lossless.rear_chamber.added_port_length(.5)),(0,0))
        adaptor = prepare_record_calculator(record(f38=('Ap1','40'),f39=('Par','18')))
        self.assertEqual(adaptor.options['front_neck'],NativeHornSegment('Par',40,80,18))
        self.assertEqual(adaptor.at(80).station('throat_adaptor_entry').area_cm2,40)

    def test_original_passive_radiator_and_reflex_records(self):
        passive = prepare_record_calculator(load_record_exchange(
            EXAMPLES/'loudspeaker-with-passive-radiator---added-mass-500-gm.txt'))
        pr = passive.rear_chamber.passive_radiator
        self.assertEqual((pr.count,pr.area_cm2,pr.moving_mass_g,pr.added_mass_g),(1,200,125,500))
        self.assertEqual(passive.options['radiation'],'combined')
        self.assertEqual(passive.at(100,radiation='rear').station('passive_radiator').area_cm2,200)
        record_reflex = load_record_exchange(EXAMPLES/'bass-reflex-loudspeaker.txt')
        saved = prepare_record_calculator(record_reflex,leakage_q=None)
        plain = prepare_record_calculator(record_reflex.with_values({3:'0'}),leakage_q=7)
        self.assertEqual(saved.at(100),plain.at(100))
        self.assertGreater(saved.rear_chamber.leakage_resistance,0)

    def test_direct_offset_and_stubbed_record(self):
        zero = {f'f{i}':'0' for i in (4,5,6,8,9,10,40,41)}
        direct = prepare_record_calculator(record(**zero))
        self.assertEqual(direct.segments,DirectRadiator())
        self.assertGreater(direct.at(100).main_driver.front_acoustic_power,0)
        offset = prepare_record_calculator(record(f27=('OD','1'), f38='0', f39='0'))
        self.assertEqual(offset.options['topology'],'OD')
        self.assertEqual(offset.at(100).station('throat').area_cm2,350)
        stub = prepare_record_calculator(record(f27=('SH2','1'), f38=('Ap2','30'), f39=('Con','12'),
                                                 f16='100', f17='120', f18=('Con','35')))
        self.assertEqual(stub.options['stub'],NativeHornSegment('Con',100,120,35))
        self.assertEqual(stub.options['stub_neck'],NativeHornSegment('Con',30,100,12))
        self.assertGreater(stub.at(100).driver.front_acoustic_power,0)

    def test_tapped_two_ports_retain_native_order(self):
        tapped = prepare_record_calculator(record(
            f27=('TH','1'), f12='2400', f13='4200', f14=('Con','30'),
            f35=('Ap1','60'),f38=('Ap','50'),f39=('Lpt','7'),f42=('Lp','8')))
        self.assertEqual(tapped.rear_chamber,DistributedRearChamber(14,16))
        self.assertEqual(tapped.options['front_duct'],HornDuct(60,8))
        self.assertEqual(tapped.options['rear_duct'],HornDuct(50,7))
        self.assertEqual(tapped.at(100).station('throat_port_exit').area_cm2,60)

    def test_ch_frame_material_uses_outward_rear_orientation(self):
        frame = prepare_record_calculator(record(
            f27=('CH','1'), f4='700',f5='700',f6='18', f8='0',f9='0',f10='0',
            f16='700',f17='700',f18=('Con','34'), f36='0',f37='0',f38='0',f39='0',
            f40='0',f41='0', f49='2000', f52='3000', f53='45', f56='-75'))
        self.assertEqual(frame.segments,DirectRadiator('h_frame',700,18,34,
                                                       HornFilling(2000,45),HornFilling(3000,75)))
        self.assertEqual(frame.options['radiation'],'combined')
        self.assertGreater(frame.at(100).spl,0)

    def test_paraflex_loop_layout_and_shared_flare(self):
        geometry = dict(f12='2400',f13='3300',f14=('Con','30'),
                        f16='3300',f17='4400',f18=('Con','30'),
                        f36=('S6','350'),f37=('Exp','14'),f38=('S8','700'),
                        f39=('Exp','7'),f40=('S9','1400'),f41=('Cyl','11'))
        for mode in ('PH1','PH2','PH3','PH4'):
            with self.subTest(mode=mode):
                prepared = prepare_record_calculator(record(f27=(mode,'1'), **geometry))
                first, second, last = prepared.options['loop_segments']
                self.assertAlmostEqual(first.mouth_area_cm2,350*2**(2/3))
                self.assertEqual(first.mouth_area_cm2,second.throat_area_cm2)
                self.assertEqual(last,NativeHornSegment('Cyl',1400,1400,11))
                self.assertGreater(prepared.at(100).driver.front_acoustic_power,0)
        with self.assertRaisesRegex(ValueError,'shared first-loop flare'):
            prepare_record_calculator(record(f27=('PH1','1'), **{**geometry,'f39':('Par','7')}))
        native = prepare_record_calculator(load_record_exchange(EXAMPLES/'PH1.txt'))
        self.assertEqual(native.options['loop_segments'][0].throat_area_cm2,350)
        self.assertEqual(native.options['loop_segments'][-1].mouth_area_cm2,1400)

    def test_original_bessel_record_uses_slot_11_exponent(self):
        source = load_record_exchange(EXAMPLES/'front-loaded-bessel-horn-loudspeaker.txt')
        prepared = prepare_record_calculator(source)
        self.assertEqual(prepared.segments,(NativeHornSegment('Bes',200,3200,120,-2),))
        self.assertGreater(prepared.at(100).spl,0)

    def test_original_enclosure_record_modes(self):
        for mode in ('BP4','BP6S','BP6P','BP8S','BP8P','BPA','BPB','BPC','DBR','ABC'):
            with self.subTest(mode=mode):
                prepared = prepare_record_calculator(load_record_exchange(EXAMPLES/f'{mode}.txt'))
                self.assertIsInstance(prepared.segments,EnclosureSelection)
                self.assertEqual(prepared.segments.mode,mode)
                self.assertTrue(all(c.leakage_resistance>0 for c in prepared.segments.chambers))
                self.assertGreater(prepared.at(100).spl,0)

    def test_original_bp4_and_bp6p_wizard_power_exports(self):
        for mode in ('BP4','BP6P'):
            with self.subTest(mode=mode):
                design = prepare_record_calculator(load_record_exchange(EXAMPLES/f'{mode}.txt'))
                sweep = design.sweep()
                self.assertEqual(design.segments.chambers[0].driver_position,1)
                self.assertEqual(design.segments.chambers[1].driver_position,1 if mode=='BP4' else 0)
                native = (FIXTURES/f'dat/native-{mode.lower()}-power.txt').read_text().splitlines()[1:]
                rows = tuple(tuple(map(float,line.split())) for line in native if line.strip())
                self.assertEqual(len(rows),533)
                for i, (point, row) in enumerate(zip(sweep.responses[11:-1], rows,strict=True),11):
                    self.assertAlmostEqual(point.frequency_hz,row[0],delta=.0050001)
                    self.assertAlmostEqual(point.spl,row[1],delta=.0050001)
                    self.assertAlmostEqual((sweep.phase_degrees[i]-row[2]+180)%360-180,0,delta=.0050001)

    def test_closed_offset_uses_original_side_selection(self):
        geometry = dict(f27=('OD','1'),f3=('Clo','1'),f105='1',
            f12='2400',f13='3300',f14=('Con','30'),f40='0',f41='0')
        port = prepare_record_calculator(record(**geometry,f38=('Ap','80'),f39=('Lpt','12')))
        self.assertIsInstance(port.segments,SpecialOffset)
        self.assertEqual(port.segments.sealed_front_chamber,(14,16))
        self.assertEqual(port.options['radiation'],'rear')
        self.assertGreater(port.at(100).spl,0)
        closed = prepare_record_calculator(record(**geometry,f36='0',f37='0',
                                                   f38=('Ap1','80'),f39=('Lp','12')))
        self.assertEqual(closed.segments.mode,'closed')
        self.assertEqual(closed.options['radiation'],'front')
        self.assertGreater(closed.at(100).spl,0)

    def test_filter_selection_and_explicit_errors(self):
        saved_filter = record(f57='68',f61='2',f72='3',f111='2')
        prepared = prepare_record_calculator(saved_filter)
        self.assertLess(prepared.at(40).spl,prepare_record_calculator(record()).at(40).spl)
        with self.assertRaisesRegex(ValueError,'Unsupported record topology'):
            prepare_record_calculator(record(f27=('ME1','1')))
        with self.assertRaisesRegex(ValueError,'closed-mouth'):
            prepare_record_calculator(record(f105='1'))
        open_rear = record(f36='0')
        with self.assertRaisesRegex(ValueError,'exposed rear'):
            prepare_record_calculator(open_rear)
        front = prepare_record_calculator(open_rear,radiation='front')
        self.assertEqual(front.rear_chamber,RearAirLoad())
        self.assertGreater(front.at(100).main_driver.front_acoustic_power,0)
