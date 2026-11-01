"""Differential checks against original x86 arithmetic, with numeric VB6 stubs.

Build first: python3 tools/build_native_oracle.py
"""

import cmath
import math
from pathlib import Path
import struct
import subprocess
import unittest

from hornresp_math import complex_cos, complex_sin, real_cosh, real_sinh, complex_sqrt, complex_divide
from hornresp_math import complex_magnitude, complex_log, complex_real_power, real_log10
from hornresp_math import inverse_sine, inverse_cosine
from hornresp_math import complex_phase
from hornresp_segments import cylindrical_transfer, exponential_transfer, conical_transfer, parabolic_transfer
from hornresp_segments import lossless_exponential_transfer, lossless_parabolic_transfer
from hornresp_segments import lossless_power_law_transfer
from hornresp_special import complex_bessel, recurrence_log_estimate, recurrence_start_order
from hornresp_special import recurrence_start_for_order, real_bessel_j1, scaled_struve_h1
from hornresp_special import real_bessel_j0, real_bessel_y0, real_bessel_y1
from hornresp_special import real_gamma
from hornresp_special import real_bessel_sequence
from hornresp_segments import transform_impedance, propagate_pair
from hornresp_losses import propagation_values
from hornresp_geometry import degrees_to_radians, rotation_matrix, apply_matrix
from hornresp_filters import biquad_response
from hornresp_filters import linkwitz_circuit_response
from hornresp_filters import equalizer_response
from hornresp_filters import linkwitz_components
from hornresp_filters import biquad_coefficients
from hornresp_filters import active_filter_response, ACTIVE_FILTER_POLYNOMIALS
from hornresp_filters import passive_filter_response
from hornresp_filters import le_cleach_filter_response
from hornresp_phase import group_delay
from hornresp_directivity import cosine_directivity, piston_directivity
from hornresp_radiation import piston_radiation_impedance
from hornresp_radiation import infinite_conical_impedance, infinite_exponential_impedance
from hornresp_radiation import infinite_parabolic_impedance
from hornresp_radiation import infinite_power_law_impedance

ROOT = Path(__file__).resolve().parents[1]
ORACLE = ROOT / 'analysis/native-oracle'


def native(operation, *values):
    payload = struct.pack('<I12d', operation, *values, *([0] * (12 - len(values))))
    result = subprocess.run([str(ORACLE / 'oracle'), str(ORACLE / 'image.bin'),
                             str(ORACLE / 'helpers.bin')], input=payload,
                            capture_output=True, timeout=5, check=True)
    if len(result.stdout) != 80:
        raise AssertionError(f'Invalid native response: {len(result.stdout)} bytes')
    return struct.unpack('<10d', result.stdout)


@unittest.skipUnless((ORACLE / 'oracle').exists(), 'Build the isolated native oracle first')
class NativeOracleTests(unittest.TestCase):
    def assert_close(self, actual, expected):
        self.assertTrue(cmath.isclose(actual, expected, rel_tol=2e-12, abs_tol=2e-14),
                        f'{actual!r} != {expected!r}')

    def test_complex_phase(self):
        for real in (-10, -1, -0.0, 0.0, 1, 10):
            for imaginary in (-2, -1e-12, -0.0, 0.0, 1e-12, 2):
                with self.subTest(real=real, imaginary=imaginary):
                    z = complex(real, imaginary)
                    self.assert_close(native(52, real, imaginary)[0], complex_phase(z))
                    expected = math.pi if real < 0 and imaginary == 0 else cmath.phase(z)
                    if real == 0 and imaginary == 0:
                        expected = 0
                    self.assert_close(complex_phase(z), expected)

    def test_real_gamma(self):
        samples = (-10, -5.5, -2.2, -2, -1.5, -1, -0.75, -0.5, -0.01,
                   0, 0.01, 0.5, 0.99, 1, 1.01, 1.5, 2, 2.2, 3, 7, 13, 20.5, 50, 100)
        for x in samples:
            with self.subTest(x=x):
                self.assert_close(native(53, x)[0], real_gamma(x))
        for x in (0.5, 1.5, 2.2, 7, 20.5):
            self.assert_close(real_gamma(x), math.gamma(x))
        self.assertEqual(real_gamma(0), 1e300)
        self.assertEqual(real_gamma(-2), 1e300)

    def test_real_bessel_sequence(self):
        cases = [(order, x) for order in (0, 0.3, 0.5, 1, 2.5, 5, 12.3, 30.5)
                 for x in (0, 0.1, 1, 11, 12, 12.001, 34.9, 35, 49.9, 50, 100)]
        cases += [(0.3, x) for boundary in (1e-100, 12, 35, 50)
                  for x in (math.nextafter(boundary, 0), boundary, math.nextafter(boundary, math.inf))]
        cases += [(2.5, x) for x in (math.nextafter(2 / 0.9, 0), 2 / 0.9, math.nextafter(2 / 0.9, math.inf))]
        cases += [(50.5, 1e-8), (30.5, 1e-30), (0, -1), (0.3, -10)]
        for order, x in cases:
            with self.subTest(order=order, x=x):
                middle = math.floor(order / 2)
                actual = native(54, order, x, middle)
                j_values, y_values = real_bessel_sequence(order, x)
                slots = (0, 1, math.floor(order), middle)
                expected = [j_values[n] for n in slots] + [y_values[n] for n in slots]
                for value, reference in zip(actual, expected):
                    if order == 0.3 and x == math.nextafter(12, 0):
                        # Native x87 double-rounding of x*x; see bessel-sequence-rounding.json.
                        self.assertTrue(cmath.isclose(value, reference, rel_tol=1e-11, abs_tol=2e-14))
                    else:
                        self.assert_close(value, reference)
        for x in (0.1, 1, 20, 100):
            j_values, y_values = real_bessel_sequence(0.5, x)
            scale = math.sqrt(2 / (math.pi * x))
            self.assert_close(j_values[0], scale * math.sin(x))
            self.assert_close(y_values[0], -scale * math.cos(x))

    def test_infinite_horn_impedances(self):
        for operation, formula in ((39, infinite_conical_impedance),
                                   (40, infinite_exponential_impedance)):
            for throat, mouth, length in ((100, 400, 50), (800, 200, 100), (100, 100, 20)):
                cutoff = abs(math.log(mouth / throat) / (2 * length))
                samples = (1e-5, 0.001, 0.1, 1, 10)
                if cutoff:
                    samples += (cutoff * 0.999, cutoff * 1.001)
                for k in samples:
                    with self.subTest(operation=operation, throat=throat, mouth=mouth, k=k):
                        args = (throat, mouth, length, k, 34400, 0.001205)
                        expected = formula(*args)
                        actual = native(operation, *args)
                        self.assert_close(actual[0], expected.real)
                        self.assert_close(actual[1], expected.imag)
            self.assert_close(formula(100, 100, 20, 1, 34400, 0.001205), 34400 * 0.001205 / 100)
        self.assert_close(infinite_conical_impedance(100, 400, 50, 0, 34400, 0.001205), 0)
        with self.assertRaises(ZeroDivisionError):
            infinite_exponential_impedance(100, 400, 50, 0, 34400, 0.001205)

    def test_lossless_transfer(self):
        for throat, mouth, length in ((100, 400, 50), (800, 200, 100), (100, 100, 20)):
            cutoff = abs(math.log(mouth / throat) / (2 * length))
            samples = (0.001, 0.1, 1)
            if cutoff:
                samples += (cutoff * 0.999, cutoff, cutoff * 1.001)
            for operation in (41, 42, 43):
                for k in samples:
                    with self.subTest(operation=operation, throat=throat, mouth=mouth, k=k):
                        actual = native(operation, throat, mouth, length, k, 34400, 0.001205)
                        if operation == 41:
                            matrix = cylindrical_transfer(throat, length, k, 34400 * 0.001205)
                        else:
                            formula = conical_transfer if operation == 42 else lossless_exponential_transfer
                            matrix = formula(throat, mouth, length, k, 34400 * 0.001205)
                        (a, b), (c, d) = matrix
                        for value, expected in zip(actual, (a.real, b.imag, c.imag, d.real)):
                            self.assert_close(value, expected)
                        self.assert_close(a * d - b * c, 1)

    def test_lossless_parabolic_transfer_and_loads(self):
        for throat, mouth, length in ((100, 400, 50), (800, 200, 100), (100, 100.1, 100), (100, 100, 20)):
            for k in (0.001, 0.1, 1):
                with self.subTest(throat=throat, mouth=mouth, k=k):
                    args = (throat, mouth, length, k, 34400, 0.001205)
                    actual = native(48, *args)
                    (a, b), (c, d) = lossless_parabolic_transfer(throat, mouth, length, k, 34400 * 0.001205)
                    for value, expected in zip(actual, (a.real, b.imag, c.imag, d.real)):
                        self.assert_close(value, expected)
                    for operation, formula in ((49, conical_transfer), (50, lossless_exponential_transfer), (51, lossless_parabolic_transfer)):
                        matrix = formula(throat, mouth, length, k, 34400 * 0.001205)
                        for load in (0j, 0.1j, 0.2 + 0.3j):
                            actual = native(operation, *args, load.real, load.imag)
                            expected = transform_impedance(matrix, load)
                            self.assert_close(actual[0], expected.real)
                            self.assert_close(actual[1], expected.imag)

    def test_real_bessel_j1(self):
        samples = (0, 1e-8, 0.1, 1, 3.8317059702075125, 5,
                   math.nextafter(8, 0), 8, math.nextafter(8, math.inf),
                   10, 20, 100, 1000)
        for x in samples:
            for value in (x, -x):
                with self.subTest(x=value):
                    self.assert_close(native(34, value)[0], real_bessel_j1(value))
            self.assert_close(real_bessel_j1(-x), -real_bessel_j1(x))
        self.assert_close(real_bessel_j1(0), 0)
        self.assertAlmostEqual(real_bessel_j1(1e-8) / 1e-8, 0.5, places=9)

    def test_real_bessel_j0_y0_y1(self):
        for operation, formula in ((44, real_bessel_j0), (45, real_bessel_y0), (46, real_bessel_y1)):
            samples = (1e-5, 0.01, 0.1, 1, 2.404825557695773, 5,
                       math.nextafter(8, 0), 8, math.nextafter(8, math.inf), 10, 100, 1000)
            if operation == 44:
                samples += (0, -0.1, -5, -8, -100)
            for x in samples:
                with self.subTest(operation=operation, x=x):
                    self.assert_close(native(operation, x)[0], formula(x))
        self.assertAlmostEqual(real_bessel_j0(0), 1, places=7)
        self.assertAlmostEqual(1e-5 * real_bessel_y1(1e-5), -2 / math.pi, places=8)

    def test_infinite_parabolic_impedance(self):
        for throat, mouth, length in ((100, 400, 50), (100, 100, 20)):
            origin = length / (mouth / throat - 1) if mouth != throat else 1
            for argument in (0.01, 0.1, 1, 7.999, 8, 8.001, 20, 100):
                with self.subTest(throat=throat, mouth=mouth, argument=argument):
                    args = (throat, mouth, length, argument / origin, 34400, 0.001205)
                    expected = infinite_parabolic_impedance(*args)
                    actual = native(47, *args)
                    self.assert_close(actual[0], expected.real)
                    self.assert_close(actual[1], expected.imag)

    def test_infinite_power_law_impedance(self):
        for throat, mouth in ((100, 400), (400, 100)):
            for exponent in (-4, -2.6, -1, -0.5, 3, 4.6, 6):
                for k in (0.001, 0.01, 0.1, 1):
                    with self.subTest(throat=throat, mouth=mouth, exponent=exponent, k=k):
                        args = (throat, mouth, 50, exponent, k, 34400, 0.001205)
                        expected = infinite_power_law_impedance(*args)
                        actual = native(55, *args)
                        self.assert_close(actual[0], expected.real)
                        self.assert_close(actual[1], expected.imag)
        with self.assertRaises(ValueError):
            infinite_power_law_impedance(100, 400, 50, 2, 0.1, 34400, 0.001205)

    def test_lossless_power_law_transfer(self):
        for throat, mouth in ((100, 400), (400, 100)):
            for exponent in (-6, -4, -2.6, -1, 0.5, 1, 2, 3, 4.6, 6):
                for k in (0.001, 0.01, 0.1, 1):
                    with self.subTest(throat=throat, mouth=mouth, exponent=exponent, k=k):
                        args = (throat, mouth, 50, exponent, k, 34400, 0.001205)
                        (a, b), (c, d) = lossless_power_law_transfer(*args[:5], args[5] * args[6])
                        actual = native(56, *args)
                        for value, reference in zip(actual, (a, b.imag, c.imag, d)):
                            self.assert_close(value, reference)
                        self.assert_close(a * d - b * c, 1)
        with self.assertRaises(ValueError):
            lossless_power_law_transfer(100, 400, 50, -0.5, 0.1, 41.452)

    def test_power_law_wrappers(self):
        for throat, mouth in ((100, 400), (400, 100)):
            for exponent in (-4, -2.6, -1, 0.5, 1, 2, 4.6):
                args = (throat, mouth, 50, exponent, 0.1, 34400, 0.001205)
                matrix = lossless_power_law_transfer(*args[:5], args[5] * args[6])
                for load in (0j, 0.1j, 0.3 + 0.1j, 2 - 0.5j):
                    with self.subTest(throat=throat, exponent=exponent, load=load):
                        actual = native(57, *args, load.real, load.imag)
                        self.assert_close(complex(*actual[:2]), transform_impedance(matrix, load))
                first, second = 0.3 + 0.1j, 2 - 0.5j
                actual = native(58, *args, first.real, first.imag, second.real, second.imag)
                expected = propagate_pair(matrix, first, second)
                self.assert_close(complex(*actual[:2]), expected[0])
                self.assert_close(complex(*actual[2:4]), expected[1])
        for throat, mouth in ((100, 400), (400, 100)):
            power_law = lossless_power_law_transfer(throat, mouth, 50, 2, 0.1, 41.452)
            cone = conical_transfer(throat, mouth, 50, 0.1, 41.452)
            for row, reference in zip(power_law, cone):
                for value, expected in zip(row, reference):
                    # Distinct Bessel and trigonometric approximations, not native parity.
                    self.assertTrue(cmath.isclose(value, expected, rel_tol=1e-11, abs_tol=1e-12))

    def test_linkwitz_circuit_response(self):
        components = [((47e-9, 47e-9, 47e-9), (10000, 20000, 10000)),
                      ((100e-9, 47e-9, 22e-9), (10000, 22000, 47000)),
                      ((47e-9, 100e-9, 220e-9), (47000, 10000, 10000)),
                      ((0.5, 2, 8), (1, 2, 0.25))]
        for capacitors, resistors in components:
            samples = [0, 1, 20, 100, 1000, 20000, -20]
            for c, r in ((capacitors[0], resistors[0]), (capacitors[2], resistors[2])):
                crossing = 1 / (2 * math.pi * math.sqrt(c * capacitors[1] * r * r))
                samples += [math.nextafter(crossing, 0), crossing, math.nextafter(crossing, math.inf)]
            for frequency in samples:
                with self.subTest(capacitors=capacitors, resistors=resistors, frequency=frequency):
                    actual = native(59, frequency, *capacitors, *resistors)
                    expected = linkwitz_circuit_response(frequency, capacitors, resistors)
                    self.assert_close(actual[0], expected[0])
                    self.assert_close(actual[1], expected[1])
        for frequency in (0, 20, 1000, 20000):
            self.assertEqual(linkwitz_circuit_response(frequency, (47e-9,) * 3, (10000, 20000, 10000)), (1, 0))

    def test_equalizer_response(self):
        cases = [(f, mask, 0, -7 if mask & 1 else -6, 1, 0)
                 for f in (0, 1000, 100000, 240000) for mask in range(64)]
        cases += [(1000, 63, mask, -7, 0 if mask & 1 else 1, 0) for mask in range(64)]
        cases += [(1000, 63, 0, kind, level, enabled)
                  for kind in (-16, -8, -7, -6) for level in (-1, 0, 1) for enabled in (0, 1)]
        for f, mask, zero, first_kind, first_level, enabled in cases:
            bands = [(-7 if mask & (1 << n) else -6, 0 if zero & (1 << n) else 1,
                      (1 + 0.05 * (n + 1), -0.4, 0.08), (1, -0.6, 0.12)) for n in range(6)]
            bands[0] = (first_kind, first_level, *bands[0][2:])
            linkwitz = linkwitz_circuit_response(f, (100e-9, 47e-9, 22e-9), (10000, 22000, 47000)) if enabled else None
            with self.subTest(f=f, mask=mask, zero=zero, first_kind=first_kind, first_level=first_level, enabled=enabled):
                expected = equalizer_response(f, bands, linkwitz)
                actual = native(60, f, mask, zero, first_kind, first_level, enabled)
                self.assert_close(actual[0], expected[0])
                self.assert_close(actual[1], expected[1])
        with self.assertRaises(ValueError):
            equalizer_response(1000, [])

    def test_linkwitz_components(self):
        for natural, target in ((40, 20), (60.5, 25), (100, 30), (20, 50)):
            for natural_q, target_q in ((0.5, 0.75), (0.75, 0.5), (1, 1), (1.25, 0.75)):
                with self.subTest(natural=natural, target=target, natural_q=natural_q, target_q=target_q):
                    actual = native(61, natural, target, natural_q, target_q)
                    capacitors, resistors, gain, k = linkwitz_components(natural, target, natural_q, target_q)
                    for value, reference in zip(actual, (*capacitors, *resistors, gain, k)):
                        self.assert_close(value, reference)
                    self.assert_close(linkwitz_circuit_response(0, capacitors, resistors)[0], (natural / target)**2)
        with self.assertRaises(ZeroDivisionError):
            linkwitz_components(40, 40, 1, 1)

    def test_biquad_coefficients(self):
        kinds = (-1, -11, -21, -31, -2, -12, -22, -32, -3, -13, -23, -33,
                 -4, -14, -24, -34, -5, -15, -25, 35, -35, -16, 0)
        for kind in kinds:
            for frequency, shape, gain in ((0, 0.7, 0), (20, 0.5, -12), (1000, 0.7, 6),
                                            (20000, 2, 12), (120000, 1.25, -3), (240000, 0.7, 0)):
                with self.subTest(kind=kind, frequency=frequency, shape=shape, gain=gain):
                    actual = native(62, kind, frequency, shape, gain)
                    coefficients = biquad_coefficients(kind, frequency, shape, gain)
                    expected = (*coefficients[0], *coefficients[1]) if coefficients else tuple(range(101, 107))
                    for value, reference in zip(actual, expected):
                        self.assert_close(value, reference)
        self.assertIsNone(biquad_coefficients(-35, 1000, 0.7, 0))
        with self.assertRaises(ZeroDivisionError):
            biquad_coefficients(-11, 1000, 0, 6)

    def test_designed_biquad_response(self):
        for kind in (-11, -12, -13, -14, -15):
            for center in (1000, 10000, 100000):
                for gain in (-12, 0, 12):
                    coefficients = biquad_coefficients(kind, center, 0.7, gain)
                    for frequency in (center / 10, center, min(center * 10, 240000)):
                        with self.subTest(kind=kind, center=center, gain=gain, frequency=frequency):
                            actual = native(63, kind, center, 0.7, gain, frequency)
                            self.assert_close(complex(*actual[:2]), biquad_response(frequency, *coefficients))

    def test_active_filter_coefficients(self):
        for column, table in enumerate(ACTIVE_FILTER_POLYNOMIALS):
            for order, coefficients in table.items():
                self.assertEqual(native(65, order, column)[:9], coefficients + (0,) * (9 - len(coefficients)))

    def test_active_filter_response(self):
        for mode in range(1, 6):
            parameters = tuple(range(1, 9)) if mode == 1 else tuple(range(2, 17, 2)) if mode == 2 else tuple(range(1, 7)) if mode == 3 else (0.5, 0.7, math.nextafter(0.7, 1), 1.2)
            for parameter in parameters:
                for hp, lp in ((0, 0), (100, 0), (0, 1000), (100, 1000), (1000, 100)):
                    for frequency in (10, 100, 1000, 10000):
                        with self.subTest(mode=mode, parameter=parameter, hp=hp, lp=lp, frequency=frequency):
                            args = (frequency, mode, hp, lp, parameter, parameter, True)
                            actual = native(64, *args)
                            expected = active_filter_response(*args)
                            self.assert_close(actual[0], expected[0])
                            self.assert_close(actual[1], expected[1])
            for hp_parameter, lp_parameter in zip(parameters, reversed(parameters)):
                for frequency in (40, 500, 2000):
                    args = (frequency, mode, 100, 1000, hp_parameter, lp_parameter, True)
                    actual = native(64, *args)
                    expected = active_filter_response(*args)
                    self.assert_close(actual[0], expected[0])
                    self.assert_close(actual[1], expected[1])
        self.assertEqual(native(64, 100, 1, 100, 1000, 4, 4, False)[:2], (1, 0))
        self.assertEqual(active_filter_response(100, 1, 100, 1000, 4, 4, False), (1, 0))

    def test_passive_filter_ladder(self):
        base = ((2, 47, 1.5), (8, 100, .8), (1, 22, 2.2), (12, 68, .3))
        for connections in range(16):
            for enabled in range(16):
                for frequency in (10, 300, 10000):
                    branches = [('P' if connections & (1 << n) else 'S',
                                 *(values if enabled & (1 << n) else (0, 0, 0)))
                                for n, values in enumerate(base)]
                    actual = native(66, frequency, 6, 2, .1, connections, enabled, 1, 1, 1, 2.83)
                    amplitude, phase, impedance = passive_filter_response(frequency, 6+2j, branches, .1)
                    for value, expected in zip(actual, (amplitude, phase, impedance.real, impedance.imag)):
                        self.assert_close(value, expected)
        for connections in (0, 5, 10, 15):
            for scales in ((0, 1, 1), (1, 0, 1), (1, 1, 0), (1, 0, 0), (0, 1, 0), (0, 0, 1), (0, 0, 0)):
                branches = [('P' if connections & (1 << n) else 'S',
                             *(a*b for a, b in zip(values, scales)))
                            for n, values in enumerate(base)]
                for frequency in (10, 300, 10000):
                    for load in (6+0j, 3-2j):
                        actual = native(66, frequency, load.real, load.imag, 0, connections, 15, *scales, 1)
                        amplitude, phase, impedance = passive_filter_response(frequency, load, branches)
                        for value, expected in zip(actual, (amplitude, phase, impedance.real, impedance.imag)):
                            self.assert_close(value, expected)

    def test_le_cleach_passive_filter(self):
        base = (2, 47, 22, 1.5, 8, 100, 1, 22, 2.2, 12, 68, .3)
        masks = [0, 4095] + [1 << n for n in range(12)] + [4095 ^ (1 << n) for n in range(12)]
        for enabled in masks:
            components = tuple(value if enabled & (1 << n) else 0 for n, value in enumerate(base))
            for frequency in (10, 300, 10000):
                for load in (6+0j, 3-2j):
                    for source in (0, .1):
                        actual = native(67, frequency, load.real, load.imag, source, enabled, 1, 1, 1, 2.83)
                        amplitude, phase, impedance = le_cleach_filter_response(frequency, load, components, source)
                        for value, expected in zip(actual, (amplitude, phase, impedance.real, impedance.imag)):
                            self.assert_close(value, expected)

    def test_group_delay_sampling_and_phase_wrap(self):
        phases = ((10, 20), (179, -179), (-179, 179), (0, 270),
                  (0, math.nextafter(270, math.inf)), (0, math.nextafter(270, 0)),
                  (-135, 135), (135, -135), (0, 720), (0, -720), (0, 0))
        for scale in (1, 10, 100):
            for low, high in phases:
                for reference_low, reference_high in ((.1, .2), (math.radians(low), math.radians(high))):
                    sampled = []
                    values = iter(((low, reference_low), (high, reference_high)))
                    def phase_at_frequency(frequency):
                        sampled.append(frequency)
                        return next(values)
                    expected = group_delay(100, phase_at_frequency, scale)
                    actual = native(68, 100, scale, low, high, reference_low, reference_high)
                    for value, reference in zip(actual, expected):
                        self.assert_close(value, reference)
                    self.assertEqual(actual[2], sampled[1])
                    self.assertEqual(actual[3:5], tuple(sampled))
                    self.assertEqual(actual[5], 2)

    def test_scaled_struve_h1(self):
        for x in (-5, -1, 0, 1e-5, 0.1, 1, 5, 10, 15,
                  math.nextafter(20, 0), 20, math.nextafter(20, math.inf),
                  30, 49.9, 50, math.nextafter(50, math.inf), 100, 1000):
            with self.subTest(x=x):
                self.assert_close(native(37, x)[0], scaled_struve_h1(x))
        self.assertAlmostEqual(scaled_struve_h1(1e-5) / 1e-15, 2 / (3 * math.pi), places=10)

    def test_piston_radiation_impedance(self):
        with self.assertRaises(OverflowError):
            piston_radiation_impedance(0.01, 2, -1e100, 344, 1.205)
        with self.assertRaises(ZeroDivisionError):
            piston_radiation_impedance(0.01, 2, 0, 344, 1.205)
        for area, space in ((100, 2), (800, 1), (2000, 4)):
            radius = math.sqrt(2 * area / space / math.pi)
            for argument in (0.01, 0.5, 5, 9.999, 10, 10.001, 20, 50, 100):
                k = argument / (2 * radius)
                with self.subTest(area=area, space=space, argument=argument):
                    expected = piston_radiation_impedance(area, space, k, 34400, 0.001205)
                    actual = native(38, area, space, k, 34400, 0.001205)
                    self.assert_close(actual[0], expected.real)
                    self.assert_close(actual[1], expected.imag)

    def test_cosine_directivity(self):
        for angle, maximum, step in ((-1, 90, 1), (91, 90, 1), (0, 90, 0)):
            with self.assertRaises(ValueError):
                cosine_directivity(angle, maximum, step)
            with self.assertRaises(ValueError):
                piston_directivity(100, 0.01, 344, angle, maximum, step, 0)
        for maximum, step in ((90, 1), (90, 3), (180, 1), (180, 5)):
            for angle in (0, 30, 60):
                with self.subTest(maximum=maximum, step=step, angle=angle):
                    pattern, correction = cosine_directivity(angle, maximum, step)
                    actual = native(35, 0, 0, 0, 0, 0, angle, maximum, step, 0)
                    self.assert_close(actual[0], correction)
                    self.assertEqual(actual[1], 1)
                    for value, index in zip(actual[2:8], (0, 1, 30, 60, 90, maximum)):
                        self.assert_close(value, pattern[index])

    def test_piston_directivity(self):
        with self.assertRaises(ZeroDivisionError):
            piston_directivity(0, 0.01, 344, 30, 90, 1, 0)
        for frequency in (20, 1000, 10000):
            for selected in (0, 1):
                for mode in (0, 4):
                    for maximum, step in ((90, 1), (180, 3)):
                        area = (100, 800)[selected]
                        with self.subTest(frequency=frequency, selected=selected, mode=mode,
                                          maximum=maximum, step=step):
                            pattern, correction = piston_directivity(frequency, area, 34400, 30, maximum, step, mode)
                            actual = native(36, frequency, 100, 800, 34400, selected, 30, maximum, step, mode)
                            self.assert_close(actual[0], correction)
                            self.assertEqual(actual[1], 1)
                            for value, index in zip(actual[2:8], (0, 1, 30, 60, 90, maximum)):
                                self.assert_close(value, pattern[index])

    def test_biquad_response(self):
        coefficients = [((1, 0, 0), (1, 0, 0)),
                        ((0, 1, 0), (1, 0, 0)),
                        ((0.2, 0.4, 0.2), (1, -0.8, 0.3)),
                        ((1, -1.5, 0.7), (2, 0.5, -0.2)),
                        ((-0.3, 0.1, 0.8), (0.5, 0.2, 0.1))]
        for numerator, denominator in coefficients:
            for frequency in (-120000, 0, 20, 20000, 120000, 240000):
                expected = biquad_response(frequency, numerator, denominator)
                z = cmath.exp(-2j * math.pi * frequency / 480000)
                self.assert_close(expected, sum(n * z**i for i, n in enumerate(numerator)) /
                                  sum(n * z**i for i, n in enumerate(denominator)))
                for slot in (0, 2):
                    with self.subTest(frequency=frequency, numerator=numerator, denominator=denominator, slot=slot):
                        value = native(31, frequency, *numerator, *denominator, slot)
                        self.assert_close(complex(*value[:2]), expected)
        with self.assertRaises(ValueError):
            biquad_response(100, (1, 2), (1, 0, 0))
        with self.assertRaises(ZeroDivisionError):
            biquad_response(100, (1, 0, 0), (0, 0, 0))

    def test_inverse_trigonometry_native_branches(self):
        for x in (-0.9999, -0.9, -0.5, -0.1, 0, 0.1, 0.5, 0.9, 0.9999, 1, 1.1, 2):
            with self.subTest(function='inverse_sine', x=x):
                value = inverse_sine(x)
                self.assert_close(native(32, x)[0], value)
                self.assert_close(value, math.asin(x) if x < 1 else math.pi / 2)
        for x in (-1, -0.9999, -0.9, -0.5, -0.1, 0, 0.1, 0.5, 0.9, 0.9999, 1):
            with self.subTest(function='inverse_cosine', x=x):
                value = inverse_cosine(x)
                self.assert_close(native(33, x)[0], value)
                self.assert_close(value, math.acos(x) - math.pi if x < 0 else math.acos(x))
        with self.assertRaises(ZeroDivisionError):
            inverse_sine(-1)
        with self.assertRaises(ValueError):
            inverse_cosine(2)

    def test_complex_trigonometry(self):
        for real in (-3.0, 0.0, 0.1, 2.0):
            for imag in (-10.0, -0.1, 0.0, 0.1, 10.0):
                for operation, function in ((0, complex_cos), (1, complex_sin)):
                    with self.subTest(operation=operation, real=real, imag=imag):
                        result = native(operation, real, imag)
                        self.assert_close(complex(result[0], result[1]), function(complex(real, imag)))

    def test_hyperbolic(self):
        for x in (-100.0, -3.0, -1e-8, 0.0, 1e-8, 3.0, 100.0):
            for operation, function in ((2, real_cosh), (3, real_sinh)):
                with self.subTest(operation=operation, x=x):
                    self.assert_close(native(operation, x)[0], function(x))

    def test_real_log10(self):
        for x in (1e-200, 0.01, 0.999999, 1.0, 1.000001, 10.0, 1e200):
            with self.subTest(x=x):
                self.assert_close(native(24, x)[0], real_log10(x))
                self.assert_close(real_log10(x), math.log10(x))

    def test_geometry_degrees_to_radians(self):
        for degrees in (-1e6, -720, -90, -0.001, 0, 0.001, 45, 90, 360, 1e6):
            with self.subTest(degrees=degrees):
                self.assert_close(native(27, degrees)[0], degrees_to_radians(degrees))

    def test_geometry_rotation_matrix(self):
        for first, second in ((0, 0), (90, 0), (0, 90), (-90, 180), (23.5, -71.25), (720, -360)):
            matrix = rotation_matrix(first, second)
            for row in range(4):
                with self.subTest(first=first, second=second, row=row):
                    for actual, expected in zip(native(29, first, second, row)[:4], matrix[row]):
                        self.assert_close(actual, expected)
            for i in range(3):
                for j in range(3):
                    self.assert_close(sum(matrix[i][k] * matrix[j][k] for k in range(3)), float(i == j))
            self.assertEqual(apply_matrix((0, 0, 0, 1), matrix), (0, 0, 0, 1))

    def test_geometry_matrix_application(self):
        for vector in ((1, 2, 3, 1), (-2, 0.25, 7, 0), (0, 0, 0, 0)):
            for coefficients in ((2, 3, -4, 5), (0.125, -2, 7.5, -0.25)):
                for row in range(4):
                    matrix = [[float(i == j) for j in range(4)] for i in range(4)]
                    matrix[row] = coefficients
                    actual = native(28, *vector, *coefficients, row)
                    for value, expected in zip(actual[:4], apply_matrix(vector, matrix)):
                        self.assert_close(value, expected)
        with self.assertRaises(ValueError):
            apply_matrix((1, 2, 3), rotation_matrix(0, 0))

    def test_recurrence_log_estimate_and_order_mutation(self):
        for order in (-5.0, 0.0, 0.5, 1.0, 10.0, 100.0):
            for x in (0.001, 1.0, 20.0, 1000.0):
                with self.subTest(order=order, x=x):
                    actual = native(25, order, x)
                    value, adjusted = recurrence_log_estimate(order, x)
                    self.assert_close(actual[0], value)
                    self.assertEqual(actual[1], adjusted)
                    self.assertEqual(adjusted, 1.0 if order <= 0 else order)

    def test_recurrence_start_for_order(self):
        branches = set()
        for x in (-20.0, -0.1, 0.5, 2.0, 12.0, 50.0):
            for order in (-3.0, 0.0, 1.0, 10.0, 100.0):
                for target in (8.0, 16.0):
                    with self.subTest(x=x, order=order, target=target):
                        estimate, _ = recurrence_log_estimate(order, abs(x))
                        branches.add(estimate <= target / 2)
                        self.assertEqual(native(30, x, order, target)[:2],
                                         recurrence_start_for_order(x, order, target))
        self.assertEqual(branches, {False, True})

    def test_recurrence_start_order(self):
        for x in (-100.0, -0.01, 0.01, 0.5, 1.0, 10.0, 100.0, 1000.0):
            for target in (3.0, 8.0, 15.0):
                with self.subTest(x=x, target=target):
                    self.assertEqual(native(26, x, target)[0], recurrence_start_order(x, target))

    def test_cylindrical_coefficients(self):
        for area in (0.01, 2.0):
            for length in (0.0, 0.2, 1.0):
                for wave in (0j, 1.7 + 0j, 1.7 + 0.2j, 1.7 - 0.2j):
                    for impedance in (400 + 0j, -400 + 12j):
                        with self.subTest(area=area, length=length, wave=wave, impedance=impedance):
                            result = native(4, area, length, wave.real, wave.imag, impedance.real, impedance.imag)
                            actual = [complex(result[i], result[i + 1]) for i in range(0, 8, 2)]
                            expected = cylindrical_transfer(area, length, wave, impedance)
                            for x, y in zip(actual, (*expected[0], *expected[1])):
                                self.assert_close(x, y)

    def test_complex_arithmetic_and_denominator_mutation(self):
        for numerator in (0j, 2 + 3j, -4 + 2j):
            for denominator in (3 + 4j, 0 + 2j, 2 + 0j, 0j):
                args = (numerator.real, numerator.imag, denominator.real, denominator.imag)
                real = native(5, *args)[0]
                imag = native(6, *args)[0]
                self.assert_close(complex(real, imag), numerator * denominator)
                adjusted = complex(denominator.real or 1e-99, denominator.imag or 1e-99)
                quotient, returned_denominator = complex_divide(numerator, denominator)
                self.assertEqual(returned_denominator, adjusted)
                for operation, component in ((7, 'real'), (8, 'imag')):
                    result = native(operation, *args)
                    self.assert_close(result[0], getattr(quotient, component))
                    self.assertEqual(complex(result[8], result[9]), adjusted)

    def test_square_root_native_branch(self):
        for z in (0j, 4 + 0j, -4 + 0j, 3 + 4j, 3 - 4j, -4 + 0.1j, -4 - 0.1j):
            with self.subTest(z=z):
                result = native(10, z.real, z.imag)
                self.assert_close(complex(result[0], result[1]), complex_sqrt(z))
        self.assertEqual(complex_sqrt(-4 + 0j), 0j)
        self.assertNotEqual(complex_sqrt(-4 + 0j), cmath.sqrt(-4 + 0j))

    def test_exponential_coefficients(self):
        for throat, mouth in ((0.01, 0.01), (0.01, 0.1), (0.1, 0.01), (0.01, 0.010001)):
            for length in (0.2, 1.0):
                for wave in (0.1 + 0.2j, 2 + 0.1j, 2 - 0.1j, 20 + 0j):
                    with self.subTest(throat=throat, mouth=mouth, length=length, wave=wave):
                        result = native(9, throat, mouth, length, wave.real, wave.imag, 400, 2)
                        actual = [complex(result[i], result[i + 1]) for i in range(0, 8, 2)]
                        expected = exponential_transfer(throat, mouth, length, wave, 400 + 2j)
                        for x, y in zip(actual, (*expected[0], *expected[1])):
                            self.assert_close(x, y)

    def test_exponential_singular_native_branch(self):
        # Negative real root input with exactly zero imaginary part yields zero.
        with self.assertRaises(subprocess.CalledProcessError) as caught:
            native(9, 0.01, 0.1, 1, 0.1, 0, 400, 0)
        self.assertEqual(caught.exception.returncode, 93)
        with self.assertRaises(ZeroDivisionError):
            exponential_transfer(0.01, 0.1, 1, 0.1 + 0j, 400 + 0j)

    def test_conical_coefficients(self):
        for throat, mouth in ((0.01, 0.01), (0.01, 0.1), (0.1, 0.01), (0.01, 0.010001)):
            for length in (0.2, 1.0):
                for wave in (0.1 + 0j, 2 + 0.1j, 2 - 0.1j, 20 + 0j):
                    with self.subTest(throat=throat, mouth=mouth, length=length, wave=wave):
                        result = native(11, throat, mouth, length, wave.real, wave.imag, 400, 2)
                        actual = [complex(result[i], result[i + 1]) for i in range(0, 8, 2)]
                        expected = conical_transfer(throat, mouth, length, wave, 400 + 2j)
                        for x, y in zip(actual, (*expected[0], *expected[1])):
                            self.assert_close(x, y)

    def test_magnitude_log_and_real_power(self):
        for z in (2+3j, 2-3j, -2+3j, -2-3j, 0.1+0j, -2+0j):
            with self.subTest(z=z):
                self.assert_close(native(12, z.real, z.imag)[0], complex_magnitude(z))
                result = native(13, z.real, z.imag)
                self.assert_close(complex(result[0], result[1]), complex_log(z))
                for exponent in (-1, 0, 0.3, 0.5, 1, 2):
                    result = native(14, z.real, z.imag, exponent)
                    self.assert_close(complex(result[0], result[1]), complex_real_power(z, exponent))
        self.assertEqual(complex_log(-2+0j).imag, 0)
        self.assertEqual(complex_real_power(-2+0j, 1), 2+0j)
        self.assertEqual(native(12, 0, 0)[0], 0)
        for operation, function in ((13, complex_log), (14, lambda z: complex_real_power(z, 1))):
            with self.subTest(operation=operation):
                with self.assertRaises(subprocess.CalledProcessError) as caught:
                    native(operation, 0, 2, 1)
                self.assertEqual(caught.exception.returncode, 93)
                with self.assertRaises(ZeroDivisionError):
                    function(0+2j)

    def test_bessel_series_asymptotics_and_branches(self):
        for real in (0.1, 1, 5, 11.999, 12, 12.001, 34.999, 35, 35.001, 49.999, 50, 50.001):
            for imag in (0, 0.1, -0.1, 2):
                for sign in (1, -1):
                    z = complex(sign * real, imag)
                    with self.subTest(z=z):
                        result = native(15, z.real, z.imag)
                        for i, expected in enumerate(complex_bessel(z)):
                            self.assert_close(complex(result[2*i], result[2*i+1]), expected)
        result = native(15, 0, 0)
        self.assertEqual(tuple(complex(result[i], result[i+1]) for i in range(0, 8, 2)), complex_bessel(0j))
        for imag in (2, 13):
            with self.subTest(pure_imaginary=imag):
                with self.assertRaises(subprocess.CalledProcessError) as caught:
                    native(15, 0, imag)
                self.assertEqual(caught.exception.returncode, 93)
                with self.assertRaises(ZeroDivisionError):
                    complex_bessel(complex(0, imag))

    def test_parabolic_coefficients_and_fallbacks(self):
        for throat, mouth in ((0.01, 0.01), (0.01, 0.010001), (0.01, 0.1), (0.1, 0.01)):
            for length in (0.2, 1):
                for wave in (0.1+0j, 2+0.1j, 2-0.1j, 100+0.01j):
                    with self.subTest(throat=throat, mouth=mouth, length=length, wave=wave):
                        result = native(16, throat, mouth, length, wave.real, wave.imag, 400, 2)
                        expected = parabolic_transfer(throat, mouth, length, wave, 400+2j)
                        for i, value in enumerate((*expected[0], *expected[1])):
                            self.assert_close(complex(result[2*i], result[2*i+1]), value)
        for slope in (-0.007001, -0.006999, 0.006999, 0.007001):
            mouth = math.pi * (math.sqrt(0.01 / math.pi) + slope) ** 2
            result = native(16, 0.01, mouth, 1, 2, 0.1, 400, 2)
            expected = parabolic_transfer(0.01, mouth, 1, 2+0.1j, 400+2j)
            for i, value in enumerate((*expected[0], *expected[1])):
                self.assert_close(complex(result[2*i], result[2*i+1]), value)

    def test_impedance_and_pair_wrappers(self):
        for offset, function in enumerate((conical_transfer, exponential_transfer, parabolic_transfer)):
            for throat, mouth in ((0.01, 0.01), (0.01, 0.1), (0.1, 0.01)):
                for wave in (2+0.1j, 20-0.1j):
                    matrix = function(throat, mouth, 0.5, wave, 400+2j)
                    geometry = (throat, mouth, 0.5, wave.real, wave.imag, 400, 2)
                    for load in (0j, 3+4j, -100+5j):
                        with self.subTest(profile=offset, throat=throat, mouth=mouth, wave=wave, load=load):
                            result = native(17+offset, *geometry, load.real, load.imag)
                            self.assert_close(complex(result[0], result[1]), transform_impedance(matrix, load))
                    first, second = 2+3j, -4+5j
                    result = native(20+offset, *geometry, first.real, first.imag, second.real, second.imag)
                    expected = propagate_pair(matrix, first, second)
                    for i, value in enumerate(expected):
                        self.assert_close(complex(result[2*i], result[2*i+1]), value)

    def test_propagation_array_prefix(self):
        for enabled in (False, True):
            for frequency in (10, 100, 1000):
                for material in (100, 10000, 100000):
                    with self.subTest(enabled=enabled, frequency=frequency, material=material):
                        args = (frequency, 34400, .001205, 1.205, material, enabled)
                        result = native(23, *args)
                        for i, expected in enumerate(propagation_values(*args)):
                            # Inline x87 sqrt-minus-one retains extra precision; see rounding-study.json.
                            self.assertTrue(cmath.isclose(complex(result[2*i], result[2*i+1]), expected,
                                                        rel_tol=1e-11, abs_tol=2e-14))


if __name__ == '__main__':
    unittest.main()
