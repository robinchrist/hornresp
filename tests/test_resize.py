"""Prepared Resize candidates versus unchanged original arithmetic/guard bytes."""
from pathlib import Path
import math
import struct
import subprocess
import unittest

from hornresp_resize import RESIZE_FIELDS, resize_parameters_numeric, resize_parameters, _format_parameter

ROOT = Path(__file__).resolve().parents[1]
NATIVE = ROOT / 'analysis/recovery/resize/native'
VALUES = dict(zip(RESIZE_FIELDS, (2.83,.1,100,200,300,400,500,600,700,800,
    30,40,50,60,20,30,40,500,.0003,80,6,15,2,.5,30,50,500,100,75,10)))
CAPTIONS = dict(enumerate(('Ang','Eg','Rg','Nd','S1','S2','Con','L12','S3','S4',
    'Con','L23','S5','S6','Con','L34','S7','S8','Con','L45','Sd','Cms','Mmd','Re',
    'Bl','Rms','Le','','Vrc','Vtc','Ap','Lrc','Atc','Lpt')))
ALTERNATES = ('Vc1','Lc1','Hyp','Lec','Vc2','Lc2','Vc3','Lc3','Lo1','Lo2','Ap1',
              'Ap2','Ap3','Sph','Tra','Lp1','Rad','Lp2','Lp3','Vrc','Fr','Cmp','S9','Atc','Rmp',
              'BP6','BP8','DBR','ABC')


def native_format(value, pattern, locale=0x409):
    path = NATIVE.parent / 'native-format'
    result = subprocess.run([str(path / name) for name in
        ('oracle','vb-image.bin','oa2k.image.bin','helpers.bin','horn-image.bin')],
        input=struct.pack('<I12d', {1:3,2:4,3:0}[pattern],value,0x27f,locale,*([0]*9)),
        capture_output=True,check=True,timeout=5)
    return struct.unpack('<4d',result.stdout[:32])[3]


def native_resize(group, factor, resistance=6, new_area=False, caption=-1, label=0,
                  field=-1, value=0):
    inputs=(factor,resistance,new_area,caption,label,field,value,0,0,0,0,0)
    r=subprocess.run([str(NATIVE/'oracle'),str(NATIVE/'image.bin'),str(NATIVE/'helpers.bin')],
        input=struct.pack('<I12d',group,*inputs),capture_output=True,check=True,timeout=5)
    return struct.unpack('<10d',r.stdout)


@unittest.skipUnless((NATIVE/'oracle').exists(), 'Build isolated Resize fixture')
class ResizeTests(unittest.TestCase):
    def compare(self, factor, resistance=6, new_area=False, caption=-1, label=0, field=-1, value=0):
        values, captions = dict(VALUES), dict(CAPTIONS)
        if caption >= 0: captions[label] = ALTERNATES[caption]
        if field >= 0: values[RESIZE_FIELDS[field]] = value
        kw = {'new_area_cm2': factor} if new_area else {'factor': factor}
        actual = resize_parameters_numeric(values,captions,new_resistance=resistance,**kw)
        for group in range(4):
            expected = native_resize(group,factor,resistance,new_area,caption,label,field,value)
            for i in range(8):
                n=group*8+i
                if n >= len(RESIZE_FIELDS): break
                key=RESIZE_FIELDS[n]
                self.assertTrue(math.isclose(actual.values.get(key,0),expected[i],rel_tol=2e-12,abs_tol=2e-14),
                                (key,actual.values.get(key,0),expected[i]))
            self.assertEqual(actual.limit_flags,expected[8],(factor,caption,label,field,value))
            self.assertEqual(actual.factor,expected[9])

    def test_geometry_driver_and_impedance_scaling(self):
        for factor,resistance in ((.5,6),(1,6),(2,6),(1.125,9.5),(3,2.4)):
            with self.subTest(factor=factor,resistance=resistance): self.compare(factor,resistance)
        self.compare(1125,8,True)

    def test_all_caption_dependent_branches(self):
        label_indices=(4,5,6,6,8,9,12,13,13,17,6,10,14,6,6,7,6,11,15,29,29,32,30,33,33)
        for caption,label in enumerate(label_indices):
            with self.subTest(caption=ALTERNATES[caption]): self.compare(1.25,7.5,caption=caption,label=label)

    def test_native_limits_and_zero_optional_fields(self):
        for field,value in ((2,0),(2,.001),(2,100000),(17,.001),(18,1e-100),
                            (18,1e100),(21,.001),(21,100000),(23,1e6),(0,0),(1,0)):
            with self.subTest(field=field,value=value): self.compare(1.1,6,field=field,value=value)
        for factor in (.001,50): self.compare(factor)

    def test_original_zero_mass_and_resistance_faults(self):
        for field in (19,22):
            values = dict(VALUES)
            values[RESIZE_FIELDS[field]] = 0
            with self.assertRaises(ZeroDivisionError):
                resize_parameters_numeric(values,CAPTIONS,1.1)
            with self.assertRaises(subprocess.CalledProcessError) as error:
                native_resize(0,1.1,field=field,value=0)
            self.assertEqual(error.exception.returncode,93)

    def test_invalid_prepared_inputs(self):
        for kw in ({},{'factor':0},{'factor':math.nan},{'factor':1,'new_area_cm2':500}):
            with self.assertRaises(ValueError): resize_parameters_numeric(VALUES,CAPTIONS,**kw)
        with self.assertRaises(ValueError): resize_parameters_numeric({},CAPTIONS,1)

    def test_all_field_limit_boundaries(self):
        for index, field in enumerate(RESIZE_FIELDS):
            if field in (20,23): continue
            for value in (0,.001,9999,10000,99999,100000,999999,1e6):
                if field in (22,25) and value == 0: continue
                with self.subTest(field=field,value=value):
                    self.compare(1,field=index,value=value)
        for caption in (2,3):
            self.compare(1,caption=caption,label=6,field=3,value=100000)
            self.compare(1,caption=caption,label=6,field=3,value=1e6)

    def test_original_field_writes_and_actual_formatter(self):
        labels=(4,5,6,6,8,9,12,13,13,17,6,10,14,6,6,7,6,11,15,29,29,32,30,33,33,27,27,27,27)
        for alternate, label in [(-1,0), *enumerate(labels)]:
            captions = dict(CAPTIONS)
            if alternate >= 0: captions[label] = ALTERNATES[alternate]
            actual = resize_parameters(VALUES,captions,1.25,new_resistance=7.5)
            expected = {}
            for group in range(4):
                raw=native_resize(group+4,1.25,7.5,caption=alternate,label=label)
                formats=native_resize(group+8,1.25,7.5,caption=alternate,label=label)
                for i in range(min(8,len(RESIZE_FIELDS)-group*8)):
                    if formats[i]:
                        expected[RESIZE_FIELDS[group*8+i]]=native_format(raw[i],int(formats[i]))
            self.assertEqual(actual,expected,(alternate,label))

    def test_actual_decimal_format_ties_and_locale(self):
        for pattern in (1,2):
            for value in (0,-0.,.125,-.125,1.235,99999.995,100000.05):
                for x in (math.nextafter(value,-math.inf),value,math.nextafter(value,math.inf)):
                    if abs(x) < 1e-99 and x: continue
                    for locale in (0x409,0x407):
                        self.assertEqual(_format_parameter(x,pattern),native_format(x,pattern,locale))

    def test_formatted_rejects_limits_and_leaves_inputs_unchanged(self):
        original=dict(VALUES)
        for kw in ({'factor':.001},{'factor':50},{'factor':1,'new_resistance':.001}):
            with self.assertRaises(ValueError):resize_parameters(VALUES,CAPTIONS,**kw)
        self.assertEqual(VALUES,original)
