"""Ordinary distributed/lined chamber load and output calculator bindings."""
import cmath
import unittest

from hornresp import DriverParameters, NativeHornSegment, PassiveRadiator, RearChamber, calculate_horn
from hornresp_chambers import chamber_compliance
from test_drivers_native import ORACLE, native_driver

DRIVER = DriverParameters(500, 80, .0003, 6, 15, 2, .5)
HORN = [NativeHornSegment('Con', 100, 400, 50)]


class CalculatorChamberTests(unittest.TestCase):
    def assertClose(self, actual, expected):
        self.assertTrue(cmath.isclose(actual, expected, rel_tol=3e-11, abs_tol=2e-13),
                        (actual, expected))

    def test_native_selector_restrictions(self):
        for options in (dict(leakage_resistance=.05), dict(lining_thickness_cm=2),
                        dict(depth_cm=47, lining_thickness_cm=2, port_area_cm2=50),
                        dict(lining_flow_resistivity_native=10000), dict(depth_cm=-1)):
            with self.assertRaises(ValueError):
                RearChamber(40, **options)

    @unittest.skipUnless((ORACLE/'oracle').exists(), 'Build driver oracle first')
    def test_distributed_sealed_and_vented(self):
        for port, leak in ((None, 0), (50, 0), (50, .05)):
            chamber = RearChamber(30, port, 10 if port else 0, 1.25 if port else 0, leak, depth_cm=47)
            response = calculate_horn(100, HORN, DRIVER, chamber, source_resistance=.1,
                                      radiation='combined' if port else 'front')
            original = native_driver(583, (100, 30, 47, 50, 10, 1.25, 2, leak, 0, 0, 0, 0)) if port else \
                       native_driver(133, (100, 30, 47)+(0,)*9)
            load = complex(*original[:2])
            self.assertClose(response.rear_impedance, load)
            front = response.horn.throat_impedance
            main = native_driver(172 if leak else 156,
                (100, 500, 80, .0003, 6, 15, 2, .5, front.real, front.imag, load.real, load.imag))
            flow = complex(*main[7:9])*1e-6
            self.assertClose(response.driver.volume_velocity, flow)
            if port:
                pressure = flow*load
                mouth = native_driver(581, (100, chamber_compliance(30), 30000/47, 47, leak,
                    flow.real*1e6, flow.imag*1e6, pressure.real*1e6, pressure.imag*1e6, 50, 10, 1.25))
                self.assertClose(response.rear_mouth_volume_velocity, complex(*mouth[:2])*1e-6)
                self.assertClose(response.rear_mouth_pressure, complex(*mouth[2:4])/10)
                self.assertClose((response.rear_mouth_pressure*response.rear_mouth_volume_velocity.conjugate()).real,
                                 response.main_driver.rear_acoustic_power)

    @unittest.skipUnless((ORACLE/'oracle').exists(), 'Build driver oracle first')
    def test_lined_load_and_driver_area(self):
        chamber = RearChamber(40, depth_cm=47, lining_thickness_cm=2, lining_flow_resistivity_native=10000)
        setup = native_driver(132, (40, 47, 2, 500, 10000)+(0,)*7)
        for frequency in (100, 1290, 1720):
            response = calculate_horn(frequency, HORN, DRIVER, chamber, source_resistance=.1)
            native = native_driver(128, (frequency, chamber_compliance(40), setup[0], setup[1],
                                         2, 40000/47, 47, 500, 0, 0, 0, 0))
            self.assertClose(response.rear_impedance, complex(*native[:2]))
            front, rear = response.horn.throat_impedance, response.rear_impedance
            main = native_driver(156, (frequency, 500, 80, .0003, 6, 15, 2, .5,
                                       front.real, front.imag, rear.real, rear.imag))
            self.assertClose(response.driver.volume_velocity, complex(*main[7:9])*1e-6)

    @unittest.skipUnless((ORACLE/'oracle').exists(), 'Build driver oracle first')
    def test_passive_radiator_face_and_radiated_power(self):
        for frequency, count, added, leak, depth in ((30, 1, 0, 0, 0), (100, 2, 10, .05, 0),
                                                   (100, 1, 10, 0, 47), (300, 2, 0, .05, 47)):
            chamber = RearChamber(30, leakage_resistance=leak, depth_cm=depth,
                                  passive_radiator=PassiveRadiator(500, 80, .0003, 2, added, count))
            response = calculate_horn(frequency, HORN, DRIVER, chamber, source_resistance=.1,
                                      radiation='combined')
            original = native_driver(585 if depth else 584,
                (frequency, 30, 47, 500, 80, .0003, 2, added, count, 2, leak, 0))
            rear = complex(*original[:2])
            self.assertClose(response.rear_impedance, rear)
            front = response.horn.throat_impedance
            main = native_driver(172 if leak else 156, (frequency, 500, 80, .0003, 6, 15, 2, .5,
                                                       front.real, front.imag, rear.real, rear.imag))
            q = complex(*main[7:9])*1e-6
            p = q*rear
            face = native_driver(587 if depth else 586,
                (frequency, chamber_compliance(30), 30000/47, 47, leak,
                 q.real*1e6, q.imag*1e6, p.real*1e6, p.imag*1e6, 500*count, 0, 0))
            self.assertClose(response.driver.volume_velocity, q)
            self.assertClose(response.rear_mouth_volume_velocity, complex(*face[:2])*1e-6)
            self.assertClose(response.rear_mouth_pressure, complex(*face[2:4])/10)
            self.assertClose(response.main_driver.rear_acoustic_power, main[1]*original[2]/original[3])
            self.assertLess(response.main_driver.rear_acoustic_power,
                           (response.rear_mouth_pressure*response.rear_mouth_volume_velocity.conjugate()).real)

    def test_passive_radiator_restrictions(self):
        passive = PassiveRadiator(500, 80, .0003, 2)
        for options in (dict(port_area_cm2=50), dict(depth_cm=47, lining_thickness_cm=2),
                        dict(port_length_cm=10)):
            with self.assertRaises(ValueError):
                RearChamber(30, passive_radiator=passive, **options)
        with self.assertRaises(ValueError):
            PassiveRadiator(500, 80, .0003, 2, count=True)


if __name__ == '__main__':
    unittest.main()
