"""Native design geometry composed with the recovered acoustic/driver paths."""
import cmath
import math
from pathlib import Path
import struct
import subprocess
import unittest

from hornresp import (DirectRadiator, DriverParameters, RearAirLoad, RearChamber,
    design_transmission_line, design_bass_reflex, design_closed_box, design_driver_parameters, calculate_horn,
    calculate_sweep, design_hypex_from_specifications, hypex_calculator_inputs)
from test_design import native_design
from test_tl_design import core, METHODS
from test_topologies import native
from test_drivers_native import native_driver
from test_hypex_design import native_hypex
from test_native_oracle import native as native_math
from test_profiles_acoustic import NATIVE as PROFILE_NATIVE, LABELS

DRIVER = DriverParameters(500,80,.0003,6,15,2,.5)


class CalculatorDesignTests(unittest.TestCase):
    def assertClose(self, actual, expected):
        self.assertTrue(cmath.isclose(actual,expected,rel_tol=3e-11,abs_tol=2e-14),(actual,expected))

    def test_hypex_design_through_native_horn_chambers_and_driver(self):
        values = (40, 300, 100, 530, 6, 70)
        design = design_hypex_from_specifications(*values)
        mouth, t, bl, cms, rms, mmd, volume, length, depth, area = native_hypex(1, *values, 2)
        for distributed, le in ((False, .5), (True, 1.2)):
            inputs = hypex_calculator_inputs(design, inductance_mh=le, distributed=distributed)
            for f in (50, 400):
                response = calculate_horn(f, **inputs, source_resistance=.1)
                k = 2*math.pi*f/34400
                packet = struct.pack('<I12d', 109, LABELS.index('Hyp'), 100, mouth, length, t, 0, 34400, f, 2, 1, 0, 0)
                run = subprocess.run([str(PROFILE_NATIVE/name) for name in ('oracle','image.bin','helpers.bin')],
                    input=packet, capture_output=True, check=True, timeout=5)
                acoustic = struct.unpack('<10d', run.stdout)
                self.assertClose(response.horn.throat_impedance, complex(*acoustic[:2]))
                front = native_driver(129 if distributed else 130, (f, *acoustic[:2], volume, area) + (0,)*7)
                rear = native_driver(133 if distributed else 134, (f, 70, depth) + (0,)*9)
                expected = native_driver(104, (f, 530, mmd, cms, 6, bl, rms, le, *front[:2], *rear[:2]))
                self.assertClose(response.rear_impedance, complex(*rear[:2]))
                self.assertClose(response.driver.electrical_impedance, complex(*expected[5:7]))
                self.assertClose(response.driver.volume_velocity, complex(*expected[8:10]))
                self.assertClose(response.spl, expected[0])
                forward = native(102, 100, mouth, length, t, k, 34400, .001205, 1, 0, *acoustic[:2])
                if distributed:
                    chamber = native_math(20, area, area, volume/area, k, 0, 34400*.001205, 0, 1, 0, *front[:2])
                    chamber_flow = complex(*chamber[:2])
                else:
                    chamber_flow = complex(*front[:2])/complex(*acoustic[:2])
                q = chamber_flow * complex(*expected[8:10])
                self.assertClose(response.mouth_volume_velocity, q*complex(*forward[:2]))
                self.assertClose(response.mouth_pressure, q*complex(*forward[2:4])*1e5)
            if not distributed:
                sweep = calculate_sweep(**inputs, source_resistance=.1)
                self.assertEqual(sweep.responses[172], calculate_horn(sweep.responses[172].frequency_hz,
                                                                      **inputs, source_resistance=.1))

    def test_hypex_retained_inputs(self):
        design = design_hypex_from_specifications(40, 300, 100, 530, 6, 70,
            space_factor=1, sound_speed_cm_s=34000, density_g_cm3=.0012)
        inputs = hypex_calculator_inputs(design, inductance_mh=1.25, distributed=True)
        self.assertEqual((inputs['space_factor'], inputs['sound_speed_cm_s'], inputs['density_g_cm3']),
                         (1, 34000, .0012))
        self.assertEqual(inputs['driver'].inductance_mh, 1.25)
        with self.assertRaises(ValueError):
            hypex_calculator_inputs(design, inductance_mh=.5, distributed='1')

    def test_zero_angle_hypex_uses_infinite_load(self):
        values = (20, 200, 150, 850, 8, 150)
        design = design_hypex_from_specifications(*values, space_factor=0)
        inputs = hypex_calculator_inputs(design, inductance_mh=1, distributed=False)
        mouth, t, bl, cms, rms, mmd, volume, length, depth = native_hypex(1, *values, 0)[:9]
        cutoff = native_hypex(4, 150, mouth, length, t, 0, 34400)[0]
        self.assertEqual((inputs['space_factor'], inputs['infinite']), (4, True))
        for f in (10, cutoff, 70):
            z = native(105, 150, f, cutoff, t, 34400, .001205)
            front = native_driver(130, (f, *z[:2], volume, 850) + (0,)*7)
            rear = native_driver(134, (f, 150, depth) + (0,)*9)
            source = native_driver(104, (f, 850, mmd, cms, 8, bl, rms, 1, *front[:2], *rear[:2]))
            result = calculate_horn(f, **inputs, source_resistance=.1)
            self.assertClose(result.horn.throat_impedance, complex(*z[:2]))
            self.assertClose(result.driver.volume_velocity, complex(*source[8:10]))

    def test_finite_hypex_below_sampling_threshold(self):
        values = (1000, 10000, 46.14, 92.28, 6, 2.31)
        design = design_hypex_from_specifications(*values)
        self.assertFalse(design.curved_wavefront)
        inputs = hypex_calculator_inputs(design, inductance_mh=.5, distributed=True)
        mouth, t, _, _, _, _, _, length, _, _ = native_hypex(1, *values, 2)
        k = 2*math.pi*1000/34400
        terminal = native_math(38, mouth, 2, k, 34400, .001205)
        load = native(101, 46.14, mouth, length, t, k, 34400, .001205, *terminal[:2])
        response = calculate_horn(1000, **inputs)
        self.assertClose(response.horn.throat_impedance, complex(*load[:2]))

    def test_infinite_hypex_exact_cutoff_uses_original_geometry_arithmetic(self):
        design = design_hypex_from_specifications(600, 6000, 256.35, 512.7, 6, 12.82, space_factor=0)
        cutoff = native_hypex(4, 256.35, design.mouth_area_cm2, design.length_cm, design.parameter, 0, 34400)[0]
        expected = native(105, 256.35, cutoff, cutoff, design.parameter, 34400, .001205)
        inputs = hypex_calculator_inputs(design, inductance_mh=1, distributed=False)
        self.assertClose(calculate_horn(cutoff, **inputs).horn.throat_impedance, complex(*expected[:2]))

    def test_native_tl_design_geometry_to_offset_load(self):
        for method in METHODS:
            design=design_transmission_line(500,80,.0003,6,15,2,method=method,
                taper_ratio=3,expansion=True,order=4)
            a,b,c,l1,l2=core(method,ratio=3,expansion=True,order=4,ui=True)[:5]
            for frequency in (40,100,800):
                original=native(110,1,a,b,c,c,l1,l2,0,frequency,2,0,2)
                load=complex(*original[:2])
                response=calculate_horn(frequency,design,DRIVER,source_resistance=.1)
                explicit=calculate_horn(frequency,design.segments,DRIVER,RearAirLoad(),
                    topology=design.topology,source_resistance=.1)
                self.assertEqual(response,explicit)
                self.assertClose(response.horn.driver_impedance,load)
                rear=response.rear_impedance
                fixture=Path(__file__).resolve().parents[1]/'analysis/recovery/tl-design/acoustics/native'
                packet=struct.pack('<I12d',310,a,b,c,l1,l2,frequency,500,2,0,0,0,0)
                run=subprocess.run([str(fixture/name) for name in ('oracle','image.bin','helpers.bin')],
                    input=packet,capture_output=True,check=True,timeout=5)
                bound=struct.unpack('<10d',run.stdout)
                self.assertClose(response.horn.driver_impedance,complex(*bound[:2]))
                self.assertClose(rear,complex(*bound[2:4]))
                main=native_driver(104,(frequency,500,80,.0003,6,15,2,.5,
                    load.real,load.imag,rear.real,rear.imag))
                self.assertClose(response.driver.spl,main[0])
                self.assertClose(response.driver.electrical_impedance,complex(*main[5:7]))
                self.assertClose(response.driver.volume_velocity,complex(*main[8:10]))

    def test_tl_design_rejects_conflicting_bindings(self):
        design=design_transmission_line(500,80,.0003,6,15,2)
        for options in ({'topology':'TH'},{'rear_chamber':RearChamber(30)}):
            with self.assertRaises(ValueError):calculate_horn(100,design,DRIVER,**options)

    def test_reflex_design_native_leakage_to_calculator(self):
        with self.assertRaises(ValueError):
            design_bass_reflex(530,100,.0004,20,6,3,1,alignment='C4')
        for distributed in (False,True):
            for alignment,flag in (('D',0),('BB4',2),('QB3',3),('C4',4),('B4',1)):
                design=design_bass_reflex(530,100,.0004,15,6,3,1,
                    alignment=alignment,distributed_enclosure=distributed)
                dimensions=native_design(14,530,100,.0004,15,6,3,1,flag,0,2,distributed,0)
                volume,depth,length,area,quality=dimensions[:5]
                leakage=native_design(15,volume,area,length,quality,depth if distributed else 0,2,1)
                chamber=RearChamber.from_design(design,distributed=distributed)
                self.assertClose(chamber.leakage_resistance,leakage[0])
                self.assertEqual(chamber.port_added_length_cm,leakage[2])
                self.assertEqual((chamber.volume_litres,chamber.port_area_cm2,chamber.port_length_cm),
                                 (volume,area,length))
                driver=DriverParameters(530,100,.0004,6,15,3,1)
                for frequency in (40,400):
                    response=calculate_horn(frequency,DirectRadiator(),driver,chamber,radiation='combined',source_resistance=.1)
                    front,rear=response.horn.front_impedance,response.rear_impedance
                    main=native_driver(104,(frequency,530,100,.0004,6,15,3,1,
                        front.real,front.imag,rear.real,rear.imag))
                    self.assertClose(response.driver.electrical_impedance,complex(*main[5:7]))
                    self.assertClose(response.driver.volume_velocity,complex(*main[8:10]))

    def test_closed_box_preparation_and_design_binding(self):
        prepared=design_driver_parameters(530,100,.0004,20,6,3)
        for alignment,flag in (('D',0),('L',1)):
            design=design_closed_box(530,prepared.vas_litres,prepared.qes,prepared.qts,alignment=alignment)
            native=native_design(8,prepared.qts,prepared.qes,prepared.vas_litres,530,flag)
            for distributed in (False,True):
                chamber=RearChamber.from_design(design,distributed=distributed)
                self.assertEqual(chamber.volume_litres,native[0])
                self.assertEqual(chamber.depth_cm,native[1] if distributed else 0)
                self.assertGreater(calculate_horn(80,DirectRadiator(),DRIVER,chamber).pressure,0)
