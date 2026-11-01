"""Native chamber/PR primitives plus independent network identities."""
import cmath
import math
import unittest

import test_drivers_native as oracle
from hornresp_chambers import (chamber_compliance, chamber_load, cylindrical_port_load,
                               passive_radiator_load, port_end_corrections, sealed_chamber_load)
from hornresp_radiation import piston_radiation_impedance
from hornresp_drivers import scale_driver_parameters


class ChamberTests(unittest.TestCase):
    def test_zero_length_port(self):
        expected=piston_radiation_impedance(50,2,2*math.pi*100/34400,34400,.001205)
        self.assertTrue(cmath.isclose(cylindrical_port_load(100,50,0),expected,rel_tol=1e-14))

    def test_compliance_and_leakage_admittances(self):
        frequency,load,leakage=100,.1+.2j,.5
        compliance=chamber_compliance(30)
        result=chamber_load(frequency,load,compliance,leakage)
        self.assertTrue(cmath.isclose(1/result,1/load+2j*math.pi*frequency*compliance+1/leakage,
                                     rel_tol=1e-14))
        self.assertTrue(cmath.isclose(1/sealed_chamber_load(frequency,30),
                                     2j*math.pi*frequency*compliance,rel_tol=1e-14))

    def test_invalid_counts(self):
        for count in (0,-1,1.5,True):
            with self.assertRaises(ValueError):
                passive_radiator_load(100,500,80,.0003,2,count=count)
            with self.assertRaises(ValueError):
                scale_driver_parameters(500,80,.0003,6,15,2,.5,area_series=count)


def vented_native_case(frequency=100, volume=30, area=50, length=10, added=0,
                       depth=47, lumped=True, leakage=0):
    from hornresp_segments import cylindrical_transfer, transform_impedance
    assert leakage <= 0 or leakage == .05  # Native main op172 supplies exactly .05.
    port = cylindrical_port_load(frequency, area, length, added_length=added)
    compliance = chamber_compliance(volume)
    if lumped:
        load = chamber_load(frequency, port, compliance, leakage)
    else:
        chamber = cylindrical_transfer(volume*1000/depth, depth, 2*math.pi*frequency/34400,
                                       .001205*34400)
        load = transform_impedance(chamber, port)
        if leakage > 0:
            load = 1 / (1/load + 1/leakage)
    inputs = (frequency, 500, 80, .0003, 6, 15, 2, .5, .01, .02, load.real, load.imag)
    main = oracle.native_driver(172 if leakage > 0 else 156, inputs)
    flow = complex(*main[7:9])  # Native main output is cm3/s.
    pressure = flow * load
    transport = (frequency, compliance, volume*1000/depth, depth, leakage,
                 flow.real, flow.imag, pressure.real, pressure.imag, area, length, added)
    return load, main, transport


@unittest.skipUnless((oracle.ORACLE/'oracle').exists(), 'Build private driver native oracle first')
class VentedRearNativeTests(unittest.TestCase):
    def test_vented_rear_caller(self):
        from hornresp_chambers import vented_rear_output
        cases = ((100, 30, 50, 10, 0, 47, True, 0),
                 (100, 30, 50, 10, 0, 47, True, .05),
                 (100, 30, 50, 10, 0, 47, True, -.1),
                 (100, 30, 50, 0, 0, 47, True, 0),
                 (100, 30, 50, 10, 2.25, 47, True, 0),
                 (100, 30, 50, 10, 0, 47, False, 0),
                 (300, 30, 50, 10, 2.25, 47, False, .05))
        for frequency, volume, area, length, added, depth, lumped, leakage in cases:
            case = (frequency, volume, area, length, added, depth, lumped, leakage)
            with self.subTest(case=case):
                load, main, inputs = vented_native_case(*case)
                raw = oracle.native_driver(580 if lumped else 581, inputs)
                actual = (complex(*raw[:2])*1e-6, complex(*raw[2:4])/10)
                expected = vented_rear_output(frequency, complex(*main[7:9])*1e-6, load,
                                              volume, area, length, added, depth, lumped, leakage)
                for value, want in zip(actual, expected):
                    self.assertTrue(cmath.isclose(value, want, rel_tol=2e-12, abs_tol=2e-14),
                                    f'{value!r} != {want!r}')
                flow, pressure = expected
                piston = piston_radiation_impedance(area, 2, 2*math.pi*frequency/34400, 34400, .001205)
                self.assertTrue(cmath.isclose(pressure, flow*piston*1e5, rel_tol=2e-12, abs_tol=2e-14))
                self.assertTrue(math.isclose((pressure*flow.conjugate()).real, main[1],
                                             rel_tol=2e-12, abs_tol=2e-14))

    def test_vented_radiation_binding(self):
        from hornresp_chambers import vented_rear_output
        from hornresp_drivers import combined_radiation_pressure
        load, main, inputs = vented_native_case(leakage=.05)
        raw = oracle.native_driver(580, inputs)
        front_flow = complex(*main[7:9])*1e-6
        rear_flow, _ = vented_rear_output(100, front_flow, load, 30, 50, 10, leakage_resistance=.05)
        self.assertTrue(cmath.isclose(rear_flow, complex(*raw[:2])*1e-6, rel_tol=2e-12, abs_tol=2e-14))
        for front_power, rear_power, spacing in ((main[0], 0, 0), (0, main[1], 0),
                                                (main[0], main[1], 0), (main[0], main[1], 25)):
            values = (100, front_power, rear_power, front_flow.real, front_flow.imag,
                      rear_flow.real, rear_flow.imag, 2, spacing, 0, 0, 0)
            with self.subTest(values=values):
                actual = oracle.native_driver(131, values)[0]
                expected = combined_radiation_pressure(100, front_power, rear_power,
                                                       front_flow, rear_flow, spacing_cm=spacing)
                self.assertTrue(math.isclose(actual, expected, rel_tol=2e-12, abs_tol=2e-14))
                if front_power == 0 or rear_power == 0:
                    single = math.sqrt(1.205*344*(front_power+rear_power)/(math.pi*2))
                    self.assertTrue(math.isclose(actual, single, rel_tol=2e-12, abs_tol=2e-14))


@unittest.skipUnless((oracle.ORACLE/'oracle').exists(), 'Build private driver native oracle first')
class ChamberNativeTests(unittest.TestCase):
    def test_rear_chamber_output(self):
        from hornresp_chambers import rear_chamber_output
        for frequency in (1, 10, 30, 100, 1000, 5000):
            for volume, depth in ((20, 47), (50, 63), (120, 91)):
                for flow, pressure in ((1+2j, .01+.03j), (.1-.3j, .02-.04j), (-.1j, .5+0j)):
                    for leakage in (0, -.1, .05, .5):
                        for lumped in (False, True):
                            values = (frequency, chamber_compliance(volume), volume*1000/depth,
                                      depth, leakage, flow.real, flow.imag, pressure.real, pressure.imag, 0, 0, 0)
                            with self.subTest(values=values, lumped=lumped):
                                raw = oracle.native_driver(240 if lumped else 241, values)
                                actual = (complex(*raw[:2])*1e-6, complex(*raw[2:4])/10)
                                expected = rear_chamber_output(frequency, flow*1e-6, pressure/flow,
                                                               volume, depth, lumped, leakage)
                                for value, want in zip(actual, expected):
                                    self.assertTrue(cmath.isclose(value, want, rel_tol=2e-12, abs_tol=2e-14),
                                                    f'{value!r} != {want!r}')

    def test_passive_radiator(self):
        for frequency in (1,10,30,100,500,5000):
            for count in (1,2,4):
                for added in (0,10,80):
                    for space in (1,2,4):
                        values=(frequency,500,80,.0003,2,added,count,space,0,0,0,0)
                        with self.subTest(values=values):
                            actual=complex(*oracle.native_driver(120,values)[:2])
                            expected=passive_radiator_load(frequency,500,80,.0003,2,added,count,space)
                            self.assertTrue(cmath.isclose(actual,expected,rel_tol=2e-12,abs_tol=2e-14),
                                            f'{actual!r} != {expected!r}')

    def test_end_corrections_before_rounding(self):
        for area in (1,50,1000):
            for space in (0,.5,1,2,4):
                for enabled in (False,True):
                    values=(math.sqrt(area/math.pi),space,enabled,0,0,0,0,0,0,0,0,0)
                    with self.subTest(area=area,space=space,enabled=enabled):
                        actual=oracle.native_driver(122,values)
                        expected=port_end_corrections(area,space,enabled)
                        for value,want in zip(actual,expected):
                            self.assertTrue(cmath.isclose(value,want,rel_tol=2e-12,abs_tol=2e-14))

    def test_tapped_coupling(self):
        from hornresp_chambers import coupled_tap_loads
        from hornresp_segments import conical_transfer, cylindrical_transfer
        loads=((.03+.02j,.04-.03j),(1e99+1e99j,.001+.02j),
               (.1-.2j,.01+.03j),(.002+.3j,.02+0j))
        def coefficients(matrix):
            (a,b),(c,d)=matrix
            return (a.real,b.imag,c.imag,d.real)
        identity=(1,0,0,1)
        for frequency in (1,10,30,100,500,5000):
            k=2*math.pi*frequency/34400
            for areas in ((50,500),(500,100)):
                inter=coefficients(conical_transfer(*areas,75,k,.001205*34400))
                duct=coefficients(cylindrical_transfer(200,12,k,.001205*34400))
                for front,rear in ((identity,identity),(duct,identity),(identity,duct),(duct,duct)):
                    for operation,(upstream,downstream) in enumerate(loads,123):
                        with self.subTest(operation=operation,frequency=frequency,areas=areas,front=front,rear=rear):
                            native=oracle.native_driver(operation,inter+front+rear)
                            expected=coupled_tap_loads(inter,front,rear,upstream,downstream)
                            for actual,want in zip((complex(*native[i:i+2]) for i in range(0,8,2)),expected):
                                self.assertTrue(cmath.isclose(actual,want,rel_tol=2e-12,abs_tol=2e-14),
                                                f'{actual!r} != {want!r}')


    def test_lined_chamber(self):
        from hornresp_chambers import lined_chamber_load
        for thickness in (1,5,15):
            start=34400/(20*thickness)
            for frequency in (1,start*.99,start,start*1.1,start*1.5,start*2,start*3,start*4,10000):
                for slow in (False,True):
                    for resistance in (.01,.5):
                        args=(frequency,chamber_compliance(40),resistance,3.2,thickness,800,47,500,slow)
                        with self.subTest(args=args):
                            actual=complex(*oracle.native_driver(128,args+(0,0,0))[:2])
                            expected=lined_chamber_load(*args)
                            self.assertTrue(cmath.isclose(actual,expected,rel_tol=2e-12,abs_tol=2e-14),
                                            f'{actual!r} != {expected!r}')


    def test_front_chamber(self):
        from hornresp_chambers import front_chamber_load
        for frequency in (1,10,100,1000,5000):
            for load in (.001+.03j,.1-.01j,1e-9-1j):
                for volume,area in ((500,100),(5000,500),(10000,50)):
                    for lumped in (False,True):
                        values=(frequency,load.real,load.imag,volume,area,0,0,0,0,0,0,0)
                        with self.subTest(values=values,lumped=lumped):
                            actual=complex(*oracle.native_driver(130 if lumped else 129,values)[:2])
                            expected=front_chamber_load(frequency,load,volume,area,lumped)
                            self.assertTrue(cmath.isclose(actual,expected,rel_tol=2e-12,abs_tol=2e-14),
                                            f'{actual!r} != {expected!r}')


    def test_lined_parameter_setup(self):
        from hornresp_chambers import lined_chamber_parameters
        for volume,depth in ((20,40),(50,50),(120,80)):
            for thickness in (.1,2,5):
                for driver_area in (20,500,2000):
                    for flow_resistivity in (1000,10000):
                        args=(volume,depth,thickness,driver_area,flow_resistivity)
                        with self.subTest(args=args):
                            actual=oracle.native_driver(132,args+(0,)*7)
                            prepared=lined_chamber_parameters(*args)
                            expected=(prepared.lining_resistance,prepared.normalization,prepared.shape_correction)
                            for value,want in zip(actual,expected):
                                self.assertTrue(math.isclose(value,want,rel_tol=2e-12,abs_tol=2e-14),
                                                f'{value!r} != {want!r}')


    def test_unlined_chamber(self):
        from hornresp_chambers import distributed_closed_chamber_load
        for frequency in (1,10,100,1000,5000):
            for volume,depth in ((20,47),(50,63),(100,91)):
                for lumped in (False,True):
                    values=(frequency,volume,depth)+(0,)*9
                    with self.subTest(values=values,lumped=lumped):
                        actual=complex(*oracle.native_driver(134 if lumped else 133,values)[:2])
                        expected=(sealed_chamber_load(frequency,volume) if lumped else
                                  distributed_closed_chamber_load(frequency,volume,depth))
                        self.assertTrue(cmath.isclose(actual,expected,rel_tol=2e-12,abs_tol=2e-14))


@unittest.skipUnless((oracle.ORACLE/'oracle').exists(), 'Build private driver native oracle first')
class NormalRearBindingTests(unittest.TestCase):
    def assert_close(self, actual, expected):
        self.assertTrue(cmath.isclose(actual, expected, rel_tol=2e-12, abs_tol=2e-14),
                        f'{actual!r} != {expected!r}')

    def test_unlined_sealed_binding(self):
        from hornresp_chambers import normal_rear_chamber_load
        for frequency, volume, depth, lumped in ((20,30,47,False), (300,50,63,False),
                                                (100,30,47,True)):
            original = oracle.native_driver(134 if lumped else 133,
                                            (frequency,volume,depth)+(0,)*9)
            self.assert_close(complex(*original[:2]), normal_rear_chamber_load(
                frequency,volume,depth,lumped=lumped))

    def test_ordinary_vented_load_and_output(self):
        from hornresp_chambers import normal_rear_chamber_load, vented_rear_output
        cases = ((20,30,47,50,10,0,2,0,False),
                 (100,30,47,50,10,2.25,2,.05,False),
                 (300,50,63,80,0,0,1,0,False),
                 (1000,20,47,50,10,0,4,-.1,False),
                 (100,30,47,50,10,0,2,0,True),
                 (100,30,47,50,10,2.25,2,.05,True))
        for f,volume,depth,area,length,added,space,leak,lumped in cases:
            with self.subTest(case=(f,volume,depth,area,length,added,space,leak,lumped)):
                original=oracle.native_driver(582 if lumped else 583,
                    (f,volume,depth,area,length,added,space,leak)+(0,)*4)
                port=cylindrical_port_load(f,area,length,space,added_length=added)
                load=normal_rear_chamber_load(f,volume,depth,port_load=port,lumped=lumped,
                                              leakage_resistance=leak)
                self.assert_close(complex(*original[:2]),load)
                # The original main fixture's fixed positive leakage is .05.
                main=oracle.native_driver(172 if leak>0 else 156,
                    (f,500,80,.0003,6,15,2,.5,.01,.02,load.real,load.imag))
                driver_flow=complex(*main[7:9])*1e-6
                pressure=driver_flow*load
                raw=oracle.native_driver(580 if lumped else 581,
                    (f,chamber_compliance(volume),volume*1000/depth,depth,leak,
                     driver_flow.real*1e6,driver_flow.imag*1e6,
                     pressure.real*1e6,pressure.imag*1e6,area,length,added))
                flow,p=vented_rear_output(f,driver_flow,load,volume,area,length,added,
                                          depth,lumped,leak)
                self.assert_close(complex(*raw[:2])*1e-6,flow)
                self.assert_close(complex(*raw[2:4])/10,p)
                piston=piston_radiation_impedance(area,space,2*math.pi*f/34400,34400,.001205)
                self.assert_close(p,flow*piston*1e5)
                self.assertTrue(math.isclose((p*flow.conjugate()).real,main[1],
                                             rel_tol=2e-12,abs_tol=2e-14))

    def test_lined_setup_to_load_binding(self):
        from hornresp_chambers import distributed_lined_chamber_load, lined_chamber_parameters
        # Distinct native selector: Lined is sealed, not Vented with a lining layer.
        for frequency, thickness, resistivity, slow in ((20,2,10000,False),
                (860,2,10000,False), (1290,2,10000,False), (1720,2,10000,False),
                (1290,2,10000,True), (3440,2,10000,True), (100,2,0,False)):
            parameters=lined_chamber_parameters(40,47,thickness,500,resistivity)
            original_setup=oracle.native_driver(132,(40,47,thickness,500,resistivity)+(0,)*7)
            self.assert_close(original_setup[0],parameters.lining_resistance)
            self.assert_close(original_setup[1],parameters.normalization)
            original=oracle.native_driver(128,(frequency,parameters.compliance,
                original_setup[0],original_setup[1],thickness,parameters.area_cm2,47,500,slow,0,0,0))
            self.assert_close(complex(*original[:2]),distributed_lined_chamber_load(
                frequency,40,47,thickness,500,resistivity,slow))

    def test_passive_radiator_chamber_load_binding(self):
        from hornresp_chambers import normal_rear_chamber_load, rear_chamber_output
        for frequency,count,added,leak,lumped in ((30,1,0,0,True), (100,2,10,.05,True),
                                                (100,1,10,0,False), (300,2,0,.05,False)):
            original=oracle.native_driver(584 if lumped else 585,
                (frequency,30,47,500,80,.0003,2,added,count,2,leak,0))
            pr=passive_radiator_load(frequency,500,80,.0003,2,added,count)
            expected=normal_rear_chamber_load(frequency,30,47,port_load=pr,lumped=lumped,
                                              leakage_resistance=leak)
            self.assert_close(complex(*original[:2]),expected)
            radiation=piston_radiation_impedance(500*count,2,2*math.pi*frequency/34400,
                                                 34400,.001205)
            self.assert_close(original[2],radiation.real)
            self.assert_close(original[3],pr.real)
            fraction=original[2]/original[3]
            main=oracle.native_driver(172 if leak>0 else 156,
                (frequency,500,80,.0003,6,15,2,.5,.01,.02,expected.real,expected.imag))
            driver_flow=complex(*main[7:9])*1e-6
            pressure=driver_flow*expected
            face=oracle.native_driver(586 if lumped else 587,
                (frequency,chamber_compliance(30),30000/47,47,leak,
                 driver_flow.real*1e6,driver_flow.imag*1e6,pressure.real*1e6,
                 pressure.imag*1e6,500*count,0,0))
            q,p=rear_chamber_output(frequency,driver_flow,expected,30,47,lumped,leak)
            self.assert_close(complex(*face[:2])*1e-6,q)
            self.assert_close(complex(*face[2:4])/10,p)
            self.assertEqual(face[6],0 if lumped else 1)
            self.assert_close(p,q*pr*1e5)
            self.assertTrue(math.isclose(main[1]*fraction,abs(q)**2*radiation.real*1e5,
                                         rel_tol=2e-12,abs_tol=2e-14))

    def test_binding_restrictions(self):
        from hornresp_chambers import normal_rear_chamber_load, distributed_lined_chamber_load
        for options in (dict(leakage_resistance=.1),dict(lumped=False),dict(port_load=0j),
                        dict(port_load=complex(math.inf))):
            with self.assertRaises(ValueError):
                normal_rear_chamber_load(100,30,**options)
        for thickness,resistivity in ((0,10000),(47,10000),(2,-1),(2,math.inf)):
            with self.assertRaises(ValueError):
                distributed_lined_chamber_load(100,40,47,thickness,500,resistivity)
