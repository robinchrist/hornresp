"""Current Record wall and source raster compared against original x86."""

from hashlib import sha256
from math import pi
from pathlib import Path
import struct
import subprocess
from types import SimpleNamespace
import unittest

from hornresp import (DirectRadiator, FrontChamber, HornDuct, NativeHornSegment, ProfileHorn,
                      SpecialOffset, SpecialOffsetCoupled, SpecialOffsetPort, WavefrontSimulation,
                      plot_wavefront, wavefront_from_horn)
from hornresp_profiles import le_cleach_profile, profile_radius


NATIVE = Path(__file__).resolve().parents[1]/'analysis/recovery/wavefront/native'
PROFILES = {'Con':0, 'Cyl':0, 'Exp':1, 'Bes':2, 'Hyp':3, 'Lec':4, 'Obl':5,
            'Rad':6, 'Sph':7, 'Tra':8, 'Par':9}
LAYOUTS = {'normal':0, 'OD':1, 'OD1':2, 'TH':3, 'TH1':4, 'CH':5, 'CH1':6,
           'SH1':7, 'OD2':8, 'OD3':9, 'CH2':10, 'CH3':11}
CALLS = []


def original(segments, resolution, topology, area, closed=False, front_chamber=None,
             rear_duct=None, front_duct=None, sound_speed_cm_s=34400.):
    areas = [s.mouth_area_cm2 for s in segments]
    lengths = [s.length_cm for s in segments]
    params = [getattr(s,'profile_parameter',getattr(s,'parameter',None)) or 0 for s in segments]
    profiles = sum(PROFILES[s.profile] << (4*i) for i, s in enumerate(segments))
    count = 4-len(segments)
    duct = front_duct or rear_duct
    chamber_fields = (duct.area_cm2 if duct else 0,
                      front_chamber.volume_cm3 if front_chamber else 0,
                      duct.length_cm if duct else 0,
                      front_chamber.area_cm2 if front_chamber else 0)
    flags = (bool(front_duct) | ((topology in ('CH', 'CH1')) << 1)
             | ((len(segments) < 4) << 2) | (closed << 3))
    packet = struct.pack('<I12d12di',362,resolution,segments[0].throat_area_cm2,
                         *areas,*([0]*count),*lengths,*([0]*count),LAYOUTS[topology],profiles,
                         *params,*([0]*count),*chamber_fields,area,
                         getattr(segments[0],'cutoff_hz',None) or 0,
                         getattr(segments[0],'mouth_tangent_angle',90),sound_speed_cm_s,flags)
    call = subprocess.run([NATIVE/name for name in ('oracle','image.bin','helpers.bin')],
                          input=packet,capture_output=True,timeout=5)
    if call.returncode or len(call.stdout) != 8 + resolution**2:
        raise AssertionError(f'Native Current Record error {call.returncode}: {call.stderr.decode()}')
    CALLS.append(dict(operation=362,input_hex=packet.hex(),exit_code=0,
                      output_sha256=sha256(call.stdout).hexdigest()))
    walls, sources = set(), {}
    for index, flags in enumerate(call.stdout[8:]):
        point = index%resolution, index//resolution
        if flags & 1:
            walls.add(point)
        side = (flags >> 2)-1
        if side:
            sources[point] = side
    pitch, = struct.unpack('<d',call.stdout[:8])
    return pitch, walls, sources


class WavefrontRecordTests(unittest.TestCase):
    def match(self, segments, resolution=81, topology='normal', area=200, closed=False, **options):
        pitch, walls, sources = original(segments,resolution,topology,area,closed,**options)
        actual = wavefront_from_horn(segments,resolution=resolution,topology=topology,
                                    driver_area_cm2=area,closed_mouth=closed,**options)
        self.match_design(actual, (pitch,walls,sources))

    def match_design(self, actual, expected):
        pitch,walls,sources = expected
        self.assertAlmostEqual(actual.element_size_cm,pitch,places=12)
        self.assertEqual(sorted(actual.walls-walls),[], 'unexpected wall points')
        self.assertEqual(sorted(walls-actual.walls),[], 'missing wall points')
        self.assertEqual({point:source.side for point, source in actual.sources.items()}, sources)

    def test_original_basic_profiles_grid_scale_and_mouth_closure(self):
        for profile, parameter in (('Con',1.),('Exp',1.),('Par',1.),('Bes',4.),('Hyp',.6),
                                   ('Hyp',99999.99),('Cyl',1.)):
            with self.subTest(profile=profile, parameter=parameter):
                self.match((NativeHornSegment(profile,100,100 if profile == 'Cyl' else 1000,
                                              100,parameter),))
        self.match((NativeHornSegment('Con',1000,100,12),),135,closed=True)
        self.match(tuple(NativeHornSegment(p,a,b,length) for p,a,b,length in
                         (('Con',100,200,10),('Exp',200,300,20),('Par',300,1000,30),
                          ('Exp',1000,2000,50))),135)

    def test_original_topology_and_chamber_source_placement(self):
        sections = tuple(NativeHornSegment('Con',a,b,length) for a,b,length in
                         ((100,200,10),(200,300,20),(300,1000,30),(1000,2000,50)))
        for name in LAYOUTS:
            with self.subTest(topology=name):
                self.match(sections,topology=name)
        self.match(sections[:3],topology='TH',resolution=135)
        self.match(sections,topology='CH',front_chamber=FrontChamber(500,400))
        self.match(sections,front_chamber=FrontChamber(500,400),
                   rear_duct=HornDuct(80,5))
        self.match(sections,topology='CH',front_chamber=FrontChamber(500,400),
                   front_duct=HornDuct(80,5))

    def test_original_special_profile_rasters(self):
        for profile in (
                ProfileHorn('Obl',100,1000,50,4),
                ProfileHorn('Rad',100,1000,100,80),
                ProfileHorn('Rad',100,1000,100,500),
                ProfileHorn('Sph',100,1000,100,.6,120),
                ProfileHorn('Tra',100,1000,100,cutoff_hz=120)):
            with self.subTest(profile=profile):
                for resolution in (81,135):
                    self.match((profile,),resolution=resolution)
        for mouth, tangent in ((150,90),(0,135),(700,90)):
            with self.subTest(mouth=mouth,tangent=tangent):
                model = le_cleach_profile(50,mouth,200,.5,mouth_tangent_angle=tangent)
                index = min(model['mouth_index'],model['maximum_x_index'])-1
                length = round(model['coordinates'][index][0],2)
                self.match((ProfileHorn('Lec',50,mouth,length,.5,200,mouth_tangent_angle=tangent),))
        spherical = ProfileHorn('Sph',100,0,25,1,180)
        radius = profile_radius('Sph',100,100,25,25,parameter=1,cutoff_hz=180)
        prepared = ProfileHorn('Sph',100,pi*radius**2,25,1,180)
        self.match_design(wavefront_from_horn(spherical,resolution=81,driver_area_cm2=200),
                          original((prepared,),81,'normal',200))

    def test_original_finite_baffle_and_offset_record_adapters(self):
        for mode, front, rear in (('flat_baffle',0,0),('h_frame',20,15),('u_frame',0,20)):
            with self.subTest(mode=mode):
                baffle = DirectRadiator(mode,1000,front,rear)
                main = SimpleNamespace(profile='Cyl',throat_area_cm2=1000,mouth_area_cm2=1000,
                                       length_cm=front)
                self.match_design(wavefront_from_horn(baffle,resolution=81,driver_area_cm2=200),
                                  original((main,),81,'CH',200))
        self.match_design(wavefront_from_horn(DirectRadiator('unbaffled'),resolution=81,driver_area_cm2=200),
                          original((SimpleNamespace(profile='Cyl',throat_area_cm2=200,
                                                    mouth_area_cm2=200,length_cm=0),),81,'normal',200))
        with self.assertRaisesRegex(ValueError,'finite baffle or horn area'):
            wavefront_from_horn(DirectRadiator(),driver_area_cm2=200)

        line = (NativeHornSegment('Cyl',100,100,30), NativeHornSegment('Con',100,200,30),
                NativeHornSegment('Cyl',200,200,15))
        fourth = NativeHornSegment('Cyl',300,300,30)
        port = SpecialOffsetPort(60,10)
        for record, layout in ((SpecialOffset(line,port),'OD'),
                               (SpecialOffsetCoupled((*line,fourth),port),'CH1')):
            with self.subTest(layout=layout):
                self.match_design(wavefront_from_horn(record,resolution=135,driver_area_cm2=200),
                                  original(record.segments,135,layout,200,closed=True))

    def test_current_record_through_plot_picker_and_resolution(self):
        import matplotlib
        matplotlib.use('Agg')
        from matplotlib import pyplot

        sections = (NativeHornSegment('Con',100,1000,100),)
        design = wavefront_from_horn(sections,resolution=81)
        ax = plot_wavefront(WavefrontSimulation(design,500))
        self.addCleanup(pyplot.close,ax.figure)
        editor = ax.wavefront_editor
        self.assertEqual(editor.controls[-1].labels[0].get_text(),'Current Record')
        self.assertEqual(editor.preset_name,'Current Record')
        editor.set_resolution(135)
        self.match_design(editor.simulation.design,original(sections,135,'normal',100))
        editor.select_preset('Point Source')
        editor.set_resolution(27)
        editor.select_preset('Current Record')
        self.match_design(editor.simulation.design,original(sections,81,'normal',100))
        self.assertEqual(editor.simulation.frequency_hz,500)
