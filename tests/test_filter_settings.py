import cmath
import math
from pathlib import Path
import struct
import subprocess
import unittest

from hornresp import (ActiveFilter, Crossover, DirectRadiator, DriverParameters, EqualizerBand,
                      LinkwitzTransform, NativeHornSegment, RearChamber, calculate_horn,
                      calculate_sweep, closed_box_resonance, design_closed_box_transform)
from test_native_oracle import native

DRIVER = DriverParameters(500, 80, .0003, 6, 15, 2, .5)
GEOMETRY = (NativeHornSegment('Exp', 100, 500, 50),)
FIXTURE = Path(__file__).resolve().parents[1] / 'analysis/recovery/filter-binding/native'


class FilterBindingTests(unittest.TestCase):
    def test_native_combined_settings_follow_each_frequency(self):
        crossover = Crossover(1, 70, 1200, 3, 4)
        bands = (EqualizerBand(-11, 200, .7, 6), None, EqualizerBand(-12, 90, .85, -4))
        settings = ActiveFilter(crossover, bands)
        sweep = calculate_sweep(GEOMETRY, DRIVER, active_filter=settings)
        for index in (11, 125, 231, 416, 543):
            r = sweep.responses[index]
            f = r.frequency_hz
            gain, phase = native(64, f, 1, 70, 1200, 3, 4, True)[:2]
            eq = complex(*native(63, -11, 200, .7, 6, f)[:2]) * complex(*native(63, -12, 90, .85, -4, f)[:2])
            transfer = cmath.rect(gain, phase) * eq
            expected = calculate_horn(f, GEOMETRY, DRIVER, filter_response=transfer)
            self.assertTrue(cmath.isclose(r.main_driver.filter_response, transfer, rel_tol=3e-8))
            self.assertAlmostEqual(r.main_driver.filter_phase_radians, phase + cmath.phase(eq), places=8)
            self.assertAlmostEqual(r.spl, expected.spl, places=6)
            self.assertTrue(cmath.isclose(r.driver.volume_velocity, expected.driver.volume_velocity, rel_tol=3e-8))

    def test_original_writer_and_solver_filter_dispatch(self):
        for frequency in (15,200,1800):
            for hp, lp, band1, band2 in ((50,300,150,60),(0,0,0,0),(0,300,0,0),(0,0,150,60)):
                for mode, thermal in ((1,0),(2,0),(1,1)):
                    packet = struct.pack('<I12d',361,frequency,hp,lp,band1,band2,mode,thermal,0,0,0,0,0)
                    call = subprocess.run([str(FIXTURE/n) for n in ('oracle','image.bin','helpers.bin')],
                                          input=packet,capture_output=True,check=True,timeout=5)
                    magnitude,phase = struct.unpack('<10d',call.stdout)[:2]
                    settings = ActiveFilter(Crossover(4,hp,lp,.7,1.2),
                        (EqualizerBand(-11,band1,.7,6), EqualizerBand(-12,band2,.7,-3)))
                    result = calculate_horn(frequency,GEOMETRY,DRIVER,active_filter=settings,
                        drive_mode='voltage' if mode==1 else 'velocity',temperature_c=20 if thermal else None)
                    self.assertTrue(cmath.isclose(result.main_driver.filter_response,
                                                  cmath.rect(magnitude,phase),rel_tol=3e-9))
                    self.assertAlmostEqual(result.main_driver.filter_phase_radians,phase,places=8)

    def test_linkwitz_circuit_and_retained_coefficients(self):
        c = LinkwitzTransform.design(60.54, 25, .754, .7, c2_uf=.094)
        parts = native(61, 60.5, 25, .75, .7)
        for got, want in zip(c.capacitances + c.resistances,
                            tuple(v*2 for v in parts[:3]) + tuple(v/2 for v in parts[3:6])):
            self.assertTrue(math.isclose(got, want, rel_tol=2e-13))
        settings = ActiveFilter(bands=(c, EqualizerBand(-35, 50, retained_coefficients=((2,0,0),(1,0,0)))))
        for f in (20, 80, 800):
            gain, phase = c.response(f)
            self.assertEqual(settings.response(f), (gain*2, phase))
        self.assertEqual(ActiveFilter(bands=(EqualizerBand(-16, 40),)).response(100), (1, 0))
        for bad in ((None, c), (None,)*7, (EqualizerBand(-35, 50),)):
            with self.assertRaises(ValueError):
                ActiveFilter(bands=bad)

    def test_bypassed_and_exclusive_paths(self):
        crossover = Crossover(2, highpass_hz=200, highpass_parameter=4)
        for opts in ({'drive_mode':'velocity'}, {'temperature_c':20}):
            self.assertEqual(calculate_horn(100, GEOMETRY, DRIVER, active_filter=ActiveFilter(crossover), **opts),
                             calculate_horn(100, GEOMETRY, DRIVER, **opts))
        inactive = ActiveFilter(crossover, enabled=False)
        self.assertEqual(inactive.response(100), (1,0))
        with self.assertRaises(ValueError):
            calculate_horn(100, GEOMETRY, DRIVER, active_filter=inactive, filter_response=2)

    def test_original_closed_box_q_and_resonance(self):
        chamber = RearChamber(40, depth_cm=45)
        for flags in (0, 1, 2):
            lossy = bool(flags & 2)
            driver = DriverParameters(500, 80, .0003, 6, 15, 2, .5, lossy_inductance=lossy)
            packet = struct.pack('<I12d', 360, 500,80,.0003,15,6,2,.5,40,45,34400,.001205,flags)
            call = subprocess.run([str(FIXTURE / n) for n in ('oracle','image.bin','helpers.bin')],
                                  input=packet, capture_output=True, check=True, timeout=5)
            expected_q = struct.unpack('<10d', call.stdout)[0]
            fc, q = closed_box_resonance(driver, chamber, volume_in_cm3=bool(flags & 1))
            self.assertEqual(q, round(expected_q, 2))
            # The display frequency is on the logarithmic chart sample at the first peak.
            values = [abs(calculate_horn(f, DirectRadiator(), driver, chamber).main_driver.mechanical_impedance)
                      for f in (fc / 1.015, fc, fc * 1.015)]
            self.assertLess(values[1], min(values[0], values[2]))
        fc, q = closed_box_resonance(DRIVER, chamber)
        self.assertEqual(design_closed_box_transform(DRIVER, chamber, 20, .7),
                         LinkwitzTransform.design(fc, 20, q, .7))
