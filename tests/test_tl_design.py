"""Native TL design tables, complete sizing core, and actual UI geometry stores."""
import cmath
import math
from pathlib import Path
import struct
import subprocess
import unittest

from hornresp_tl_design import (
    TransmissionLineDesignError, design_transmission_line, prepare_tl_order,
    prepare_tl_taper_ratio, _mjk2006_table, _taper_factor, _interpolate,
    _LENGTH_EXPANDING, _LENGTH_TAPERING, _AREA_EXPANDING, _AREA_TAPERING, _volume_display,
)
from test_runtime_rounding import RUNTIMES, native_round

ROOT=Path(__file__).resolve().parents[1]
ORACLE=ROOT/'analysis/recovery/tl-design/native'
METHODS=('MJK2021A','MJK2021B','MJK2021C','MJK2006','BS2022')


def native(operation,*values):
    packet=struct.pack('<I12d',operation,*values,*([0]*(12-len(values))))
    result=subprocess.run([str(ORACLE/'oracle'),str(ORACLE/'image.bin'),str(ORACLE/'helpers.bin')],
                          input=packet,capture_output=True,timeout=5)
    if result.returncode or len(result.stdout)!=80:
        raise AssertionError(f'Native TL call failed: operation={operation},inputs={values},'
                             f'code={result.returncode},stderr={result.stderr!r}')
    return struct.unpack('<10d',result.stdout)


def core(method='MJK2021A',driver=(500,80,.0003,6,15,2),ratio=1,expansion=False,order=1,
         counts=(1,1,1,1),speed=34400,ui=False):
    sd,mass,cms,re,bl,rms=driver
    packed=sum(count<<(8*i) for i,count in enumerate(counts))
    return native(6 if ui else 0,sd,cms,mass,re,bl,rms,METHODS.index(method),ratio,expansion,
                  order,packed,speed)


class TransmissionLineTests(unittest.TestCase):
    def assertClose(self,actual,expected):
        self.assertTrue(cmath.isclose(actual,expected,rel_tol=3e-11,abs_tol=2e-12),
                        f'{actual!r} != {expected!r}')

    def test_all_mjk2006_literal_knots_and_interiors(self):
        for expansion,ratios in ((True,(1,2,3,5,10)),(False,(10,5,3,2,1))):
            for op,table in ((1,_LENGTH_EXPANDING if expansion else _LENGTH_TAPERING),
                             (2,_AREA_EXPANDING if expansion else _AREA_TAPERING)):
                for ratio in ratios:
                    for frequency in range(20,71,5):
                        expected=_mjk2006_table(frequency,ratio,expansion,table)
                        actual=native(op,frequency,ratio,0,0,0,0,3,ratio,expansion)
                        self.assertClose(expected,actual[0])
                for frequency,ratio in ((22.5,1.5),(47.25,4),(68.5,7)):
                    actual=native(op,frequency,ratio,0,0,0,0,3,ratio,expansion)
                    self.assertClose(_mjk2006_table(frequency,ratio,expansion,table),actual[0])

    def test_other_empirical_factors(self):
        for expansion in (False,True):
            for ratio in (1,2,3,5,10,4,7):
                length=_taper_factor(ratio,expansion,(1,1.14,1.22,1.32,1.42),(.62,.71,.8,.87,1))
                offset=_taper_factor(ratio,expansion,(.349,.365,.377,.393,.416),(.336,.336,.336,.339,.349))
                self.assertClose(length,native(3,ratio,0,0,0,0,0,0,ratio,expansion)[0])
                for method in (0,3):
                    self.assertClose(offset,native(5,ratio,0,0,0,0,0,method,ratio,expansion)[0])
        for qts in (.2,.3,.4,.5,.6,.7,.435):
            expected=_interpolate(qts,(.2,.3,.4,.5,.6,.7),(.1858,.1313,.095,.0788,.0688,.0625))
            self.assertClose(expected,native(4,qts)[0])

    def test_complete_original_core_all_methods_and_taper_branches(self):
        for method in METHODS:
            for expansion,ratio,order in ((False,1,1),(True,2,2),(False,3,3),(True,10,4),(False,10,5)):
                actual=core(method,ratio=ratio,expansion=expansion,order=order)
                result=design_transmission_line(500,80,.0003,6,15,2,method=method,
                                                taper_ratio=ratio,expansion=expansion,order=order)
                self.assertEqual(actual[8],0)
                for a,b in zip(actual[:5],result.native_geometry): self.assertClose(a,b)
                for a,b in zip(actual[5:8],(result.resonance_hz,result.vas_litres,result.qts)):
                    self.assertClose(a,b)

    def test_native_ui_output_rounds_and_original_runtime_composition(self):
        for method in METHODS:
            actual=core(method,ratio=3,expansion=True,order=4,ui=True)
            result=design_transmission_line(500,80,.0003,6,15,2,method=method,
                                            taper_ratio=3,expansion=True,order=4)
            values=(result.throat_area_cm2,result.driver_junction_area_cm2,result.mouth_area_cm2,
                    result.first_length_cm,result.second_length_cm)
            self.assertEqual(values,actual[:5])
            for raw,rounded in zip(result.native_geometry,values):
                self.assertEqual(native_round(RUNTIMES[0],2,raw,2)[0],rounded)
            self.assertEqual(result.topology,'OD')
            self.assertEqual(tuple(s.profile for s in result.segments),('Par','Par'))
            self.assertEqual(result.segments[0].mouth_area_cm2,result.segments[1].throat_area_cm2)

    def test_native_count_preparation_and_air_constants(self):
        for counts,speed in (((2,3,1,1),34400),((1,1,3,2),34400),((2,3,3,2),34400),((1,1,1,1),33100)):
            actual=core(counts=counts,speed=speed)
            result=design_transmission_line(500,80,.0003,6,15,2,
                fixed_area_series=counts[0],fixed_area_parallel=counts[1],
                area_series=counts[2],area_parallel=counts[3],sound_speed_cm_s=speed)
            self.assertEqual(actual[8],0)
            for a,b in zip(actual[:8],(*result.native_geometry,result.resonance_hz,result.vas_litres,result.qts)):
                self.assertClose(a,b)

    def test_original_error_codes_and_guard_priority(self):
        cases=(('MJK2006',(500,1000,.0003,6,15,2),1),
               ('MJK2006',(500,80,.0003,1,15,2),2),
               ('MJK2021A',(500,80,.0003,1,15,2),3),
               ('MJK2021B',(500,80,.0003,100,15,2),4),
               ('MJK2021C',(500,80,.0003,1,15,2),5),
               ('BS2022',(500000,80,.0003,6,15,2),6),
               ('MJK2021A',(500,1e-8,1e-12,6,15,2),6),
               ('BS2022',(500,100000,.0003,6,15,2),6))
        for method,driver,code in cases:
            actual=core(method,driver)
            self.assertEqual(actual[8],code)
            with self.assertRaises(TransmissionLineDesignError) as caught:
                design_transmission_line(*driver,method=method)
            self.assertEqual(caught.exception.code,code)

    def test_native_designed_od_and_main_rear_air_prefix(self):
        from hornresp_topologies import offset_horn_load
        from hornresp_radiation import piston_radiation_impedance
        folder=ROOT/'analysis/recovery/tl-design/acoustics/native'
        for method in METHODS:
            result=design_transmission_line(500,80,.0003,6,15,2,method=method,
                                            taper_ratio=3,expansion=True,order=4)
            values=(result.throat_area_cm2,result.driver_junction_area_cm2,result.mouth_area_cm2,
                    result.first_length_cm,result.second_length_cm,100,500,2)
            run=subprocess.run([str(folder/'oracle'),str(folder/'image.bin'),str(folder/'helpers.bin')],
                input=struct.pack('<I12d',310,*values,*([0]*4)),capture_output=True,timeout=5)
            self.assertEqual(run.returncode,0,run.stderr)
            actual=struct.unpack('<10d',run.stdout)
            front=offset_horn_load(result.segments,1,100)
            rear=piston_radiation_impedance(500,2,2*math.pi*100/34400,34400,.001205)
            self.assertClose(front.driver_impedance,complex(*actual[:2]))
            self.assertClose(rear,complex(*actual[2:4]))
            self.assertGreater(abs(rear),0)

    def test_original_three_decimal_volume_format(self):
        from hornresp_profiles import segment_volume
        folder=ROOT/'analysis/recovery/tl-design/formatting/native'
        def formatted(value,locale=0x409):
            result=subprocess.run([str(folder/name) for name in
                ('oracle','vb-image.bin','oa2k.image.bin','helpers.bin','horn-image.bin')],
                input=struct.pack('<I12d',2,value,0x27f,locale,*([0]*9)),capture_output=True,timeout=5)
            self.assertEqual(result.returncode,0,result.stderr)
            return struct.unpack('<10d',result.stdout)[3]
        for method in METHODS:
            result=design_transmission_line(500,80,.0003,6,15,2,method=method,
                                            taper_ratio=3,expansion=True,order=4)
            s1,s2,s3,l1,l2=(result.throat_area_cm2,result.driver_junction_area_cm2,
                            result.mouth_area_cm2,result.first_length_cm,result.second_length_cm)
            first=formatted(segment_volume('Par',s1,s2,l1))
            second=formatted(segment_volume('Par',s2,s3,l2))
            self.assertEqual(result.volume_litres,formatted(first+second))
        for value in (0,1.2345,math.nextafter(1.2345,0),1.2355,1234.56789):
            for locale in (0x409,0x407):
                self.assertEqual(_volume_display(value),formatted(value,locale))

    def test_numeric_entry_rounding_and_guards(self):
        for value in (-2,0,1.5,2.5,3.5,5.5,9.5,12):
            rounded=native_round(RUNTIMES[0],2,value,0)[0]
            self.assertEqual(prepare_tl_taper_ratio(value),int(min(10,max(1,rounded))))
            self.assertEqual(prepare_tl_order(value),int(min(5,max(1,rounded))))
        for options in ({'method':'unknown'},{'expansion':1},{'taper_ratio':math.nan},
                        {'order':math.inf},{'fixed_area_series':0}):
            with self.assertRaises(ValueError):
                design_transmission_line(500,80,.0003,6,15,2,**options)
        for driver in ((0,80,.0003,6,15,2),(500,80,.0003,6,15,0),(500,80,math.nan,6,15,2)):
            with self.assertRaises(ValueError): design_transmission_line(*driver)
