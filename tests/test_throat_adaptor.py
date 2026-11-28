"""Ordinary throat adaptor load order and native display planes."""

from pathlib import Path
from struct import pack, unpack
import subprocess
import unittest

from hornresp import (
    DriverParameters, FrontChamber, NativeHornSegment, RearAirLoad, RearChamber,
    calculate_directivity, calculate_horn, calculate_power_sample, calculate_sweep,
)


NATIVE = Path(__file__).resolve().parents[1]/'analysis/recovery/throat-adaptor/native'
DRIVER = DriverParameters(100,80,.0003,6,15,2,.5)
HORN = tuple(NativeHornSegment('Con',a,b,l)
             for a,b,l in zip((100,200,400,500),(200,400,500,600),(30,25,50,40)))
STUB = NativeHornSegment('Con',150,300,60)
MODES = ('normal','OD','OD1','OD2','SH1','SH2','SH3','SH4')
PROFILES = ('Con','Exp','Par','Cyl')


def original(operation, *values):
    request = pack('<I12d',operation,*values,*((0.,)*(12-len(values))))
    result = subprocess.run((NATIVE/'oracle',NATIVE/'image.bin',NATIVE/'helpers.bin'),
                            input=request,capture_output=True,check=True,timeout=5)
    return unpack('<10d',result.stdout)


def neck(profile, area=40):
    return NativeHornSegment(profile,area,area if profile=='Cyl' else 100,15)


class ThroatAdaptorTests(unittest.TestCase):
    @unittest.skipUnless((NATIVE/'oracle').is_file(),'Build the native throat adaptor fixture')
    def test_native_load_motion_stations_and_power(self):
        cases = [(100,3000,130,40,False,p,0,True) for p in PROFILES]
        cases += [(173,3000,130,40,True,p,m,True) for m,p in enumerate(PROFILES,4)]
        cases += [(137,3500,180,40,l,p,m,True)
                  for m,p,l in ((1,'Exp',False),(2,'Par',True),(3,'Con',False))]
        cases += [(100,3000,130,40,False,'Con',0,False),
                  (231,0,130,40,False,'Par',0,True),
                  (86,3000,0,40,True,'Exp',1,True),
                  (223,4000,170,150,True,'Exp',0,True),
                  (75,2000,170,150,False,'Par',0,True)]
        for f,volume,area,adaptor_area,lumped,profile,mode,enabled in cases:
            with self.subTest(f=f,profile=profile,mode=MODES[mode],lumped=lumped,enabled=enabled):
                geometry = HORN[:3] if mode>=4 else HORN
                stub = STUB if mode>=4 else None
                p = calculate_horn(f,geometry,DRIVER,RearAirLoad(),source_resistance=.1,
                    topology=MODES[mode],stub=stub,front_chamber=FrontChamber(volume,area,lumped),
                    front_neck=neck(profile,adaptor_area) if enabled else None)
                inputs = (f,volume,area,adaptor_area,15,lumped,PROFILES.index(profile),mode,enabled)
                expected = original(406,*inputs)[:9] + original(407,*inputs)[:4]
                active = enabled and volume*area
                entrance = ('throat_port_exit' if 1<=mode<=3 else 'throat_adaptor_entry') if active else 'throat'
                placed,mouth = p.station(entrance),p.station('mouth')
                q = p.main_driver.volume_velocity
                z = p.diaphragm.front_pressure_rms_pa/q/1e5
                mouth_q, mouth_p = p.mouth_volume_velocity*1e6, p.mouth_pressure*10
                observed = (z.real,z.imag,q.real*1e6,q.imag*1e6,placed.peak_velocity_m_s,
                    placed.peak_pressure_pa,mouth.peak_velocity_m_s,mouth.peak_pressure_pa,
                    p.driver.front_acoustic_power,mouth_q.real,mouth_q.imag,mouth_p.real,mouth_p.imag)
                for name,value,target in zip(('real Z','imaginary Z','real Q','imaginary Q','local velocity',
                                              'local pressure','mouth velocity','mouth pressure','watts',
                                              'mouth Q real','mouth Q imaginary','mouth P real','mouth P imaginary'),
                                             observed,expected):
                    with self.subTest(quantity=name):
                        self.assertAlmostEqual(value,target,delta=max(1e-11,abs(target)*1e-10))

    def test_display_plane_and_default_throat(self):
        sweep = calculate_sweep(HORN,DRIVER,front_neck=neck('Par'),front_chamber=FrontChamber(3000,130))
        reference = sweep.responses[11]
        self.assertEqual(reference.station('throat_adaptor_entry').area_cm2,40)
        self.assertEqual(reference.station('throat').area_cm2,100)
        pressure = sweep.mechanical_chart('sound_pressure',location='throat')
        physical = sweep.mechanical_chart('sound_pressure',location='throat',native=False)
        self.assertTrue(pressure.quantity.startswith('Throat Adaptor Entry'))
        self.assertEqual(pressure.values[0],reference.station('throat_adaptor_entry').peak_pressure_pa)
        self.assertEqual(physical.values[0],reference.station('throat').peak_pressure_pa)

    def test_directivity_only_excludes_front_with_active_adaptor(self):
        geometry = HORN[:1]
        chamber = FrontChamber(3000,130)
        options = dict(front_neck=neck('Cyl'),front_chamber=chamber)
        with self.assertRaisesRegex(ValueError,'active throat adaptor'):
            calculate_directivity(geometry,DRIVER,**options)
        with self.assertRaisesRegex(ValueError,'active throat adaptor'):
            calculate_horn(100,geometry,DRIVER,angle_degrees=30,**options)
        idle = calculate_horn(100,geometry,DRIVER,front_neck=neck('Cyl'),angle_degrees=30)
        self.assertEqual(idle,calculate_horn(100,geometry,DRIVER,angle_degrees=30))
        rear = RearChamber(20,port_area_cm2=75,port_length_cm=15,depth_cm=35)
        p = calculate_horn(100,geometry,DRIVER,rear,radiation='rear',angle_degrees=30,**options)
        self.assertIsNotNone(p.power_reference_pressure)
        self.assertIsNotNone(calculate_power_sample(100,geometry,DRIVER,**options).second_harmonic)

    def test_non_native_adaptor_choices(self):
        chamber = FrontChamber(3000,130)
        with self.assertRaisesRegex(ValueError,'share the native'):
            calculate_horn(100,HORN[:3],DRIVER,topology='SH1',stub=STUB,stub_neck=neck('Cyl'),
                           front_neck=neck('Cyl'),front_chamber=chamber)
        with self.assertRaisesRegex(ValueError,'must end at the horn throat area'):
            calculate_horn(100,HORN,DRIVER,front_neck=STUB,front_chamber=chamber)
        with self.assertRaisesRegex(ValueError,'requires an ordinary'):
            calculate_horn(100,HORN[:3],DRIVER,topology='TH',front_neck=neck('Cyl'),front_chamber=chamber)
