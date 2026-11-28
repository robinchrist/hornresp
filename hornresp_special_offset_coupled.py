"""The Hornresp 60.60 CH1 side-port route in 0x1135b80."""

from dataclasses import dataclass, replace
from math import isfinite, pi

from hornresp_chambers import chamber_compliance, chamber_load
from hornresp_enclosures import EnclosureRadiator
from hornresp_segments import cylindrical_transfer, propagate_pair, transform_impedance
from hornresp_special_offset import SpecialOffset, SpecialOffsetLoad, SpecialOffsetPort, special_offset_load
from hornresp_topologies import NativeHornSegment, horn_load


@dataclass(frozen=True)
class SpecialOffsetCoupled:
    """CH1 with a closed first end, a side port, and an opposite radiating horn.

    The driver enters the first three segments at S2. The side port branches
    at S3 and the third segment has a closed end. The fourth segment is on
    the driver's other face. A prepared front chamber is (litres, depth_cm).
    """

    segments: tuple[NativeHornSegment, ...]
    port: SpecialOffsetPort
    front_chamber: tuple[float, float] | None = None
    front_chamber_lumped: bool = False
    leakage_resistance: float = 0

    def __post_init__(self):
        segments = tuple(self.segments)
        if len(segments) != 4 or any(
            not isinstance(segment, NativeHornSegment)
            or segment.profile not in ('Con', 'Exp', 'Par', 'Cyl') for segment in segments
        ):
            raise ValueError('Coupled offset CH1 requires four Con/Exp/Par/Cyl segments')
        object.__setattr__(self, 'segments', segments)
        if not isinstance(self.port, SpecialOffsetPort):
            raise ValueError('Use SpecialOffsetPort for the CH1 side branch')
        if not isinstance(self.front_chamber_lumped, bool):
            raise ValueError('Select the CH1 front chamber model with a boolean value')
        if not isfinite(self.leakage_resistance):
            raise ValueError('Offset leakage resistance must be finite')
        if self.front_chamber is not None:
            chamber = tuple(self.front_chamber)
            if len(chamber) != 2 or not all(isfinite(value) and value > 0 for value in chamber):
                raise ValueError('Coupled offset front chamber requires positive litres and depth')
            object.__setattr__(self, 'front_chamber', chamber)
        elif self.front_chamber_lumped:
            raise ValueError('Select a front chamber before enabling lumped compliance')


def special_offset_coupled_load(
    selection: SpecialOffsetCoupled, frequency_hz: float, driver_area_cm2: float,
    space_factor: float = 2, sound_speed_cm_s: float = 34400,
    density_g_cm3: float = .001205,
) -> SpecialOffsetLoad:
    """Return both face loads in cgs and both radiating mouths per unit diaphragm Q."""
    if not isinstance(selection, SpecialOffsetCoupled):
        raise ValueError('Use a SpecialOffsetCoupled selection')
    args = (frequency_hz, space_factor, sound_speed_cm_s, density_g_cm3)
    rear = special_offset_load(
        SpecialOffset(selection.segments[:3], selection.port,
                      leakage_resistance=selection.leakage_resistance),
        frequency_hz, driver_area_cm2, space_factor, sound_speed_cm_s, density_g_cm3,
    )
    front = horn_load(selection.segments[3:], *args)
    front_impedance = front.throat_impedance
    chamber_ratio = 1+0j
    if selection.front_chamber is not None:
        volume, depth = selection.front_chamber
        if selection.front_chamber_lumped:
            compliance = chamber_compliance(volume, sound_speed_cm_s, density_g_cm3)
            front_impedance = chamber_load(frequency_hz, front.throat_impedance, compliance)
            chamber_ratio = front_impedance / front.throat_impedance
        else:
            matrix = cylindrical_transfer(
                1000 * volume / depth, depth, 2 * pi * frequency_hz / sound_speed_cm_s,
                density_g_cm3 * sound_speed_cm_s,
            )
            front_impedance = transform_impedance(matrix, front.throat_impedance)
            chamber_ratio, _ = propagate_pair(matrix, 1+0j, front_impedance)
    radiator = EnclosureRadiator(
        None, 'front', selection.segments[3].mouth_area_cm2,
        chamber_ratio * front.volume_velocity_ratios[-1], front.mouth_radiation_impedance,
        chamber_ratio * front.pressure_per_throat_volume_velocity[-1],
    )
    return replace(rear, first_face_impedance=front_impedance, radiators=(radiator, rear.radiators[1]))
