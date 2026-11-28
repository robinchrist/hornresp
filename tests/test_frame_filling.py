"""Frame load, mouth propagation and radiation checks against original Wizard code."""

from math import isclose, pi, sqrt
from pathlib import Path
from struct import pack, unpack
import subprocess
import unittest

from hornresp import DirectRadiator, DriverParameters, HornFilling, calculate_horn
from hornresp_direct_radiators import direct_radiator_load


RECOVERY = Path(__file__).resolve().parents[1]/'analysis/recovery'
RUNTIME = RECOVERY/'hypex-design/native'
NATIVE = RECOVERY/'frame-filling/native'
DRIVER = DriverParameters(300,78,.00032,5.8,13.7,2.4,.7)
AREA = 600


def native_tal(percent, side):
    # Wizard stores the distance to the signed unfilled boundary. Segment 4
    # points in the opposite direction to outward flow through the rear frame.
    if not percent:
        return 100
    amount = (100 if percent > 0 else -100)-percent
    return -amount if side=='rear' else amount


def original(frequency, selection, space, q, side):
    fillings = (selection.front_filling,selection.rear_filling)
    resistivities = tuple(v.airflow_resistivity_mks if v else 0 for v in fillings)
    tal = tuple(native_tal(v.tal_percent if v else 0,face)
                for v,face in zip(fillings,('front','rear')))
    opcode = 24 | (int(side=='rear')<<8)
    payload = pack('<I12d',opcode,frequency,selection.area_cm2,DRIVER.area_cm2,space,
                   selection.front_depth_cm,selection.rear_depth_cm,
                   *resistivities,*tal,q.real,q.imag)
    result = subprocess.run([RUNTIME/'oracle',RUNTIME/'vb-image.bin',RUNTIME/'oa2k.image.bin',
                             NATIVE/'helpers.bin',NATIVE/'image.bin'],
                            input=payload,capture_output=True,timeout=5)
    if result.returncode:
        raise AssertionError(f'Original frame fixture failed ({result.returncode}): {result.stderr!r}')
    values = unpack('<10d',result.stdout)
    return tuple(complex(*values[i:i+2]) for i in range(0,8,2)), values[8:]


def frame(depths, front=None, rear=None):
    mode = 'h_frame' if min(depths) > .1 else 'u_frame'
    return DirectRadiator(mode,AREA,*depths,front_filling=front,rear_filling=rear)


class FrameFillingTests(unittest.TestCase):
    def assert_close(self, actual, expected):
        self.assertLessEqual(abs(actual-expected),max(4e-11,abs(expected)*4e-10), (actual,expected))

    def test_filling_axes_follow_active_frame_geometry(self):
        damped = HornFilling(18000,35)
        with self.assertRaisesRegex(ValueError,'Frame filling'):
            frame((25,.1),rear=damped)
        with self.assertRaisesRegex(ValueError,'Frame filling'):
            frame((.1,25),front=damped)
        dry = direct_radiator_load(frame((22,26)),100,DRIVER.area_cm2)
        disabled = direct_radiator_load(frame((22,26),HornFilling(0,-100),HornFilling(19000,0)),
                                        100,DRIVER.area_cm2)
        self.assertEqual(disabled,dry)

    @unittest.skipUnless((NATIVE/'image.bin').is_file(),'Build the native frame-filling fixture')
    def test_original_u_frame_signed_filling(self):
        for percent, frequency, space in ((35,100,2),(-37,173,1),(100,89,.5),(-100,231,4)):
            damped = HornFilling(18000,percent)
            with self.subTest(percent=percent,frequency=frequency,space=space):
                front = frame((25,.1),front=damped)
                rear = frame((.1,25),rear=damped)
                states = []
                for side, design in (('front',front),('rear',rear)):
                    load = direct_radiator_load(design,frequency,DRIVER.area_cm2,space)
                    path = load.front_path if side=='front' else load.rear_path
                    drive = 690+123j
                    (zf,zr,q,p), watts = original(frequency,design,space,drive,side)
                    self.assert_close(load.front_impedance,zf)
                    self.assert_close(load.rear_impedance,zr)
                    self.assert_close(drive*path.volume_velocity_ratios[-1],q)
                    self.assert_close(drive*path.pressure_per_throat_volume_velocity[-1],p)
                    face_watts = abs(drive)**2*path.throat_impedance.real*1e-7
                    radiated = watts[side=='rear']
                    self.assertTrue(face_watts > radiated)
                    self.assert_close(abs(q)**2*1e-7*path.mouth_radiation_impedance.real,radiated)
                    states.append((path.throat_impedance,q,p,radiated))
                for first,second in zip(*states):
                    self.assert_close(first,second)

    @unittest.skipUnless((NATIVE/'image.bin').is_file(),'Build the native frame-filling fixture')
    def test_original_h_frame_watts_and_acoustic_pressure(self):
        for frequency, design in (
                (48,frame((22,27),HornFilling(23000,-65),HornFilling(4100,20))),
                (156,frame((31,14),rear=HornFilling(8700,100))),
                (317,frame((26,39),front=HornFilling(14000,0),rear=HornFilling(0,-100)))):
            with self.subTest(frequency=frequency):
                for radiation in ('front','rear','combined'):
                    response = calculate_horn(frequency,design,DRIVER,radiation=radiation)
                    drive = response.main_driver.volume_velocity*1e6
                    (zf,zr,q,p), watts = original(frequency,design,2,drive,
                                                  'rear' if radiation=='rear' else 'front')
                    self.assert_close(response.horn.front_impedance,zf)
                    self.assert_close(response.horn.rear_impedance,zr)
                    flow = response.rear_mouth_volume_velocity if radiation=='rear' else response.mouth_volume_velocity
                    pressure = response.rear_mouth_pressure if radiation=='rear' else response.mouth_pressure
                    self.assert_close(flow*1e6,q)
                    self.assert_close(pressure*10,p)
                    selected = sum(watts) if radiation=='combined' else watts[radiation=='rear']
                    self.assertTrue(isclose(response.power_report.acoustic_output_w,selected,rel_tol=4e-10))
                    if radiation!='combined':
                        self.assert_close(response.pressure,sqrt(1.205*344*selected/(2*pi)))


class WizardBafflePolarTests(unittest.TestCase):
    @unittest.skipUnless((NATIVE/'image.bin').is_file(),'Build the native frame-filling fixture')
    def test_direct_and_filled_wizard_patterns_against_original_angular_branch(self):
        from hornresp import LoudspeakerWizard, calculate_wizard_baffle_pressure
        for front, rear in ((0, 0), (0, 25), (25, 0)):
            geometry = DirectRadiator('flat_baffle' if front == rear else 'u_frame', AREA, front, rear,
                                      HornFilling(18000, 35) if front else None,
                                      HornFilling(18000, 35) if rear else None)
            wizard = LoudspeakerWizard(geometry, filling_enabled=True)
            source = calculate_wizard_baffle_pressure(137, wizard, DRIVER)
            pattern = source.pattern()
            self.assertAlmostEqual(max(pattern.amplitudes), 1)
            self.assertEqual(len(pattern.amplitudes), 361)
            for angle in (0, 45, 90, 135, 180):
                values = (137, source.spacing_radians*34400/(2*pi*137), angle,
                          source.front_amplitude_pa, source.front_phase_radians,
                          source.rear_amplitude_pa, source.rear_phase_radians)
                payload = pack('<I12d', 25, *values, *(0,)*5)
                result = subprocess.run([RUNTIME/'oracle', RUNTIME/'vb-image.bin', RUNTIME/'oa2k.image.bin',
                                         NATIVE/'helpers.bin', NATIVE/'image.bin'],
                                        input=payload, capture_output=True, timeout=5, check=True)
                expected = unpack('<10d', result.stdout)[0]
                self.assertAlmostEqual(source.pressure(angle), expected, places=12)
                self.assertEqual(source.pressure(angle), source.pressure(-angle))
            if front or rear:
                self.assertGreater(abs(source.spl(180)-source.spl(0)), 2)
            else:
                self.assertEqual(source.spl(90), -990.)
            self.assertGreater(source.ka, 0)

    def test_pressure_f9_uses_angular_magnitude_and_front_phase(self):
        from hornresp import (LoudspeakerWizard, calculate_wizard_baffle_pressure,
                              export_loudspeaker_wizard_chart)
        from hornresp_phase import phase_outputs
        geometry = DirectRadiator('u_frame', AREA, 0, 25, rear_filling=HornFilling(18000, 35))
        wizard = LoudspeakerWizard(geometry, filling_enabled=True)
        output = export_loudspeaker_wizard_chart(wizard, DRIVER, chart='pressure', file_format='frd',
                                                angle_degrees=60)
        frequency, level, phase = map(float, output.splitlines()[1].split())
        expected = calculate_wizard_baffle_pressure(frequency, wizard, DRIVER)
        self.assertAlmostEqual(level, expected.spl(60), delta=.005)
        from hornresp import LoudspeakerWizardSession, plot_loudspeaker_wizard
        from matplotlib import pyplot
        session = LoudspeakerWizardSession(wizard, DRIVER)
        view = session.chart('pressure', angle_degrees=60, frequencies_hz=(frequency,))
        self.assertAlmostEqual(view.values[0], expected.spl(60))
        ax = plot_loudspeaker_wizard(session, 'pressure', angle_degrees=60, frequencies_hz=(frequency, 137))
        self.assertAlmostEqual(ax.lines[0].get_ydata()[0], expected.spl(60))
        pyplot.close(ax.figure)
        point = calculate_horn(frequency, geometry, DRIVER, radiation='combined')
        self.assertAlmostEqual(phase, phase_outputs(point.mouth_volume_velocity,
            point.main_driver.drive_reference)[0], delta=.005)



if __name__ == '__main__':
    unittest.main()
