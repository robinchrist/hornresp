"""Scoped original literal0 formatting, distinct from OLEAUT decimal rounding."""
import math
from pathlib import Path
import struct
import subprocess
import unittest

from hornresp_rounding import prepare_temperature_c, round_r8

NATIVE = Path(__file__).resolve().parents[1] / 'analysis/recovery/runtime-formatting/native'


class TemperatureFormattingTests(unittest.TestCase):
    @unittest.skipUnless((NATIVE / 'oracle').exists(), 'build isolated runtime formatter first')
    def test_original_integer_temperature_format(self):
        values = [-.5, -.4, -0., 0., .4, .5]
        for tie in (-20.5, -19.5, 19.5, 20.5):
            values.extend((math.nextafter(tie, -math.inf), tie, math.nextafter(tie, math.inf)))
        for value in values:
            for locale in (0x409, 0x407):
                with self.subTest(value=value, locale=locale):
                    result = subprocess.run([str(NATIVE / name) for name in
                        ('oracle', 'vb-image.bin', 'oa2k.image.bin', 'helpers.bin', 'horn-image.bin')],
                        input=struct.pack('<I12d', 2, value, 0x27f, locale, *([0] * 9)),
                        capture_output=True, timeout=5)
                    self.assertEqual(result.returncode, 0, result.stderr)
                    expected = struct.unpack('<4d', result.stdout[:32])[3]
                    self.assertEqual(struct.pack('<d', prepare_temperature_c(value)), struct.pack('<d', expected))

    def test_formatter_ties_and_invalid_inputs(self):
        self.assertEqual(prepare_temperature_c(20.5), 21)
        self.assertEqual(prepare_temperature_c(-20.5), -21)
        self.assertNotEqual(prepare_temperature_c(20.5), round_r8(20.5))
        self.assertEqual(prepare_temperature_c(math.nextafter(20.5, 0)), 21)
        self.assertEqual(struct.pack('<d', prepare_temperature_c(-.4)), struct.pack('<d', 0.0))
        for value in (math.inf, -math.inf, math.nan):
            with self.assertRaises(ValueError):
                prepare_temperature_c(value)


if __name__ == '__main__':
    unittest.main()
