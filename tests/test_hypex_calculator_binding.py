"""Bind native Hypex record writes to original driver and acoustic components."""
import cmath
import math
import struct
import subprocess
import unittest

from hornresp import (calculate_horn, calculate_sweep, design_hypex_from_specifications,
    design_hypex_with_driver, hypex_calculator_inputs)
from test_drivers_native import native_driver
from test_hypex_design import COUNTS, HIGH_FS, driver_flags, driver_native, native_hypex
from test_native_oracle import native as native_math
from test_profiles_acoustic import LABELS, NATIVE as PROFILE_NATIVE
from test_runtime_rounding import RUNTIMES, native_round
from test_topologies import native as native_topology


class HypexCalculatorBindingTests(unittest.TestCase):
    def assertClose(self, actual, expected):
        self.assertTrue(cmath.isclose(actual,expected,rel_tol=3e-11,abs_tol=2e-14),(actual,expected))

    def assertNativeDriverAndChambers(self, frequency, inputs, driver, z, volume, area, rear_volume, depth):
        distributed=not inputs['front_chamber'].lumped
        front=native_driver(129 if distributed else 130,(frequency,*z,volume,area,*([0]*7)))
        rear=native_driver(133 if distributed else 134,(frequency,rear_volume,depth,*([0]*9)))
        source=native_driver(104,(frequency,*driver,*front[:2],*rear[:2]))
        result=calculate_horn(frequency,**inputs,source_resistance=.1)
        self.assertClose(result.horn.throat_impedance,complex(*z))
        self.assertClose(result.rear_impedance,complex(*rear[:2]))
        self.assertClose(result.driver.electrical_impedance,complex(*source[5:7]))
        self.assertClose(result.driver.volume_velocity,complex(*source[8:10]))
        k=2*math.pi*frequency/34400
        if distributed:
            chamber=native_math(20,area,area,volume/area,k,0,34400*.001205,0,1,0,*front[:2])
            chamber_flow=complex(*chamber[:2])
        else:
            chamber_flow=complex(*front[:2])/complex(*z)
        return result,chamber_flow*complex(*source[8:10])

    def assertScaledRecord(self, inputs, record, counts):
        # Main scaling and VB's round occur after the wizard has written the record.
        scaled=list(native_driver(121,(*record,*counts,0))[:7])
        self.assertNotEqual(scaled[3],record[3])
        rounded=native_round(RUNTIMES[0],2,scaled[3],2)[0]
        d=inputs['driver']
        self.assertEqual(d.resistance,rounded)
        self.assertClose(d.inductance_mh,scaled[6])
        for result,native in zip((d.area_cm2,d.moving_mass_g,d.compliance,d.force_factor,d.mechanical_resistance),
                                 (*scaled[:3],*scaled[4:6])):
            self.assertClose(result,native)
        scaled[3]=rounded
        return scaled

    def test_from_specifications_counted_sampled_reverse_and_analytic_forward(self):
        values=(40,300,100,530,6.03,70,2)
        counts=(2,4,3,1)
        le=1.2345
        d=design_hypex_from_specifications(*values[:6],space_factor=values[6],**dict(zip(COUNTS,counts)))
        self.assertTrue(d.curved_wavefront)
        inputs=hypex_calculator_inputs(d,inductance_mh=le,distributed=True)
        mouth,t,bl,cms,rms,mmd,vtc,length,depth,atc=native_hypex(6,*values,0,0,0,0,driver_flags(counts))
        driver=self.assertScaledRecord(inputs,(530,mmd,cms,6.03,bl,rms,le),counts)
        self.assertEqual(driver[0],1590)
        frequency=82
        k=2*math.pi*frequency/34400
        packet=struct.pack('<I12d',109,LABELS.index('Hyp'),100,mouth,length,t,0,34400,frequency,2,1,0,0)
        sampled=subprocess.run([str(PROFILE_NATIVE/name) for name in ('oracle','image.bin','helpers.bin')],
            input=packet,capture_output=True,check=True,timeout=5)
        z=struct.unpack('<10d',sampled.stdout)[:2]
        response,q=self.assertNativeDriverAndChambers(frequency,inputs,driver,z,vtc,atc,70,depth)
        forward=native_topology(102,100,mouth,length,t,k,34400,.001205,1,0,*z)
        self.assertClose(response.mouth_volume_velocity,q*complex(*forward[:2]))
        self.assertClose(response.mouth_pressure,q*complex(*forward[2:4])*1e5)

    def test_with_driver_counted_finite_analytic_and_lumped(self):
        em=(16,20,.0002,5,6.03,1)
        counts=(2,3,3,2)
        le=.15
        d=design_hypex_with_driver(800,*em,upper_hz=1600,**dict(zip(COUNTS,counts)))
        self.assertFalse(d.curved_wavefront)
        inputs=hypex_calculator_inputs(d,inductance_mh=le,distributed=False)
        self.assertEqual(inputs['rear_chamber'].depth_cm,0)
        s1,s2,length,t,vrc,vtc,depth,atc=driver_native(5,800,1600,em,counts=counts)[:8]
        driver=self.assertScaledRecord(inputs,(em[0],em[1],em[2],em[4],em[3],em[5],le),counts)
        frequency=800
        k=2*math.pi*frequency/34400
        terminal=native_math(38,s2,2,k,34400,.001205)
        z=native_topology(101,s1,s2,length,t,k,34400,.001205,*terminal[:2])[:2]
        response,q=self.assertNativeDriverAndChambers(frequency,inputs,driver,z,vtc,atc,vrc,depth)
        forward=native_topology(102,s1,s2,length,t,k,34400,.001205,1,0,*z)
        self.assertClose(response.mouth_volume_velocity,q*complex(*forward[:2]))
        self.assertClose(response.mouth_pressure,q*complex(*forward[2:4])*1e5)

    def test_with_driver_fixed_t_infinite_point_and_sweep(self):
        counts=(1,2,1,2)
        le=1.1
        d=design_hypex_with_driver(40,*HIGH_FS,parameter=.65,space_factor=0,**dict(zip(COUNTS,counts)))
        inputs=hypex_calculator_inputs(d,inductance_mh=le,distributed=True)
        self.assertEqual((inputs['infinite'],inputs['space_factor']),(True,4))
        s1,s2,length,t,vrc,vtc,depth,atc=driver_native(5,40,.65,HIGH_FS,True,counts,0)[:8]
        driver=self.assertScaledRecord(inputs,(*HIGH_FS[:3],HIGH_FS[4],HIGH_FS[3],HIGH_FS[5],le),counts)
        cutoff=native_hypex(4,s1,s2,length,t,0,34400)[0]
        sweep=calculate_sweep(**inputs,source_resistance=.1)
        for index in (95,240):
            frequency=sweep.responses[index].frequency_hz
            z=native_topology(105,s1,frequency,cutoff,t,34400,.001205)[:2]
            response,q=self.assertNativeDriverAndChambers(frequency,inputs,driver,z,vtc,atc,vrc,depth)
            self.assertEqual(sweep.responses[index],response)
            k=2*math.pi*frequency/34400
            forward=native_topology(102,s1,s2,length,t,k,34400,.001205,1,0,*z)
            self.assertClose(response.mouth_volume_velocity,q*complex(*forward[:2]))
            self.assertClose(response.mouth_pressure,q*complex(*forward[2:4])*1e5)
