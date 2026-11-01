"""Original chart arithmetic blocks; OLEAUT phase extrapolation is excluded."""
import math
import unittest

from hornresp_phase import clean_group_delay, frequency_grid, phase_outputs, unwrap_phase
from test_native_oracle import native


class PhasePipelineTests(unittest.TestCase):
    def assert_close(self, actual, expected):
        self.assertTrue(math.isclose(actual, expected, rel_tol=3e-13, abs_tol=2e-12),
                        (actual, expected))

    def test_frequency_grid(self):
        indices = (-10, -9, -8, 0, 1, 162, 532, 534)
        for scale in (1, 10, 100):
            values = frequency_grid(scale)
            self.assertEqual(len(values), 545)
            self.assertTrue(all(a < b for a, b in zip(values, values[1:])))
            for offset in (0, 1):
                selected = tuple(min(i + offset, 534) for i in indices)
                original = native(71, scale, *selected)
                for value, index in zip(original, selected):
                    self.assert_close(value, values[index + 10])

    def test_group_delay_cleanup_sequential_and_boundaries(self):
        cases = [
            (0, 0, 100, 0, 0, 0, 0, 0),
            (0, 0, 100, 100, 100, 0, 0, 0),
            (0, 0, 100, -90, 80, -70, 60, -50),
            (0, 0, 50, 0, 0, 0, 0, 0),
            (0, 0, math.nextafter(50, math.inf), 0, 0, 0, 0, 0),
            (0, 0, 100, 20, 0, 0, 0, 0),
            (0, 0, 100, math.nextafter(20, math.inf), 0, 0, 0, 0),
            (0, 0, 100, math.nextafter(120, math.inf)-100, 0, 0, 0, 0),
            (10, 20, -100, -110, -120, -130, -140, -150),
            (1, 2, 3, 4, 5, 6, 7, 8),
        ]
        for values in cases:
            self.assertEqual(native(69, *values)[:8], clean_group_delay(values))
        self.assertEqual(clean_group_delay(cases[0]), (0, 0, 0, 0, 0, 0, 0, 0))

    def test_fixed_unwrap_strict_boundaries_and_single_winding(self):
        for jump in (180, -180, math.nextafter(180, math.inf),
                     math.nextafter(-180, -math.inf), 720, -720):
            values = (0, 0, jump, 0, 179, -179, 10, -10)
            self.assertEqual(native(70, *values)[2:8], unwrap_phase(values))
        self.assertEqual(unwrap_phase((0, 0, 720)), (360,))

    def test_phase_upstream_front_and_combined(self):
        cases = ((1+0j, 1+0j, 0j), (1j, 1+0j, 0j), (-1+0j, 1+0j, 0j),
                 (-1j, 1+0j, 0j), (1+2j, -1-2j, 2-3j), (0j, -1+0j, 0j),
                 (1-1e-12j, -1-1e-12j, -2+3j), (0j, 1+0j, 0j),
                 (1-2j, 2+1j, 1-2j))
        for front, source, rear in cases:
            for combined in (False, True):
                actual = native(73 if combined else 72, front.real, front.imag,
                                source.real, source.imag, rear.real, rear.imag, .37)
                expected = phase_outputs(front-rear if combined else front, source,
                                         zero_phase_reference=.37 if combined else None)
                for value, reference in zip(actual, expected):
                    self.assert_close(value, reference)

    def test_invalid_inputs(self):
        for scale in (0, -1, math.inf, math.nan):
            with self.assertRaises(ValueError):
                frequency_grid(scale)
        for operation in (clean_group_delay, unwrap_phase):
            with self.assertRaises(ValueError):
                operation((0, math.nan, 0, 0))
            with self.assertRaises(ValueError):
                operation((1, 2))
        with self.assertRaises(ValueError):
            phase_outputs(complex(math.inf))
