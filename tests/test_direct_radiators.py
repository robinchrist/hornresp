"""Direct/open-baffle selections against original x86 caller prefixes and spacing."""
import cmath
import math
from pathlib import Path
import struct
import subprocess
import unittest

from hornresp_direct_radiators import (
    DirectRadiator, baffle_spacing, direct_radiator_directivity, direct_radiator_load,
)
from hornresp_drivers import main_driver_network, combined_radiation_pressure
from test_drivers_native import native_driver
from test_native_oracle import native as native_shared

ROOT = Path(__file__).resolve().parents[1]
ORACLE = ROOT / 'analysis/recovery/direct-radiators/native'
NATIVE_CALLS = []


def native(operation, *inputs):
    packet = struct.pack('<I12d', operation, *inputs, *([0]*(12-len(inputs))))
    result = subprocess.run([str(ORACLE/'oracle'), str(ORACLE/'image.bin'),
                             str(ORACLE/'helpers.bin')], input=packet,
                            capture_output=True, timeout=5)
    record = {'operation': operation, 'inputs': inputs, 'input_hex': packet.hex(),
              'returncode': result.returncode, 'output_hex': result.stdout.hex()}
    NATIVE_CALLS.append(record)
    if result.returncode or len(result.stdout) != 80:
        raise AssertionError(f'Native execution failed: {record}; stderr={result.stderr!r}')
    outputs = struct.unpack('<10d', result.stdout)
    record['outputs'] = outputs
    return outputs


class DirectRadiatorTests(unittest.TestCase):
    def assertClose(self, actual, expected):
        self.assertTrue(cmath.isclose(actual, expected, rel_tol=3e-11, abs_tol=2e-14),
                        f'{actual!r} != {expected!r}')

    def test_selection_guards(self):
        for values in [dict(mode='unknown'), dict(area_cm2=100),
                       dict(mode='flat_baffle'), dict(mode='h_frame', area_cm2=1000),
                       dict(mode='u_frame', area_cm2=1000, front_depth_cm=20, rear_depth_cm=20),
                       dict(mode='unbaffled', front_depth_cm=.10000001),
                       dict(mode='flat_baffle', area_cm2=math.nan),
                       dict(mode='h_frame', area_cm2=1000, front_depth_cm=-1)]:
            with self.subTest(values=values), self.assertRaises(ValueError):
                DirectRadiator(**values)
        for selection in (DirectRadiator('unbaffled', 1000), DirectRadiator('flat_baffle', 500),
                          DirectRadiator('flat_baffle', 400)):
            with self.assertRaises(ValueError):
                direct_radiator_load(selection, 100, 500)
        for args in ((0,500,2,34400,.001205), (100,0,2,34400,.001205),
                     (100,500,3,34400,.001205), (100,500,2,0,.001205)):
            with self.assertRaises(ValueError):
                direct_radiator_load(DirectRadiator(), *args)

    def test_native_both_face_loads_and_short_depth_boundary(self):
        selections = [DirectRadiator(), DirectRadiator('unbaffled'),
                      DirectRadiator('flat_baffle', 1000, .1, .1),
                      DirectRadiator('h_frame', 1000, 20, 35),
                      DirectRadiator('u_frame', 1000, .1, 35),
                      DirectRadiator('u_frame', 1000, 20, 0),
                      DirectRadiator('h_frame', 500, math.nextafter(.1, math.inf), 20)]
        for selection in selections:
            for frequency, space in ((20,.5), (100,2), (8000,4)):
                with self.subTest(selection=selection, frequency=frequency, space=space):
                    result = direct_radiator_load(selection, frequency, 500, space)
                    actual = native(302 if selection.mode=='infinite_baffle' else 300,
                                    frequency,500,selection.area_cm2 or 500,
                                    selection.front_depth_cm,selection.rear_depth_cm,space)
                    self.assertClose(result.front_impedance, complex(*actual[:2]))
                    self.assertClose(result.rear_impedance, complex(*actual[2:4]))
                    for path in (result.front_path, result.rear_path):
                        self.assertClose(path.pressure_per_throat_volume_velocity[-1] /
                                         path.volume_velocity_ratios[-1], path.mouth_radiation_impedance)

    def test_native_spacing_empirical_branches_and_clamp(self):
        cases = [(1000,500,0,0), (500,500,.1,.1), (1000,500,.100001,.1),
                 (1000,500,20,.1), (1000,500,.1,20), (1000,500,20,35),
                 (1000,500,100,100), (100,500,0,0)]
        for space in (.5,1,2,4):
            for area, driver, front, rear in cases:
                actual = native(301,space,area,driver,front,rear)
                expected = baffle_spacing(area,driver,front,rear,space)
                self.assertEqual(expected[0], actual[0])
                self.assertClose(expected[1], actual[1])
                self.assertClose(expected[2], actual[2])
        # The native guard drops both entered depths all the way through .1cm.
        self.assertEqual(baffle_spacing(1000,500,0,0), baffle_spacing(1000,500,.1,.1))

    def test_native_long_face_forward_states(self):
        for frequency, length in ((20,.100001),(100,20),(800,35),(8000,100)):
            result = direct_radiator_load(DirectRadiator('u_frame',1000,length,0),frequency,500)
            path = result.front_path
            actual = native(303,frequency,1000,length,1,0,
                            path.throat_impedance.real,path.throat_impedance.imag)
            self.assertClose(path.volume_velocity_ratios[-1],complex(*actual[:2]))
            self.assertClose(path.pressure_per_throat_volume_velocity[-1],complex(*actual[2:4]))

    def test_native_driver_and_combined_pressure_composition(self):
        for selection in (DirectRadiator(), DirectRadiator('flat_baffle',1000),
                          DirectRadiator('h_frame',1000,20,35),
                          DirectRadiator('u_frame',1000,0,35)):
            load = direct_radiator_load(selection,100,500)
            zf,zr=load.front_impedance,load.rear_impedance
            result=main_driver_network(100,500,80,.0003,6,15,2,.5,zf,zr,2.83,.1)
            actual=native_driver(156,(100,500,80,.0003,6,15,2,.5,zf.real,zf.imag,zr.real,zr.imag))
            self.assertClose(result.front_acoustic_power,actual[0])
            self.assertClose(result.rear_acoustic_power,actual[1])
            qf=result.volume_velocity*load.front_path.volume_velocity_ratios[-1]
            qr=result.volume_velocity*load.rear_path.volume_velocity_ratios[-1]
            if selection.mode!='infinite_baffle':
                pressure=combined_radiation_pressure(100,result.front_acoustic_power,
                    result.rear_acoustic_power,qf,qr,2,load.spacing_cm)
                actual=native_driver(131,(100,result.front_acoustic_power,result.rear_acoustic_power,
                    qf.real,qf.imag,qr.real,qr.imag,2,load.spacing_cm,0,0,0))
                self.assertClose(pressure,actual[0])
                self.assertGreater(pressure,0)

    def test_native_supported_directivity_branches(self):
        for selection,radiation in ((DirectRadiator(),'front'),
                (DirectRadiator('flat_baffle',1000),'rear'),
                (DirectRadiator('u_frame',1000,0,35),'front'),
                (DirectRadiator('h_frame',1000,20,35),'combined')):
            pattern,correction=direct_radiator_directivity(selection,1000,500,radiation,30)
            if radiation=='combined':
                actual=native_shared(35,0,0,0,0,0,30,90,2,0)
            else:
                actual=native_shared(36,1000,500,500,34400,0,30,90,2,2)
            self.assertClose(correction,actual[0])
            self.assertEqual(len(pattern),91)
        _, correction = direct_radiator_directivity(DirectRadiator('h_frame',1000,20,35),1000,500)
        self.assertClose(correction,native_shared(36,1000,1000,1000,34400,0,0,90,2,2)[0])
        with self.assertRaises(ValueError):
            direct_radiator_directivity(DirectRadiator(),1000,500,'combined')
