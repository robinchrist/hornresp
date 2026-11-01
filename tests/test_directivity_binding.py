"""Static-source caller defaults composed with original piston arithmetic."""
import math
import unittest

from hornresp_directivity import directivity_grid, piston_output
from test_native_oracle import native


class DirectivityBindingTests(unittest.TestCase):
    def test_caller_defaults_and_both_areas(self):
        for mode, grid in ((.5, (41, 1)), (1, (60, 2)), (2, (90, 2)), (4, (90, 2))):
            self.assertEqual(directivity_grid(mode), grid)
            for vented in (False, True):
                for frequency, angle in ((20, 0), (1000, 30), (10000, grid[0])):
                    pattern, correction = piston_output(frequency, 100, 34400, angle,
                                                        mode, 800 if vented else None)
                    actual = native(36, frequency, 100, 800, 34400, vented, angle,
                                    *grid, mode)
                    self.assertTrue(math.isclose(actual[0], correction, rel_tol=3e-13, abs_tol=2e-12))
                    self.assertEqual(len(pattern), grid[0]+1)
                    self.assertEqual(actual[2], pattern[0])
                    self.assertTrue(math.isclose(actual[7], pattern[-1], rel_tol=3e-13, abs_tol=2e-12))

    def test_invalid_inputs(self):
        for mode in (0, 3, -1, math.nan):
            with self.assertRaises(ValueError):
                directivity_grid(mode)
        for frequency, area, speed, angle in ((0, 100, 34400, 0), (100, 0, 34400, 0),
                                              (100, 100, 0, 0), (100, 100, 34400, 1.5),
                                              (100, 100, 34400, 91)):
            with self.assertRaises(ValueError):
                piston_output(frequency, area, speed, angle)
