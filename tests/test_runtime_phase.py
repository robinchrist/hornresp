"""Original10fa3b0 with original supplied VB/OLEAUT rounding, prepared charts."""
import json
import math
from pathlib import Path
import struct
import subprocess
import unittest

from hornresp_math import real_log10
from hornresp_phase import unwrap_phase
from hornresp_phase_processing import extrapolated_phase, excess_phase

ROOT=Path(__file__).resolve().parents[1]
NATIVE=ROOT/'analysis/recovery/runtime-phase/native'
RUNTIME=ROOT/'analysis/recovery/runtime-rounding/native'
RUNTIMES=json.loads((RUNTIME/'runtimes.json').read_text()) if (RUNTIME/'runtimes.json').exists() else []


def native_phase(runtime,operation,values):
    command=[str(NATIVE/'oracle'),str(RUNTIME/'vb-image.bin'),str(RUNTIME/runtime['image']),
             runtime['base'],str(NATIVE/'helpers.bin'),runtime['r8'],runtime['variant'],
             runtime['vb'],str(NATIVE/'image.bin')]
    result=subprocess.run(command,input=struct.pack('<I12d',operation,*values),
                          capture_output=True,check=True,timeout=5)
    return struct.unpack('<10d',result.stdout)


@unittest.skipUnless(RUNTIMES and (NATIVE/'oracle').exists(),'Build isolated phase runtime fixture')
class RuntimePhaseTests(unittest.TestCase):
    def assert_close(self,actual,expected):
        self.assertTrue(math.isclose(actual,expected,rel_tol=2e-12,abs_tol=2e-12),(actual,expected))

    def test_extrapolated_and_fixed_series_with_actual_runtime(self):
        ordinary=(.8,.9,1,2,3,4)
        linear=(1,2,3,4,5,6)
        cases=((ordinary,(0,-10,-20,-30,-40,-50)),
               (ordinary,(170,-170,-160,-150,-140,-130)),
               (linear,(0,0,180,0,-180,720)),
               (linear,(0,0,90,0,-90,-720)),
               (linear,(0,0,math.nextafter(180,math.inf),0,0,0)),
               (linear,(0,0,math.nextafter(180,-math.inf),0,0,0)),
               (linear,(0,0,math.nextafter(90,math.inf),0,0,0)),
               (linear,(0,0,math.nextafter(90,-math.inf),0,0,0)))
        for runtime in RUNTIMES:
            for alternate in (False,True):
                for frequencies,phases in cases:
                    with self.subTest(runtime=runtime['member'],alternate=alternate,phases=phases):
                        original=native_phase(runtime,int(alternate),frequencies+phases)
                        expected=extrapolated_phase(frequencies,phases,alternate)
                        for actual,want in zip(original,expected):
                            self.assert_close(actual,want)
                        self.assertEqual(original[6:],unwrap_phase(phases))

    def test_excess_phase_band_selection_clamps_and_sums(self):
        frequencies=(.8,.9,1,2,3,4)
        threshold=20*real_log10(4)
        cases=(((0,-10,-20,-30,-40,-50),(-30,-20,-12,0,-6,-20),False),
               ((0,-10,-20,-30,-40,-50),(-30,-20,-12,0,-6,-20),True),
               ((0,10,20,30,40,50),(-30,-20,-12,0,-6,-20),False),
               ((0,-100,-200,-300,-400,-500),(-30,-20,-12,0,-6,-20),False),
               ((0,-10,-20,-30,-40,-50),(0,0,0,0,0,0),False),
               ((0,-10,-20,-30,-40,-50),(-30,-30,-30,0,-30,-30),False),
               ((0,-10,-20,-30,-40,-50),(-30,-20,-threshold,0,-threshold,-20),False),
               ((0,-10,-20,-30,-40,-50),(-30,-20,-threshold,0,-threshold,-20),True))
        for runtime in RUNTIMES:
            for phases,levels,alternate in cases:
                with self.subTest(runtime=runtime['member'],alternate=alternate,levels=levels,phases=phases):
                    original=native_phase(runtime,2+alternate,phases+levels)
                    expected=excess_phase(frequencies,phases,levels,alternate)
                    self.assert_close(original[0],expected.delay_ms)
                    self.assert_close(original[1],expected.delay_ms*(math.pi+math.pi)/1000)
                    self.assert_close(original[2],expected.squared_sum)
                    self.assert_close(original[3],expected.centered_absolute_squared_sum)
                    self.assertEqual(original[4:6],(expected.band_start-10,expected.band_stop-10))
                    for actual,want in zip(original[6:],expected.phase_radians):
                        self.assert_close(actual,want)

    def test_prepared_input_restrictions(self):
        for frequencies,phases in (((1,1,2),(0,0,0)),((1,2),(0,0)),
                                   ((-1,1,2),(0,0,0)),((1,2,3),(0,math.inf,0))):
            with self.assertRaises(ValueError):
                extrapolated_phase(frequencies,phases)
        with self.assertRaises(ValueError):
            excess_phase((1,2,3),(0,0,0),(0,0,0))
        with self.assertRaises(ValueError):
            excess_phase((1,2,3,4),(0,0,0,0),(0,0,0,0),True)
