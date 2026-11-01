"""Original 0x8A5E60 solver sampling, separate from graphical sampling."""
import math
from pathlib import Path
import struct
import subprocess
import unittest

from hornresp_profile_losses import acoustic_profile_samples
from hornresp_profiles import le_cleach_profile

NATIVE = Path(__file__).resolve().parents[1] / 'analysis/recovery/profiles/native'
LABELS = ['Con', 'Exp', 'Par', 'Bes', 'Hyp', 'Obl', 'Rad', 'Sph', 'Tra', 'Lec']


class AcousticProfileTests(unittest.TestCase):
    def test_sampler_bypass_is_explicit(self):
        for label in ('Con', 'Par'):
            with self.assertRaises(ValueError):
                acoustic_profile_samples(label, 100, 1000, 100)
        for label in ('Exp', 'Hyp'):
            with self.assertRaises(ValueError):
                acoustic_profile_samples(label, 100, 1000, 100, parameter=1, curved_wavefront=False)

    @unittest.skipUnless((NATIVE / 'oracle').exists(), 'build private profile oracle first')
    def test_original_sample_arrays(self):
        cases = [('Bes', 100, 1000, 100, 3, 100), ('Bes', 1000, 100, 31, -2, 100),
                 ('Bes', 100, 1000, 100, 99999, 100), ('Exp', 100, 1000, 100, 0, 100),
                 ('Hyp', 100, 1000, 100, 0, 100), ('Hyp', 100, 1000, 100, 2, 100),
                 ('Obl', 100, 1000, 100, 5, 100), ('Rad', 100, 1000, 100, 300, 100),
                 ('Rad', 100, 1000, 100, 3000, 100),
                 ('Sph', 100, 1000, 100, 1, 100), ('Tra', 100, 1000, 100, 0, 100)]
        for s2 in (1000, 20000):
            shape = le_cleach_profile(100, s2, 100, 1)
            length = round(shape['coordinates'][min(shape['mouth_index'], shape['maximum_x_index']) - 1][0], 2)
            cases.append(('Lec', 100, s2, length, 1, 100))
        cases += [('Bes', 100, 1000, length, 3, 100) for length in (79.6, 80.4, 1600, 1601)]
        cases += [('Obl', 100, 1000, 100, 0, 2000)]
        for profile, s1, s2, length, parameter, cutoff in cases:
            for angle in (4, 2, 0.5):
                for curved in (False, True):
                    if profile in ('Exp', 'Hyp') and not curved:
                        continue
                    for grid in ([0, 1] if length > 1600 else [0]):
                        translated = acoustic_profile_samples(profile, s1, s2, length, parameter=parameter,
                            cutoff_hz=cutoff, radiation_angle=angle, curved_wavefront=curved, grid_parameter=grid)
                        count = translated['count']
                        for index in sorted({0, 1, count // 2, count - 1, count}):
                            with self.subTest(profile=profile, length=length, angle=angle, curved=curved, index=index):
                                values = [LABELS.index(profile), s1, s2, length, parameter, cutoff, 34400,
                                          index, angle, curved, grid, 2]
                                result = subprocess.run([str(NATIVE/'oracle'), str(NATIVE/'image.bin'), str(NATIVE/'helpers.bin')],
                                                        input=struct.pack('<I12d', 105, *values), capture_output=True, timeout=5)
                                self.assertEqual(result.returncode, 0, result.stderr)
                                actual = struct.unpack('<10d', result.stdout)
                                expected = [translated[k][index] for k in ('forward_areas', 'areas', 'forward_lengths', 'lengths')]
                                expected += [count, translated['length'], translated['mouth_area'], translated['areas'][0]]
                                for py, native in zip(expected, actual):
                                    self.assertTrue(math.isclose(py, native, rel_tol=2e-10, abs_tol=2e-10), (py, native))

    @unittest.skipUnless((NATIVE / 'oracle').exists(), 'build private profile oracle first')
    def test_infinite_oblate_native_resizing(self):
        for s1, fc in ((100, 50), (100, 100), (100, 250), (1000, 50),
                       (10000, 10), (10000, 25), (30000, 5)):
            for parameter in (0, 5):
                for grid in (0, 1):
                    translated = acoustic_profile_samples('Obl', s1, 50000, 100,
                        parameter=parameter, cutoff_hz=fc, radiation_angle=0, grid_parameter=grid)
                    count = translated['count']
                    for index in (0, 1, count // 2, count - 1, count):
                        with self.subTest(s1=s1, fc=fc, parameter=parameter, grid=grid, index=index):
                            values = [5, s1, 50000, 100, parameter, fc, 34400, index, 0, 1, grid, 0]
                            result = subprocess.run([str(NATIVE/'oracle'), str(NATIVE/'image.bin'), str(NATIVE/'helpers.bin')],
                                input=struct.pack('<I12d', 105, *values), capture_output=True, timeout=5)
                            self.assertEqual(result.returncode, 0, result.stderr)
                            actual = struct.unpack('<10d', result.stdout)
                            expected = [translated[k][index] for k in ('forward_areas', 'areas', 'forward_lengths', 'lengths')]
                            expected += [count, translated['length'], 50000, translated['areas'][0]]
                            for py, native in zip(expected, actual):
                                self.assertTrue(math.isclose(py, native, rel_tol=2e-10, abs_tol=2e-10), (py, native))

    @unittest.skipUnless((NATIVE / 'oracle').exists(), 'build private profile oracle first')
    def test_segment_material_arrays(self):
        from hornresp_profile_losses import segment_material_propagation

        for resistivities in ((0, 100, 1000, 10000, 20000, 100000, 200000),
                               (0, 0, 0, 0, 0, 0, 0), (1, 10, 50, 500, 5000, 50000, 1000000)):
            for frequency in (10, 100, 1000, 10000):
                waves, impedances = segment_material_propagation(frequency, resistivities)
                for index in range(1, 8):
                    with self.subTest(resistivities=resistivities, frequency=frequency, index=index):
                        values = [frequency, 34400, .001205, 1.205, *resistivities, index]
                        result = subprocess.run([str(NATIVE/'oracle'), str(NATIVE/'image.bin'), str(NATIVE/'helpers.bin')],
                            input=struct.pack('<I12d', 106, *values), capture_output=True, timeout=5)
                        self.assertEqual(result.returncode, 0, result.stderr)
                        actual = struct.unpack('<10d', result.stdout)
                        wave, impedance = waves[index - 1], impedances[index - 1]
                        for py, native in zip((wave.real, wave.imag, impedance.real, impedance.imag), actual):
                            self.assertTrue(math.isclose(py, native, rel_tol=2e-9, abs_tol=2e-10), (py, native))


    @unittest.skipUnless((NATIVE / 'oracle').exists(), 'build private profile oracle first')
    def test_partial_filling_geometry(self):
        from hornresp_profile_losses import partial_filling_geometry

        for kind, profile in enumerate(('Con', 'Exp', 'Par')):
            for s1, s2, length in ((100, 1000, 100), (1000, 100, 50), (100, 100, 200)):
                for tal in (-100, -80, -30, 0, 30, 80, 100):
                    with self.subTest(profile=profile, geometry=(s1, s2, length), tal=tal):
                        values = [kind, s1, s2, length, tal] + [0] * 7
                        result = subprocess.run([str(NATIVE/'oracle'), str(NATIVE/'image.bin'), str(NATIVE/'helpers.bin')],
                            input=struct.pack('<I12d', 107, *values), capture_output=True, timeout=5)
                        self.assertEqual(result.returncode, 0, result.stderr)
                        expected = partial_filling_geometry(profile, s1, s2, length, tal)
                        for py, native in zip(expected, struct.unpack('<10d', result.stdout)):
                            self.assertTrue(math.isclose(py, native, rel_tol=2e-11, abs_tol=2e-11), (py, native))

    @unittest.skipUnless((NATIVE / 'oracle').exists(), 'build private profile oracle first')
    def test_material_preparation_cancellation_inputs(self):
        from hornresp_losses import propagation_values

        # These ulps are amplified by the retained lossy Par subtraction cases.
        for frequency in (200, 800):
            packet = [frequency, 34400, .001205, 1.205, 10000, 1] + [0] * 6
            result = subprocess.run([str(NATIVE/'oracle'), str(NATIVE/'image.bin'), str(NATIVE/'helpers.bin')],
                input=struct.pack('<I12d', 23, *packet), capture_output=True, timeout=5)
            self.assertEqual(result.returncode, 0, result.stderr)
            wave, impedance = propagation_values(frequency, 34400, .001205, 1.205, 10000, True)
            self.assertEqual((wave.real, wave.imag, impedance.real, impedance.imag),
                             struct.unpack('<10d', result.stdout)[:4])

    @unittest.skipUnless((NATIVE / 'oracle').exists(), 'build private profile oracle first')
    def test_joined_partial_material_propagation(self):
        from hornresp_profile_losses import material_segment_matrices
        from hornresp_segments import transform_impedance, propagate_pair

        for kind, profile in enumerate(('Con', 'Exp', 'Par')):
            for s1, s2, length in ((100, 1000, 100), (1000, 100, 50),
                                   (100, 100, 200), (100, 101, 100)):
                for tal in (-80, -30, 0, 30, 80):
                    for frequency in (40, 200, 800):
                        for resistivity in (500, 10000):
                            with self.subTest(profile=profile, geometry=(s1, s2, length),
                                              tal=tal, frequency=frequency, Fr=resistivity):
                                values = [kind, s1, s2, length, tal, frequency, resistivity,
                                          .2, -.03, .7, -.1, .4]
                                result = subprocess.run([str(NATIVE/'oracle'), str(NATIVE/'image.bin'), str(NATIVE/'helpers.bin')],
                                    input=struct.pack('<I12d', 108, *values), capture_output=True, timeout=5)
                                reverse, forward = material_segment_matrices(profile, s1, s2, length,
                                    frequency, resistivity, native_tal=tal)
                                if (profile, s1, s2, length, tal, frequency, resistivity) == (
                                        'Par', 100, 1000, 100, -30, 800, 10000):
                                    self.assertEqual(result.returncode, 93, result.stderr)
                                    with self.assertRaises(ZeroDivisionError):
                                        transform_impedance(reverse, complex(.2, -.03))
                                    continue
                                self.assertEqual(result.returncode, 0, result.stderr)
                                load = transform_impedance(reverse, complex(.2, -.03))
                                flow, pressure = propagate_pair(forward, complex(.7, -.1), .4)
                                expected = (load.real, load.imag, flow.real, flow.imag, pressure.real, pressure.imag)
                                for py, native in zip(expected, struct.unpack('<10d', result.stdout)):
                                    self.assertTrue(math.isclose(py, native, rel_tol=2e-8, abs_tol=2e-10), (py, native))

    def test_material_boundaries(self):
        from hornresp_profile_losses import material_segment_matrices, partial_filling_geometry
        from hornresp_segments import conical_transfer

        baseline = conical_transfer(100, 1000, 100, 2 * math.pi * 100 / 34400, .001205 * 34400)
        for tal, resistivity in ((-100, 10000), (100, 10000), (-50, 0), (0, 0), (50, 0)):
            self.assertEqual(material_segment_matrices('Con', 100, 1000, 100, 100,
                             resistivity, native_tal=tal), (baseline, baseline))
            if (NATIVE / 'oracle').exists():
                from hornresp_segments import propagate_pair, transform_impedance

                values = [0, 100, 1000, 100, tal, 100, resistivity, .2, -.03, .7, -.1, .4]
                result = subprocess.run([str(NATIVE/'oracle'), str(NATIVE/'image.bin'), str(NATIVE/'helpers.bin')],
                    input=struct.pack('<I12d', 108, *values), capture_output=True, timeout=5)
                self.assertEqual(result.returncode, 0, result.stderr)
                load = transform_impedance(baseline, .2-.03j)
                flow, pressure = propagate_pair(baseline, .7-.1j, .4)
                expected = (load.real, load.imag, flow.real, flow.imag, pressure.real, pressure.imag)
                for py, original in zip(expected, struct.unpack('<10d', result.stdout)):
                    self.assertTrue(math.isclose(py, original, rel_tol=2e-11, abs_tol=2e-11), (py, original))
        for value in (float('nan'), float('inf'), -101, 101):
            with self.assertRaises(ValueError):
                partial_filling_geometry('Con', 100, 1000, 100, value)
        with self.assertRaises(ValueError):
            material_segment_matrices('Hyp', 100, 1000, 100, 100, 10000)

    @unittest.skipUnless((NATIVE / 'oracle').exists(), 'build private profile oracle first')
    def test_joined_original_sampler_load_and_forward(self):
        from hornresp_topologies import sampled_horn_response

        cases = [('Bes', 100, 1000, 100, 3, 100), ('Exp', 100, 1000, 100, 0, 100),
                 ('Hyp', 100, 1000, 100, .5, 100), ('Hyp', 100, 1000, 100, 2, 100),
                 ('Obl', 100, 1000, 100, 5, 100), ('Rad', 100, 1000, 100, 300, 100),
                 ('Rad', 100, 1000, 100, 3000, 100), ('Sph', 100, 1000, 100, 1, 100),
                 ('Tra', 100, 1000, 100, 0, 100)]
        for s2 in (1000, 20000):
            shape = le_cleach_profile(100, s2, 100, 1)
            length = round(shape['coordinates'][min(shape['mouth_index'], shape['maximum_x_index']) - 1][0], 2)
            cases.append(('Lec', 100, s2, length, 1, 100))
        for profile, s1, s2, length, parameter, cutoff in cases:
            for angle in (4, 2, .5):
                for curved in ((True,) if profile in ('Exp', 'Hyp') else (False, True)):
                    for frequency in (25, 200, 1500):
                        with self.subTest(profile=profile, S2=s2, angle=angle,
                                          curved=curved, frequency=frequency):
                            values = [LABELS.index(profile), s1, s2, length, parameter,
                                      cutoff, 34400, frequency, angle, curved, 0, 0]
                            native = subprocess.run([str(NATIVE/'oracle'), str(NATIVE/'image.bin'), str(NATIVE/'helpers.bin')],
                                input=struct.pack('<I12d', 109, *values), capture_output=True, timeout=5)
                            self.assertEqual(native.returncode, 0, native.stderr)
                            sampled = acoustic_profile_samples(profile, s1, s2, length,
                                parameter=parameter, cutoff_hz=cutoff, radiation_angle=angle,
                                curved_wavefront=curved)
                            response = sampled_horn_response(sampled['areas'], sampled['lengths'][1:],
                                sampled['forward_areas'], sampled['forward_lengths'][1:], frequency, s1)
                            z = response.throat_impedance
                            q = response.volume_velocity_ratios[-1]
                            p = response.pressure_per_throat_volume_velocity[-1]
                            expected = (z.real, z.imag, q.real, q.imag, p.real, p.imag,
                                        sampled['count'], sampled['mouth_area'], sampled['length'], length)
                            for py, original in zip(expected, struct.unpack('<10d', native.stdout)):
                                self.assertTrue(math.isclose(py, original, rel_tol=2e-9, abs_tol=2e-9), (py, original))
        for s1, cutoff, parameter in ((100, 100, 0), (10000, 10, 5)):
            for frequency in (25, 200, 1500):
                with self.subTest(infinite_oblate=s1, cutoff=cutoff, frequency=frequency):
                    values = [5, s1, 50000, 100, parameter, cutoff, 34400, frequency, 0, 1, 1, 0]
                    native = subprocess.run([str(NATIVE/'oracle'), str(NATIVE/'image.bin'), str(NATIVE/'helpers.bin')],
                        input=struct.pack('<I12d', 109, *values), capture_output=True, timeout=5)
                    self.assertEqual(native.returncode, 0, native.stderr)
                    sampled = acoustic_profile_samples('Obl', s1, 50000, 100,
                        parameter=parameter, cutoff_hz=cutoff, radiation_angle=0, grid_parameter=1)
                    response = sampled_horn_response(sampled['areas'], sampled['lengths'][1:],
                        sampled['forward_areas'], sampled['forward_lengths'][1:], frequency, s1)
                    z, q, p = (response.throat_impedance, response.volume_velocity_ratios[-1],
                               response.pressure_per_throat_volume_velocity[-1])
                    expected = (z.real, z.imag, q.real, q.imag, p.real, p.imag,
                                sampled['count'], 50000, sampled['length'], 100)
                    for py, original in zip(expected, struct.unpack('<10d', native.stdout)):
                        self.assertTrue(math.isclose(py, original, rel_tol=2e-9, abs_tol=2e-9), (py, original))

    @unittest.skipUnless((NATIVE / 'oracle').exists(), 'build private profile oracle first')
    def test_normal_entered_tal_binding(self):
        from hornresp_profile_losses import (normal_filled_segment_transfer,
                                             partial_filling_geometry, tal_percent_to_native)
        from hornresp_radiation import piston_radiation_impedance
        from hornresp_segments import transform_impedance, propagate_pair

        cases = [('Con', 100, 1000, 100, p, 100, 10000) for p in (-40, 0, 40, -100, 100)]
        cases += [('Exp', 500, 1000, 70, p, 250, 5000) for p in (-30, 0, 30, 100)]
        cases += [('Con', 1000, 100, 60, p, 75, 2000) for p in (-25, 25)]
        cases += [('Con', 100, 1000, 100, 40, 100, 0)]
        for profile, s1, s2, length, entered, frequency, resistivity in cases:
            with self.subTest(profile=profile, geometry=(s1, s2, length), entered=entered, Fr=resistivity):
                packet = [int(profile == 'Exp'), s1, s2, length, entered, frequency, resistivity] + [0]*5
                result = subprocess.run([str(NATIVE/'oracle'), str(NATIVE/'image.bin'), str(NATIVE/'helpers.bin')],
                    input=struct.pack('<I12d', 110, *packet), capture_output=True, timeout=5)
                self.assertEqual(result.returncode, 0, result.stderr)
                stored = tal_percent_to_native(entered)
                boundary, first_length, second_length, _ = partial_filling_geometry(profile, s1, s2, length, stored)
                matrix = normal_filled_segment_transfer(profile, s1, s2, length, frequency,
                                                       resistivity, tal_percent=entered)
                k = 2 * math.pi * frequency / 34400
                terminal = piston_radiation_impedance(s2, 2, k, 34400, .001205)
                load = transform_impedance(matrix, terminal)
                flow, pressure = propagate_pair(matrix, 1, load)
                expected = (stored, boundary, first_length, second_length,
                            load.real, load.imag, flow.real, flow.imag, pressure.real, pressure.imag)
                for py, native in zip(expected, struct.unpack('<10d', result.stdout)):
                    self.assertTrue(math.isclose(py, native, rel_tol=3e-11, abs_tol=2e-13), (py, native))
                self.assertTrue(abs(pressure/flow-terminal) < 2e-10)

    def test_normal_filling_physical_placement(self):
        from hornresp_profile_losses import normal_filled_segment_transfer, tal_percent_to_native
        from hornresp_losses import propagation_values
        from hornresp_segments import conical_transfer

        self.assertEqual([tal_percent_to_native(p) for p in (-100, -40, 0, 40, 100)],
                         [0, -60, 100, 60, 0])
        for entered in (-40, 40):
            filled = 40.0
            boundary_x = filled if entered < 0 else 100-filled
            boundary = math.pi*(math.sqrt(100/math.pi)
                       +(math.sqrt(1000/math.pi)-math.sqrt(100/math.pi))*boundary_x/100)**2
            air = (2*math.pi*100/34400, .001205*34400)
            material = propagation_values(100, 34400, .001205, 1.205, 10000, True)
            (a,b),(c,d) = conical_transfer(100, boundary, boundary_x, *(material if entered<0 else air))
            (e,f),(g,h) = conical_transfer(boundary, 1000, 100-boundary_x, *(air if entered<0 else material))
            expected = ((a*e+b*g, a*f+b*h), (c*e+d*g, c*f+d*h))
            actual = normal_filled_segment_transfer('Con', 100, 1000, 100, 100, 10000, tal_percent=entered)
            for py, physical in zip(sum(actual, ()), sum(expected, ())):
                self.assertTrue(abs(py-physical) < 2e-11)
        for value in (-101, 101, 20.5, float('nan'), float('inf')):
            with self.assertRaises(ValueError):
                tal_percent_to_native(value)
        for profile in ('Hyp', 'Bes'):
            with self.assertRaises(ValueError):
                normal_filled_segment_transfer(profile, 100, 1000, 100, 100, 10000)

    @unittest.skipUnless((NATIVE / 'oracle').exists(), 'build private profile oracle first')
    def test_normal_parabolic_entered_tal_binding(self):
        from hornresp_profile_losses import normal_filled_segment_transfer
        from hornresp_radiation import piston_radiation_impedance
        from hornresp_segments import transform_impedance, propagate_pair

        cases = [(100, 1000, 100, p, 200, 10000) for p in (-100, -70, 0, 20, 100)]
        cases += [(100, 1000, 100, 20, 800, 10000), (1000, 100, 50, 70, 800, 10000),
                  (100, 1000, 100, 40, 100, 0), (200, 200, 50, -30, 150, 5000),
                  (200, 200, 50, 30, 150, 5000)]
        cases += [(100, 101, 100, p, 250, 5000) for p in (-30, 30)]
        cases += [(100, math.pi * (math.sqrt(100 / math.pi) + 100 * slope)**2,
                   100, 100, 250, 5000) for slope in (.006999, .007001)]
        for s1, s2, length, tal, frequency, resistivity in cases:
            with self.subTest(case=(s1, s2, length, tal, frequency, resistivity)):
                packet = [2, s1, s2, length, tal, frequency, resistivity] + [0] * 5
                result = subprocess.run([str(NATIVE/'oracle'), str(NATIVE/'image.bin'), str(NATIVE/'helpers.bin')],
                    input=struct.pack('<I12d', 110, *packet), capture_output=True, timeout=5)
                self.assertEqual(result.returncode, 0, result.stderr)
                matrix = normal_filled_segment_transfer('Par', s1, s2, length, frequency,
                                                       resistivity, tal_percent=tal)
                terminal = piston_radiation_impedance(s2, 2, 2 * math.pi * frequency / 34400,
                                                     34400, .001205)
                load = transform_impedance(matrix, terminal)
                flow, pressure = propagate_pair(matrix, 1, load)
                expected = (load.real, load.imag, flow.real, flow.imag, pressure.real, pressure.imag)
                for py, native in zip(expected, struct.unpack('<10d', result.stdout)[4:]):
                    self.assertTrue(math.isclose(py, native, rel_tol=3e-11, abs_tol=2e-13), (py, native))
