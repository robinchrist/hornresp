import json
from decimal import Decimal, localcontext
from pathlib import Path
import struct
import subprocess
import unittest

from hornresp_special import P0, Q0, P1, Q1, complex_bessel


class BesselEvidenceTests(unittest.TestCase):
    def test_extended_register_rounding_below_power_of_two(self):
        from hornresp_math import _extended

        with localcontext() as context:
            context.prec = 85
            for sign in (-1, 1):
                adjacent = sign * (Decimal(2) - Decimal(2) ** -63)
                self.assertEqual(_extended(adjacent), adjacent)
                self.assertEqual(_extended(sign * (Decimal(2) - Decimal(2) ** -65)), sign * 2)

    @unittest.skipUnless((Path(__file__).resolve().parents[1] /
                         'analysis/recovery/profiles/native/oracle').exists(), 'build private profile oracle first')
    def test_cancellation_sensitive_original_bessel_values(self):
        root = Path(__file__).resolve().parents[1]
        native = root / 'analysis/recovery/profiles/native'
        evidence = root / 'analysis/recovery/profiles/evidence/partial-filling-parabolic-failures.json'
        cases = json.loads(evidence.read_text())['cases']
        arguments = sorted({tuple(argument) for case in cases
                            for piece in case['material_matrix_reduction']
                            for argument in piece['complex_bessel_arguments']
                            if abs(complex(*argument)) > 12})
        for argument in arguments:
            with self.subTest(argument=argument):
                result = subprocess.run([str(native/'oracle'), str(native/'image.bin'), str(native/'helpers.bin')],
                    input=struct.pack('<I12d', 15, *argument, *([0] * 10)), capture_output=True, timeout=5)
                self.assertEqual(result.returncode, 0, result.stderr)
                expected = struct.unpack('<10d', result.stdout)[:8]
                actual = tuple(v for z in complex_bessel(complex(*argument)) for v in (z.real, z.imag))
                self.assertEqual(actual, expected)

    def test_coefficients_match_instruction_immediates(self):
        evidence = Path(__file__).resolve().parents[1] / 'analysis/initial/evidence/bessel-coefficients.json'
        coefficients = (*P0, *Q0, *P1, *Q1)
        rows = json.loads(evidence.read_text())
        self.assertEqual(len(rows), len(coefficients))
        for coefficient, row in zip(coefficients, rows):
            self.assertEqual(struct.pack('<d', coefficient).hex(), row['bits'])

    def test_negative_real_axis_preserves_native_y_branch(self):
        positive = complex_bessel(2+0j)
        negative = complex_bessel(-2+0j)
        self.assertEqual(negative, (positive[0], -positive[1], positive[2], positive[3]))
