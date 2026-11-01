import cmath
import unittest

from hornresp_segments import cylindrical_transfer


def product(a, b):
    return tuple(tuple(sum(a[i][k] * b[k][j] for k in range(2)) for j in range(2)) for i in range(2))


class CylinderTests(unittest.TestCase):
    def test_zero_length_identity(self):
        self.assertEqual(cylindrical_transfer(0.05, 0, 2 + 0.1j, 414 + 2j), ((1, 0), (0, 1)))

    def test_quarter_wave_signs_and_scaling(self):
        a = cylindrical_transfer(2, 1, cmath.pi / 2, 10)
        self.assertAlmostEqual(abs(a[0][0]), 0)
        self.assertAlmostEqual(a[0][1], -5j)
        self.assertAlmostEqual(a[1][0], -0.2j)

    def test_reciprocity_and_segment_composition(self):
        for k in (0.0, 0.1, 2.3, 1 + 0.3j, 1 - 0.3j):
            for z in (400, 400 + 15j):
                with self.subTest(k=k, z=z):
                    first = cylindrical_transfer(0.03, 0.4, k, z)
                    second = cylindrical_transfer(0.03, 0.7, k, z)
                    whole = cylindrical_transfer(0.03, 1.1, k, z)
                    determinant = whole[0][0] * whole[1][1] - whole[0][1] * whole[1][0]
                    self.assertAlmostEqual(determinant, 1, places=12)
                    combined = product(first, second)
                    for i in range(2):
                        for j in range(2):
                            self.assertTrue(cmath.isclose(combined[i][j], whole[i][j], rel_tol=1e-12, abs_tol=1e-12))


if __name__ == '__main__':
    unittest.main()
