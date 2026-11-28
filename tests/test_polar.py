import math
from pathlib import Path
import struct
import subprocess
import unittest

from hornresp import (DirectRadiator, DriverParameters, NativeHornSegment, PassiveRadiator, RearChamber,
                      calculate_directivity, calculate_horn)
from hornresp_directivity import directivity_grid
from hornresp_polar import beam_width

FIXTURE = Path(__file__).resolve().parents[1] / 'analysis/recovery/polar/native'
DRIVER = DriverParameters(500,80,.0003,6,15,2,.5)


def native_pattern(code, f, a, b, length, angle, space=2, *, dense=True):
    maximum, step = directivity_grid(space)
    packet = struct.pack('<I12d',352,code,f,a,b,length,angle,space,34400,maximum,1 if dense else step,step,1)
    call = subprocess.run([str(FIXTURE/name) for name in ('oracle','image.bin','helpers.bin')],
                          input=packet,capture_output=True,check=True,timeout=6)
    return struct.unpack('<10d',call.stdout)


class PolarChartTests(unittest.TestCase):
    def test_native_interpolated_and_limited_widths(self):
        for space in (.5,1,2,4):
            charts = calculate_directivity((NativeHornSegment('Con',100,3000,35),),DRIVER,space_factor=space)
            for f in (30,400,3000):
                original = native_pattern(10,f,100,3000,35,15,space)
                pattern = charts.pattern(f)
                self.assertAlmostEqual(pattern.beam_width_degrees,original[9],places=8)
                i = pattern.angles_degrees.index(15)
                self.assertAlmostEqual(pattern.amplitudes[i],original[3]/original[1],places=11)
                self.assertAlmostEqual(pattern.directivity_indices_db[i],original[0],places=9)
                self.assertEqual(pattern.amplitudes[i],pattern.amplitudes[-1-i])
                self.assertEqual(pattern.coordinates()[i][1],pattern.coordinates()[-1-i][1])
        self.assertEqual(beam_width([1.0]*91,1),180)
        self.assertAlmostEqual(beam_width([1.0]*42,1),2*math.degrees(math.acos(.75)))

    def test_angular_and_index_chart_bindings(self):
        selections = ((DirectRadiator(),None,'front',3,500,0),
                      (DirectRadiator('h_frame',800,10,15),None,'rear',11,800,15),
                      (DirectRadiator(),RearChamber(30,50,10),'rear',11,50,10),
                      (DirectRadiator(),RearChamber(30,passive_radiator=PassiveRadiator(600,80,.0003,2)),
                       'rear',3,600,0))
        for model,rear,side,code,area,length in selections:
            opts = dict(radiation=side,space_factor=1)
            charts = calculate_directivity(model,DRIVER,rear,**opts)
            curve = charts.angular_response(30,frequency_scale=1)
            indices = charts.directivity_index(30,frequency_scale=1)
            self.assertEqual((len(curve.values),curve.frequencies_hz[0],curve.frequencies_hz[-1]),(533,1,2000))
            for i in (0,400,532):
                f = curve.frequencies_hz[i]
                original = native_pattern(code,f,area,area,length,30,1,dense=False)[0]
                baseline = calculate_horn(f,model,DRIVER,rear,**opts)
                point = calculate_horn(f,model,DRIVER,rear,angle_degrees=30,**opts)
                self.assertAlmostEqual(indices.values[i],original,places=9)
                self.assertAlmostEqual(curve.values[i],baseline.spl-10*math.log10(4)+original,places=9)
                self.assertAlmostEqual(curve.values[i],point.spl,places=9)

    def test_polar_map_native_grid_and_half_degree_interpolation(self):
        segments = (NativeHornSegment('Exp',120,1800,60),)
        charts = calculate_directivity(segments,DRIVER,space_factor=.5)
        absolute = charts.polar_map(frequency_scale=1)
        relative = charts.polar_map(frequency_scale=1,normalized=True)
        self.assertEqual((len(absolute.frequencies_hz),len(absolute.angles_degrees)),(476,165))
        self.assertEqual(absolute.frequencies_hz[144],10)
        for i in (145,345,475):
            f = absolute.frequencies_hz[i]
            base = calculate_horn(f,segments,DRIVER,space_factor=.5).spl
            original = [native_pattern(11,f,120,1800,60,a,.5)[0] for a in (0,17,18)]
            j = absolute.angles_degrees.index(17.5)
            self.assertAlmostEqual(absolute.levels_db[i][j],base-10*math.log10(8)+(original[1]+original[2])/2,places=8)
            self.assertAlmostEqual(relative.levels_db[i][j],(original[1]+original[2])/2-original[0],places=8)
            self.assertEqual(relative.levels_db[i][j],relative.levels_db[i][-1-j])
            self.assertEqual(relative.levels_db[i][82],0)

    def test_ineligible_geometry(self):
        con = NativeHornSegment('Con',100,300,40)
        for segments,opts in (((con,con),{}),((con,),{'infinite':True}),
                              ((NativeHornSegment('Con',300,100,40),),{})):
            with self.assertRaises(ValueError):
                calculate_directivity(segments,DRIVER,**opts)
