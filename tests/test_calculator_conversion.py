"""Public conversion outputs used as calculator driver parameters."""
import struct
import unittest

from hornresp import (DriverParameters, NativeHornSegment, calculate_horn,
                      electromechanical_to_thiele_small, thiele_small_to_electromechanical)
from test_driver_conversion import FORMATTING, rounded_original


@unittest.skipUnless((FORMATTING/'oracle').exists(), 'Build original-runtime conversion fixture')
class CalculatorConversionTests(unittest.TestCase):
    def test_rounded_driver_conversion_to_calculator(self):
        parameters = thiele_small_to_electromechanical(500, 6, 40, 100, .4, 5)
        original = struct.unpack('<10d', rounded_original(10, (500, 6, 40, 100, .4, 5, 34400, .001205, 0x409)))
        driver = DriverParameters(parameters.sd_cm2, parameters.mmd_grams, parameters.cms_m_per_n,
            parameters.re_ohm, parameters.bl_tm, parameters.rms_ns_per_m, .5)
        native_driver = DriverParameters(original[0], original[5], original[3], original[1], original[2], original[4], .5)
        horn = [NativeHornSegment('Con', 100, 400, 50)]
        self.assertEqual(calculate_horn(100, horn, driver), calculate_horn(100, horn, native_driver))
        inverse = electromechanical_to_thiele_small(parameters.sd_cm2, parameters.re_ohm, parameters.bl_tm,
            parameters.cms_m_per_n, parameters.rms_ns_per_m, parameters.mmd_grams)
        expected = struct.unpack('<10d', rounded_original(11, (parameters.sd_cm2, parameters.re_ohm,
            parameters.bl_tm, parameters.cms_m_per_n, parameters.rms_ns_per_m,
            parameters.mmd_grams, 34400, .001205, 0x409)))
        self.assertEqual((inverse.fs_hz, inverse.vas_litres, inverse.qes, inverse.qms, inverse.qts), expected[2:7])


if __name__ == '__main__':
    unittest.main()
