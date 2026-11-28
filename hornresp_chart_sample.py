"""Sample the main acoustic charts between displayed frequency bins."""
from dataclasses import dataclass
from math import isfinite
from typing import TYPE_CHECKING

from hornresp_phase import group_delay, phase_outputs

if TYPE_CHECKING:
    from hornresp import HornResponse


def response_phase(response, radiation, is_ripole):
    if response.special_offset_output is not None:
        selected = response.special_offset_output
        return selected.phase_degrees, selected.reference_phase_radians
    flow = response.mouth_volume_velocity
    if response.radiators and radiation == 'combined':
        flow = sum(r.volume_velocity * (1 if r.radiator.side == 'front' else -1) for r in response.radiators)
    elif response.radiators and radiation in ('port1','port2'):
        flow = -response.radiators[int(radiation[-1])].volume_velocity
    elif radiation == 'rear':
        flow = response.rear_mouth_volume_velocity * (1 if is_ripole else -1)
    elif radiation == 'combined':
        flow += response.rear_mouth_volume_velocity if is_ripole else -response.rear_mouth_volume_velocity
    return phase_outputs(flow,response.main_driver.drive_reference,
        zero_phase_reference=response.main_driver.filter_phase_radians if radiation == 'combined' else None)


@dataclass(frozen=True)
class ChartSample:
    response: 'HornResponse'
    phase_degrees: float
    reference_phase_radians: float
    group_delay_ms: float
    reference_group_delay_ms: float
    delay_distance_cm: float
    delay_wavelengths: float


def _require_dry_room_gain(mode, tool):
    if mode not in ('excluded', 'included', 'profile'):
        raise ValueError('Select excluded, included or profile room gain')
    if mode != 'excluded':
        raise ValueError(f'Select Room Gain Excluded to use {tool}')


def calculate_chart_sample(frequency_hz, segments, driver, rear_chamber=None, *,
                           frequency_scale=10, room_gain_mode='excluded', **options):
    """Run the point and delay offsets on a chart with room gain excluded."""
    from hornresp import _repeatable_geometry, calculate_horn

    _require_dry_room_gain(room_gain_mode, 'Sample')
    if not (isfinite(frequency_scale) and frequency_scale > 0 and
            isfinite(frequency_hz) and frequency_scale/10 <= frequency_hz <= 2000*frequency_scale):
        raise ValueError('Choose a frequency in the active sample range')
    segments = _repeatable_geometry(segments,options)
    radiation = options.get('radiation','front')
    ripole = options.get('topology') == 'OD3'
    center = calculate_horn(frequency_hz,segments,driver,rear_chamber,**options)
    state = center.special_offset_output

    def at_offset(f):
        nonlocal state
        options['previous_special_offset'] = state
        point = calculate_horn(f,segments,driver,rear_chamber,**options)
        state = point.special_offset_output
        return response_phase(point,radiation,ripole)

    phase, reference = response_phase(center,radiation,ripole)
    delay, reference_delay = group_delay(frequency_hz,at_offset,frequency_scale)
    seconds = delay*.001
    return ChartSample(center,phase,reference,delay,reference_delay,seconds*options.get('sound_speed_cm_s',34400),
                       seconds*frequency_hz)
