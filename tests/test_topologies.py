"""Acoustic network invariants and original-x86 topology differential checks."""

import cmath
import math
from pathlib import Path
import struct
import subprocess
import unittest

from hornresp_topologies import (
    NativeHornSegment, horn_load, sampled_horn_load, sampled_horn_response, segment_transfer,
    lossless_hyperbolic_transfer, infinite_hyperbolic_impedance,
    offset_horn_load,
    tapped_horn_load,
    stubbed_horn_load, ripole_horn_load, ripole_radiation_pressure,
    compound_horn_load, paraflex_horn_load,
)
from hornresp_segments import cylindrical_transfer, propagate_pair, transform_impedance, lossless_exponential_transfer

ROOT = Path(__file__).resolve().parents[1]
ORACLE = ROOT / "analysis/recovery/topologies/native"
NATIVE_CALLS = []


def native(operation, *inputs):
    result = subprocess.run([str(ORACLE / "oracle"), str(ORACLE / "image.bin"),
                             str(ORACLE / "helpers.bin")],
                            input=struct.pack("<I12d", operation, *inputs,
                                              *([0] * (12 - len(inputs)))),
                            capture_output=True, timeout=5)
    record = {"operation": operation, "inputs": inputs, "returncode": result.returncode}
    NATIVE_CALLS.append(record)
    if result.returncode or len(result.stdout) != 80:
        raise AssertionError(f"Native execution failed: {record}, stderr={result.stderr!r}")
    outputs = struct.unpack("<10d", result.stdout)
    record["outputs"] = outputs
    record["output_hex"] = result.stdout.hex()
    return outputs


class CloseAssertions(unittest.TestCase):
    def assertClose(self, actual, expected, *, abs_tol=2e-12):
        self.assertTrue(cmath.isclose(actual, expected, rel_tol=3e-11, abs_tol=abs_tol),
                        f"{actual!r} != {expected!r}")


class TopologyInvariants(CloseAssertions):
    def test_mixed_serial_chain(self):
        segments = [NativeHornSegment("Con", 100, 250, 30),
                    NativeHornSegment("Exp", 250, 500, 45),
                    NativeHornSegment("Hyp", 500, 1200, 70, .5)]
        for frequency in (10, 40, 90, 200, 1000):
            response = horn_load(segments, frequency)
            self.assertEqual(len(response.junction_impedances), 4)
            self.assertClose(response.junction_impedances[-1], response.mouth_radiation_impedance)
            self.assertGreaterEqual(response.throat_impedance.real, 0)
            power = [((p * q.conjugate()).real) for p, q in zip(
                response.pressure_per_throat_volume_velocity, response.volume_velocity_ratios)]
            for value in power:
                self.assertClose(value, power[0])

    def test_hyperbolic_exponential_limit(self):
        for k in (.001, .02, .1):
            actual = lossless_hyperbolic_transfer(100, 400, 50, 1, k, 41.452)
            expected = lossless_exponential_transfer(100, 400, 50, k, 41.452)
            for row, reference in zip(actual, expected):
                for value, target in zip(row, reference):
                    self.assertClose(value, target)

    def test_boundaries_and_validation(self):
        segment = NativeHornSegment("Con", 100, 400, 50)
        for arguments in (([], 100), ([segment], 0), ([segment], math.nan)):
            with self.assertRaises(ValueError):
                horn_load(*arguments)
        with self.assertRaises(ValueError):
            NativeHornSegment("Cyl", 100, 200, 50)
        with self.assertRaises(ValueError):
            NativeHornSegment("Unknown", 100, 200, 50)
        with self.assertRaises(ValueError):
            sampled_horn_load([100, 200], [1, 2], 100)
        with self.assertRaises(ValueError):
            horn_load([segment], 100, infinite=True, terminal_impedance=1j)
        z = horn_load([segment], 100, terminal_impedance=.1+.2j)
        self.assertClose(z.junction_impedances[-1], .1+.2j)


@unittest.skipUnless((ORACLE / "oracle").exists(), "Build the private topology oracle first")
class TopologyNativeTests(CloseAssertions):
    def test_original_stubbed_load_dispatcher(self):
        areas, lengths = [100, 200, 400, 500], [30, 25, 50]
        for profile_id, profile in enumerate(("Con", "Exp", "Par")):
            segments = [NativeHornSegment(profile, a, b, length)
                        for a, b, length in zip(areas, areas[1:], lengths)]
            stub = NativeHornSegment(profile, 150, 300, 60)
            for frequency in (10, 40, 100, 250, 1000):
                for junction in range(4):
                    actual = native(130+profile_id, junction+1, *areas, *lengths,
                                    frequency, 150, 300, 60)
                    response = stubbed_horn_load(segments, stub, junction, frequency)
                    self.assertClose(complex(*actual[:2]), response.driver_impedance)
                    self.assertClose(response.main_pressure_per_driver_volume_velocity[-1],
                                     response.mouth_radiation_impedance * response.main_volume_velocity_ratios[-1])
                    self.assertClose(response.main_pressure_per_driver_volume_velocity[junction],
                                     response.stub_path.throat_impedance * response.stub_flow_fraction)
        for count in (1, 2):
            segments = [NativeHornSegment("Con", a, b, length) for a, b, length in
                        zip(areas[:count], areas[1:count+1], lengths[:count])]
            stub = NativeHornSegment("Con", 150, 300, 60)
            for frequency in (10, 100, 1000):
                for junction in range(count+1):
                    packet = (junction+1, *areas[:count+1], *([0]*(3-count)),
                              *lengths[:count], *([0]*(3-count)), frequency, 150, 300, 60)
                    actual = native(130, *packet)
                    self.assertClose(complex(*actual[:2]),
                                     stubbed_horn_load(segments, stub, junction, frequency).driver_impedance)

    def test_original_tapped_geometry_and_coupling_prefix(self):
        for profile_id, profile in enumerate(("Con", "Exp", "Par")):
            for frequency in (10, 40, 100, 250, 1000):
                for areas, lengths in (([100, 200, 400, 500], [30, 25, 50]),
                                       ([200, 200, 100, 600], [25, 20, 40])):
                    segments = [NativeHornSegment(profile, a, b, length)
                                for a, b, length in zip(areas, areas[1:], lengths)]
                    actual = native(120, 0, *areas, *lengths, frequency, 2, 0, profile_id)
                    response = tapped_horn_load(segments, frequency)
                    expected = (response.first_face_load, response.second_face_load,
                                response.inter_entry_pressure_per_driver_volume_velocity[-1],
                                response.inter_entry_volume_velocity_ratios[-1])
                    for i, value in enumerate(expected):
                        self.assertClose(complex(*actual[2*i:2*i+2]), value)
                    self.assertClose(response.inter_entry_volume_velocity_ratios[-1]-1,
                                     response.mouth_path_flow_fraction)
                    self.assertClose(response.inter_entry_pressure_per_driver_volume_velocity[-1],
                                     -response.second_face_load)
        areas, lengths = [100, 200, 400, 500, 600], [30, 25, 50, 40]
        segments = [NativeHornSegment("Con", a, b, length)
                    for a, b, length in zip(areas, areas[1:], lengths)]
        for frequency in (10, 40, 100, 250, 1000):
            for operation, mode in ((121, "TH"), (122, "TH1")):
                actual = native(operation, 0, *areas, *lengths, frequency, 2)
                response = tapped_horn_load(segments, frequency, mode)
                expected = (response.first_face_load, response.second_face_load,
                            response.inter_entry_pressure_per_driver_volume_velocity[-1],
                            response.inter_entry_volume_velocity_ratios[-1])
                for i, value in enumerate(expected):
                    self.assertClose(complex(*actual[2*i:2*i+2]), value)

    def test_original_infinite_serial_dispatcher(self):
        areas, lengths = [100, 200, 400, 500], [30, 25, 50]
        for profile_id, profile in enumerate(("Con", "Exp", "Par")):
            segments = [NativeHornSegment(profile, a, b, length)
                        for a, b, length in zip(areas, areas[1:], lengths)]
            for frequency in (10, 40, 100, 250, 1000):
                actual = native(110, 0, *areas, *lengths, frequency, 0, 0, profile_id)
                expected = horn_load(segments, frequency, infinite=True).throat_impedance
                self.assertClose(complex(*actual[:2]), expected)

    def test_tapped_distributed_front_chamber_prefix(self):
        for operation, mode, count in ((123, "TH", 3), (124, "TH", 4), (125, "TH1", 4)):
            areas, lengths = [100, 200, 400, 500, 600][:count+1], [30, 25, 50, 40][:count]
            segments = [NativeHornSegment("Con", a, b, length)
                        for a, b, length in zip(areas, areas[1:], lengths)]
            for volume, area in ((800, 160), (0, 160), (800, 0)):
                args = ((volume, *areas, *lengths, 100, area, 0, 0) if count == 3 else
                        (volume, *areas, *lengths, 100, area))
                actual = native(operation, *args)
                response = tapped_horn_load(segments, 100, mode,
                                            front_chamber_volume_cm3=volume,
                                            front_chamber_area_cm2=area)
                expected = (response.first_face_load, response.second_face_load,
                            response.inter_entry_pressure_per_driver_volume_velocity[-1],
                            response.inter_entry_volume_velocity_ratios[-1])
                for i, value in enumerate(expected):
                    self.assertClose(complex(*actual[2*i:2*i+2]), value)
                self.assertClose(response.inter_entry_volume_velocity_ratios[-1]-1,
                                 response.mouth_path_flow_fraction)
                if volume*area == 0:
                    baseline = tapped_horn_load(segments, 100, mode)
                    self.assertClose(response.driver_impedance, baseline.driver_impedance)
                    self.assertEqual(response.inter_entry_volume_velocity_ratios,
                                     baseline.inter_entry_volume_velocity_ratios)
        for volume, area in ((-1, 160), (800, math.nan), (math.inf, 160)):
            with self.assertRaises(ValueError):
                tapped_horn_load(segments, 100, mode, front_chamber_volume_cm3=volume,
                                 front_chamber_area_cm2=area)

    def test_tapped_front_duct_chamber_order_and_bypasses(self):
        for operation, mode, count in ((126, "TH", 3), (127, "TH", 4), (128, "TH1", 4)):
            areas, lengths = [100, 200, 400, 500, 600][:count+1], [30, 25, 50, 40][:count]
            segments = [NativeHornSegment("Con", a, b, length)
                        for a, b, length in zip(areas, areas[1:], lengths)]
            for volume, duct_area, duct_length in ((800, 75, 12), (800, 0, 12),
                                                   (800, 75, 0), (0, 75, 12)):
                actual = native(operation, volume, 160, duct_area, duct_length, 100)
                response = tapped_horn_load(segments, 100, mode,
                                            front_chamber_volume_cm3=volume,
                                            front_chamber_area_cm2=160,
                                            front_duct_area_cm2=duct_area,
                                            front_duct_length_cm=duct_length)
                expected = (response.first_face_load, response.second_face_load,
                            response.inter_entry_pressure_per_driver_volume_velocity[-1],
                            response.inter_entry_volume_velocity_ratios[-1])
                for i, value in enumerate(expected):
                    self.assertClose(complex(*actual[2*i:2*i+2]), value)
                baseline = tapped_horn_load(segments, 100, mode,
                                            front_chamber_volume_cm3=volume,
                                            front_chamber_area_cm2=160)
                if volume*duct_area*duct_length == 0:
                    self.assertEqual(response, baseline)
                else:
                    self.assertGreater(abs(response.driver_impedance-baseline.driver_impedance), .001)
        for area, length in ((-1, 12), (75, math.inf), (math.nan, 12)):
            with self.assertRaises(ValueError):
                tapped_horn_load(segments, 100, mode, front_duct_area_cm2=area,
                                 front_duct_length_cm=length)

    def test_tapped_distributed_rear_chamber_and_front_composition(self):
        for operation, mode, count in ((133, "TH", 3), (134, "TH", 4), (135, "TH1", 4)):
            areas, lengths = [100, 200, 400, 500, 600][:count+1], [30, 25, 50, 40][:count]
            segments = [NativeHornSegment("Con", a, b, length)
                        for a, b, length in zip(areas, areas[1:], lengths)]
            for rear_volume, rear_depth, front_volume in ((3, 20, 0), (0, 20, 0),
                                                         (3, 0, 0), (3, 20, 800)):
                front = dict(front_chamber_volume_cm3=front_volume, front_chamber_area_cm2=160,
                             front_duct_area_cm2=75, front_duct_length_cm=12)
                actual = native(operation, rear_volume, rear_depth, front_volume, 160, 75, 12, 100)
                response = tapped_horn_load(segments, 100, mode, **front,
                                            rear_chamber_volume_litres=rear_volume,
                                            rear_chamber_depth_cm=rear_depth)
                expected = (response.first_face_load, response.second_face_load,
                            response.inter_entry_pressure_per_driver_volume_velocity[-1],
                            response.inter_entry_volume_velocity_ratios[-1])
                for i, value in enumerate(expected):
                    self.assertClose(complex(*actual[2*i:2*i+2]), value)
                self.assertClose(response.inter_entry_pressure_per_driver_volume_velocity[-1],
                                 response.mouth_path_flow_fraction*response.mouth_path.throat_impedance)
                rear_matrix = (cylindrical_transfer(1000*rear_volume/rear_depth, rear_depth,
                                                     2*math.pi*100/34400, 34400*.001205)
                               if rear_volume*rear_depth else ((1, 0), (0, 1)))
                rear_flow, rear_pressure = propagate_pair(
                    rear_matrix, response.inter_entry_volume_velocity_ratios[-1]
                    -response.mouth_path_flow_fraction,
                    response.inter_entry_pressure_per_driver_volume_velocity[-1])
                self.assertClose(rear_flow, 1)
                self.assertClose(rear_pressure, -response.second_face_load)
                if rear_volume*rear_depth == 0:
                    self.assertEqual(response, tapped_horn_load(segments, 100, mode, **front))
                else:
                    self.assertGreater(abs(response.inter_entry_volume_velocity_ratios[-1]-1
                                           -response.mouth_path_flow_fraction), .001)
        for volume, depth in ((-1, 20), (3, math.nan), (math.inf, 20)):
            with self.assertRaises(ValueError):
                tapped_horn_load(segments, 100, mode, rear_chamber_volume_litres=volume,
                                 rear_chamber_depth_cm=depth)

    def test_tapped_rear_duct_order_and_bypasses(self):
        for operation, mode, count in ((136, "TH", 3), (137, "TH", 4), (138, "TH1", 4)):
            areas, lengths = [100, 200, 400, 500, 600][:count+1], [30, 25, 50, 40][:count]
            segments = [NativeHornSegment("Con", a, b, length)
                        for a, b, length in zip(areas, areas[1:], lengths)]
            for volume, depth, area, length, front_volume in ((3,20,75,12,0), (3,20,0,12,0),
                    (3,20,75,0,0), (0,20,75,12,0), (3,0,75,12,0), (3,20,75,12,800)):
                actual = native(operation, volume, depth, front_volume, 160, 75, 12, 100, area, length)
                response = tapped_horn_load(segments, 100, mode,
                    rear_chamber_volume_litres=volume, rear_chamber_depth_cm=depth,
                    rear_duct_area_cm2=area, rear_duct_length_cm=length,
                    front_chamber_volume_cm3=front_volume, front_chamber_area_cm2=160,
                    front_duct_area_cm2=75, front_duct_length_cm=12)
                expected = (response.first_face_load, response.second_face_load,
                            response.inter_entry_pressure_per_driver_volume_velocity[-1],
                            response.inter_entry_volume_velocity_ratios[-1])
                for i, value in enumerate(expected):
                    self.assertClose(complex(*actual[2*i:2*i+2]), value)
        for area, length in ((-1,12), (75,math.inf), (math.nan,12)):
            with self.assertRaises(ValueError):
                tapped_horn_load(segments, 100, mode, rear_duct_area_cm2=area,
                                 rear_duct_length_cm=length)

    def test_stub_neck_profiles_and_bypasses(self):
        segments = [NativeHornSegment("Con", a, b, length) for a, b, length in
                    zip([100,200,400], [200,400,500], [30,25,50])]
        stub = NativeHornSegment("Con", 150, 300, 60)
        for profile_id, profile in enumerate(("Con", "Exp", "Par", "Cyl")):
            junction = profile_id
            neck = NativeHornSegment(profile, 75, 75 if profile == "Cyl" else 150, 12)
            actual = native(180, junction+1, 75, 12, 100, profile_id, 1)
            response = stubbed_horn_load(segments, stub, junction, 100, stub_neck=neck)
            self.assertClose(complex(*actual[:2]), response.driver_impedance)
            self.assertClose(complex(*actual[2:4]), response.stub_path.throat_impedance)
            self.assertClose(response.main_pressure_per_driver_volume_velocity[junction],
                             response.stub_path.throat_impedance*response.stub_flow_fraction)
        for area, length, enabled in ((0,12,1), (75,0,1), (75,12,0)):
            actual = native(180, 2, area, length, 100, 0, enabled)
            response = stubbed_horn_load(segments, stub, 1, 100)
            self.assertClose(complex(*actual[:2]), response.driver_impedance)
            self.assertClose(complex(*actual[2:4]), response.stub_path.throat_impedance)
        with self.assertRaises(ValueError):
            stubbed_horn_load(segments, stub, 1, 100,
                             stub_neck=NativeHornSegment("Con", 75, 140, 12))

    def test_compound_chambers_neck_and_native_bypasses(self):
        segments = [NativeHornSegment("Con", a, b, length) for a, b, length in
                    zip([100,200,400,500], [200,400,500,600], [30,25,50,40])]
        for mode_index, mode in enumerate(("CH", "CH1", "CH2", "CH3")):
            for volume, area, neck_area, neck_length, rear_volume, lumped in (
                    (800,160,75,12,3,False), (800,160,75,12,3,True),
                    (0,160,75,12,0,False), (800,0,75,12,0,False), (800,0,75,12,0,True),
                    (800,160,0,12,0,False), (800,160,75,0,0,False)):
                actual = native(200+mode_index, volume,area,neck_area,neck_length,rear_volume,20,
                                100,lumped,lumped,3,1)
                neck = (NativeHornSegment("Cyl",neck_area,neck_area,neck_length)
                        if neck_area*neck_length else None)
                response = compound_horn_load(segments,100,mode,
                    front_chamber_volume_cm3=volume,front_chamber_area_cm2=area,
                    front_chamber_lumped=lumped,front_neck=neck,
                    rear_chamber_volume_litres=rear_volume,rear_chamber_depth_cm=20,
                    rear_chamber_lumped=lumped)
                self.assertClose(complex(*actual[:2]), response.front_impedance)
                self.assertClose(complex(*actual[2:4]), response.rear_impedance)
                for path, fraction, impedance in ((response.front_path,response.front_path_flow_fraction,
                                                   response.front_impedance),
                                                  (response.rear_path,response.rear_path_flow_fraction,
                                                   response.rear_impedance)):
                    load = path.throat_impedance if hasattr(path,"throat_impedance") else path.driver_impedance
                    self.assertClose(load.real*abs(fraction)**2,impedance.real)
        for mode_index, mode in ((0,"CH"),):
            for profile_id,profile in enumerate(("Con","Exp","Par")):
                end_area = segments[0 if mode == "CH" else 1].throat_area_cm2
                actual = native(200+mode_index,800,160,75,12,3,20,100,0,0,profile_id,1)
                response = compound_horn_load(segments,100,mode,
                    front_chamber_volume_cm3=800,front_chamber_area_cm2=160,
                    front_neck=NativeHornSegment(profile,75,end_area,12),
                    rear_chamber_volume_litres=3,rear_chamber_depth_cm=20)
                self.assertClose(complex(*actual[:2]), response.front_impedance)
                self.assertClose(complex(*actual[2:4]), response.rear_impedance)
        with self.assertRaises(ValueError):
            compound_horn_load(segments,100,"CH2", front_neck=NativeHornSegment("Con",75,200,12))
        with self.assertRaises(ValueError):
            compound_horn_load(segments,100,"CH", front_chamber_volume_cm3=800,
                              front_chamber_area_cm2=160,front_chamber_lumped=True,
                              rear_chamber_volume_litres=3,rear_chamber_depth_cm=20)

    def test_paraflex_original_source_and_driver_continuation(self):
        from hornresp_drivers import main_driver_network, lossy_inductance_factor
        segments = [NativeHornSegment("Con", a, b, length) for a, b, length in
                    zip([100,200,400,500], [200,400,500,600], [30,25,50,40])]
        split_area = (math.sqrt(150)+(math.sqrt(300)-math.sqrt(150))*20/45)**2
        loop = [NativeHornSegment("Con",150,split_area,20),
                NativeHornSegment("Con",split_area,300,25),
                NativeHornSegment("Con",300,250,35)]
        for mode in range(4):
            for frequency,flags,filter_response in ((100,0,1+0j), (40,1,1+0j),
                    (250,2,1+0j), (100,4,1+0j), (100,7,.6*cmath.exp(.4j)),
                    (100,8,1+0j), (100,16,1+0j)):
                actual = native(190+mode,frequency,80,.00025,6.25,15,2,.5,2.83,.1,flags,
                                abs(filter_response),cmath.phase(filter_response))
                horn = paraflex_horn_load(segments,loop,frequency,f"PH{mode+1}",infinite=bool(flags&16))
                driver = main_driver_network(frequency,100,80,.00025,6.25,15,2,.5,
                    horn.driver_impedance,voltage=2.83,source_resistance=.1,
                    bl_multiplier=lossy_inductance_factor(6.25,.5,bool(flags&1)),
                    loss_compliance=.0002 if flags&2 else None,
                    lossy_coil=(6.25,.0003,.001,.03,20) if flags&4 else None,
                    filter_response=filter_response,series_count=2 if flags&8 else 1,
                    parallel_count=3 if flags&8 else 1)
                flow = driver.volume_velocity*1e6
                self.assertClose(complex(*actual[4:6]),flow)
                self.assertClose(complex(*actual[:2]),flow*horn.mouth_volume_velocity_ratio)
                self.assertClose(complex(*actual[2:4]),flow*horn.mouth_pressure_per_driver_volume_velocity)

    def test_ripole_original_source_and_driver_continuation(self):
        from hornresp_drivers import main_driver_network, lossy_inductance_factor
        segments = [NativeHornSegment("Con", a, b, length) for a, b, length in
                    zip([100,200,400,500], [200,400,500,600], [30,25,50,40])]
        for frequency,flags,transfer in ((100,0,1+0j),(40,1,1+0j),(250,2,1+0j),
                (100,4,1+0j),(100,7,.6*cmath.exp(.4j))):
            actual = native(210,frequency,80,.00025,6.25,15,2,.5,2.83,.1,flags,
                            abs(transfer),cmath.phase(transfer))
            horn = ripole_horn_load(segments,frequency)
            driver = main_driver_network(frequency,100,80,.00025,6.25,15,2,.5,
                horn.second_face_load,horn.first_face_load,2.83,.1,
                bl_multiplier=lossy_inductance_factor(6.25,.5,bool(flags&1)),
                loss_compliance=.0002 if flags&2 else None,
                lossy_coil=(6.25,.0003,.001,.03,20) if flags&4 else None,
                filter_response=transfer,series_count=2 if flags&8 else 1,
                parallel_count=3 if flags&8 else 1)
            flow = driver.volume_velocity*1e6
            expected = (flow*horn.first_mouth_pressure_per_driver_volume_velocity,
                        flow*horn.first_mouth_volume_velocity_ratio,
                        flow*horn.second_mouth_pressure_per_driver_volume_velocity,
                        flow*horn.second_mouth_volume_velocity_ratio,flow)
            for i,value in enumerate(expected):
                self.assertClose(complex(*actual[2*i:2*i+2]),value)
        # OD3 prepares its acoustic source before additional array display counts.
        baseline = native(210,100,80,.00025,6.25,15,2,.5,2.83,.1,0,1,0)
        counted = native(210,100,80,.00025,6.25,15,2,.5,2.83,.1,8,1,0)
        self.assertEqual(counted,baseline)

    def test_tapped_front_expansion_original_setup_and_coupling(self):
        for operation,mode,count in ((230,"TH",3),(231,"TH",4),(232,"TH1",4)):
            segments = [NativeHornSegment("Con",a,b,length) for a,b,length in
                        zip([100,200,400,500][:count],[200,400,500,600][:count],[30,25,50,40][:count])]
            for profile_id,profile in enumerate(("Con","Exp","Par","Cyl")):
                actual = native(operation,800,160,75,12,275,20,100,profile_id,1)
                expansion = NativeHornSegment(profile,275 if profile=="Cyl" else 75,275,20)
                response = tapped_horn_load(segments,100,mode,
                    front_chamber_volume_cm3=800,front_chamber_area_cm2=160,
                    front_duct_area_cm2=75,front_duct_length_cm=12,front_expansion=expansion)
                self.assertEqual(actual[8],1)
                states=(response.first_face_load,response.second_face_load,
                        response.inter_entry_pressure_per_driver_volume_velocity[-1],
                        response.inter_entry_volume_velocity_ratios[-1])
                for i,state in enumerate(states):
                    self.assertClose(complex(*actual[2*i:2*i+2]),state)
                self.assertClose(response.mouth_path_flow_fraction,
                                 response.inter_entry_volume_velocity_ratios[-1]-1)
        expansion=NativeHornSegment("Con",75,275,20)
        front=dict(front_chamber_volume_cm3=800,front_chamber_area_cm2=160,
                   front_duct_area_cm2=75,front_duct_length_cm=12)
        for key in front:
            with self.assertRaises(ValueError):
                tapped_horn_load(segments,100,mode,front_expansion=expansion,**{**front,key:0})
        for rear in (dict(rear_chamber_volume_litres=3),dict(rear_chamber_depth_cm=20),
                     dict(rear_duct_area_cm2=75),dict(rear_duct_length_cm=12)):
            with self.assertRaises(ValueError):
                tapped_horn_load(segments,100,mode,front_expansion=expansion,**front,**rear)
        for expansion in (NativeHornSegment("Con",76,275,20),NativeHornSegment("Hyp",75,275,20)):
            with self.assertRaises(ValueError):
                tapped_horn_load(segments,100,mode,front_expansion=expansion,**front)

    def test_tapped_front_expansion_setup_guard_bypasses(self):
        segments=[NativeHornSegment("Con",a,b,length) for a,b,length in
                  zip([100,200,400],[200,400,500],[30,25,50])]
        nominal=[800,160,75,12,275,20,100,0,1]
        cases=[]
        for index in range(6):
            case=nominal.copy();case[index]=0;cases.append(case)
        cases += [nominal[:7]+[4,1],nominal[:8]+[0]]
        for case in cases:
            actual=native(230,*case)
            self.assertEqual(actual[8],0)
            # With the guard off these prepared globals take the existing rear-cylinder branch.
            response=tapped_horn_load(segments,100,
                front_chamber_volume_cm3=case[0],front_chamber_area_cm2=case[1],
                front_duct_area_cm2=case[2],front_duct_length_cm=case[3],
                rear_chamber_volume_litres=case[4],rear_chamber_depth_cm=case[5])
            states=(response.first_face_load,response.second_face_load,
                    response.inter_entry_pressure_per_driver_volume_velocity[-1],
                    response.inter_entry_volume_velocity_ratios[-1])
            for i,state in enumerate(states):
                self.assertClose(complex(*actual[2*i:2*i+2]),state)

    def test_original_serial_and_offset_dispatcher(self):
        for profile_id, profile in enumerate(("Con", "Exp", "Par")):
            for frequency in (10, 40, 100, 250, 1000):
                for areas, lengths in (([100, 200, 400, 500], [30, 25, 50]),
                                       ([200, 200, 100, 600], [25, 20, 40])):
                    segments = [NativeHornSegment(profile, a, b, length)
                                for a, b, length in zip(areas, areas[1:], lengths)]
                    for mode in (0, 1, 2):
                        actual = native(110, mode, *areas, *lengths, frequency, 2, 0, profile_id)
                        if mode:
                            response = offset_horn_load(segments, mode, frequency)
                            expected = response.driver_impedance
                            self.assertClose(response.mouth_path_flow_fraction +
                                             response.closed_path_flow_fraction, 1)
                            self.assertClose(response.mouth_path.throat_impedance *
                                             response.mouth_path_flow_fraction, expected)
                            self.assertClose(response.closed_path.throat_impedance *
                                             response.closed_path_flow_fraction, expected)
                        else:
                            expected = horn_load(segments, frequency).throat_impedance
                        self.assertClose(complex(*actual[:2]), expected)
        areas, lengths = [100, 200, 400, 500, 600], [30, 25, 50, 40]
        segments = [NativeHornSegment("Con", a, b, length)
                    for a, b, length in zip(areas, areas[1:], lengths)]
        for frequency in (10, 40, 100, 250, 1000):
            for mode in (0, 1, 2, 3):
                actual = native(111, mode, *areas, *lengths, frequency, 2)
                expected = (offset_horn_load(segments, mode, frequency).driver_impedance if mode else
                            horn_load(segments, frequency).throat_impedance)
                self.assertClose(complex(*actual[:2]), expected)

    def test_compound_original_front_and_rear_prefix(self):
        for areas, lengths in (([100, 200, 300, 200, 100], [30, 20, 25, 35]),
                               ([200, 200, 200, 200, 200], [10, 40, 35, 12]),
                               ([120, 80, 200, 400, 150], [35, 15, 50, 25])):
            for profile_id, profile in enumerate(("Con", "Exp", "Par")):
                segments = [NativeHornSegment(profile, a, b, length)
                            for a, b, length in zip(areas, areas[1:], lengths)]
                for frequency in (10, 40, 100, 250, 1000):
                    for space in (1, 2, 4):
                        for i, mode in enumerate(("CH", "CH1", "CH2", "CH3")):
                            actual = native(150+i, profile_id, *areas, *lengths, frequency, space)
                            result = compound_horn_load(segments, frequency, mode, space)
                            self.assertClose(complex(*actual[:2]), result.front_impedance)
                            self.assertClose(complex(*actual[2:4]), result.rear_impedance)
    
    def test_ripole_original_load_prefix(self):
        for areas, lengths in (([100, 200, 300, 200, 100], [30, 20, 25, 35]),
                               ([200, 200, 200, 200, 200], [10, 40, 35, 12]),
                               ([120, 80, 200, 400, 150], [35, 15, 50, 25])):
            segments = [NativeHornSegment("Con", a, b, length)
                        for a, b, length in zip(areas, areas[1:], lengths)]
            for frequency in (10, 40, 100, 250, 1000):
                for space in (1, 2, 4):
                    actual = native(140, 0, *areas, *lengths, frequency, space)
                    result = ripole_horn_load(segments, frequency, space)
                    expected = (result.first_face_load, result.second_face_load,
                                result.first_radiating_path.throat_impedance,
                                result.second_radiating_path.throat_impedance)
                    for i, z in enumerate(expected):
                        self.assertClose(complex(*actual[2*i:2*i+2]), z)
                    self.assertClose(result.driver_impedance, expected[0]+expected[1])

    def test_ripole_original_mouth_propagation_prefix(self):
        for areas, lengths in (([100, 200, 400, 500, 600], [30, 25, 50, 40]),
                               ([400, 200, 200, 300, 100], [10, 40, 20, 70]),
                               ([200, 200, 200, 200, 200], [30, 25, 50, 40])):
            segments = [NativeHornSegment("Con", a, b, length)
                        for a, b, length in zip(areas, areas[1:], lengths)]
            for frequency in (10, 40, 100, 250, 1000):
                for space in (1, 2, 4):
                    actual = native(141, 0, *areas, *lengths, frequency, space)
                    result = ripole_horn_load(segments, frequency, space)
                    expected = (result.first_mouth_pressure_per_driver_volume_velocity,
                                result.first_mouth_volume_velocity_ratio,
                                result.second_mouth_pressure_per_driver_volume_velocity,
                                result.second_mouth_volume_velocity_ratio, 1+0j)
                    for i, value in enumerate(expected):
                        self.assertClose(complex(*actual[2*i:2*i+2]), value)

    def test_paraflex_original_acoustic_prefixes(self):
        for profile_id, profile in enumerate(("Con", "Exp", "Par")):
            fraction = 20/45
            split = ((math.sqrt(150)+(math.sqrt(300)-math.sqrt(150))*fraction)**2
                     if profile == "Con" else 150*2**fraction if profile == "Exp"
                     else 150+(300-150)*fraction)
            loop = [NativeHornSegment(profile, a, b, length) for a, b, length in
                    zip((150, split, 300), (split, 300, 250), (20, 25, 35))]
            for areas, lengths in (([100, 200, 400, 500, 600], [30, 25, 50, 40]),
                                   ([400, 200, 200, 300, 100], [10, 40, 20, 70]),
                                   ([200, 200, 200, 200, 200], [30, 25, 50, 40])):
                segments = [NativeHornSegment(profile, a, b, length)
                            for a, b, length in zip(areas, areas[1:], lengths)]
                for mode_id, mode in enumerate(("PH1", "PH2", "PH3", "PH4")):
                    for frequency in (10, 40, 100, 250, 1000):
                        for space in (0, 1, 2, 4):
                            actual = native(160+mode_id, profile_id, *areas, *lengths,
                                            frequency, space)
                            if profile == "Par" and space == 0 and areas[-1] < areas[-2]:
                                self.assertTrue(all(math.isnan(x) for x in actual[:4]))
                                with self.assertRaises(ValueError):
                                    paraflex_horn_load(segments, loop, frequency, mode, 4, infinite=True)
                                continue
                            result = paraflex_horn_load(segments, loop, frequency, mode,
                                                       space or 4, infinite=space == 0)
                            self.assertClose(complex(*actual[:2]), result.first_face_load)
                            self.assertClose(complex(*actual[2:4]), result.second_face_load)
                            outputs = native(170+mode_id, profile_id, *areas, *lengths,
                                             frequency, space)
                            self.assertClose(complex(*outputs[:2]), result.mouth_volume_velocity_ratio)
                            self.assertClose(complex(*outputs[2:4]), result.mouth_pressure_per_driver_volume_velocity)

    def test_ripole_combined_pressure_original_block(self):
        for first, second in ((1+2j, 3+4j), (1+0j, -1+0j), (2j, 2j), (0j, 0j), (-3+4j, 3-4j)):
            for powers in ((1, 2), (1, 4), (0, 0)):
                for frequency in (10, 100, 1000):
                    for space in (1, 2):
                        for spacing in (0, 25, 100):
                            actual = native(142, frequency, *powers, first.real, first.imag,
                                            second.real, second.imag, space, spacing, 34400, .001205)
                            self.assertClose(actual[0], ripole_radiation_pressure(
                                frequency, *powers, first, second, space, spacing))
        # Equal/opposite phasors with unequal powers do not select a zero sentinel.
        self.assertGreater(ripole_radiation_pressure(100, 1, 4, 1+0j, -1+0j), 0)

    def test_paraflex_independent_loop_profiles_and_cylinders(self):
        areas, lengths = [100, 200, 400, 500, 600], [30, 25, 50, 40]
        for main_id, main_profile in enumerate(("Con", "Exp", "Par")):
            segments = [NativeHornSegment(main_profile, a, b, length)
                        for a, b, length in zip(areas, areas[1:], lengths)]
            for first_id, first_profile in enumerate(("Con", "Exp", "Par", "Cyl")):
                t = 20/45
                split = ((math.sqrt(150)+(math.sqrt(300)-math.sqrt(150))*t)**2
                         if first_profile == "Con" else 150*2**t if first_profile == "Exp"
                         else 150+150*t if first_profile == "Par" else 150)
                first = NativeHornSegment(first_profile, 150, split, 20)
                middle = NativeHornSegment(first_profile, 300 if first_profile == "Cyl" else split, 300, 25)
                for last_id, last_profile in enumerate(("Con", "Exp", "Par", "Cyl")):
                    last = NativeHornSegment(last_profile, 250 if last_profile == "Cyl" else 300, 250, 35)
                    selector = main_id+3*(1+first_id+4*last_id)
                    for mode_id, mode in enumerate(("PH1", "PH2", "PH3", "PH4")):
                        for frequency in (40, 250):
                            for space in (1, 4):
                                args = (selector, *areas, *lengths, frequency, space)
                                actual = native(160+mode_id, *args)
                                outputs = native(170+mode_id, *args)
                                response = paraflex_horn_load(segments, [first, middle, last],
                                                              frequency, mode, space)
                                self.assertClose(complex(*actual[:2]), response.first_face_load)
                                self.assertClose(complex(*actual[2:4]), response.second_face_load)
                                self.assertClose(complex(*outputs[:2]), response.mouth_volume_velocity_ratio)
                                self.assertClose(complex(*outputs[2:4]), response.mouth_pressure_per_driver_volume_velocity)

    def test_hyperbolic_matrix_load_and_propagation(self):
        geometry = [(100, 400, 50, t) for t in (0, .5, 1, 2)]
        geometry += [(400, 100, 50, t) for t in (1, 2)]
        geometry += [(100, 100, 30, 0)]
        for s1, s2, length, t in geometry:
            values = [.0001, .005, .03, .2]
            if s1 != s2:
                flare = abs(math.log((math.sqrt(s2 / s1) + math.sqrt(s2 / s1 - 1+t*t)) /
                                    (1+t)) / length)
                values += [flare*.9999, flare, flare*1.0001]
            for k in values:
                with self.subTest(s1=s1, s2=s2, t=t, k=k):
                    args = (s1, s2, length, t, k, 34400, .001205)
                    matrix = lossless_hyperbolic_transfer(*args[:5], args[5]*args[6])
                    (a, b), (c, d) = matrix
                    outputs = native(100, *args)
                    for actual, expected in zip(outputs, (a, b.imag, c.imag, d)):
                        self.assertClose(actual, expected)
                    self.assertClose(a*d-b*c, 1)
                    load = .2+.4j
                    actual = native(101, *args, load.real, load.imag)
                    self.assertClose(complex(*actual[:2]), transform_impedance(matrix, load))
                    flow, pressure = .7+.3j, 2.5-.8j
                    actual = native(102, *args, flow.real, flow.imag, pressure.real, pressure.imag)
                    expected_flow, expected_pressure = propagate_pair(matrix, flow, pressure)
                    self.assertClose(complex(*actual[:2]), expected_flow)
                    self.assertClose(complex(*actual[2:4]), expected_pressure)

    def test_infinite_hyperbolic(self):
        for t in (0, .25, .5, 1, 2):
            for f in (1, 30, 74.999, 75, 75.001, 100, 1000):
                args = (100, f, 75, t, 34400, .001205)
                actual = native(105, *args)
                self.assertClose(complex(*actual[:2]), infinite_hyperbolic_impedance(*args))

    def test_original_sampled_cascade(self):
        for areas, lengths in (([100, 400], [50]),
                               ([400, 100], [50]),
                               ([100, 100, 100], [20, 30]),
                               ([100, 200, 500], [35, 70]),
                               ([100, 250, 175, 600], [20, 30, 40])):
            for k in (.0001, .002, .01, .05, .2, 1):
                f = k*34400/(2*math.pi)
                for reference in (areas[0], 1.2*areas[0]):
                    args = (len(lengths), *areas, *([0]*(4-len(areas))),
                            *lengths, *([0]*(3-len(lengths))), k, 34400, .001205, reference)
                    actual = native(103, *args)
                    expected = sampled_horn_load(areas, lengths, f, reference)
                    # rtcRound is a numeric stub; this grid is not a proof of VB decimal ties.
                    self.assertClose(complex(*actual[:2]), expected, abs_tol=1.1e-12)
                args = (*args[:11], areas[0])
                actual = native(104, *args)
                flow, pressure = 1+0j, complex(*actual[:2])
                for a, b, length in zip(areas, areas[1:], lengths):
                    matrix = segment_transfer(NativeHornSegment("Con", a, b, length), k, 34400*.001205)
                    flow, pressure = propagate_pair(matrix, flow, pressure)
                self.assertClose(complex(*actual[2:4]), flow)
                self.assertClose(complex(*actual[4:6]), pressure)

    def test_distinct_sampled_reverse_and_forward_grids(self):
        for reverse_a, reverse_l, forward_a, forward_l in (
                ([130, 260, 650], [36, 73], [100, 250, 600], [35, 70]),
                ([350, 170, 120], [50, 30], [300, 160, 100], [45, 25]),
                ([110, 110, 110], [22, 33], [100, 100, 100], [20, 30])):
            for k in (.0001, .002, .01, .05, .2, 1):
                for reference in (forward_a[0], 1.2*forward_a[0]):
                    actual = native(106, *reverse_a, *reverse_l, *forward_a,
                                    *forward_l, k, reference)
                    response = sampled_horn_response(reverse_a, reverse_l, forward_a,
                                                       forward_l, k*34400/(2*math.pi), reference)
                    self.assertClose(complex(*actual[:2]), response.throat_impedance, abs_tol=1.1e-12)
                    self.assertClose(complex(*actual[2:4]), response.volume_velocity_ratios[-1])
                    self.assertClose(complex(*actual[4:6]), response.pressure_per_throat_volume_velocity[-1])
        with self.assertRaises(ValueError):
            sampled_horn_response([100, 200], [20], [100, 200, 300], [20, 30], 100, 100)

    def test_mixed_profile_load_wrappers(self):
        segments = [NativeHornSegment("Con", 100, 250, 30),
                    NativeHornSegment("Exp", 250, 500, 45),
                    NativeHornSegment("Par", 500, 1200, 70),
                    NativeHornSegment("Hyp", 1200, 2000, 50, .5)]
        for frequency in (5, 10, 40, 90, 200, 1000):
            k = 2*math.pi*frequency/34400
            actual = native(38, 2000, 2, k, 34400, .001205)
            load = complex(*actual[:2])
            for s in reversed(segments):
                geometry = (s.throat_area_cm2, s.mouth_area_cm2, s.length_cm)
                if s.profile == "Hyp":
                    actual = native(101, *geometry, s.profile_parameter, k, 34400, .001205,
                                    load.real, load.imag)
                else:
                    actual = native({"Con": 49, "Exp": 50, "Par": 51}[s.profile],
                                    *geometry, k, 34400, .001205, load.real, load.imag)
                load = complex(*actual[:2])
            self.assertClose(load, horn_load(segments, frequency).throat_impedance)


@unittest.skipUnless((ORACLE / "oracle").exists(), "Build the private topology oracle first")
class SpecializedSourceNativeTests(CloseAssertions):
    def geometry(self):
        segments = [NativeHornSegment("Con", a, b, length) for a,b,length in
                    zip([100,200,400,500],[200,400,500,600],[30,25,50,40])]
        split = (math.sqrt(150)+(math.sqrt(300)-math.sqrt(150))*20/45)**2
        loop = [NativeHornSegment("Con",150,split,20),NativeHornSegment("Con",split,300,25),
                NativeHornSegment("Con",300,250,35)]
        return segments,loop

    def source(self, horn, flags, transfer=1+0j):
        from hornresp_drivers import DriveLimits,main_driver_network,lossy_inductance_factor
        mode = "velocity" if flags&32 else "acceleration" if flags&64 else "voltage"
        thresholds = [100,50,10,80,5]
        selector = (flags>>16)&7
        if selector:
            thresholds[selector-1] = .001
        return main_driver_network(100,100,80,.00025,6.25,15,2,.5,
            horn.second_face_load if hasattr(horn,"second_radiating_path") else horn.driver_impedance,
            horn.first_face_load if hasattr(horn,"second_radiating_path") else 0j,2.83,.1,
            series_count=2 if flags&8 else 1,parallel_count=3 if flags&8 else 1,
            bl_multiplier=lossy_inductance_factor(6.25,.5,bool(flags&1)),
            loss_compliance=.0002 if flags&2 else None,
            lossy_coil=(6.25,.0003,.001,.03,20) if flags&4 else None,
            filter_response=transfer,drive_mode=mode,
            drive_limits=DriveLimits(*thresholds) if flags&128 else None,
            passive_branches=[("S",2,47,1.5),("S",8,100,.8),("S",1,22,2.2),("S",12,68,.3)] if flags&1024 else None,
            le_cleach_components=(2,47,22,1.5,8,100,1,22,2.2,12,68,.3) if flags&2048 else None)

    def execute(self, operation, flags, transfer=1+0j):
        return native(operation,100,80,.00025,6.25,15,2,.5,2.83,.1,flags,
                      abs(transfer),cmath.phase(transfer))

    def test_paraflex_forced_and_maximum_output(self):
        segments,loop = self.geometry()
        for mode in range(4):
            horn = paraflex_horn_load(segments,loop,100,f"PH{mode+1}")
            cases = [(32,.6*cmath.exp(.4j)),(64|8,1+0j)]
            cases += [(128|(selector<<16),1+0j) for selector in range(1,6)]
            if mode == 0:
                cases.append((128|8|7|(5<<16),1+0j))
            for flags,transfer in cases:
                with self.subTest(mode=mode,flags=flags):
                    actual = self.execute(190+mode,flags,transfer)
                    expected = self.source(horn,flags,transfer)
                    flow = expected.volume_velocity*1e6
                    self.assertClose(complex(*actual[4:6]),flow)
                    self.assertClose(complex(*actual[:2]),flow*horn.mouth_volume_velocity_ratio)
                    self.assertClose(complex(*actual[2:4]),flow*horn.mouth_pressure_per_driver_volume_velocity)
                    self.assertEqual(actual[6],expected.limiting_constraint or 0)
                    if flags&128:
                        for a,b in zip(actual[7:10],expected.branch_current_limits[:3]):
                            self.assertClose(a,b)

    def test_paraflex_loaded_passive_filters(self):
        segments,loop = self.geometry()
        for mode in range(4):
            horn = paraflex_horn_load(segments,loop,100,f"PH{mode+1}")
            for flags in ((1024,2048,1024|8|7,2048|8|7) if mode == 0 else (1024,2048)):
                actual = self.execute(190+mode,flags)
                expected = self.source(horn,flags)
                flow = expected.volume_velocity*1e6
                self.assertClose(complex(*actual[4:6]),flow)
                self.assertClose(complex(*actual[:2]),flow*horn.mouth_volume_velocity_ratio)
                self.assertClose(complex(*actual[2:4]),flow*horn.mouth_pressure_per_driver_volume_velocity)

    def test_ripole_late_driver_and_early_mouth_planes(self):
        segments,_ = self.geometry()
        horn = ripole_horn_load(segments,100)
        cases = [(0,1+0j),(8,1+0j),(32,.6*cmath.exp(.4j)),(64,1+0j),
                 (1024,1+0j),(2048,1+0j)]
        cases += [(128|(selector<<16),1+0j) for selector in range(1,6)]
        cases += [(1024|8|7,1+0j),(2048|8|7,1+0j),(128|8|7|(5<<16),1+0j)]
        for flags,transfer in cases:
            with self.subTest(flags=flags):
                actual = self.execute(211,flags,transfer)
                expected = self.source(horn,flags,transfer)
                early = self.source(horn,flags&7,transfer)
                flow = early.volume_velocity*1e6
                states = (flow*horn.first_mouth_pressure_per_driver_volume_velocity,
                          flow*horn.first_mouth_volume_velocity_ratio,
                          flow*horn.second_mouth_pressure_per_driver_volume_velocity,
                          flow*horn.second_mouth_volume_velocity_ratio)
                for i,state in enumerate(states):
                    self.assertClose(complex(*actual[2*i:2*i+2]),state)
                self.assertClose(complex(*actual[8:10]),expected.volume_velocity*1e6)
                diagnostics = self.execute(211,flags|4096,transfer)
                self.assertClose(complex(*diagnostics[:2]),expected.system_electrical_impedance)
                # Maximum-output branches multiply these slots back to system current.
                current = expected.system_current if flags&128 else expected.branch_current
                self.assertClose(complex(*diagnostics[2:4]),current)
                self.assertClose(complex(*diagnostics[4:6]),expected.volume_velocity)
                self.assertClose(diagnostics[6],expected.front_acoustic_power)
                self.assertClose(diagnostics[7],expected.rear_acoustic_power)
                self.assertEqual(diagnostics[8],expected.limiting_constraint or 0)
                self.assertClose(diagnostics[9],expected.terminal_voltage_magnitude)

    def test_specialized_final_phase_and_ripole_combined_flow_binding(self):
        from hornresp_phase import phase_outputs
        segments,loop = self.geometry()
        for mode in range(4):
            horn = paraflex_horn_load(segments,loop,100,f"PH{mode+1}")
            for flags,transfer in ((0,.6*cmath.exp(.4j)),(8,1+0j),(32,1+0j),(1024,1+0j),
                                   (128|8|(1<<16),1+0j)):
                source = self.source(horn,flags,transfer)
                actual = self.execute(190+mode,flags|8192,transfer)
                # For forced motion PH reconstructs the required source voltage.
                reference = ((source.system_electrical_impedance+.1)*
                             (source.system_current if flags&128 else source.branch_current)
                             if flags&(32|128) else 2.83)
                expected = phase_outputs(source.volume_velocity*horn.mouth_volume_velocity_ratio,reference)
                self.assertClose(actual[0],expected[0])
                self.assertClose(actual[1],expected[1])
                mouth_flow = source.volume_velocity*horn.mouth_volume_velocity_ratio
                power = horn.mouth_path.mouth_radiation_impedance.real*abs(mouth_flow)**2*1e5
                self.assertClose(actual[8],math.sqrt(.001205*1000*344*power/(math.pi*2)))
        horn = ripole_horn_load(segments,100)
        for flags,transfer in ((0,.6*cmath.exp(.4j)),(8,1+0j),(32,1+0j),
                               (128|(1<<16),1+0j),(1024,1+0j),(128|8|(1<<16),1+0j)):
            source = self.source(horn,flags,transfer)
            early = self.source(horn,flags&7,transfer)
            first = early.volume_velocity*horn.first_mouth_volume_velocity_ratio
            second = early.volume_velocity*horn.second_mouth_volume_velocity_ratio
            reference = ((source.system_electrical_impedance+.1)*
                         (source.system_current if flags&128 else source.branch_current)
                         if flags&(32|64|128) else 2.83)
            for selector in (0,512,16384):
                actual = self.execute(211,flags|8192|selector,transfer)
                flow = first if selector == 512 else first+second if selector == 16384 else second
                expected = phase_outputs(flow,reference,
                    zero_phase_reference=cmath.phase(transfer) if selector == 16384 else None)
                self.assertClose(actual[0],expected[0])
                self.assertClose(actual[1],expected[1])
                if selector == 16384:
                    pressure = ripole_radiation_pressure(100,source.rear_acoustic_power,
                        source.front_acoustic_power,first,second)
                    self.assertClose(actual[8],pressure)
                else:
                    power = source.rear_acoustic_power if selector == 512 else source.front_acoustic_power
                    self.assertClose(actual[8],math.sqrt(.001205*1000*344*power/(math.pi*2)))

    def test_main_rear_phase_closed_caption_flag(self):
        from hornresp_phase import phase_outputs
        for closed in (0,1):
            for flow,reference in ((1+2j,2.83+0j),(-2+1j,2.83+0j),(1+0j,-2.83+0j),
                                   (0+1j,1+2j),(0j,2.83+0j)):
                actual = native(220,flow.real,flow.imag,reference.real,reference.imag,closed)
                expected = phase_outputs(flow if closed else -flow,reference)
                self.assertClose(actual[0],expected[0])
                self.assertClose(actual[1],expected[1])


if __name__ == "__main__":
    unittest.main()
