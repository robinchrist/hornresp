"""Original station values and physical/display plane selection."""

from dataclasses import replace
from pathlib import Path
from struct import pack, unpack
import subprocess
import unittest

from hornresp import (
    DistributedRearChamber, DriverParameters, FrontChamber, HornDuct,
    NativeHornSegment, PassiveRadiator, RearAirLoad, SpecialOffset, SpecialOffsetCoupled,
    SpecialOffsetPort, calculate_horn, calculate_sweep,
)


NATIVE = Path(__file__).resolve().parents[1] / 'analysis/recovery/output-stations/native'
DRIVER = DriverParameters(100,80,.0003,6,15,2,.5)
GEOMETRY = (0,100,200,400,500,600,30,25,50,40)
HORN = tuple(NativeHornSegment('Con', a, b, l)
             for a,b,l in zip(GEOMETRY[1:5],GEOMETRY[2:6],GEOMETRY[6:10]))
DIAPHRAGM_SIDES = ('front','rear','total')


def original(operation, *data, special=False):
    work = NATIVE/'special' if special else NATIVE
    packet = pack('<I12d',operation,*data,*((0.,)*(12-len(data))))
    result = subprocess.run([work/'oracle',work/'image.bin',work/'helpers.bin'],
                            input=packet,capture_output=True,check=True,timeout=5)
    return unpack('<10d',result.stdout)


def point(frequency, segments=HORN, **options):
    return calculate_horn(frequency,segments,DRIVER,source_resistance=.1,**options)


def local_values(response, names):
    stations = tuple(response.station(name) for name in names)
    return (*(s.peak_velocity_m_s for s in stations),*(s.peak_pressure_pa for s in stations))


def diaphragm_pressures(response):
    return tuple(response.diaphragm.peak_pressure_pa(side) for side in DIAPHRAGM_SIDES)


class OutputStationTests(unittest.TestCase):
    def assert_values(self, actual, expected):
        self.assertEqual(len(actual),len(expected))
        for x,y in zip(actual,expected):
            self.assertAlmostEqual(x,y,delta=max(1e-10,abs(y)*1e-10))

    def test_tapped_selectors_and_chart_labels(self):
        chamber = FrontChamber(3500,110)
        duct = HornDuct(15,12)
        inactive = point(100,HORN[:3],topology='TH',front_chamber=FrontChamber(0,110),front_duct=duct)
        with self.assertRaisesRegex(ValueError,'unavailable'):
            inactive.station('throat_port_exit')
        sweep = calculate_sweep(HORN[:3],DRIVER,topology='TH',front_chamber=chamber,front_duct=duct)
        p = sweep.responses[11]
        self.assertEqual(p.station('throat').area_cm2,200)
        self.assertEqual(p.station('throat_port_exit').area_cm2,15)
        for quantity, accessor in (('sound_pressure','peak_pressure_pa'),
                                   ('particle_velocity','peak_velocity_m_s')):
            native = sweep.mechanical_chart(quantity,location='throat')
            physical = sweep.mechanical_chart(quantity,location='throat',native=False)
            self.assertEqual(native.values[0],getattr(p.station('throat_port_exit'),accessor))
            self.assertEqual(physical.values[0],getattr(p.station('throat'),accessor))
            self.assertTrue(native.quantity.startswith('Throat Port Exit'))

    @unittest.skipUnless((NATIVE/'oracle').is_file(),'Build the native output station fixture')
    def test_tapped_original_exit_and_diaphragm(self):
        for f, mode, layout, volume, area, duct_area, length, location in (
                (100,'TH',0,0,0,0,0,'throat'),
                (137,'TH',0,3500,110,15,0,'throat_chamber_exit'),
                (100,'TH1',2,3500,110,15,12,'throat_port_exit'),
                (231,'TH',1,2700,170,30,8,'throat_port_exit')):
            with self.subTest(f=f,layout=layout,location=location):
                p = point(f,HORN[:3] if layout==0 else HORN,topology=mode,
                          front_chamber=FrontChamber(volume,area),front_duct=HornDuct(duct_area,length))
                expected = original(401,volume,area,duct_area,length,f,layout)
                self.assert_values(local_values(p,(location,'mouth')),expected[:4])
                motion = p.diaphragm
                self.assert_values((*diaphragm_pressures(p),motion.peak_velocity_m_s,
                                    motion.peak_acceleration_m_s2),expected[4:9])
                self.assertAlmostEqual(motion.peak_force_n(),expected[6]*.01)

    @unittest.skipUnless((NATIVE/'oracle').is_file(),'Build the native output station fixture')
    def test_tapped_original_expansion_exit(self):
        for profile, index, mode, layout in (('Con',0,'TH',0),('Exp',1,'TH',1),
                                             ('Par',2,'TH1',2),('Cyl',3,'TH1',2)):
            with self.subTest(profile=profile,mode=mode):
                expansion = NativeHornSegment(profile,90 if profile=='Cyl' else 15,90,17)
                p = point(100,HORN[:3] if layout==0 else HORN,topology=mode,
                          front_chamber=FrontChamber(3500,110),front_duct=HornDuct(15,12),
                          front_expansion=expansion)
                expected = original(403,3500,110,15,12,90,17,100,index,1,layout)
                self.assert_values(local_values(p,('throat_port_exit','mouth')),expected[:4])
                self.assertEqual(p.station('throat_port_exit').area_cm2,90)

    @unittest.skipUnless((NATIVE/'oracle').is_file(),'Build the native output station fixture')
    def test_od_original_chamber_exit_and_throat(self):
        for f, vol, area, entry, lumped in (
                (100,0,0,1,False),(100,3000,130,1,False),(100,3000,130,1,True),
                (187,3000,130,2,False),(46,3000,130,3,False)):
            with self.subTest(entry=entry,lumped=lumped,volume=vol):
                p = point(f,topology=('OD','OD1','OD2')[entry-1],rear_chamber=RearAirLoad(),
                          front_chamber=FrontChamber(vol,area,lumped))
                expected = original(405,f,vol,area,entry,lumped)
                self.assert_values(local_values(p,('throat_chamber_exit' if vol else 'throat','mouth')),
                                   expected[:4])
                self.assertAlmostEqual(abs(p.main_driver.volume_velocity*1e6-complex(*expected[4:6])),0,places=8)

    @unittest.skipUnless((NATIVE/'oracle').is_file(),'Build the native output station fixture')
    def test_od3_original_selected_physical_stations(self):
        for f in (42,100,267):
            front = point(f,topology='OD3')
            rear = point(f,topology='OD3',radiation='rear')
            expected = original(402,f,80,.0003,6,15,2,.5,2.83,.1,8192,1,0)
            vf,mf,pf,qf = local_values(front,('throat','mouth'))
            vr,mr,pr,qr = local_values(rear,('throat','mouth'))
            self.assert_values((vf,mf,vr,mr,pf,qf,pr,qr),expected[:8])
            self.assertEqual((front.station('throat').area_cm2,rear.station('throat').area_cm2),(500,200))
        self.assertFalse(point(100,topology='OD3',radiation='combined').acoustic_stations)

    @unittest.skipUnless((NATIVE/'oracle').is_file(),'Build the native output station fixture')
    def test_ch2_original_s4_and_gates(self):
        chamber = DistributedRearChamber(8,17)
        for f in (100,183):
            p = point(f,topology='CH2',radiation='rear',rear_chamber=chamber)
            expected = original(404,*GEOMETRY,f,2)
            self.assert_values(local_values(p,('throat','S4','mouth')),expected[:6])
            self.assert_values(diaphragm_pressures(p),expected[6:9])
            self.assertEqual(tuple(s.name for s in p.display_stations),('throat','S4','mouth'))
        self.assertFalse(any(s.name=='S4' for s in point(100,topology='CH2').acoustic_stations))
        stepped = (*HORN[:3],replace(HORN[3],throat_area_cm2=510))
        self.assertFalse(any(s.name=='S4' for s in point(
            100,stepped,topology='CH2',radiation='rear').display_stations))

    @unittest.skipUnless((NATIVE/'special/oracle').is_file(),'Build the native special station fixture')
    def test_coupled_ch1_native_port_area_and_label(self):
        geometry = (*HORN[:3],NativeHornSegment('Con',150,400,23))
        selection = SpecialOffsetCoupled(geometry,SpecialOffsetPort(80,13,32))
        for selector, mode in (('front',347),('rear',348)):
            with self.subTest(selector=selector):
                p = point(100,selection,radiation=selector)
                expected = original(mode,100,2,0,0,150,400,23,0,0,0,32,0,special=True)
                a,b = p.display_stations
                self.assert_values((a.peak_velocity_m_s,b.peak_velocity_m_s,
                                    a.peak_pressure_pa,b.peak_pressure_pa),expected[:4])
                self.assertEqual(a.area_cm2,80)
                self.assert_values(diaphragm_pressures(p),expected[4:7])
                self.assertEqual(a.display_label,'Port Inlet' if selector=='front' else 'Horn 2 Throat')
        sweep = calculate_sweep(selection,DRIVER)
        native = sweep.mechanical_chart('particle_velocity')
        physical = sweep.mechanical_chart('particle_velocity',native=False)
        self.assertTrue(native.quantity.startswith('Port Inlet'))
        self.assertNotEqual(native.values[0],physical.values[0])
        self.assertEqual(sweep.responses[11].station('throat').area_cm2,150)
        rear = point(100,selection,radiation='rear')
        self.assertEqual(rear.station('port_inlet').area_cm2,32)
        self.assertEqual(point(100,selection,radiation='combined').display_stations,())

    @unittest.skipUnless((NATIVE/'special/oracle').is_file(),'Build the native special station fixture')
    def test_passive_displacement_from_original_local_velocity(self):
        passive = PassiveRadiator(80,80,.0003,2)
        selection = SpecialOffset(HORN,SpecialOffsetPort(80,0),mode='passive_radiator',
                                  passive_radiator=passive)
        sweep = calculate_sweep(selection,DRIVER,radiation='rear',source_resistance=.1)
        for p in (sweep.responses[11],sweep.responses[120],sweep.responses[232]):
            expected = original(340,p.frequency_hz,80,.0003,6,15,2,.5,2.83,.1,512,1,0,special=True)
            self.assert_values((p.station().peak_velocity_m_s,*diaphragm_pressures(p)),expected[1:5])
            index = sweep.responses.index(p)-11
            self.assert_values((sweep.mechanical_chart('passive_displacement').values[index],),expected[:1])


if __name__ == '__main__':
    unittest.main()
