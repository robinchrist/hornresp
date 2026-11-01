"""Original supplied OLEAUT32 + supplied VB rtcRound; independent fixture."""
import json
import math
from pathlib import Path
import struct
import subprocess
import unittest

from hornresp_rounding import round_r8

ROOT=Path(__file__).resolve().parents[1]
NATIVE=ROOT/'analysis/recovery/runtime-rounding/native'
RUNTIMES=json.loads((NATIVE/'runtimes.json').read_text()) if (NATIVE/'runtimes.json').exists() else []


def native_round(runtime, operation, value, digits, control=0x27f):
    packet=struct.pack('<I12d',operation,value,digits,control,*([0]*9))
    command=[str(NATIVE/'oracle'),str(NATIVE/'vb-image.bin'),str(NATIVE/runtime['image']),
             runtime['base'],str(NATIVE/'helpers.bin'),runtime['r8'],runtime['variant'],runtime['vb']]
    result=subprocess.run(command,input=packet,capture_output=True,check=True,timeout=5)
    return struct.unpack('<10d',result.stdout)


@unittest.skipUnless(RUNTIMES and (NATIVE/'oracle').exists(),'Build isolated runtime rounding fixture')
class RuntimeRoundingTests(unittest.TestCase):
    def assert_float_bits(self, actual, expected):
        if math.isnan(expected):
            self.assertTrue(math.isnan(actual))
        else:
            self.assertEqual(struct.pack('<d',actual),struct.pack('<d',expected),(actual,expected))

    def test_actual_vb_wrapper_and_all_supplied_versions(self):
        cases=((2.5,0),(-2.5,0),(2.675,2),(-2.675,2),(1.2345,3),(-1.2345,3))
        self.assertEqual(len(RUNTIMES),6)
        for runtime in RUNTIMES:
            for operation in (0,1,2,3):
                for value,digits in cases:
                    with self.subTest(runtime=runtime['member'],operation=operation,value=value,digits=digits):
                        result=native_round(runtime,operation,value,digits,0x37f if operation==3 else 0x27f)
                        self.assert_float_bits(result[0],round_r8(value,digits))
                        self.assertEqual(result[1:5],(0,5,0x27f,0x27f))
                        self.assert_float_bits(result[5],value)
        self.assertEqual(round_r8(2.675,2),2.68)
        self.assertEqual(round_r8(2.5),2)
        self.assertEqual(round_r8(-2.5),-2)

    def test_scaled_tie_neighbors_digits_0_2_3(self):
        for runtime in RUNTIMES:
            for tie,digits in ((2.5,0),(-2.5,0),(1.245,2),(-1.245,2),
                               (1.2345,3),(-1.2345,3)):
                for direction in (-math.inf,math.inf):
                    value=math.nextafter(tie,direction)
                    for control in (0x27f,0x37f):
                        result=native_round(runtime,2,value,digits,control)
                        self.assert_float_bits(result[0],round_r8(value,digits))

    def test_x87_rounding_mode_and_precision_are_inherited(self):
        modes=((0x37f,2,-2),(0x77f,2,-3),(0xb7f,3,-2),(0xf7f,2,-2))
        for runtime in RUNTIMES:
            for control,positive,negative in modes:
                for value,expected in ((2.5,positive),(-2.5,negative)):
                    result=native_round(runtime,2,value,0,control)
                    self.assert_float_bits(result[0],expected)
                    self.assertEqual(result[3:5],(control,control))
            for control,expected in ((0x7f,1.2400000095367432),(0x27f,1.25),(0x37f,1.25)):
                result=native_round(runtime,2,1.245,2,control)
                self.assert_float_bits(result[0],expected)
                self.assertEqual(result[3:5],(control,control))

    def test_scale_threshold_zero_and_nonfinite_values(self):
        cases=((1e16,2),(-1e16,2),(math.nextafter(1e16,0),2),
               (0.0,0),(-0.0,3),(-.5,0),(math.ulp(0.0),3),
               (1.23456789012345,22),(math.inf,2),(-math.inf,2),(math.nan,2))
        for runtime in RUNTIMES:
            for value,digits in cases:
                self.assert_float_bits(native_round(runtime,3,value,digits,0x37f)[0],round_r8(value,digits))

    def test_invalid_digits_native_hresult(self):
        for runtime in RUNTIMES:
            for operation in (0,1):
                for digits in (-1,23):
                    result=native_round(runtime,operation,2.5,digits)
                    self.assertEqual(result[1],-2147024809)  # E_INVALIDARG
                    self.assertEqual(result[2],5 if operation==0 else 0)
        for digits in (-1,23,2.5,True):
            with self.assertRaises(ValueError):
                round_r8(1.25,digits)
