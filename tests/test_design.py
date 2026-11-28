"""Original-x86 design arithmetic comparison; UI and records are outside this fixture."""
import json
import math
from pathlib import Path
import struct
import subprocess
import unittest

from hornresp_design import bass_reflex_alignment, hypex_area_at, design_closed_box, find_reflex_port_tuning, _reflex_tuning_power, design_driver_parameters, design_bass_reflex, prepare_reflex_leakage, leakage_resistance_from_ql

ROOT=Path(__file__).resolve().parents[1]
NATIVE=ROOT/'analysis/recovery/design-tools/native'
TABLES=json.loads((NATIVE.parent/'alignment-tables.json').read_text())


def native_design(operation,*values):
    packet=struct.pack('<I12d',operation,*values,*([0]*(12-len(values))))
    result=subprocess.run([str(NATIVE/'oracle'),str(NATIVE/'image.bin'),str(NATIVE/'helpers.bin')],
        input=packet,capture_output=True,check=True,timeout=5)
    return struct.unpack('<10d',result.stdout)


@unittest.skipUnless((NATIVE/'oracle').exists(),'Build isolated design fixture')
class DesignTests(unittest.TestCase):
    def assert_native(self,actual,expected):
        self.assertTrue(math.isclose(actual,expected,rel_tol=2e-12,abs_tol=2e-14),(actual,expected))

    def test_all_alignment_knots_and_interior_interpolation(self):
        for operation,name in enumerate(('BB4','QB3','C4','TL_BB4','TL_QB3','TL_C4')):
            rows=TABLES[name]['rows']
            # Every original coefficient is visited, plus one interior per interval.
            qualities=[row[0] for row in rows]+[(left[0]+right[0])/2 for left,right in zip(rows,rows[1:])]
            for quality in qualities:
                with self.subTest(name=name,qts=quality):
                    result=bass_reflex_alignment(quality,name.removeprefix('TL_'),transmission_line=name.startswith('TL_'))
                    expected=native_design(operation,quality)
                    self.assert_native(result.tuning_ratio,expected[0])
                    self.assert_native(result.compliance_ratio,expected[1])

    def test_butterworth_leakage_rounding_and_caller_bounds(self):
        for quality in (.39,.4,.4112345,.43,.45,.47):
            result=bass_reflex_alignment(quality,'B4')
            expected=native_design(6,quality)
            self.assertEqual(result.leakage_q,expected[0])
            self.assert_native(result.tuning_ratio,expected[1])
            self.assert_native(result.compliance_ratio,expected[2])
        for alignment,lower,upper in (('BB4',.2,.7),('QB3',.1,.5600000000000001),('C4',.25,.7),('B4',.39,.47)):
            for quality in (math.nextafter(lower,-math.inf),math.nextafter(upper,math.inf),0,math.nan):
                with self.subTest(alignment=alignment,qts=quality),self.assertRaises(ValueError):
                    bass_reflex_alignment(quality,alignment)

    def test_closed_box_original_dispatcher_and_depth_limits(self):
        cases=((530,100,.45,.4),(20,200,.7,.6),(3000,1,.3,.25),
               (.01,100,.6,.5),(100000,0.1,.45,.4),(530,100,.78,.7))
        for flag,alignment in enumerate(('D','L')):
            for sd,vas,qes,qts in cases:
                with self.subTest(alignment=alignment,driver=(sd,vas,qes,qts)):
                    result=design_closed_box(sd,vas,qes,qts,alignment=alignment)
                    expected=native_design(8,qts,qes,vas,sd,flag)
                    self.assertEqual(expected[2],0)
                    self.assertEqual(result.volume_litres,expected[0])
                    self.assertEqual(result.depth_cm,expected[1])
                    self.assertGreater(result.area_cm2,0)
        for values in ((530,100,.4,.09),(530,100,.4,.71),(530,100,.79,.4)):
            with self.assertRaises(ValueError):
                design_closed_box(*values,alignment='L' if values[2]>.78 else 'D')

    def test_reflex_tuning_original_fixed_point_and_power_scan(self):
        cases=((530,100,.0004,20,6,3,1,70,100,15,2,40),
               (220,30,.0006,10,5,2,0,20,35,8,4,25),
               (850,180,.00025,25,6.4,5,2.5,150,180,30,1,60),
               (530,100,.0004,20,6,3,1,70,100,0,2,40))
        for depth_enabled in (False,True):
            for lossy in (False,True):
                for values in cases:
                    depth=values[11] if depth_enabled else None
                    with self.subTest(distributed=depth_enabled,lossy=lossy,values=values):
                        expected=native_design((12 if depth_enabled else 10)+(100 if lossy else 0),*values)
                        result=find_reflex_port_tuning(*values[:10],space_factor=values[10],
                            enclosure_depth_cm=depth,lossy_inductance=lossy)
                        self.assert_native(result.frequency_hz,expected[0])
                        self.assertEqual(result.extra_length_cm,expected[1])
                        self.assertEqual(expected[2],0)

    def test_reflex_power_objective_is_original_front_power(self):
        values=(530,100,.0004,20,6,3,1,70,100,15)
        for distributed in (False,True):
            for frequency in (10,40,42.7,100,200):
                depth=40 if distributed else None
                expected=native_design(11 if distributed else 9,*values,frequency,40)
                power=_reflex_tuning_power(frequency,*values[:7],70,100,15,0,2,depth,34400,.001205)
                self.assert_native(power,expected[0])
        # Native tuning is the front radiation dip, not either surrounding peak.
        tuned=find_reflex_port_tuning(*values)
        lower=_reflex_tuning_power(tuned.frequency_hz-.1,*values[:7],70,100,15,
            tuned.extra_length_cm,2,None,34400,.001205)
        center=_reflex_tuning_power(tuned.frequency_hz,*values[:7],70,100,15,
            tuned.extra_length_cm,2,None,34400,.001205)
        upper=_reflex_tuning_power(tuned.frequency_hz+.1,*values[:7],70,100,15,
            tuned.extra_length_cm,2,None,34400,.001205)
        self.assertLess(center,lower)
        self.assertLess(center,upper)
        for index,value in ((0,0),(2,0),(8,0),(9,-1)):
            invalid=list(values); invalid[index]=value
            with self.assertRaises(ValueError): find_reflex_port_tuning(*invalid)

    def test_design_driver_preparation_original_midpoint_search(self):
        cases=((530,100,.0004,20,6,3,1),(220,30,.0006,10,5,2,0),
               (850,180,.00025,25,6.4,5,2.5),(530,100,.0004,15,6,3,1))
        for values in cases:
            with self.subTest(values=values):
                actual=design_driver_parameters(*values[:6])
                expected=native_design(13,*values,0,0,2,0,0)
                for got,want in zip((actual.fs_hz,actual.vas_litres,actual.qes,actual.qms,actual.qts),expected):
                    self.assert_native(got,want)

    def test_reflex_full_native_design_composition(self):
        cases=(((530,100,.0004,20,6,3,1),'D',0),
               ((530,100,.0004,20,6,3,1),'BB4',2),
               ((530,100,.0004,20,6,3,1),'QB3',3),
               ((220,30,.0006,10,5,2,0),'C4',4),
               ((530,100,.0004,15,6,3,1),'B4',1),
               ((530,100,.0004,12,6,3,1),'D',0))
        for distributed in (False,True):
            for lossy in (False,True):
                for values,alignment,mode in cases:
                    with self.subTest(values=values,alignment=alignment,distributed=distributed,lossy=lossy):
                        expected=native_design(114 if lossy else 14,*values,mode,0,2,distributed,0)
                        actual=design_bass_reflex(*values,alignment=alignment,
                            distributed_enclosure=distributed,lossy_inductance=lossy)
                        self.assertEqual(expected[5],0)
                        self.assertEqual((actual.volume_litres,actual.depth_cm,actual.port_length_cm,
                            actual.port_area_cm2,actual.leakage_q),expected[:5])
        values=(530,100,.0004,15,6,3,1)
        expected=native_design(14,*values,2,80,2,0,0)
        actual=design_bass_reflex(*values,alignment='BB4',port_area_cm2=80)
        self.assertEqual(actual.port_area_cm2,80)
        self.assertEqual(actual.port_length_cm,expected[2])
        for source in (2,10):
            expected=native_design(14,*values,2,0,2,0,source)
            if expected[5]:
                self.assertEqual(expected[5],4)
                with self.assertRaises(ValueError):
                    design_bass_reflex(*values,alignment='BB4',source_resistance_ohm=source)
            else:
                actual=design_bass_reflex(*values,alignment='BB4',source_resistance_ohm=source)
                self.assertEqual((actual.volume_litres,actual.port_length_cm),expected[0:3:2])

    def test_ordinary_native_leakage_preparation_and_disabled_sentinel(self):
        for volume,area,length,depth,space in ((70,100,15,None,2),
                (70,100,15,40,2),(20,35,8,None,4),(70,100,15,40,0)):
            for extra in (False,True):
                for quality in (7,20.1):
                    with self.subTest(geometry=(volume,area,length,depth,space),extra=extra,ql=quality):
                        expected=native_design(15,volume,area,length,quality,depth or 0,space,extra)
                        actual=prepare_reflex_leakage(volume,area,length,quality,
                            enclosure_depth_cm=depth,space_factor=space,port_extra_correction=extra)
                        for got,want in zip((actual.leakage_resistance,actual.tuning_hz,
                                actual.extra_length_cm,actual.compliance_native),expected):
                            self.assert_native(got,want)
                        self.assertEqual(actual.leakage_resistance,
                            leakage_resistance_from_ql(quality,actual.tuning_hz,actual.compliance_native))
        design=design_bass_reflex(530,100,.0004,15,6,3,1,alignment='BB4')
        leakage=prepare_reflex_leakage(design.volume_litres,design.port_area_cm2,
            design.port_length_cm,design.leakage_q)
        self.assertNotEqual(leakage.tuning_hz,design.target_tuning_hz)
        self.assertGreater(leakage.leakage_resistance,0)

    def test_hypex_area_original_branches(self):
        for throat,mouth,length,parameter in ((100,1000,100,0),(100,1000,100,.5),
                (100,1000,100,1),(100,1000,100,10),(100,100,50,.5),
                (100,1000,100,99999.99000000001),(100,1000,100,99999.99)):
            for position in (0,length*.25,length*.75,length):
                with self.subTest(geometry=(throat,mouth,length,parameter),x=position):
                    self.assert_native(hypex_area_at(throat,mouth,length,position,parameter),
                        native_design(7,throat,mouth,length,position,parameter)[0])
        for values in ((0,100,50,5,1),(100,10,50,5,1),(100,100,0,0,1),(100,100,50,51,1)):
            with self.assertRaises(ValueError): hypex_area_at(*values)


if __name__ == '__main__': unittest.main()
