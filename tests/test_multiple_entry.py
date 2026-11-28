import cmath
from math import pi
from pathlib import Path
import struct
import subprocess
import unittest

from hornresp_multiple_entry import solve_entry_network
from hornresp_topologies import NativeHornSegment, segment_transfer

NATIVE = Path(__file__).resolve().parents[1]/'analysis/recovery/multiple-entry/native'
IDENTITY = ((1, 0j), (0j, 1))


def original(sources, impedances, main, sides, tail, *, filled=False):
    count = len(sources)
    values = [part for z in (*sources, *impedances, tail) for part in (z.real,z.imag)]
    for (a,b),(c,d) in main if filled else (*main,*sides):
        values.extend((a.real,b.imag,c.imag,d.real))
    if filled:
        values.extend(part for matrix in sides for row in matrix for z in row for part in (z.real,z.imag))
    size = 40 if filled and count == 3 else 32
    packet = struct.pack(f'<I{size}d', 370+count+7*filled, *values, *([0.]*(size-len(values))))
    reply = subprocess.run([str(NATIVE/p) for p in ('oracle','image.bin','helpers.bin')],
                           input=packet, capture_output=True, check=True, timeout=5)
    numbers = struct.unpack('<10d',reply.stdout)
    return tuple(complex(x,y) for x,y in zip(numbers[::2],numbers[1::2]))


def original_sources(wizard, f):
    entries = wizard.entries
    mode = ('voltage','velocity','acceleration').index(wizard.drive_mode)+1
    signs = entries[1].polarity
    if len(entries) == 3:
        signs += 10*entries[2].polarity
    inputs = [f,wizard.sound_speed_cm_s,signs]
    if len(entries) == 3:
        inputs.append(mode)
    for e in entries:
        d = e.driver
        gain, phase = e.active_filter.response(f) if e.active_filter else (1,0)
        inputs.extend((d.area_cm2*1e-4,d.force_factor,d.compliance,d.mechanical_resistance,
                       d.moving_mass_g/1000,d.inductance_mh/1000,d.resistance,
                       e.voltage,e.source_resistance,gain,phase,e.delay_cm))
    if len(entries) == 2:
        packet = struct.pack('<I32d',374,*inputs,*([0.]*(31-len(inputs))),mode)
    else:
        packet = struct.pack('<I40d',377,*inputs)
    reply = subprocess.run([NATIVE/p for p in ('oracle','image.bin','helpers.bin')],
                           input=packet,capture_output=True,timeout=5,check=True)
    raw = struct.unpack(f'<{len(reply.stdout)//8}d',reply.stdout)
    count = len(entries)
    return (tuple(complex(*raw[2*i:2*i+2]) for i in range(count)),
            tuple(complex(*raw[2*i:2*i+2]) for i in range(count,2*count)))


def original_filled_duct(section, f, airflow, entry, count):
    profile = {'Cyl':0,'Con':0,'Exp':1,'Par':2}[section.profile]
    packet = struct.pack('<I32d',378,f,34400,.001205,section.throat_area_cm2,
                         section.mouth_area_cm2,section.length_cm,profile,airflow,entry,count,*([0.]*22))
    reply = subprocess.run([NATIVE/p for p in ('oracle','image.bin','helpers.bin')],
                           input=packet,capture_output=True,timeout=5,check=True)
    a,b,c,d, = (complex(x,y) for x,y in struct.iter_unpack('<2d',reply.stdout[:64]))
    return ((a,b),(c,d))


def original_control_number(op, *values):
    packet = struct.pack('<I32d',op,*values,*([0.]*(32-len(values))))
    call = subprocess.run([NATIVE/p for p in ('oracle','image.bin','helpers.bin')],
                          input=packet,capture_output=True,timeout=5,check=True)
    return struct.unpack_from('<d',call.stdout)[0]


def original_crossover(frequency, settings):
    from hornresp_filters import ACTIVE_FILTER_POLYNOMIALS
    crossover = settings.crossover
    orders = [int(crossover.highpass_parameter), int(crossover.lowpass_parameter)]
    used = [n//2 if crossover.mode == 2 else n for n in orders]
    coefficients = [(*ACTIVE_FILTER_POLYNOMIALS[0][n], *[0]*(8-n)) for n in used]
    inputs = (frequency, settings.crossover_enabled, crossover.mode, crossover.highpass_hz,
              crossover.lowpass_hz, *orders, *orders, *used, *coefficients[0], *coefficients[1])
    packet = struct.pack('<I32d',384,*inputs,*[0.]*(32-len(inputs)))
    reply = subprocess.run([NATIVE/p for p in ('oracle','image.bin','helpers.bin')],input=packet,
                           capture_output=True,timeout=5,check=True)
    return struct.unpack_from('<2d',reply.stdout)


class MultipleEntryTests(unittest.TestCase):
    def test_assembled_acoustic_network_against_original_solvers(self):
        for count in (2,3):
            drives = (5+1j, -4+2j, 3-.25j)[:count]
            impedances = (.08+.13j, .12-.2j, .16+.17j)[:count]
            tail = .19-.06j
            for f in (30, 500, 3000):
                k = 2*pi*f/34400
                paths = [segment_transfer(s,k,34400*.001205) for s in (
                    NativeHornSegment('Con',100,200,17), NativeHornSegment('Exp',200,350,28))]
                tubes = [segment_transfer(s,k,34400*.001205) for s in (
                    NativeHornSegment('Cyl',35,35,2.1),NativeHornSegment('Cyl',42,42,3.4))]
                for sections, sides in (([IDENTITY]*2,[IDENTITY]*2),(paths,[IDENTITY]*2),(paths,tubes)):
                    main, ducts = sections[:count-1], sides[:count-1]
                    with self.subTest(count=count, f=f, main=main, ducts=ducts):
                        r = solve_entry_network(drives,impedances,main,ducts,tail)
                        data = original(drives,impedances,main,ducts,tail)
                        for want, got in zip((*data[:count],data[3]), (*r.driver_flows,r.downstream_flow)):
                            self.assertTrue(cmath.isclose(got,want,rel_tol=2e-9,abs_tol=1e-10),(got,want))


class MultipleEntryWizardTests(unittest.TestCase):
    def test_record_binding_against_original_amplifiers_and_coupling(self):
        from hornresp import (ActiveFilter, Crossover, DriverParameters, EntryDriver, MultipleEntryWizard,
                              RearAirLoad, RearChamber)
        from hornresp_topologies import horn_load
        drivers = (DriverParameters(110, 27, .0003, 7, 13, 2.4, .35),
                   DriverParameters(420, 95, .00022, 6.1, 18, 4.3, .8))
        ducts = (NativeHornSegment('Cyl', 28, 28, 3),)
        entries = (EntryDriver(drivers[0], 1.8, .3, rear_chamber=RearAirLoad()),
                   EntryDriver(drivers[1], 3.2, .05, 8.2, -1, RearChamber(28), ducts,
                               ActiveFilter(Crossover(1, lowpass_hz=630))))
        line = (NativeHornSegment('Con', 52, 200, 23), NativeHornSegment('Exp', 200, 550, 32))
        wizard = MultipleEntryWizard(line, entries)
        for f in (50, 630, 2300):
            point = wizard.calculate(f)
            sources, electrical = original_sources(wizard,f)
            loads = tuple(z + e.rear_chamber.impedance(f, driver_area_cm2=e.driver.area_cm2)
                          for e,z in zip(entries,electrical))
            k, rho_c = 2*pi*f/wizard.sound_speed_cm_s, wizard.sound_speed_cm_s*wizard.density_g_cm3
            tail = horn_load(line[1:],f)
            native = original(sources,loads,[segment_transfer(line[0],k,rho_c)],
                              [segment_transfer(ducts[0],k,rho_c)],tail.throat_impedance)
            for i, q in enumerate(native[:2]):
                self.assertTrue(cmath.isclose(q,point.network.driver_flows[i],rel_tol=1e-10))
                self.assertAlmostEqual(point.peak_displacements_mm[i], abs(q)*10*2**.5/(2*pi*f*drivers[i].area_cm2))
            self.assertTrue(cmath.isclose(native[3]*tail.volume_velocity_ratios[-1],
                                          point.mouth_volume_velocity_cm3_s,rel_tol=1e-10))
            for i,e in enumerate(entries):
                gain, phase = e.active_filter.response(f) if e.active_filter else (1,0)
                v = e.voltage*e.polarity*cmath.rect(gain,phase-k*e.delay_cm)
                velocity = native[i]*.01/e.driver.area_cm2
                current = (v-e.driver.force_factor*velocity)/complex(e.driver.resistance+e.source_resistance,
                                                                     2*pi*f*e.driver.inductance_mh/1000)
                self.assertTrue(cmath.isclose(v/current-e.source_resistance,point.electrical_impedances[i],rel_tol=1e-10))
            self.assertTrue(cmath.isclose(sum(wizard.calculate(f,driven_entry=i).mouth_volume_velocity_cm3_s
                                              for i in (0,1)),point.mouth_volume_velocity_cm3_s))
            self.assertAlmostEqual(point.mouth_power_w, abs(native[3])**2*tail.throat_impedance.real*1e-7)
        self.assertEqual(wizard.sweep((50,630)),(wizard.calculate(50),wizard.calculate(630)))

    def test_native_finite_velocity_and_acceleration_sources(self):
        from hornresp import (ActiveFilter,Crossover,DriverParameters,EntryDriver,MultipleEntryWizard,
                              RearAirLoad,RearChamber)
        from hornresp_drivers import mechanical_impedance
        from hornresp_topologies import horn_load
        drivers = (DriverParameters(110,27,.0003,7,13,2.4,.35),
                   DriverParameters(180,65,.0002,5.4,15,1.9,.45),
                   DriverParameters(420,95,.00022,6.1,18,4.3,.8))
        entries = (EntryDriver(drivers[0],.028,.3,polarity=-1,rear_chamber=RearAirLoad(),
                               active_filter=ActiveFilter(Crossover(1,lowpass_hz=300))),
                   EntryDriver(drivers[1],.7,.25,3.1,-1,RearChamber(18)),
                   EntryDriver(drivers[2],1.8,.05,8.2,+1,RearChamber(28)))
        line = (NativeHornSegment('Con',52,200,23),NativeHornSegment('Exp',200,530,32),
                NativeHornSegment('Par',530,1200,22))
        for count in (2,3):
            for mode in ('velocity','acceleration'):
                wizard = MultipleEntryWizard(line,entries[:count],drive_mode=mode)
                for f in (90,2700):
                    with self.subTest(count=count,mode=mode,frequency=f):
                        point = wizard.calculate(f)
                        sources, electrical = original_sources(wizard,f)
                        self.assertAlmostEqual(electrical[0].real,1e6)
                        self.assertEqual(electrical[0].imag,0)
                        omega = 2*pi*f
                        p0 = 1e12*entries[0].driver.area_cm2*1e-4*entries[0].voltage
                        self.assertTrue(cmath.isclose(sources[0],p0*(1 if mode=='velocity' else 1/omega),
                                                      rel_tol=1e-13))
                        rear = [e.rear_chamber.impedance(f,driver_area_cm2=e.driver.area_cm2)
                                for e in entries[:count]]
                        loads = tuple(z+r for z,r in zip(electrical,rear))
                        tail = horn_load(line[count-1:],f)
                        main = tuple(segment_transfer(section,omega/34400,34400*.001205)
                                     for section in line[:count-1])
                        native = original(sources,loads,main,[IDENTITY]*(count-1),tail.throat_impedance)
                        for q, expected in zip(point.network.driver_flows,native[:count]):
                            self.assertTrue(cmath.isclose(q,expected,rel_tol=1e-8,abs_tol=1e-11))
                        self.assertTrue(cmath.isclose(point.mouth_volume_velocity_cm3_s,
                                                      native[3]*tail.volume_velocity_ratios[-1],rel_tol=1e-8))
                        q = native[0]
                        driver = entries[0].driver
                        velocity = .01*q/driver.area_cm2
                        pressure = .1*(sources[0]-electrical[0]*q)
                        mechanical = mechanical_impedance(f,driver.moving_mass_g,driver.compliance,
                                                          driver.mechanical_resistance)
                        impedance = complex(driver.resistance,omega*driver.inductance_mh/1000)
                        impedance += driver.force_factor**2*velocity/(mechanical*velocity+driver.area_cm2*1e-4*pressure)
                        self.assertTrue(cmath.isclose(point.electrical_impedances[0],impedance,rel_tol=1e-7))

    def test_three_way_and_inactive_record(self):
        from hornresp import DriverParameters, EntryDriver, MultipleEntryWizard
        driver = EntryDriver(DriverParameters(200,65,.00023,6.4,15,3,.9))
        areas = (100,210,470,480,900)
        line = tuple(NativeHornSegment('Par',a,b,18) for a,b in zip(areas,areas[1:]))
        wizard = MultipleEntryWizard(line,(driver,)*3,(0,2,3))
        self.assertEqual(len(wizard.calculate(125).electrical_impedances),3)
        self.assertEqual(len(MultipleEntryWizard(line[:2],(driver,)*3).entries),2)
        with self.assertRaises(ValueError):
            MultipleEntryWizard((line[0],line[2]),(driver,)*2)
        with self.assertRaises(ValueError):
            MultipleEntryWizard(line,(driver,)*3,(0,2,2))

    def test_native_filled_offset_ducts(self):
        from hornresp import DriverParameters, EntryDriver, MultipleEntryWizard
        from hornresp_topologies import _matrix_product, horn_load
        from dataclasses import replace

        driver = DriverParameters(180,65,.0002,5.4,15,1.9,.45)
        start = NativeHornSegment('Cyl',85,85,1.6)
        ducts = (NativeHornSegment('Con',85,120,4),NativeHornSegment('Exp',85,160,6),
                 NativeHornSegment('Par',85,140,9))
        line = (NativeHornSegment('Con',52,200,23),NativeHornSegment('Exp',200,530,32),
                NativeHornSegment('Par',530,1200,22))
        for count, profiles, f in ((2,(0,),85),(2,(2,),720),(3,(0,1),550),(3,(2,1),1300)):
            with self.subTest(count=count,profiles=profiles,f=f):
                entries = (EntryDriver(driver), *(EntryDriver(driver,1.5,.3,6.,-1,duct=(start,ducts[p]),
                                                               airflow_resistivity_mks=12000+800*p) for p in profiles))
                wizard = MultipleEntryWizard(line,entries)
                sources, z = original_sources(wizard,f)
                k,rhoc = 2*pi*f/34400,34400*.001205
                sides = [_matrix_product(segment_transfer(start,k,rhoc),
                                         original_filled_duct(e.duct[-1],f,e.airflow_resistivity_mks,i+2,count))
                         for i,e in enumerate(entries[1:])]
                main = [segment_transfer(s,k,rhoc) for s in line[:count-1]]
                tail = horn_load(line[count-1:],f)
                native = original(sources,z,main,sides,tail.throat_impedance,filled=True)
                actual = wizard.calculate(f)
                for got,wanted in zip(actual.network.driver_flows,native[:count]):
                    self.assertTrue(cmath.isclose(got,wanted,rel_tol=1e-9), (got,wanted))
                self.assertTrue(cmath.isclose(actual.network.downstream_flow,native[3],rel_tol=1e-9))
                unfilled = replace(wizard,entries=tuple(replace(e,airflow_resistivity_mks=0.) for e in entries))
                self.assertNotEqual(actual.mouth_power_w,unfilled.calculate(f).mouth_power_w)

    def test_original_record_activation_and_entry_menu(self):
        from hornresp import DriverParameters
        from hornresp_multiple_entry import EntryDriver, MultipleEntryRecords
        driver = EntryDriver(DriverParameters(180,65,.0002,5.4,15,1.9,.45))
        areas = (75,100,130,200,355)
        line = tuple(NativeHornSegment('Con',first,last,length) for first,last,length in
                     zip(areas,areas[1:],(17,19,26,41)))
        me2 = MultipleEntryRecords().activate('ME2',driver)
        both = me2.activate('ME1',driver)
        only_me1 = both.deactivate('ME2')
        for count, records, editable in ((1,both,True),(2,both,True),(3,both,True),(4,both,True),
                                          (4,me2,True),(4,only_me1,True),(4,both,False)):
            with self.subTest(count=count, records=(bool(records.me1),bool(records.me2)), editable=editable):
                lengths = [s.length_cm for s in line[:count]]
                active = original_control_number(381,*lengths,*([0.]*(4-count)),
                                                bool(records.me1),bool(records.me2),1,editable,0,1)
                if active:
                    self.assertEqual(len(records.open(line[:count],driver).entries),active)
                else:
                    with self.assertRaisesRegex(ValueError,'at least two sections and active ME1'):
                        records.open(line[:count],driver,editable=editable)
        self.assertIs(both.me2,driver)
        for nd, importing, valid in ((0,0,1),(1,1,1),(1,0,0)):
            self.assertEqual(original_control_number(381,17,19,26,41,1,2,nd,1,importing,valid),0)
        menus = ('Entry S2','Entry S3','Entry S4',
                 'Entries S2 & S3','Entries S2 & S4','Entries S3 & S4')
        for count, activated in ((2,only_me1),(3,only_me1),(4,only_me1),(3,both),(4,both)):
            wizard = activated.open(line[:count],driver)
            for placement in wizard.available_entry_placements:
                selected = wizard.with_entry_placement(placement)
                menu = menus.index(placement) if len(wizard.available_entry_placements) > 1 else 6
                expected = original_control_number(382,count,menu,wizard.native_entry_selector)
                self.assertEqual((selected.entry_placement,selected.native_entry_selector),(placement,expected))
        edited = both.open(line,driver,placement='Entries S3 & S4').with_entry(2,delay_cm=12,polarity=-1)
        self.assertEqual(edited.entry_indices,(0,2,3))
        self.assertEqual((edited.entries[2].delay_cm,edited.entries[2].polarity),(12,-1))
        self.assertEqual(both.me2.delay_cm,0)
        self.assertGreater(edited.calculate(160).mouth_power_w,0)

    def test_native_automatic_delay_tracks_entry_geometry(self):
        from hornresp import DriverParameters, EntryDriver, MultipleEntryWizard
        driver = DriverParameters(110,27,.0003,7,13,2.4,.35)
        for lengths, duct, chamber in (
            ((15.25,22.5,33.75,48),(2,1,4),(5,1,2)),
            ((95,110,90,20),(3,400,0),(5,4,0)),
        ):
            sections = tuple(NativeHornSegment('Cyl',200,200,length) for length in lengths)
            entries = tuple(EntryDriver(driver, duct=tuple(NativeHornSegment('Cyl',50,50,part)
                for part in (tube,volume_depth) if part), delay_unit='ms')
                for tube,volume_depth in zip(duct,chamber))
            wizard = MultipleEntryWizard(sections, entries)
            for placement in wizard.available_entry_placements:
                placed = wizard.with_entry_placement(placement)
                for index in (1,2):
                    automatic = placed.with_automatic_delay(index)
                    expected = original_control_number(383,placed.native_entry_selector,index+1,
                                                       *lengths,*duct,*chamber)
                    self.assertAlmostEqual(automatic.entries[index].delay_cm,expected,places=11)
                    self.assertEqual(automatic.entries[index].delay_unit,'cm')
                    self.assertEqual(automatic.entries[3-index],placed.entries[3-index])
        edited = wizard.with_delay(1,-1.25)
        self.assertEqual((edited.delay_value(1),edited.entries[1].delay_cm),(-1.25,-43))
        self.assertEqual(edited.toggle_delay_unit(1).delay_value(1),-43)
        self.assertEqual(wizard.with_delay(1,10).entries[1].delay_cm,100.1)
        self.assertEqual(wizard.toggle_delay_unit(1).with_delay(1,300).delay_value(1),200)

    def test_native_crossover_selection_and_ways_reset(self):
        from hornresp import DriverParameters, EntryDriver, MultipleEntryWizard
        from hornresp_multiple_entry import MultipleEntryFilter
        from hornresp_filters import biquad_coefficients, biquad_response
        filters = MultipleEntryFilter().with_band_pass(enabled=True, highpass_hz=200,
            lowpass_hz=580, highpass_parameter=3, lowpass_parameter=4)
        lr = filters.toggle_alignment().toggle_slope_unit('highpass')
        self.assertEqual((lr.crossover.mode, lr.slope_db('highpass'), lr.slope_db('lowpass')), (2,-80,-24))
        self.assertEqual(lr.toggle_alignment().crossover.highpass_parameter,4)
        for settings in (filters,lr,lr.with_band_pass(highpass_hz=0),filters.with_band_pass(enabled=False)):
            for f in (170,530,2500):
                want = cmath.rect(*original_crossover(f,settings))
                self.assertTrue(cmath.isclose(cmath.rect(*settings.response(f)),want,rel_tol=2e-11))
        equalized = filters
        for slot, kind in enumerate(('peaking','low_shelf','high_shelf','high_pass'),1):
            equalized = equalized.with_equalizer(slot,kind=kind,frequency_hz=200*slot,
                                               q=.8,gain_db=2,enabled=True)
        for f in (160,850,2200):
            response = cmath.rect(*original_crossover(f,filters))
            for b in equalized.bands:
                response *= biquad_response(f,*biquad_coefficients(b.kind,b.frequency_hz,b.q,b.gain_db))
            self.assertTrue(cmath.isclose(cmath.rect(*equalized.response(f)),response,rel_tol=2e-11))
        self.assertEqual(equalized.bands[3].gain_db,0)
        bypassed = equalized.with_equalizer(1,enabled=False)
        self.assertEqual(bypassed.bands,equalized.bands)
        driver = DriverParameters(110,27,.0003,7,13,2.4,.35)
        entries = (EntryDriver(driver,active_filter=equalized),
                   EntryDriver(driver,voltage=4,delay_cm=7,polarity=-1,active_filter=lr))
        line = (NativeHornSegment('Con',100,200,10),NativeHornSegment('Con',200,300,15))
        wizard = MultipleEntryWizard(line,entries)
        reset = wizard.reset_filters()
        self.assertEqual(reset.entries[1],EntryDriver(driver,voltage=4,delay_cm=7,polarity=-1,
                                                      active_filter=MultipleEntryFilter(crossover_enabled=True)))
        self.assertNotEqual(wizard.calculate(425).mouth_power_w, reset.calculate(425).mouth_power_w)

    def test_export_against_original_vb_field_formatter(self):
        from hornresp import MultipleEntryChart
        runtime = NATIVE.parent.parent/'hypex-design/native'
        for value in (2., -99.995, -1e-6, 1.2344998, 123456.12):
            for digits, quantity in ((2,'Ze (ohms)'),(3,'Xd (mm)')):
                chart = MultipleEntryChart((10.,),(value,),quantity,(0.,) if digits == 2 else None)
                output = chart.export().splitlines()[1].split('\t')[1]
                reply = subprocess.run([runtime/'oracle',runtime/'vb-image.bin',runtime/'oa2k.image.bin',
                                        NATIVE/'export-fields.bin',runtime/'image.bin'],
                                       input=struct.pack('<I12d',375,value,digits,*([0.]*10)),
                                       capture_output=True,timeout=5,check=True)
                chars = struct.unpack('<10d',reply.stdout)
                self.assertEqual(output,''.join(chr(int(x)) for x in chars[1:1+int(chars[0])]))
        chart = MultipleEntryChart((12.5,),(1.23,),'Xd (mm)',None)
        self.assertEqual(chart.export('csv',decimal=','),'Freq (hertz);Xd (mm)\r\n12,50;1,230\r\n')

    def test_chart_selection_memory_and_linked_amplifier(self):
        from hornresp import DriverParameters, EntryDriver, MultipleEntryMemory, MultipleEntryWizard, plot_curve
        from matplotlib import pyplot
        entries = (EntryDriver(DriverParameters(200,65,.00023,6.4,15,3,.9)),)*2
        segments = (NativeHornSegment('Con',80,160,25),NativeHornSegment('Con',160,480,17))
        baseline = MultipleEntryWizard(segments,entries)
        session = MultipleEntryMemory(baseline)
        session.store(1)
        session.design = session.design.with_amplifier(0,voltage=1.5,linked=True)
        self.assertEqual(tuple(e.voltage for e in session.design.entries),(1.5,1.5))
        session.save_baseline()
        session.recall(1)
        self.assertEqual(session.design,baseline)
        self.assertEqual(session.restore_baseline().entries[1].voltage,1.5)
        solo = session.capture(entry=1, frequencies_hz=(100,200))
        self.assertEqual(solo.values[0],session.design.calculate(100,driven_entry=1).spl_db)
        for kind, extension in (('power','frd'),('impedance','zma'),('displacement','csv')):
            chart = baseline.chart(kind, entry=1, frequencies_hz=(100,200))
            self.assertEqual(len(chart.export(extension).splitlines()),3)
            ax = plot_curve(chart)
            self.assertEqual(tuple(ax.lines[0].get_ydata()),chart.values)
            pyplot.close(ax.figure)
        for scale in (1,10):
            frequencies = baseline.chart(frequency_scale=scale).frequencies_hz
            self.assertEqual((frequencies[0], frequencies[-1], len(frequencies)),(scale,2000*scale,533))

    def test_portable_editor_plot_and_comparison_controls(self):
        from hornresp import DriverParameters, EntryDriver, MultipleEntryMemory, MultipleEntryWizard
        from hornresp_multiple_entry_view import plot_multiple_entry
        from matplotlib import pyplot
        from matplotlib.backend_bases import KeyEvent, MouseEvent

        entry = EntryDriver(DriverParameters(200,65,.00023,6.4,15,3,.9))
        line = (NativeHornSegment('Con',80,160,25), NativeHornSegment('Con',160,480,17))
        session = MultipleEntryMemory(MultipleEntryWizard(line,(entry,entry)))
        self.assertEqual((session.frequency_bounds_hz, len(session.chart().values)), ((10,2000),371))
        self.assertEqual(session.toggle_frequency_range(), (100,20000))
        self.assertEqual((session.chart().frequencies_hz[0], len(session.chart().values)), (100,371))

        test_frequencies = (90,200,350)
        ax = plot_multiple_entry(session, entry=1, frequencies_hz=test_frequencies)
        self.addCleanup(pyplot.close, ax.figure)
        canvas = ax.figure.canvas
        def key(value, event='key_press_event'):
            canvas.callbacks.process(event, KeyEvent(event,canvas,key=value))

        opening = session.design
        key('f1')
        session.design = opening.with_length(0,31).with_delay(1,17)
        session.edit_equalizer(1,2,kind='peaking',frequency_hz=200,q=.9,gain_db=3,enabled=True)
        ax.update_multiple_entry(previous_visible=True)
        self.assertTrue(ax.lines[2].get_visible())
        self.assertTrue(ax.lines[4].get_visible())
        self.assertEqual(tuple(ax.lines[1].get_ydata()),opening.chart(frequencies_hz=test_frequencies).values)
        key('escape')
        self.assertFalse(ax.lines[4].get_visible())
        key('ctrl+c')
        self.assertFalse(ax.lines[3].get_visible())
        key('ctrl+v')
        self.assertEqual(tuple(ax.lines[3].get_ydata()),session.captured.values)
        self.assertTrue(ax.lines[3].get_visible())
        key('v')
        self.assertEqual([t.get_text() for t in ax.child_axes[0].texts],['Nd','ME1'])
        key('v','key_release_event')
        self.assertFalse(ax.child_axes)

        renderer = canvas.get_renderer()
        coords = ax.yaxis.label.get_window_extent(renderer)
        canvas.callbacks.process('button_press_event', MouseEvent('button_press_event',canvas,
            (coords.x0+coords.x1)/2,(coords.y0+coords.y1)/2,button=1,dblclick=True))
        self.assertEqual(session.spl_step_db,6)
        self.assertEqual(ax.get_yticks()[1]-ax.get_yticks()[0],6)
        key('f5')
        self.assertEqual(session.design.entries[1].active_filter.bands_enabled,(False,)*4)
        self.assertEqual(session.design.entries[1].delay_cm,17)
        self.assertEqual(session.restore_slider('length_cm',0).segments[0].length_cm,25)
        key('ctrl+alt+b')
        key('ctrl+f1')
        self.assertEqual(session.design,opening)
        key('alt+b')
        self.assertEqual(session.design.entries[1].delay_cm,17)

    def test_automatic_junction_geometry_against_all_original_masks(self):
        from hornresp import DriverParameters, EntryDriver, MultipleEntryWizard
        entry = EntryDriver(DriverParameters(200,65,.00023,6.4,15,3,.9))
        kinds = ('Con','Exp','Par')
        runtime = NATIVE.parent.parent/'hypex-design/native'
        for profiles, areas in (((0,1,2,1),(50,72,84,110,143)),((1,2,0,1),(170,131,115,95,82)),
                                ((2,1,0,2),(84,110,90,100,84))):
            lengths = (12,13,17,11)
            sections = tuple(NativeHornSegment(kinds[p],areas[i],areas[i+1],lengths[i])
                             for i,p in enumerate(profiles))
            for mask in range(8):
                auto = tuple(i+1 for i in range(3) if mask & (1<<i))
                wizard = MultipleEntryWizard(sections,(entry,entry),auto_junctions=auto)
                packet = struct.pack('<I12d',376,*areas,*lengths,mask,sum(p*3**i for i,p in enumerate(profiles)),0)
                reply = subprocess.run([runtime/'oracle',runtime/'vb-image.bin',runtime/'oa2k.image.bin',
                                        NATIVE/'export-fields.bin',NATIVE/'image.bin'],input=packet,
                                       capture_output=True,check=True,timeout=5)
                expected = struct.unpack('<10d',reply.stdout)[:5]
                self.assertEqual((wizard.segments[0].throat_area_cm2,*(s.mouth_area_cm2 for s in wizard.segments)),expected)
        edited = wizard.with_flare(2,'Exp').with_length(1,18).with_auto_junction(2,False).with_area(2,98)
        self.assertEqual(edited.segments[1].mouth_area_cm2,edited.segments[2].throat_area_cm2)
        self.assertEqual(edited.segments[1].mouth_area_cm2,98)
        self.assertEqual(edited.segments[1].profile,'Exp')
        self.assertGreater(edited.calculate(200).mouth_power_w,0)
