"""Hornresp 60.60 direct-radiator and flat/H/U open-baffle selection.

Geometry uses cm/cm². Loads use native g/(cm⁴*s), and each face's states
are normalized to its outward flow. Original selection and spacing preparation
are documented in analysis/recovery/direct-radiators/HANDOFF.md.
"""
from dataclasses import dataclass
from math import exp, isfinite, pi, sqrt

from hornresp_directivity import directivity_grid
from hornresp_polar import AngularSource
from hornresp_radiation import piston_radiation_impedance
from hornresp_rounding import round_r8
from hornresp_segments import cylindrical_transfer, propagate_pair, transform_impedance
from hornresp_topologies import HornFilling, HornLoad, NativeHornSegment, horn_load


@dataclass(frozen=True)
class DirectRadiator:
    """Native mode, optional baffle area, and the two entered frame depths.

    infinite_baffle has no geometry. unbaffled defaults to effective driver Sd;
    flat_baffle requires area>Sd. h_frame has both depths>.1cm; u_frame has
    exactly one depth>.1cm, permitting either front/rear orientation.
    """
    mode: str = 'infinite_baffle'
    area_cm2: float | None = None
    front_depth_cm: float = 0.0
    rear_depth_cm: float = 0.0
    front_filling: HornFilling | None = None
    rear_filling: HornFilling | None = None

    def __post_init__(self):
        if self.mode not in ('infinite_baffle', 'unbaffled', 'flat_baffle', 'h_frame', 'u_frame'):
            raise ValueError('Unknown direct-radiator mode')
        if not all(isfinite(v) and v >= 0 for v in (self.front_depth_cm, self.rear_depth_cm)):
            raise ValueError('Frame depths must be nonnegative and finite')
        if self.area_cm2 is not None and (not isfinite(self.area_cm2) or self.area_cm2 <= 0):
            raise ValueError('Baffle area must be positive and finite')
        if self.mode == 'infinite_baffle':
            if self.area_cm2 is not None or self.front_depth_cm or self.rear_depth_cm:
                raise ValueError('Infinite baffle has no finite geometry')
        elif self.mode != 'unbaffled' and self.area_cm2 is None:
            raise ValueError('Finite baffles require their entered area')
        front, rear = self.front_depth_cm > .1, self.rear_depth_cm > .1
        for filling, long_side in ((self.front_filling, front), (self.rear_filling, rear)):
            if filling is not None and (not long_side or not isinstance(filling, HornFilling)):
                raise ValueError('Frame filling requires HornFilling on a side deeper than 0.1 cm')
        if self.mode in ('unbaffled', 'flat_baffle') and (front or rear):
            raise ValueError('Flat/unbaffled modes require both depths <= .1cm')
        if self.mode == 'h_frame' and not (front and rear):
            raise ValueError('H-frame requires both depths > .1cm')
        if self.mode == 'u_frame' and front == rear:
            raise ValueError('U-frame requires exactly one depth > .1cm')


@dataclass(frozen=True)
class DirectRadiatorLoad:
    front_impedance: complex
    rear_impedance: complex
    front_path: HornLoad
    rear_path: HornLoad
    spacing_cm: float
    front_spacing_cm: float
    rear_spacing_cm: float

    @property
    def driver_impedance(self):
        return self.front_impedance + self.rear_impedance


def baffle_spacing(area_cm2: float, driver_area_cm2: float, front_depth_cm: float = 0,
                   rear_depth_cm: float = 0, space_factor: float = 2) -> tuple[float, float, float]:
    """0x1180330: rounded total spacing and the two unrounded side lengths.

    The .1cm guards discard entered short depths before this calculation.
    The original clamps the effective baffle radius upward to driver radius.
    """
    if not all(isfinite(v) and v > 0 for v in (area_cm2, driver_area_cm2)):
        raise ValueError('Baffle and driver areas must be positive and finite')
    if not all(isfinite(v) and v >= 0 for v in (front_depth_cm, rear_depth_cm)):
        raise ValueError('Frame depths must be nonnegative and finite')
    directivity_grid(space_factor)
    factor = {.5: 1.8, 1: 1.6, 2: 1.2, 4: 1.0}[space_factor]
    driver_radius = sqrt(driver_area_cm2 / pi)
    radius = max(factor * sqrt(area_cm2 / pi), driver_radius)
    front = front_depth_cm if front_depth_cm > .1 else 0
    rear = rear_depth_cm if rear_depth_cm > .1 else 0
    common = 1.136 - .19 / ((front + rear) / radius + 1.14)
    transition = (common - exp(.455 * (driver_radius / radius)**2) * .308) * radius
    baseline = (common - exp(.455) * .308) * radius
    def side(depth):
        if depth > transition:
            return depth + baseline
        return transition + (depth / transition) * (depth + baseline - transition)
    a, b = side(front), side(rear)
    return round_r8(a + b, 1), a, b


def direct_radiator_load(selection: DirectRadiator, frequency_hz: float, driver_area_cm2: float,
                          space_factor: float = 2, sound_speed_cm_s: float = 34400,
                          density_g_cm3: float = .001205) -> DirectRadiatorLoad:
    """Original front dispatcher/main rear-load branches, without UI controls.

    Both short sides use piston(Sd), independently of finite baffle area. Each
    long side uses piston(area) followed by its cylinder. Front/rear air loads
    both enter mechanics, including infinite-baffle mode; only the selected
    radiation output contributes reported far-field SPL.
    """
    if not isinstance(selection, DirectRadiator):
        raise ValueError('Require a DirectRadiator selection')
    if not all(isfinite(v) and v > 0 for v in
               (frequency_hz, driver_area_cm2, sound_speed_cm_s, density_g_cm3)):
        raise ValueError('Frequency, driver area, sound speed and density must be positive and finite')
    directivity_grid(space_factor)
    area = selection.area_cm2 if selection.area_cm2 is not None else driver_area_cm2
    if area < driver_area_cm2:
        raise ValueError('Baffle area must be at least effective driver Sd')
    if selection.mode == 'unbaffled' and area != driver_area_cm2:
        raise ValueError('Unbaffled mode requires baffle area equal to effective driver Sd')
    if selection.mode == 'flat_baffle' and area <= driver_area_cm2:
        raise ValueError('Flat baffle requires area greater than effective driver Sd')
    k = (2 * pi * frequency_hz) / sound_speed_cm_s
    def face(depth, filling):
        if filling is not None and filling.airflow_resistivity_mks and filling.tal_percent:
            segment = NativeHornSegment('Con', area, area, depth)
            return horn_load((segment,), frequency_hz, space_factor, sound_speed_cm_s,
                             density_g_cm3, fillings=(filling,))
        short = depth <= .1
        terminal = piston_radiation_impedance(driver_area_cm2 if short else area,
                                              space_factor, k, sound_speed_cm_s, density_g_cm3)
        if short:
            return HornLoad(terminal, (terminal,), (1+0j,), (terminal,), terminal)
        matrix = cylindrical_transfer(area, depth, k, sound_speed_cm_s*density_g_cm3)
        load = transform_impedance(matrix, terminal)
        flow, pressure = propagate_pair(matrix, 1+0j, load)
        return HornLoad(load, (load, terminal), (1+0j, flow), (load, pressure), terminal)
    front = face(selection.front_depth_cm, selection.front_filling)
    rear = face(selection.rear_depth_cm, selection.rear_filling)
    spacing = ((0.0, 0.0, 0.0) if selection.mode == 'infinite_baffle' else
               baffle_spacing(area, driver_area_cm2, selection.front_depth_cm,
                              selection.rear_depth_cm, space_factor))
    return DirectRadiatorLoad(front.throat_impedance, rear.throat_impedance,
                              front, rear, *spacing)


def _direct_radiator_angular_source(selection, driver_area_cm2, radiation):
    if radiation not in ('front', 'rear', 'combined'):
        raise ValueError('Radiation must be front, rear or combined')
    if radiation == 'combined':
        if selection.mode == 'infinite_baffle':
            raise ValueError('Infinite baffle has no combined-output selector')
        return AngularSource('Cosine', 0, 0, 0)
    depth = selection.front_depth_cm if radiation == 'front' else selection.rear_depth_cm
    if depth > .1:
        return AngularSource('Cyl', selection.area_cm2, selection.area_cm2, depth)
    return AngularSource('Piston', driver_area_cm2, driver_area_cm2, 0)


def direct_radiator_directivity(selection: DirectRadiator, frequency_hz: float,
                                 driver_area_cm2: float, radiation: str = 'front',
                                 angle_degrees: int = 0, space_factor: float = 2,
                                 sound_speed_cm_s: float = 34400) -> tuple[list[float], float]:
    """0x9ba6a0: piston for an exposed face, cosine for combined open baffles.

    An active frame side uses the cylindrical mouth pattern at the frame area.
    """
    if not isinstance(selection, DirectRadiator):
        raise ValueError('Require a DirectRadiator selection')
    if not all(isfinite(v) and v > 0 for v in
               (frequency_hz, driver_area_cm2, sound_speed_cm_s)):
        raise ValueError('Frequency, driver area and sound speed must be positive and finite')
    maximum, _ = directivity_grid(space_factor)
    if not isinstance(angle_degrees, int) or not 0 <= angle_degrees <= maximum:
        raise ValueError('Require an integer observation angle in the native angular range')
    source = _direct_radiator_angular_source(selection, driver_area_cm2, radiation)
    result = source.response(frequency_hz, angle_degrees, space_factor, sound_speed_cm_s)
    return list(result.pattern), result.correction_db
