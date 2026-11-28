"""Actual direct L12→Lined rear-prefix selection, including slow blend limits."""
import cmath
import math
from pathlib import Path
import struct
import subprocess
import unittest

from hornresp_chambers import distributed_lined_chamber_load, lined_chamber_parameters
from hornresp_direct_radiators import DirectRadiator, direct_radiator_load
from hornresp_drivers import main_driver_network
from hornresp_radiation import piston_radiation_impedance
from test_drivers_native import native_driver

ROOT=Path(__file__).resolve().parents[1]
ORACLE=ROOT/'analysis/recovery/direct-radiator-lining/native'


def native_prefix(frequency,volume,depth,thickness,sd,space,lining_resistance,normalization):
    packet=struct.pack('<I12d',311,frequency,volume,depth,thickness,sd,space,
                       lining_resistance,normalization,0,0,0,0)
    result=subprocess.run([str(ORACLE/'oracle'),str(ORACLE/'image.bin'),str(ORACLE/'helpers.bin')],
                          input=packet,capture_output=True,timeout=5)
    if result.returncode or len(result.stdout)!=80:
        raise AssertionError(f'Native direct Lined prefix failed: {result.returncode}, {result.stderr!r}')
    return struct.unpack('<10d',result.stdout)


class DirectRadiatorLiningTests(unittest.TestCase):
    def assertClose(self,actual,expected):
        self.assertTrue(cmath.isclose(actual,expected,rel_tol=3e-11,abs_tol=2e-14),
                        f'{actual!r} != {expected!r}')

    def test_original_setup_then_complete_direct_front_rear_prefix(self):
        for volume,depth,thickness,sd,resistivity in ((40,47,2,500,10000),(30,35,5,120,0)):
            prepared=native_driver(132,(volume,depth,thickness,sd,resistivity)+(0,)*7)
            parameters=lined_chamber_parameters(volume,depth,thickness,sd,resistivity)
            self.assertClose(prepared[0],parameters.lining_resistance)
            self.assertClose(prepared[1],parameters.normalization)
            start=34400/(20*thickness)
            for multiplier in (.5,1,1.1,1.5,2,3,4,5):
                frequency=start*multiplier
                space=4 if multiplier==3 else 2
                actual=native_prefix(frequency,volume,depth,thickness,sd,space,*prepared[:2])
                front=direct_radiator_load(DirectRadiator(),frequency,sd,space)
                rear=distributed_lined_chamber_load(frequency,volume,depth,thickness,sd,
                                                    resistivity,slow_transition=True)
                self.assertClose(complex(*actual[:2]),front.front_impedance)
                self.assertClose(complex(*actual[2:4]),rear)
                if multiplier>=4:
                    half_space=piston_radiation_impedance(sd,2,2*math.pi*frequency/34400,34400,.001205)
                    self.assertClose(rear,half_space)
                if multiplier==2:
                    fast=distributed_lined_chamber_load(frequency,volume,depth,thickness,sd,
                                                       resistivity,slow_transition=False)
                    self.assertFalse(cmath.isclose(rear,fast,rel_tol=1e-6,abs_tol=1e-12))

    def test_original_main_driver_with_native_prepared_direct_loads(self):
        prepared=native_driver(132,(40,47,2,500,10000)+(0,)*7)
        for frequency in (1290,2580):
            prefix=native_prefix(frequency,40,47,2,500,2,*prepared[:2])
            front,rear=complex(*prefix[:2]),complex(*prefix[2:4])
            actual=native_driver(156,(frequency,500,80,.0003,6,15,2,.5,
                                      front.real,front.imag,rear.real,rear.imag))
            expected=main_driver_network(frequency,500,80,.0003,6,15,2,.5,front,rear,
                                         source_resistance=.1)
            self.assertClose(actual[0],expected.front_acoustic_power)
            self.assertClose(actual[1],expected.rear_acoustic_power)
            self.assertClose(actual[2],abs(expected.velocity))
