"""Current Record wall and source raster compared against original x86."""

from pathlib import Path
import struct
import subprocess
import unittest
from hashlib import sha256

from hornresp import FrontChamber, HornDuct, NativeHornSegment, wavefront_from_horn


NATIVE = Path(__file__).resolve().parents[1]/'analysis/recovery/wavefront/native'
PROFILES = {'Con':0, 'Cyl':0, 'Exp':1, 'Bes':2, 'Hyp':3, 'Lec':4, 'Obl':5,
            'Rad':6, 'Sph':7, 'Tra':8, 'Par':9}
LAYOUTS = {'normal':0, 'OD':1, 'OD1':2, 'TH':3, 'TH1':4, 'CH':5, 'CH1':6,
           'SH1':7, 'OD2':8, 'OD3':9, 'CH2':10, 'CH3':11}
CALLS = []


def original(segments, resolution, topology, area, closed=False, front_chamber=None,
             rear_duct=None, front_duct=None):
    areas = [s.mouth_area_cm2 for s in segments]
    lengths = [s.length_cm for s in segments]
    params = [s.profile_parameter for s in segments]
    profiles = sum(PROFILES[s.profile] << (4*i) for i, s in enumerate(segments))
    count = 4-len(segments)
    duct = front_duct or rear_duct
    chamber_fields = (duct.area_cm2 if duct else 0,
                      front_chamber.volume_cm3 if front_chamber else 0,
                      duct.length_cm if duct else 0,
                      front_chamber.area_cm2 if front_chamber else 0)
    flags = (bool(front_duct) | ((topology in ('CH', 'CH1')) << 1)
             | ((len(segments) < 4) << 2) | (closed << 3))
    packet = struct.pack('<I12d9di',362,resolution,segments[0].throat_area_cm2,
                         *areas,*([0]*count),*lengths,*([0]*count),LAYOUTS[topology],profiles,
                         *params,*([0]*count),*chamber_fields,area,flags)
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
