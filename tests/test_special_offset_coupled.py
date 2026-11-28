"""Original 0x1135b80 CH1 face loads, source flow, and emitted mouth states."""

import cmath
from dataclasses import replace
from pathlib import Path
import struct
import subprocess
import unittest

from hornresp_drivers import main_driver_network
from hornresp_special_offset import SpecialOffsetPort, special_offset_output
from hornresp_special_offset_coupled import SpecialOffsetCoupled, special_offset_coupled_load
from hornresp_topologies import NativeHornSegment

ORACLE = Path(__file__).resolve().parents[1] / 'analysis/recovery/special-offset/coupled/native'
CALLS = []


def native(operation, values):
    packet = struct.pack('<I12d', operation, *values)
    result = subprocess.run(
        [ORACLE / 'oracle', ORACLE / 'image.bin', ORACLE / 'helpers.bin'],
        input=packet, capture_output=True, timeout=5,
    )
    CALLS.append(dict(operation=operation, input_hex=packet.hex(),
                      output_hex=result.stdout.hex(), exit_code=result.returncode))
    if result.returncode or len(result.stdout) != 80:
        raise AssertionError(f'Original coupled offset failed: {result.returncode}, {result.stderr!r}')
    return struct.unpack('<10d', result.stdout)


def selection(values):
    _, _, line, front, throat, mouth, length, volume, depth, flags, side_throat, leak = values
    profiles = ('Con', 'Exp', 'Par', 'Cyl')
    areas = (100, 100, 100, 100) if line == 3 else (100, 200, 400, 500)
    segments = tuple(NativeHornSegment(profiles[line], a, b, d)
                     for a, b, d in zip(areas, areas[1:], (30, 25, 50)))
    port = SpecialOffsetPort(80, 0 if flags & 4 else 13, side_throat,
                            profiles[(flags >> 3) & 3], bool(flags & 2))
    return SpecialOffsetCoupled(
        segments + (NativeHornSegment(profiles[front], throat, mouth, length),), port,
        (volume, depth) if volume and depth else None, bool(flags & 1), leak,
    )


class SpecialOffsetCoupledTests(unittest.TestCase):
    def assertClose(self, actual, expected):
        self.assertTrue(cmath.isclose(actual, expected, rel_tol=3e-11, abs_tol=2e-12),
                        f'{actual!r} != {expected!r}')

    def compare_pairs(self, actual, parts):
        for i, value in enumerate(actual):
            self.assertClose(value, complex(*parts[2*i:2*i+2]))

    def check(self, values):
        frequency, space = values[:2]
        load = special_offset_coupled_load(selection(values), frequency, 100, space)
        front, rear = load.radiators
        self.compare_pairs((
            load.first_face_impedance, load.second_face_impedance, load.upstream_impedance,
            load.downstream_impedance, load.side_branch_impedance,
        ), native(342, values))
        main = main_driver_network(
            frequency, 100, 80, .0003, 6, 15, 2, .5,
            load.first_face_impedance, load.second_face_impedance, 2.83, .1,
        )
        q = main.volume_velocity
        emitted = native(343, values)
        self.compare_pairs((
            q * 1e6, q * front.volume_velocity_ratio * 1e6, q * rear.volume_velocity_ratio * 1e6,
            q * front.pressure_per_driver_volume_velocity * 1e6,
        ), emitted[:8])
        for radiator, power in zip(load.radiators, emitted[8:]):
            self.assertClose(abs(q * radiator.volume_velocity_ratio)**2 *
                             radiator.radiation_impedance.real * 1e5, power)
        self.compare_pairs((
            q * rear.pressure_per_driver_volume_velocity * 1e6, front.radiation_impedance,
            rear.radiation_impedance, load.first_face_impedance, main.system_electrical_impedance,
        ), native(344, values))

    def test_original_profiles_and_radiation_spaces(self):
        for f, space, line, front, throat, mouth in (
            (37, .5, 0, 2, 500, 600), (100, 2, 0, 0, 500, 600),
            (273, 1, 1, 0, 500, 600), (415, 4, 2, 1, 500, 600),
            (173, 2, 3, 3, 600, 600),
        ):
            with self.subTest(f=f, space=space, line=line, front=front):
                self.check((f, space, line, front, throat, mouth, 40, 0, 0, 0, 0, 0))

    def test_original_chamber_modes_port_profiles_and_leakage(self):
        for volume, depth, flags, side_throat, leak in (
            (30, 45, 0, 0, 0), (30, 45, 1, 0, 0), (0, 0, 0, 0, .07),
            (30, 45, 3, 80, .07), (30, 45, 0, 120, -.1),
            (0, 0, 2, 0, 0), (0, 0, 4, 0, 0),
            (22, 18, 8, 120, 0), (22, 18, 16, 120, 0),
        ):
            with self.subTest(volume=volume, flags=flags, side_throat=side_throat, leak=leak):
                self.check((173, 2, 2, 1, 500, 600, 40, volume, depth, flags, side_throat, leak))

    def test_original_coupled_output_selectors(self):
        values = (100, 2, 0, 0, 500, 600, 40, 30, 45, 0, 0, 0)
        emitted = native(343, values)
        diaphragm_flow, front_flow, side_flow = (complex(*emitted[i:i+2]) for i in (0, 2, 4))
        front_power, side_power = emitted[8:]
        for operation, radiation, spacing in (
            (347, 'front', 0), (348, 'rear', 0), (349, 'combined', 0), (350, 'combined', 175),
        ):
            with self.subTest(radiation=radiation, spacing=spacing):
                actual = special_offset_output(
                    values[0], front_power, side_power, front_flow, side_flow,
                    radiation=radiation, spacing_cm=spacing, diaphragm_flow=diaphragm_flow,
                )
                expected = native(operation, values)
                for result, reference in zip(
                    (actual.pressure, actual.spl_db, actual.phase_degrees, actual.reference_phase_radians),
                    expected[:4],
                ):
                    self.assertClose(result, reference)
                self.compare_pairs((front_flow, side_flow), expected[6:])

    def test_typed_geometry_guards(self):
        valid = selection((100, 2, 0, 0, 500, 600, 40, 0, 0, 0, 0, 0))
        for kwargs in (
            {'segments': valid.segments[:3]}, {'front_chamber': (10, 0)},
            {'front_chamber_lumped': True}, {'front_chamber': (30, 45), 'front_chamber_lumped': '0'},
            {'leakage_resistance': float('nan')},
        ):
            with self.subTest(kwargs=kwargs), self.assertRaises(ValueError):
                replace(valid, **kwargs)
