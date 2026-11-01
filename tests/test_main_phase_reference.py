"""Original general-main source reference, counts, filter metadata and final phase."""
import cmath
import math
from pathlib import Path
import struct
import subprocess
import unittest

from hornresp_drivers import DriveLimits, main_driver_network
from hornresp_filters import passive_filter_response, le_cleach_filter_response
from hornresp_phase import phase_outputs

ROOT=Path(__file__).resolve().parents[1]
ORACLE=ROOT/'analysis/recovery/main-phase/native'
SERIES_BRANCHES=[('S',2,47,1.5),('S',8,100,.8),('S',1,22,2.2),('S',12,68,.3)]
CLEACH=(2,47,22,1.5,8,100,1,22,2.2,12,68,.3)


def native(operation, frequency=100, level=2.83, front=.01+.02j, rear=.004-.01j):
    packet=struct.pack('<I12d',operation,frequency,500,80,.0003,6,15,2,level,
                       front.real,front.imag,rear.real,rear.imag)
    result=subprocess.run([str(ORACLE/'oracle'),str(ORACLE/'image.bin'),str(ORACLE/'helpers.bin')],
                          input=packet,capture_output=True,check=True,timeout=5)
    return struct.unpack('<10d',result.stdout)


def expected(operation,frequency=100,level=2.83):
    base=operation&0xffff
    mode=(base-470)%16 if base>=470 else (base-250)%16 if base>=250 else (base-140)%16
    ns,np=(2,3) if mode&4 else (1,1)
    options=dict(source_resistance=.1,series_count=ns,parallel_count=np,voltage=level)
    magnitude,phase=(.6,.4) if mode&8 else (1,0)
    drive_mode='velocity' if 188<=base<=203 else 'acceleration' if 204<=base<=219 else 'voltage'
    options['drive_mode']=drive_mode
    limiting=250<=base<=457
    if limiting:
        group=(base-250)//16
        thresholds=[100,50,10,80,5]
        if 1<=group<=5:
            thresholds[group-1]=.001
        options['drive_limits']=DriveLimits(*thresholds,driver_count=36 if mode&4 else 1)
    passive=(operation>>17)&3
    if 470<=base<=565:
        passive=2 if (base-470)//16%2 else 1
    if passive==1:
        options['passive_branches']=SERIES_BRANCHES
    elif passive==2:
        options['le_cleach_components']=CLEACH
    else:
        options['filter_response']=cmath.rect(magnitude,phase)
    response=main_driver_network(frequency,500,80,.0003,6,15,2,.5,.01+.02j,.004-.01j,**options)
    if passive==1:
        magnitude,phase,_=passive_filter_response(frequency,response.unit_electrical_impedance,SERIES_BRANCHES,.1)
    elif passive==2:
        magnitude,phase,_=le_cleach_filter_response(frequency,response.unit_electrical_impedance,CLEACH,.1)
    reference=(response.system_electrical_impedance+.1)*response.system_current if limiting or drive_mode!='voltage' else complex(level)
    flow=0j if operation&0x10000 else response.volume_velocity
    final_phase=phase_outputs(flow,reference,zero_phase_reference=phase if operation&0x10000 else None)
    phase_current=response.system_current if limiting or drive_mode!='voltage' else response.branch_current
    return response,reference,magnitude,phase,final_phase,phase_current


@unittest.skipUnless((ORACLE/'oracle').exists(),'Build isolated general-main phase fixture')
class MainPhaseReferenceTests(unittest.TestCase):
    def assert_close(self,actual,expected):
        self.assertTrue(cmath.isclose(actual,expected,rel_tol=2e-12,abs_tol=2e-14),(actual,expected))

    def check_case(self,operation,frequency=100,level=2.83):
        original=native(operation,frequency,level)
        response,reference,magnitude,phase,final,phase_current=expected(operation,frequency,level)
        self.assert_close(complex(*original[:2]),reference)
        self.assert_close(complex(*original[:2]),response.drive_reference)
        self.assert_close(original[2],magnitude)
        self.assert_close(original[3],phase)
        self.assert_close(cmath.rect(original[2],original[3]),response.filter_response)
        self.assert_close(complex(*original[4:6]),response.system_electrical_impedance)
        self.assert_close(complex(*original[6:8]),phase_current)
        for actual,want in zip(original[8:],final):
            self.assert_close(actual,want)
        return original,response

    def test_voltage_and_forced_active_filter_reference(self):
        cases=((140,100,2.83),(144,100,2.83),(148,1000,2.83),(152,1000,2.83),
               (188,100,.012),(192,100,.012),(196,1000,.012),(200,1000,.012),
               (204,100,.25),(208,100,.25),(212,1000,.25),(216,1000,.25))
        for case in cases:
            with self.subTest(case=case):
                self.check_case(*case)
        # Isolate H: forced motion and reference ignore H, retaining its phase for fallback.
        for operation in (188,204):
            plain=native(operation,100,.012)
            filtered=native(operation+8,100,.012)
            self.assertEqual(plain[:2],filtered[:2])
            self.assertEqual(plain[4:],filtered[4:])
            self.assertEqual(filtered[2:4],(.6,.4))

    def test_maximum_output_counted_system_current(self):
        for operation in (250,254,258,262,302,310):
            with self.subTest(operation=operation):
                original,response=self.check_case(operation,100,.5)
                if operation in (254,262,302,310):
                    self.assert_close(response.system_current,response.branch_current*3)
                    wrong=(response.system_electrical_impedance+.1)*response.branch_current
                    self.assertFalse(cmath.isclose(complex(*original[:2]),wrong,rel_tol=1e-6))

    def test_loaded_passive_voltage_and_limited_reference(self):
        for operation in (470,474,486,490,254+(1<<17),254+(2<<17)):
            with self.subTest(operation=operation):
                self.check_case(operation,100,2.83)

    def test_combined_zero_phase_uses_actual_filter_phase(self):
        for operation in (148,152,470,474,486,490,192,254):
            with self.subTest(operation=operation):
                self.check_case(operation+(1<<16),100,.5)

    def test_zero_drive_keeps_source_and_filter_references_distinct(self):
        for operation in (148,196,148+(1<<16),196+(1<<16)):
            with self.subTest(operation=operation):
                original,_=self.check_case(operation,100,0)
                self.assertEqual(original[:2],(0,0))
                self.assertEqual(original[8:],(0,.4 if operation&(1<<16) else 0))
