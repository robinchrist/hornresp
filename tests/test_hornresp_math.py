import cmath
import math
import unittest

from hornresp_math import complex_cos, complex_sin, real_cosh, real_sinh


class RecoveredMathTests(unittest.TestCase):
    def test_complex_against_standard_library(self):
        for x in (-6.0, -1.0, 0.0, 0.2, math.pi / 2, 5.0):
            for y in (-20.0, -1.0, -1e-8, 0.0, 1e-8, 1.0, 20.0):
                z = complex(x, y)
                for recovered, reference in ((complex_cos, cmath.cos), (complex_sin, cmath.sin)):
                    with self.subTest(z=z, function=recovered.__name__):
                        self.assertTrue(cmath.isclose(recovered(z), reference(z), rel_tol=2e-15, abs_tol=2e-16))

    def test_real_against_standard_library(self):
        for x in (-100.0, -2.0, -1e-8, 0.0, 1e-8, 2.0, 100.0):
            for recovered, reference in ((real_cosh, math.cosh), (real_sinh, math.sinh)):
                with self.subTest(x=x, function=recovered.__name__):
                    self.assertTrue(math.isclose(recovered(x), reference(x), rel_tol=2e-15, abs_tol=2e-16))

    def test_sign_and_origin(self):
        self.assertEqual(complex_cos(0j), 1 + 0j)
        self.assertEqual(complex_sin(0j), 0j)
        self.assertLess(complex_cos(1 + 1j).imag, 0)
        self.assertGreater(complex_sin(1 + 1j).imag, 0)
        self.assertEqual(real_cosh(-2), real_cosh(2))
        self.assertEqual(real_sinh(-2), -real_sinh(2))

    def test_exponential_cancellation_is_not_silently_replaced(self):
        # The recovered expression loses tiny differences; math.sinh does not.
        self.assertEqual(real_sinh(1e-20), 0.0)
        self.assertNotEqual(math.sinh(1e-20), 0.0)

    def test_python_overflow_boundary(self):
        for function in (real_sinh, real_cosh):
            with self.assertRaises(OverflowError):
                function(1000.0)


if __name__ == '__main__':
    unittest.main()
