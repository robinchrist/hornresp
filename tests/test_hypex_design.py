"""Original Hypex system-design slices, including actual supplied numeric formatters."""
import math
from pathlib import Path
import struct
import subprocess
import unittest

from hornresp_design import design_driver_parameters
from hornresp_drivers import scale_driver_parameters
from hornresp_hypex_design import (design_hypex_from_specifications, design_hypex_with_driver,
    _hypex_specification_values, _with_driver_values)

ROOT=Path(__file__).resolve().parents[1]
NATIVE=ROOT/'analysis/recovery/hypex-design/native'
CASES=((40,300,100,530,6,70,2),(20,200,150,850,8,150,4),
       (80,800,80,350,5,50,1),(50,50,100,530,6,70,2),
       (100,500,600,530,6,50,2),(20,100,30,220,4,15,.5),
       (300,3000,20,220,6,20,2),(20,200,150,850,8,150,0))
COUNTS=('fixed_area_series','fixed_area_parallel','area_series','area_parallel')
ONE=(1,1,1,1)
HIGH_FS=(530,102.08,2.18e-5,25.57,6,7.5)
LOW_FS=(530,80,3e-4,20,6,2)


def driver_flags(counts, use_t=False, volume_cm3=False):
    return sum(value<<(6*i) for i,value in enumerate(counts)) | (use_t<<24) | (volume_cm3<<25)


def driver_native(operation, lower, corner_or_t, values, use_t=False, counts=ONE,
                  space=2, speed=34400, density=.001205, volume_cm3=False):
    return native_hypex(operation,lower,corner_or_t,*values,space,speed,density,
        driver_flags(counts,use_t,volume_cm3))


def native_hypex(operation,*values):
    packet=struct.pack('<I12d',operation,*values,*([0]*(12-len(values))))
    result=subprocess.run([str(NATIVE/'oracle'),str(NATIVE/'vb-image.bin'),
        str(NATIVE/'oa2k.image.bin'),str(NATIVE/'helpers.bin'),str(NATIVE/'image.bin')],
        input=packet,capture_output=True,check=True,timeout=5)
    return struct.unpack('<10d',result.stdout)


@unittest.skipUnless((NATIVE/'oracle').exists(),'Build isolated Hypex fixture')
class HypexDesignTests(unittest.TestCase):
    def test_original_specification_algebra_before_formatting(self):
        for values in CASES:
            with self.subTest(values=values):
                lower,upper,throat,sd,re,rear,space=values
                actual=_hypex_specification_values(lower,upper,throat,sd*1e-4,re,rear,space or 4,344,1.205)
                expected=native_hypex(0,*values)
                for got,want in zip(actual,expected[:7]+expected[7:8]):
                    self.assertTrue(math.isclose(got,want,rel_tol=2e-12,abs_tol=2e-14),(got,want))

    def test_original_commit_writes_with_vb_oleaut_formatting(self):
        boundary=((100,500,530.004,530.0041,6,50,2),
                  (100,500,530.0042,530.0041,6,50,2),
                  (40,300,5000,99999.994,6,1500,2))
        cases=[(values,34400,.001205) for values in CASES+boundary]
        cases.append(((30,200,125,470,8,100,1),35000,.00119))
        for values,speed,density in cases:
            with self.subTest(values=values,speed=speed,density=density):
                result=design_hypex_from_specifications(*values[:6],space_factor=values[6],
                    sound_speed_cm_s=speed,density_g_cm3=density)
                actual=(result.mouth_area_cm2,result.parameter,result.bl_tm,result.cms_m_per_n,
                    result.rms_ns_per_m,result.mmd_grams,result.front_volume_cm3,
                    result.length_cm,result.rear_depth_cm,result.front_area_cm2)
                self.assertEqual(actual,native_hypex(1,*values,0,speed,density))
                self.assertEqual((result.space_factor,result.sound_speed_cm_s,result.density_g_cm3),
                    (values[6],speed,density))

    def test_original_atc_rejection_before_any_field_writes(self):
        values=(40,300,5000,99999.995,6,1500)
        output=native_hypex(1,*values,2)
        self.assertEqual(output,(-1,0,0,0,0,0,0,0,0,100000))
        with self.assertRaisesRegex(ValueError,'front chamber area'):
            design_hypex_from_specifications(*values)

    def test_original_setup_decodes_both_inherited_chamber_models(self):
        self.assertEqual(native_hypex(3,1)[:2],(-1,0))
        self.assertEqual(native_hypex(3,2)[:2],(0,0))

    def test_original_record_cutoff_and_sample_selector(self):
        cases=((CASES[0],1.0),(CASES[-1],1.0),
               ((903.26,2171.48,47.03,236.75,6,8.32,2),1.0),
               ((903.26,2171.48,47.15,236.75,6,8.32,2),.99))
        for values,expected_ratio in cases:
            with self.subTest(values=values):
                d=design_hypex_from_specifications(*values[:6],space_factor=values[6])
                raw,cutoff,ratio,flag=native_hypex(4,d.throat_area_cm2,d.mouth_area_cm2,
                    d.length_cm,d.parameter,d.space_factor,d.sound_speed_cm_s)[:4]
                self.assertTrue(math.isclose(d.raw_cutoff_hz,raw,rel_tol=2e-14))
                self.assertEqual(d.cutoff_hz,cutoff)
                self.assertEqual(ratio,expected_ratio)
                self.assertEqual(d.curved_wavefront,flag==-1)

    def test_native_suitability_and_control_guards(self):
        for values in ((0,300,100,530,6,70),(40,30,100,530,6,70),
                       (40,300,0,530,6,70),(40,300,100,530,6,0),
                       (1,10,100,530,6,70)):
            with self.subTest(values=values),self.assertRaises(ValueError):
                design_hypex_from_specifications(*values)

    def test_from_specifications_count_scaling_and_record_writes(self):
        values=(40,300,100,530,6,70,2)
        for counts,cm3 in (((2,3,2,1),False),((1,2,1,2),True),((3,1,1,1),False)):
            with self.subTest(counts=counts,cm3=cm3):
                d=design_hypex_from_specifications(*values[:6],space_factor=values[6],**dict(zip(COUNTS,counts)))
                want=native_hypex(6,*values,0,0,0,0,driver_flags(counts,volume_cm3=cm3))
                got=(d.mouth_area_cm2,d.parameter,d.bl_tm,d.cms_m_per_n,d.rms_ns_per_m,
                    d.mmd_grams,d.front_volume_cm3,d.length_cm,d.rear_depth_cm,d.front_area_cm2)
                self.assertEqual(got,want)
                self.assertEqual((d.sd_cm2,d.re_ohm,d.driver_counts),(530,6,counts))

    def test_with_driver_native_count_and_resonance_preparation(self):
        for counts in (ONE,(2,3,2,1),(1,2,1,2)):
            with self.subTest(counts=counts):
                sd,mmd,cms,bl,re,rms=HIGH_FS
                sd,mmd,cms,re,bl,rms,_=scale_driver_parameters(sd,mmd,cms,re,bl,rms,0,*counts)
                ts=design_driver_parameters(sd,mmd,cms,bl,re,rms)
                got=(sd*1e-4,mmd*1e-3,cms,bl,re,rms,ts.fs_hz,ts.qes,ts.qms,ts.vas_litres/1000)
                want=driver_native(8,40,300,HIGH_FS,counts=counts)
                for actual,expected in zip(got,want):
                    self.assertTrue(math.isclose(actual,expected,rel_tol=2e-13),(actual,expected))

    def test_with_driver_raw_corner_modes(self):
        for use_t,chosen in ((False,300),(True,.5),(True,.65),(True,.8)):
            with self.subTest(use_t=use_t,chosen=chosen):
                ts=design_driver_parameters(*HIGH_FS)
                upper,throat,mouth,_,parameter,front,rear=_with_driver_values(40,
                    None if use_t else chosen,chosen if use_t else None,ts,HIGH_FS[0]*1e-4,2,344)
                actual=(ts.fs_hz,ts.qes,ts.qms,ts.vas_litres/1000,upper,throat,mouth,parameter,front,rear)
                wanted=driver_native(7,40,chosen,HIGH_FS,use_t)
                for got,want in zip(actual,wanted):
                    self.assertTrue(math.isclose(got,want,rel_tol=2e-12),(got,want))
                if use_t and chosen==.5:
                    self.assertLess(math.sqrt(40*upper),ts.fs_hz)

    def test_with_driver_native_commit_keeps_original_em_fields(self):
        cases=((40,300,HIGH_FS,False,ONE,2,34400,.001205,False),
               (40,.5,HIGH_FS,True,ONE,0,34400,.001205,False),
               (40,.8,LOW_FS,True,(2,3,2,1),2,34400,.001205,False),
               (40,.65,HIGH_FS,True,(1,2,1,2),1,34400,.001205,True),
               (40,40,HIGH_FS,False,ONE,2,34400,.001205,False),
               (31.15,31.15,LOW_FS,False,ONE,2,34400,.001205,False),
               (40,300,(530,80,3e-4,40,4,2),False,ONE,2,34400,.001205,False),
               (20,200,(470,100,2e-4,24,7,3),False,ONE,4,35000,.00119,False))
        for lower,chosen,values,use_t,counts,space,speed,density,cm3 in cases:
            with self.subTest(lower=lower,chosen=chosen,counts=counts,cm3=cm3):
                kwargs={'parameter' if use_t else 'upper_hz':chosen}
                d=design_hypex_with_driver(lower,*values,**kwargs,**dict(zip(COUNTS,counts)),
                    space_factor=space,sound_speed_cm_s=speed,density_g_cm3=density,rear_volume_in_cm3=cm3)
                expected=driver_native(5,lower,chosen,values,use_t,counts,space,speed,density,cm3)
                s1,s2,length,parameter,rear,front,depth,atc=expected[:8]
                self.assertEqual((d.throat_area_cm2,d.mouth_area_cm2,d.length_cm,d.parameter,
                    d.rear_volume_litres,d.front_volume_cm3,d.rear_depth_cm,d.front_area_cm2),
                    (s1,s2,length,parameter,rear/1000 if cm3 else rear,front,depth,atc))
                self.assertEqual((d.sd_cm2,d.mmd_grams,d.cms_m_per_n,d.bl_tm,d.re_ohm,d.rms_ns_per_m),values)
                self.assertEqual((d.driver_counts,d.space_factor,d.sound_speed_cm_s,d.density_g_cm3),
                    (counts,space,speed,density))
                if not use_t:
                    self.assertEqual(d.upper_corner_hz,chosen)

    def test_with_driver_native_rejects_before_commit(self):
        cases=((0,300,False,HIGH_FS),(100000,100000,False,HIGH_FS),
               (40,39.99,False,HIGH_FS),(40,100000,False,HIGH_FS),
               (40,.49,True,HIGH_FS),(40,.81,True,HIGH_FS),
               (4,300,False,HIGH_FS),(40,300,False,(200000,*HIGH_FS[1:])))
        for lower,chosen,use_t,values in cases:
            with self.subTest(lower=lower,chosen=chosen,sd=values[0]):
                self.assertEqual(driver_native(5,lower,chosen,values,use_t),(-1,0,0,0,0,0,0,0,0,0))
                with self.assertRaises(ValueError):
                    design_hypex_with_driver(lower,*values,**{'parameter' if use_t else 'upper_hz':chosen})
        for kwargs in ({},{'upper_hz':300,'parameter':.65}):
            with self.assertRaisesRegex(ValueError,'either upper_hz or parameter'):
                design_hypex_with_driver(40,*HIGH_FS,**kwargs)


if __name__ == '__main__': unittest.main()
