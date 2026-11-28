"""Serial calculator composition, including an original-x86 arithmetic chain."""
import cmath
from dataclasses import replace
import math
import struct
import subprocess
import unittest

from hornresp import (
    DistributedRearChamber, DriverParameters, FrontChamber, FrontDuct,
    NativeHornSegment, ProfileHorn, RearChamber, calculate_horn,
)
from hornresp_topologies import segment_transfer
from hornresp_profiles import le_cleach_profile
from test_drivers_native import ORACLE as DRIVER_ORACLE, native_driver
from test_profiles_acoustic import NATIVE as PROFILE_ORACLE, LABELS
from test_topologies import ORACLE as TOPOLOGY_ORACLE, native


DRIVER = DriverParameters(500, 80, .0003, 6, 15, 2, .5)
SEGMENTS = (NativeHornSegment("Con", 100, 250, 30),
            NativeHornSegment("Exp", 250, 500, 45),
            NativeHornSegment("Par", 500, 1200, 70),
            NativeHornSegment("Hyp", 1200, 2000, 50, .5))


class CalculatorTests(unittest.TestCase):
    def assertClose(self, actual, expected):
        self.assertTrue(cmath.isclose(actual, expected, rel_tol=3e-11, abs_tol=2e-14),
                        f"{actual!r} != {expected!r}")

    def test_power_and_voltage_scaling(self):
        for frequency in (10, 40, 90, 200, 1000):
            response = calculate_horn(frequency, SEGMENTS, DRIVER, RearChamber(30))
            doubled = calculate_horn(frequency, SEGMENTS, DRIVER, RearChamber(30), voltage=5.66)
            mouth_power = (response.mouth_pressure * response.mouth_volume_velocity.conjugate()).real
            determinants = []
            for segment in SEGMENTS:
                (a, b), (c, d) = segment_transfer(segment, 2 * math.pi * frequency / 34400, 34400 * .001205)
                determinants.append((a * d - b * c).real)
            # Native Par Bessel approximations leave a measured ~1e-8 error
            # in det(M); preserve it instead of silently normalizing the matrix.
            determinant = math.prod(determinants)
            self.assertLess(abs(determinant - 1), 1.1e-8)
            self.assertClose(mouth_power, response.driver.front_acoustic_power * determinant)
            self.assertClose(doubled.driver.electrical_impedance, response.driver.electrical_impedance)
            self.assertClose(doubled.mouth_pressure, 2 * response.mouth_pressure)
            self.assertClose(doubled.driver.front_acoustic_power, 4 * response.driver.front_acoustic_power)
            self.assertClose(doubled.driver.spl - response.driver.spl, 20 * math.log10(2))

    def test_input_validation(self):
        for values in ((0, 80, .0003, 6, 15, 2, .5),
                       (500, 80, .0003, 6, 15, -1, .5),
                       (500, 80, math.nan, 6, 15, 2, .5)):
            with self.assertRaises(ValueError):
                DriverParameters(*values)
        for kwargs in ({"volume_litres": 0}, {"volume_litres": 30, "port_length_cm": 10},
                       {"volume_litres": 30, "port_area_cm2": -1}):
            with self.assertRaises(ValueError):
                RearChamber(**kwargs)
        with self.assertRaises(ValueError):
            calculate_horn(100, SEGMENTS, DRIVER, voltage=math.inf)
        with self.assertRaises(ValueError):
            calculate_horn(100, SEGMENTS, DRIVER, source_resistance=-10000)
        for resistance in (-1., -9999.99):
            point = calculate_horn(100, SEGMENTS, DRIVER, source_resistance=resistance)
            main = point.main_driver
            self.assertLess(abs(main.system_current*(resistance+main.system_electrical_impedance)-2.83), 1e-12)

    @unittest.skipUnless((DRIVER_ORACLE / "oracle").exists() and
                         (TOPOLOGY_ORACLE / "oracle").exists(), "Build private native oracles first")
    def test_native_offset_and_driver_composition(self):
        areas, lengths = [100, 200, 400, 500, 600], [30, 25, 50, 40]
        segments = [NativeHornSegment("Con", a, b, length)
                    for a, b, length in zip(areas, areas[1:], lengths)]
        for entry in (1, 2, 3):
            for frequency in (10, 40, 100, 250, 1000):
                load = complex(*native(111, entry, *areas, *lengths, frequency, 2)[:2])
                response = calculate_horn(frequency, segments, DRIVER, RearChamber(30),
                                          source_resistance=.1, topology={1: "OD", 2: "OD1", 3: "OD2"}[entry])
                self.assertClose(response.horn.driver_impedance, load)
                rear = response.rear_impedance
                actual = native_driver(104, (frequency, 500, 80, .0003, 6, 15, 2, .5,
                                             load.real, load.imag, rear.real, rear.imag))
                self.assertClose(actual[0], response.driver.spl)
                self.assertClose(complex(*actual[5:7]), response.driver.electrical_impedance)
                self.assertClose(complex(*actual[8:10]), response.driver.volume_velocity)
                self.assertClose((response.mouth_pressure * response.mouth_volume_velocity.conjugate()).real,
                                 response.driver.front_acoustic_power)

    @unittest.skipUnless((DRIVER_ORACLE / "oracle").exists() and
                         (TOPOLOGY_ORACLE / "oracle").exists(), "Build private native oracles first")
    def test_native_tapped_and_driver_composition(self):
        areas, lengths = [100, 200, 400, 500, 600], [30, 25, 50, 40]
        segments = [NativeHornSegment("Con", a, b, length)
                    for a, b, length in zip(areas, areas[1:], lengths)]
        for operation, topology in ((121, "TH"), (122, "TH1")):
            for frequency in (10, 40, 100, 250, 1000):
                faces = native(operation, 0, *areas, *lengths, frequency, 2)
                load = complex(*faces[:2]) + complex(*faces[2:4])
                response = calculate_horn(frequency, segments, DRIVER,
                                          source_resistance=.1, topology=topology)
                self.assertClose(response.horn.driver_impedance, load)
                actual = native_driver(104, (frequency, 500, 80, .0003, 6, 15, 2, .5,
                                             load.real, load.imag, 0, 0))
                self.assertClose(complex(*actual[5:7]), response.driver.electrical_impedance)
                self.assertClose(complex(*actual[8:10]), response.driver.volume_velocity)
                self.assertClose((response.mouth_pressure * response.mouth_volume_velocity.conjugate()).real,
                                 response.driver.front_acoustic_power)

    @unittest.skipUnless((DRIVER_ORACLE / "oracle").exists() and
                         (TOPOLOGY_ORACLE / "oracle").exists(), "Build private native oracles first")
    def test_native_stubbed_and_driver_composition(self):
        areas, lengths = [100, 200, 400, 500], [30, 25, 50]
        segments = [NativeHornSegment("Con", a, b, length)
                    for a, b, length in zip(areas, areas[1:], lengths)]
        stub = NativeHornSegment("Con", 80, 150, 20)
        for junction in range(4):
            for frequency in (10, 40, 100, 250, 1000):
                load = complex(*native(130, junction+1, *areas, *lengths, frequency,
                                       stub.throat_area_cm2, stub.mouth_area_cm2, stub.length_cm)[:2])
                response = calculate_horn(frequency, segments, DRIVER, RearChamber(30),
                                          source_resistance=.1, topology=f"SH{junction+1}", stub=stub)
                self.assertClose(response.horn.driver_impedance, load)
                rear = response.rear_impedance
                actual = native_driver(104, (frequency, 500, 80, .0003, 6, 15, 2, .5,
                                             load.real, load.imag, rear.real, rear.imag))
                self.assertClose(complex(*actual[5:7]), response.driver.electrical_impedance)
                self.assertClose(complex(*actual[8:10]), response.driver.volume_velocity)
                self.assertClose((response.mouth_pressure * response.mouth_volume_velocity.conjugate()).real,
                                 response.driver.front_acoustic_power)

    @unittest.skipUnless((DRIVER_ORACLE / "oracle").exists(), "Build private driver oracle first")
    def test_native_front_chamber_and_driver_losses(self):
        segments = [NativeHornSegment("Con", 100, 400, 50)]
        for lumped in (False, True):
            chamber = FrontChamber(500, 100, lumped)
            for frequency in (10, 40, 100, 250, 1000):
                for operation in range(104, 108):
                    driver = replace(DRIVER, loss_compliance=.0002 if operation & 1 else None,
                                      lossy_coil=(6, .0003, .001, .03, 20) if operation & 2 else None)
                    result = calculate_horn(frequency, segments, driver,
                                            front_chamber=chamber, source_resistance=.1)
                    z = result.horn.throat_impedance
                    front = complex(*native_driver(130 if lumped else 129,
                                                    (frequency, z.real, z.imag, 500, 100, 0, 0, 0, 0, 0, 0, 0))[:2])
                    actual = native_driver(operation, (frequency, 500, 80, .0003, 6, 15, 2, .5,
                                                       front.real, front.imag, 0, 0))
                    self.assertClose(complex(*actual[5:7]), result.driver.electrical_impedance)
                    self.assertClose(complex(*actual[8:10]), result.driver.volume_velocity)
                    self.assertClose((result.mouth_pressure * result.mouth_volume_velocity.conjugate()).real,
                                     result.driver.front_acoustic_power)
        lossy_driver = replace(DRIVER, inductance_mh=10, lossy_inductance=True)
        result = calculate_horn(100, segments, lossy_driver, source_resistance=.1)
        factor = native_driver(127, (6, 10, True, 0, 0, 0, 0, 0, 0, 0, 0, 0))[0]
        front = result.horn.throat_impedance
        actual = native_driver(104, (100, 500, 80, .0003, 6, 15*factor, 2, 10,
                                    front.real, front.imag, 0, 0))
        self.assertClose(complex(*actual[5:7]), result.driver.electrical_impedance)
        self.assertClose(complex(*actual[8:10]), result.driver.volume_velocity)

    @unittest.skipUnless((DRIVER_ORACLE / "oracle").exists() and
                         (TOPOLOGY_ORACLE / "oracle").exists(), "Build private native oracles first")
    def test_native_compound_and_combined_radiation(self):
        areas, lengths = [100, 200, 400, 500, 600], [30, 25, 50, 40]
        segments = [NativeHornSegment("Con", a, b, length)
                    for a, b, length in zip(areas, areas[1:], lengths)]
        for operation, topology in enumerate(("CH", "CH1", "CH2", "CH3"), 150):
            for frequency in (10, 40, 100, 250, 1000):
                loads = native(operation, 0, *areas, *lengths, frequency, 2)
                front, rear = complex(*loads[:2]), complex(*loads[2:4])
                result = calculate_horn(frequency, segments, DRIVER, source_resistance=.1,
                                        topology=topology, radiation="combined", spacing_cm=20)
                self.assertClose(result.horn.front_impedance, front)
                self.assertClose(result.horn.rear_impedance, rear)
                actual = native_driver(104, (frequency, 500, 80, .0003, 6, 15, 2, .5,
                                             front.real, front.imag, rear.real, rear.imag))
                self.assertClose(complex(*actual[5:7]), result.driver.electrical_impedance)
                self.assertClose(complex(*actual[8:10]), result.driver.volume_velocity)
                front_power = actual[2]
                rear_power = abs(complex(*actual[8:10]))**2 * rear.real * 1e5
                pressure = native_driver(131, (frequency, front_power, rear_power,
                                               result.mouth_volume_velocity.real, result.mouth_volume_velocity.imag,
                                               result.rear_mouth_volume_velocity.real, result.rear_mouth_volume_velocity.imag,
                                               2, 20, 0, 0, 0))[0]
                self.assertClose(result.pressure, pressure)
                self.assertClose(result.spl, 20 * math.log10(pressure / .00002))
                self.assertClose((result.mouth_pressure * result.mouth_volume_velocity.conjugate()).real, front_power)
                self.assertClose((result.rear_mouth_pressure * result.rear_mouth_volume_velocity.conjugate()).real, rear_power)

    @unittest.skipUnless((DRIVER_ORACLE / "oracle").exists(), "Build private driver oracle first")
    def test_actual_main_driver_and_filter_composition(self):
        segments = [NativeHornSegment("Con", 100, 400, 50)]
        for mode in (0, 1, 2, 3, 8, 9, 10, 11):
            for frequency in (10, 100, 1000):
                driver = replace(DRIVER, force_factor=15 * (.73 if mode & 8 else 1),
                                  loss_compliance=.0002 if mode & 1 else None,
                                  lossy_coil=(6, .0003, .001, .03, 20) if mode & 2 else None)
                response = calculate_horn(frequency, segments, driver, RearChamber(30),
                                          source_resistance=.1,
                                          filter_response=cmath.rect(.6, .4) if mode & 8 else 1+0j)
                front, rear = response.horn.throat_impedance, response.rear_impedance
                values = (frequency, 500, 80, .0003, 6, 15, 2, .5,
                          front.real, front.imag, rear.real, rear.imag)
                actual = native_driver(140+mode, values)
                self.assertClose(complex(*actual[:2]), response.driver.mechanical_impedance)
                self.assertClose(complex(*actual[2:4]), response.driver.electrical_impedance)
                self.assertClose(complex(*actual[4:6]), response.driver.current)
                self.assertClose(complex(*actual[6:8]) * 1e-6, response.driver.volume_velocity)
                self.assertClose(actual[8], response.main_driver.electrical_power)
                outputs = native_driver(156+mode, values)
                self.assertClose(outputs[0], response.driver.front_acoustic_power)
                self.assertClose(outputs[1], response.main_driver.rear_acoustic_power)
                self.assertClose(outputs[3], response.main_driver.peak_displacement_mm)

    @unittest.skipUnless((DRIVER_ORACLE / "oracle").exists() and
                         (PROFILE_ORACLE / "oracle").exists(), "Build private native oracles first")
    def test_sampled_profile_and_main_driver_composition(self):
        cases = (("Bes", 3), ("Exp", 0), ("Hyp", .5), ("Obl", 5),
                 ("Rad", 300), ("Sph", 1), ("Tra", 0), ("Lec", 1))
        for profile, parameter in cases:
            length = 100
            if profile == "Lec":
                shape = le_cleach_profile(100, 1000, 100, 1)
                length = round(shape["coordinates"][min(shape["mouth_index"], shape["maximum_x_index"]) - 1][0], 2)
            for frequency in (25, 200, 1500):
                with self.subTest(profile=profile, frequency=frequency):
                    geometry = ProfileHorn(profile, 100, 1000, length, parameter, 100)
                    result = calculate_horn(frequency, geometry, DRIVER, source_resistance=.1)
                    values = (LABELS.index(profile), 100, 1000, length, parameter,
                              100, 34400, frequency, 2, 1, 0, 0)
                    raw = subprocess.run([str(PROFILE_ORACLE / name) for name in
                                          ("oracle", "image.bin", "helpers.bin")],
                                         input=struct.pack("<I12d", 109, *values),
                                         capture_output=True, timeout=5, check=True)
                    acoustic = struct.unpack("<10d", raw.stdout)
                    load, flow_ratio, pressure_ratio = (complex(*acoustic[i:i+2]) for i in (0, 2, 4))
                    native_main = native_driver(140, (frequency, 500, 80, .0003, 6, 15, 2, .5,
                                                      load.real, load.imag, 0, 0))
                    flow = complex(*native_main[6:8]) * 1e-6
                    self.assertClose(result.horn.throat_impedance, load)
                    self.assertClose(result.driver.volume_velocity, flow)
                    self.assertClose(result.mouth_volume_velocity, flow * flow_ratio)
                    self.assertClose(result.mouth_pressure, flow * pressure_ratio * 1e5)

    @unittest.skipUnless((DRIVER_ORACLE / "oracle").exists() and
                         (TOPOLOGY_ORACLE / "oracle").exists(), "Build private native oracles first")
    def test_ripole_main_driver_and_selected_radiation(self):
        areas, lengths = [100, 200, 400, 500, 600], [30, 25, 50, 40]
        segments = [NativeHornSegment("Con", a, b, length)
                    for a, b, length in zip(areas, areas[1:], lengths)]
        for frequency, spacing in ((40, 0), (250, 25), (1000, 100)):
            packet = (0, *areas, *lengths, frequency, 2)
            loads, mouths = native(140, *packet), native(141, *packet)
            rear, front = complex(*loads[:2]), complex(*loads[2:4])
            values = (frequency, 500, 80, .0003, 6, 15, 2, .5,
                      front.real, front.imag, rear.real, rear.imag)
            main, powers = native_driver(140, values), native_driver(156, values)
            flow = complex(*main[6:8]) * 1e-6
            rear_pressure, rear_flow, front_pressure, front_flow = (
                flow * complex(*mouths[i:i+2]) * (1e5 if i in (0, 4) else 1)
                for i in (0, 2, 4, 6))
            combined = native(142, frequency, powers[1], powers[0],
                              rear_flow.real, rear_flow.imag,
                              front_flow.real, front_flow.imag,
                              2, spacing, 34400, .001205)[0]
            scale = 1.205 * 344 / (2 * math.pi)
            for radiation, pressure in (("front", math.sqrt(scale * powers[0])),
                                        ("rear", math.sqrt(scale * powers[1])),
                                        ("combined", combined)):
                result = calculate_horn(frequency, segments, DRIVER, topology="OD3",
                                        source_resistance=.1, radiation=radiation,
                                        spacing_cm=spacing if radiation == "combined" else 0)
                self.assertClose(result.pressure, pressure)
                self.assertClose(result.spl, 20 * math.log10(pressure / .00002))
                self.assertClose(result.mouth_pressure, front_pressure)
                self.assertClose(result.mouth_volume_velocity, front_flow)
                self.assertClose(result.rear_mouth_pressure, rear_pressure)
                self.assertClose(result.rear_mouth_volume_velocity, rear_flow)

    @unittest.skipUnless((DRIVER_ORACLE / "oracle").exists() and
                         (TOPOLOGY_ORACLE / "oracle").exists(), "Build private native oracles first")
    def test_paraflex_main_driver_and_mouth_composition(self):
        areas, lengths = [100, 200, 400, 500, 600], [30, 25, 50, 40]
        segments = [NativeHornSegment("Con", a, b, length)
                    for a, b, length in zip(areas, areas[1:], lengths)]
        split = (math.sqrt(150) + (math.sqrt(300) - math.sqrt(150)) * 20 / 45)**2
        loop = [NativeHornSegment("Con", a, b, length) for a, b, length in
                zip((150, split, 300), (split, 300, 250), (20, 25, 35))]
        for mode in range(4):
            for frequency, infinite in ((100, False), (1000, True)):
                packet = (0, *areas, *lengths, frequency, 0 if infinite else 2)
                faces, outputs = native(160 + mode, *packet), native(170 + mode, *packet)
                load = complex(*faces[:2]) + complex(*faces[2:4])
                main = native_driver(140, (frequency, 500, 80, .0003, 6, 15, 2, .5,
                                          load.real, load.imag, 0, 0))
                flow = complex(*main[6:8]) * 1e-6
                result = calculate_horn(frequency, segments, DRIVER, topology=f"PH{mode+1}",
                                        loop_segments=loop, source_resistance=.1, infinite=infinite)
                self.assertClose(result.horn.driver_impedance, load)
                self.assertClose(result.driver.volume_velocity, flow)
                self.assertClose(result.mouth_volume_velocity, flow * complex(*outputs[:2]))
                self.assertClose(result.mouth_pressure, flow * complex(*outputs[2:4]) * 1e5)
                mouth_power = (result.mouth_pressure * result.mouth_volume_velocity.conjugate()).real
                self.assertClose(result.driver.front_acoustic_power, mouth_power)

    @unittest.skipUnless((DRIVER_ORACLE / "oracle").exists() and
                         (TOPOLOGY_ORACLE / "oracle").exists(), "Build private native oracles first")
    def test_tapped_front_chamber_composition(self):
        areas, lengths = [100, 200, 400, 500, 600], [30, 25, 50, 40]
        segments = [NativeHornSegment("Con", a, b, length)
                    for a, b, length in zip(areas, areas[1:], lengths)]
        for mode, operation in (("TH", 124), ("TH1", 125)):
            faces = native(operation, 800, *areas, *lengths, 100, 160)
            load = complex(*faces[:2]) + complex(*faces[2:4])
            main = native_driver(140, (100, 500, 80, .0003, 6, 15, 2, .5,
                                      load.real, load.imag, 0, 0))
            result = calculate_horn(100, segments, DRIVER, topology=mode,
                                    front_chamber=FrontChamber(800, 160), source_resistance=.1)
            self.assertClose(result.horn.driver_impedance, load)
            self.assertClose(result.driver.volume_velocity, complex(*main[6:8]) * 1e-6)
            self.assertClose((result.mouth_pressure * result.mouth_volume_velocity.conjugate()).real,
                             result.driver.front_acoustic_power)
            with self.assertRaises(ValueError):
                calculate_horn(100, segments, DRIVER, topology=mode,
                               front_chamber=FrontChamber(800, 160, lumped=True))

    def test_tapped_chamber_and_duct_validation(self):
        for geometry in (DistributedRearChamber, FrontDuct):
            for values in ((-1, 20), (3, math.nan), (math.inf, 20), (3, -1)):
                with self.assertRaises(ValueError):
                    geometry(*values)
        for mode in ("normal", "OD", "CH", "PH1"):
            for kwargs in ({"rear_chamber": DistributedRearChamber(3, 20)},
                           {"front_duct": FrontDuct(75, 12)}):
                with self.assertRaises(ValueError):
                    calculate_horn(100, SEGMENTS, DRIVER, topology=mode, **kwargs)
        for mode in ("TH", "TH1"):
            with self.assertRaises(ValueError):
                calculate_horn(100, SEGMENTS, DRIVER, RearChamber(3), topology=mode)

    @unittest.skipUnless((DRIVER_ORACLE / "oracle").exists() and
                         (TOPOLOGY_ORACLE / "oracle").exists(), "Build private native oracles first")
    def test_tapped_distributed_rear_and_front_duct_composition(self):
        for mode, count, rear_operation, duct_operation in (("TH", 3, 133, 126),
                                                           ("TH", 4, 134, 127),
                                                           ("TH1", 4, 135, 128)):
            areas, lengths = [100, 200, 400, 500, 600][:count+1], [30, 25, 50, 40][:count]
            segments = [NativeHornSegment("Con", a, b, length)
                        for a, b, length in zip(areas, areas[1:], lengths)]
            cases = []
            for volume, depth, front_volume in ((3, 20, 0), (0, 20, 0),
                                                (3, 0, 0), (3, 20, 800)):
                cases.append((native(rear_operation, volume, depth, front_volume, 160, 75, 12, 100),
                              DistributedRearChamber(volume, depth),
                              FrontChamber(front_volume, 160), FrontDuct(75, 12),
                              volume * depth == 0))
            for volume, area, duct_area, duct_length in ((800, 160, 75, 12), (800, 160, 0, 12),
                                                        (800, 160, 75, 0), (0, 160, 75, 12),
                                                        (800, 0, 75, 12)):
                cases.append((native(duct_operation, volume, area, duct_area, duct_length, 100),
                              None, FrontChamber(volume, area), FrontDuct(duct_area, duct_length),
                              volume * area * duct_area * duct_length == 0))
            for faces, rear, front, duct, bypass in cases:
                with self.subTest(mode=mode, count=count, rear=rear, front=front, duct=duct):
                    load = complex(*faces[:2]) + complex(*faces[2:4])
                    main = native_driver(140, (100, 500, 80, .0003, 6, 15, 2, .5,
                                              load.real, load.imag, 0, 0))
                    flow = complex(*main[6:8]) * 1e-6
                    result = calculate_horn(100, segments, DRIVER, rear, topology=mode,
                                            front_chamber=front, front_duct=duct, source_resistance=.1)
                    self.assertClose(result.horn.driver_impedance, load)
                    self.assertEqual(result.rear_impedance, 0j)
                    self.assertClose(result.driver.mechanical_impedance, complex(*main[:2]))
                    self.assertClose(result.driver.electrical_impedance, complex(*main[2:4]))
                    self.assertClose(result.driver.volume_velocity, flow)
                    path = result.horn.mouth_path
                    mouth_fraction = complex(*faces[4:6]) / path.throat_impedance
                    self.assertClose(result.mouth_volume_velocity,
                                     flow * mouth_fraction * path.volume_velocity_ratios[-1])
                    self.assertClose(result.mouth_pressure,
                                     flow * mouth_fraction * path.pressure_per_throat_volume_velocity[-1] * 1e5)
                    self.assertClose((result.mouth_pressure * result.mouth_volume_velocity.conjugate()).real,
                                     result.driver.front_acoustic_power)
                    if bypass:
                        baseline = calculate_horn(100, segments, DRIVER, topology=mode,
                                                  front_chamber=front, source_resistance=.1)
                        self.assertEqual(result, baseline)
            inactive = calculate_horn(100, segments, DRIVER, topology=mode, front_duct=FrontDuct(75, 12))
            self.assertEqual(inactive, calculate_horn(100, segments, DRIVER, topology=mode))

    @unittest.skipUnless((DRIVER_ORACLE / "oracle").exists() and
                         (TOPOLOGY_ORACLE / "oracle").exists(), "Build private native oracles first")
    def test_native_horn_and_driver_composition(self):
        # The load wrappers run original x86; op104 injects their result into
        # the original post-load driver core. This is not a full UI execution.
        for chamber in (None, RearChamber(30), RearChamber(30, 50, 10),
                        RearChamber(30, 50, 10, leakage_resistance=.05)):
            for frequency in (5, 10, 40, 90, 200, 1000, 5000):
                with self.subTest(chamber=chamber, frequency=frequency):
                    k = 2 * math.pi * frequency / 34400
                    load = complex(*native(38, SEGMENTS[-1].mouth_area_cm2, 2, k, 34400, .001205)[:2])
                    for segment in reversed(SEGMENTS):
                        geometry = (segment.throat_area_cm2, segment.mouth_area_cm2, segment.length_cm)
                        if segment.profile == "Hyp":
                            values = native(101, *geometry, segment.profile_parameter,
                                            k, 34400, .001205, load.real, load.imag)
                        else:
                            values = native({"Con": 49, "Exp": 50, "Par": 51}[segment.profile],
                                            *geometry, k, 34400, .001205, load.real, load.imag)
                        load = complex(*values[:2])
                    response = calculate_horn(frequency, SEGMENTS, DRIVER, chamber, source_resistance=.1)
                    self.assertClose(response.horn.throat_impedance, load)
                    rear = response.rear_impedance
                    values = (frequency, 500, 80, .0003, 6, 15, 2, .5,
                              load.real, load.imag, rear.real, rear.imag)
                    actual = native_driver(104, values)
                    d = response.driver
                    expected = (d.spl, abs(d.velocity), d.front_acoustic_power,
                                d.mechanical_impedance.real, d.mechanical_impedance.imag,
                                d.electrical_impedance.real, d.electrical_impedance.imag,
                                d.pressure, d.volume_velocity.real, d.volume_velocity.imag)
                    for value, reference in zip(actual, expected):
                        self.assertClose(value, reference)


if __name__ == "__main__":
    unittest.main()
