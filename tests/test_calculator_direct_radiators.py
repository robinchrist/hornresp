"""Public direct-radiator selection composed with original load, driver and phase."""
import cmath
import math
import unittest

from hornresp import (DirectRadiator, DriverParameters, FrontChamber, PassiveRadiator,
    RearChamber, calculate_horn, calculate_sweep)
from test_direct_radiators import native as native_baffle
from test_drivers_native import native_driver
from test_native_oracle import native as native_main
from test_calculator_drive import LADDER
from test_direct_radiator_lining import native_prefix

DRIVER = DriverParameters(500,80,.0003,6,15,2,.5)


class CalculatorDirectRadiatorTests(unittest.TestCase):
    def assertClose(self, actual, expected):
        self.assertTrue(cmath.isclose(actual,expected,rel_tol=3e-11,abs_tol=2e-14),(actual,expected))

    def test_original_load_driver_and_selected_output(self):
        selections=(DirectRadiator(),DirectRadiator('unbaffled'),DirectRadiator('flat_baffle',1000),
            DirectRadiator('h_frame',1000,20,35),DirectRadiator('u_frame',1000,20,0),
            DirectRadiator('u_frame',1000,0,35))
        for selection in selections:
            for frequency in (40,800):
                loads=native_baffle(302 if selection.mode=='infinite_baffle' else 300,
                    frequency,500,selection.area_cm2 or 500,selection.front_depth_cm,selection.rear_depth_cm,2)
                zf,zr=complex(*loads[:2]),complex(*loads[2:4])
                main=native_driver(156,(frequency,500,80,.0003,6,15,2,.5,zf.real,zf.imag,zr.real,zr.imag))
                for radiation in (('front',) if selection.mode=='infinite_baffle' else ('front','rear','combined')):
                    with self.subTest(selection=selection,frequency=frequency,radiation=radiation):
                        r=calculate_horn(frequency,selection,DRIVER,source_resistance=.1,radiation=radiation)
                        self.assertClose(r.horn.front_impedance,zf)
                        self.assertClose(r.rear_impedance,zr)
                        self.assertClose(r.main_driver.front_acoustic_power,main[0])
                        self.assertClose(r.main_driver.rear_acoustic_power,main[1])
                        q=complex(*main[7:9])*1e-6
                        self.assertClose(r.driver.volume_velocity,q)
                        for depth,path,flow,pressure in (
                                (selection.front_depth_cm,r.horn.front_path,r.mouth_volume_velocity,r.mouth_pressure),
                                (selection.rear_depth_cm,r.horn.rear_path,r.rear_mouth_volume_velocity,r.rear_mouth_pressure)):
                            if flow is None: continue
                            if depth>.1:
                                z=path.throat_impedance
                                states=native_baffle(303,frequency,selection.area_cm2,depth,1,0,z.real,z.imag)
                                expected_q=q*complex(*states[:2]);expected_p=q*complex(*states[2:4])*1e5
                            else: expected_q=q;expected_p=q*path.throat_impedance*1e5
                            self.assertClose(flow,expected_q);self.assertClose(pressure,expected_p)
                        if radiation=='combined':
                            spacing=native_baffle(301,2,selection.area_cm2 or 500,500,
                                selection.front_depth_cm,selection.rear_depth_cm)[0]
                            front,rear=r.mouth_volume_velocity,r.rear_mouth_volume_velocity
                            expected=native_driver(131,(frequency,main[0],main[1],front.real,front.imag,
                                rear.real,rear.imag,2,spacing,0,0,0))[0]
                        else: expected=math.sqrt(1.205*344*main[radiation=='rear']/(2*math.pi))
                        self.assertClose(r.pressure,expected)

    def test_existing_driver_options_on_baffle(self):
        selection=DirectRadiator('h_frame',1000,20,35)
        for operation,options in ((160,{}),(192,{'drive_mode':'velocity'}),
                                  (208,{'drive_mode':'acceleration'}),(474,{'passive_branches':LADDER})):
            r=calculate_horn(100,selection,DRIVER,source_resistance=.1,series_count=2,parallel_count=3,**options)
            f,b=r.horn.front_impedance,r.rear_impedance
            native=native_driver(operation,(100,500,80,.0003,6,15,2,.5,f.real,f.imag,b.real,b.imag))
            if operation==474:
                self.assertClose(r.driver.electrical_impedance,complex(*native[:2]))
            else:
                self.assertClose(r.main_driver.front_acoustic_power,native[0])
                self.assertClose(r.driver.volume_velocity,complex(*native[7:9])*1e-6)

    def test_infinite_baffle_rear_chamber_replaces_air_load(self):
        for chamber in (RearChamber(30),RearChamber(30,50,10),
                        RearChamber(30,passive_radiator=PassiveRadiator(500,80,.0003,2))):
            r=calculate_horn(100,DirectRadiator(),DRIVER,chamber,source_resistance=.1)
            self.assertClose(r.rear_impedance,chamber.impedance(100))
            self.assertNotEqual(r.rear_impedance,r.horn.rear_impedance)
            f,b=r.horn.front_impedance,r.rear_impedance
            original=native_driver(156,(100,500,80,.0003,6,15,2,.5,f.real,f.imag,b.real,b.imag))
            self.assertClose(r.driver.volume_velocity,complex(*original[7:9])*1e-6)
            if chamber.port_area_cm2 is not None or chamber.passive_radiator is not None:
                for radiation in ('rear','combined'):
                    self.assertTrue(math.isfinite(calculate_horn(100,DirectRadiator(),DRIVER,chamber,radiation=radiation).spl))

    def test_direct_lined_chamber_uses_original_slow_transition(self):
        chamber=RearChamber(40,depth_cm=47,lining_thickness_cm=2,lining_flow_resistivity_native=10000)
        setup=native_driver(132,(40,47,2,500,10000,0,0,0,0,0,0,0))
        for space in (2,4):
            for frequency in (100,860,1290,1720,2580,3440):
                original=native_prefix(frequency,40,47,2,500,space,*setup[:2])
                response=calculate_horn(frequency,DirectRadiator(),DRIVER,chamber,
                    space_factor=space,source_resistance=.1)
                front,rear=complex(*original[:2]),complex(*original[2:4])
                self.assertClose(response.horn.front_impedance,front)
                self.assertClose(response.rear_impedance,rear)
                main=native_driver(104,(frequency,500,80,.0003,6,15,2,.5,
                    front.real,front.imag,rear.real,rear.imag))
                self.assertClose(response.driver.volume_velocity,complex(*main[8:10]))
                if frequency in (1290,1720,2580):
                    self.assertNotEqual(response.rear_impedance,chamber.impedance(frequency,driver_area_cm2=500))

    def test_native_sweep_phase_for_open_baffles(self):
        selection=DirectRadiator('u_frame',1000,0,35)
        sweep=calculate_sweep(selection,DRIVER,radiation='combined')
        self.assertEqual(len(sweep.responses),545)
        for index in (11,172,333):
            r=sweep.responses[index]
            front,rear=r.mouth_volume_velocity,r.rear_mouth_volume_velocity
            expected=native_main(73,front.real,front.imag,2.83,0,rear.real,rear.imag,0)
            self.assertAlmostEqual(sweep.phase_degrees[index],expected[0],places=9)
            self.assertAlmostEqual(sweep.reference_phase_radians[index],expected[1],places=11)

    def test_automatic_native_angular_selection(self):
        for selection,chamber,radiation,area in (
                (DirectRadiator(),None,'front',500),
                (DirectRadiator(),RearChamber(30,50,10),'rear',50),
                (DirectRadiator('flat_baffle',1000),None,'rear',500),
                (DirectRadiator('u_frame',1000,0,35),None,'front',500),
                (DirectRadiator('h_frame',1000,20,35),None,'combined',None)):
            for angle in (0,30,60):
                reference=calculate_horn(1000,selection,DRIVER,chamber,radiation=radiation)
                actual=calculate_horn(1000,selection,DRIVER,chamber,radiation=radiation,angle_degrees=angle)
                correction=(native_main(35,0,0,0,0,0,angle,90,2,0)[0] if area is None else
                            native_main(36,1000,area,area,34400,0,angle,90,2,2)[0])
                correction -= 10*math.log10(4/2)
                self.assertClose(actual.directivity_correction_db,correction)
                self.assertClose(actual.pressure,reference.pressure*10**(correction/20))
                self.assertClose(actual.spl,reference.spl+correction)
                self.assertEqual(actual.driver,reference.driver)
                self.assertEqual(actual.mouth_pressure,reference.mouth_pressure)
        for selection,chamber,radiation in (
                (DirectRadiator(),RearChamber(30,50,10),'combined'),
                (DirectRadiator(),RearChamber(30,passive_radiator=PassiveRadiator(500,80,.0003,2,count=2)),'rear')):
            with self.assertRaises(ValueError):
                calculate_horn(1000,selection,DRIVER,chamber,radiation=radiation,angle_degrees=0)

    def test_incompatible_options_rejected(self):
        for selection,chamber,options in (
                (DirectRadiator(),None,{'topology':'OD'}),
                (DirectRadiator(),None,{'infinite':True}),
                (DirectRadiator(),None,{'fillings':[]}),
                (DirectRadiator(),None,{'front_chamber':FrontChamber(500,100)}),
                (DirectRadiator(),None,{'radiation':'combined'}),
                (DirectRadiator('flat_baffle',1000),RearChamber(30),{}),
                (DirectRadiator('flat_baffle',1000),None,{'radiation':'combined','spacing_cm':10})):
            with self.subTest(options=options),self.assertRaises(ValueError):
                calculate_horn(100,selection,DRIVER,chamber,**options)
