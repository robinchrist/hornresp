"""Two-source off-axis pressure and polar readout of the Loudspeaker Wizard."""
from cmath import rect
from dataclasses import dataclass
from math import cos, isfinite, log10, pi, radians, sqrt

from hornresp_direct_radiators import DirectRadiatorLoad
from hornresp_math import complex_phase
from hornresp_polar import PolarPattern


@dataclass(frozen=True)
class WizardBafflePressure:
    frequency_hz: float
    front_amplitude_pa: float
    front_phase_radians: float
    rear_amplitude_pa: float
    rear_phase_radians: float
    spacing_radians: float
    power_spl_db: float
    ka: float

    def pressure(self, angle_degrees):
        if not isfinite(angle_degrees) or abs(angle_degrees) > 180:
            raise ValueError('Select a baffle angle between −180 and 180 degrees')
        rear_phase = self.rear_phase_radians - self.spacing_radians*cos(radians(angle_degrees))
        return abs(rect(self.front_amplitude_pa, self.front_phase_radians)
                   + rect(self.rear_amplitude_pa, rear_phase))

    def spl(self, angle_degrees):
        pressure = self.pressure(angle_degrees)
        level = 20*log10(pressure/.00002) if pressure else -990.
        return level if level >= -150 else -990.

    def pattern(self):
        # frmSpeaker 0xe29cb0 normalizes all 181 sampled angles to the largest lobe.
        half = tuple(self.pressure(i) for i in range(181))
        peak = max(half)
        pressures = half[:0:-1] + half
        amplitudes = tuple(p/peak if peak else 0. for p in pressures)
        indices = tuple(20*log10((p or 1e-20)/.00002) - self.power_spl_db for p in pressures)
        return PolarPattern(self.frequency_hz, tuple(range(-180, 181)), amplitudes, indices, None, self.ka)


def wizard_baffle_source(point, driver_area_cm2, *, space_factor=2,
                         sound_speed_cm_s=34400, density_g_cm3=.001205):
    """Create the Wizard polar source from a combined, uncorrected open-baffle solve."""
    frame = point.horn
    if not isinstance(frame, DirectRadiatorLoad) or not frame.spacing_cm or point.rear_mouth_volume_velocity is None:
        raise ValueError('The angular Wizard needs an unbaffled driver or a finite flat, H or U baffle')
    if not all(isfinite(x) and x > 0 for x in (driver_area_cm2, space_factor, sound_speed_cm_s, density_g_cm3)):
        raise ValueError('Baffle source area, radiation space and air constants must be positive')
    scale = density_g_cm3*1000 * (sound_speed_cm_s/100) / (pi*space_factor)
    front = point.driver.front_acoustic_power
    rear_flow = point.rear_mouth_volume_velocity
    rear = abs(rear_flow)**2 * frame.rear_path.mouth_radiation_impedance.real * 1e5
    k = 2*pi*point.frequency_hz/sound_speed_cm_s
    return WizardBafflePressure(point.frequency_hz, sqrt(scale*front), complex_phase(1j*point.mouth_volume_velocity),
        sqrt(scale*rear), complex_phase(-1j*rear_flow), k*frame.spacing_cm, point.spl,
        k*sqrt(driver_area_cm2/pi))


def calculate_wizard_baffle_pressure(frequency_hz, wizard, driver, *, committed=False,
                                    driver_controls=None, **options):
    from hornresp import calculate_horn, loudspeaker_wizard_calculator_inputs
    inputs = loudspeaker_wizard_calculator_inputs(wizard, driver, committed=committed, driver_controls=driver_controls)
    inputs.update(options)
    inputs.update(radiation='combined', angle_degrees=None)
    point = calculate_horn(frequency_hz, **inputs)
    air = {key: inputs[key] for key in ('space_factor','sound_speed_cm_s','density_g_cm3') if key in inputs}
    return wizard_baffle_source(point, inputs['driver'].area_cm2, **air)
