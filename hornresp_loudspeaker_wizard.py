"""Hornresp 60.60 Loudspeaker Wizard and Dual Offset TL editing.

Lengths, areas, rear volume and path are in cm, cm², litres and cm. See
analysis/recovery/loudspeaker-wizard/HANDOFF.md for the original handlers.
"""
from dataclasses import dataclass, field, replace
from math import exp, isfinite, log, pi, sqrt

from hornresp_direct_radiators import DirectRadiator
from hornresp_resize import _format_parameter
from hornresp_rounding import round_r8
from hornresp_topologies import NativeHornSegment


def _segments(values):
    segments = tuple(values)
    if not 1 <= len(segments) <= 4 or any(not isinstance(s, NativeHornSegment) for s in segments):
        raise ValueError('The Wizard requires one to four prepared native segments')
    return segments


def _saved_segments(segments):
    return tuple(replace(s, profile='Con' if s.profile == 'Cyl' else s.profile,
                         throat_area_cm2=_format_parameter(s.throat_area_cm2, 2),
                         mouth_area_cm2=_format_parameter(s.mouth_area_cm2, 2),
                         length_cm=_format_parameter(s.length_cm, 2))
                 for s in segments)


def _record_values(segments):
    return {field: value for i, s in enumerate(segments)
            for field, value in zip((4 + 4*i, 5 + 4*i, 6 + 4*i),
                                    (s.throat_area_cm2, s.mouth_area_cm2, s.length_cm))}


@dataclass(frozen=True)
class LoudspeakerWizard:
    """Prepared serial, single-offset or direct-radiator editor state.

    Instantiate from the existing calculator geometry. Successive width edits
    use the initial width and section heights captured by the first edit.
    Use committed_geometry for the geometry written by the Wizard's Save.
    """

    geometry: tuple[NativeHornSegment, ...] | DirectRadiator
    topology: str = 'normal'
    rear_volume_litres: float | None = None
    path_length_cm: float | None = None
    volume_in_cc: bool = False
    _width_reference: tuple[tuple[tuple[float, float], ...], float | None] | None = field(default=None, repr=False)

    def __post_init__(self):
        if isinstance(self.geometry, DirectRadiator):
            if self.topology != 'normal':
                raise ValueError('Direct radiators use normal topology')
        else:
            object.__setattr__(self, 'geometry', _segments(self.geometry))
        if self.topology not in ('normal', 'OD', 'OD1', 'OD2', 'OD3'):
            raise ValueError('Use a normal or single-driver offset Wizard geometry')
        for value in (self.rear_volume_litres, self.path_length_cm):
            if value is not None and (not isfinite(value) or value < 0):
                raise ValueError('Rear volume and acoustic path must be nonnegative and finite')

    @property
    def committed_geometry(self):
        if isinstance(self.geometry, DirectRadiator):
            return self.geometry
        return _saved_segments(self.geometry)

    @property
    def record_values(self):
        values = {} if isinstance(self.geometry, DirectRadiator) else _record_values(self.committed_geometry)
        if self.rear_volume_litres is not None:
            values[28] = _format_parameter(self.rear_volume_litres, 2)
        return values

    @property
    def record_captions(self):
        if isinstance(self.geometry, DirectRadiator):
            return {}
        return {6 + 4*i: s.profile for i, s in enumerate(self.committed_geometry)}

    def edit_segment(self, index, segment):
        """Apply one prepared serial segment update and invalidate the Width reference."""
        if isinstance(self.geometry, DirectRadiator) or not 0 <= index < len(self.geometry):
            raise ValueError('The segment index is inactive')
        segments = self.geometry[:index] + (segment,) + self.geometry[index+1:]
        return replace(self, geometry=segments, _width_reference=None)

    def with_width(self, width_cm, *, initial_width_cm=None):
        """Apply the normal serial Width tool to the original captured heights."""
        if self.topology != 'normal' or isinstance(self.geometry, DirectRadiator):
            raise ValueError('Width scaling requires a serial horn geometry')
        if not isfinite(width_cm):
            raise ValueError('Width must be finite')
        width = min(300., max(1., _format_parameter(width_cm, 1)))
        if self._width_reference is None:
            if initial_width_cm is None or not isfinite(initial_width_cm) or not 1 <= initial_width_cm <= 300:
                raise ValueError('Supply the original width in [1, 300] cm on the first edit')
            heights = tuple((s.throat_area_cm2 / initial_width_cm, s.mouth_area_cm2 / initial_width_cm)
                            for s in self.geometry)
            volume_height = None
            if self.rear_volume_litres is not None:
                volume = self.rear_volume_litres * (1000 if self.volume_in_cc else 1)
                volume_height = volume / initial_width_cm
            reference = heights, volume_height
        else:
            if initial_width_cm is not None:
                raise ValueError('The initial width has already been captured')
            reference = self._width_reference
        heights, volume_height = reference
        areas = tuple((a * width, b * width) for a, b in heights)
        volume = None if volume_height is None else volume_height * width
        if any(max(a, b) > 99999.99 for a, b in areas) or (volume is not None and volume / 1000 > 99999.99):
            raise ValueError('Width exceeds the original geometry limit')
        if volume is not None and self.volume_in_cc:
            volume /= 1000
        return replace(self, geometry=tuple(replace(s, throat_area_cm2=a, mouth_area_cm2=b)
                                            for s, (a, b) in zip(self.geometry, areas)),
                       rear_volume_litres=volume, _width_reference=reference)


def loudspeaker_wizard_calculator_inputs(wizard, driver, *, rear_chamber=None, committed=False):
    """Return shared calculate_horn/calculate_sweep inputs for the selected design."""
    from hornresp import DistributedRearChamber, RearChamber

    if not isinstance(wizard, LoudspeakerWizard):
        raise TypeError('Expected a single-driver LoudspeakerWizard')
    if wizard.rear_volume_litres is not None:
        if not isinstance(rear_chamber, (RearChamber, DistributedRearChamber)):
            raise ValueError('Supply the rear chamber whose volume the Wizard edits')
        volume = wizard.record_values[28] if committed else wizard.rear_volume_litres
        rear_chamber = replace(rear_chamber, volume_litres=volume)
    inputs = dict(segments=wizard.committed_geometry if committed else wizard.geometry,
                  driver=driver, topology=wizard.topology, rear_chamber=rear_chamber)
    if wizard.path_length_cm is not None:
        inputs['spacing_cm'] = wizard.path_length_cm
    return inputs


def _auto_s3(s2, s4, l23, l34, profile):
    total = l23 + l34
    if profile == 'Con':
        r2, r4 = sqrt(s2 / pi), sqrt(s4 / pi)
        radius = r2 + l23 * ((r4 - r2) / total)
        area = radius * (radius * pi)
    elif profile == 'Exp':
        area = s2 * exp(l23 * (log(s4 / s2) / total))
    elif profile == 'Par':
        ratio = s4 / s2
        area = s2 if ratio == 1 else s2 * (l23 / (total / (ratio - 1)) + 1)
    else:
        raise ValueError('Auto S3 requires a Con, Exp or Par profile')
    return _format_parameter(area, 2)


@dataclass(frozen=True)
class DualOffsetTLWizard:
    """Prepared Dual Offset TL geometry, S3/Path controls and Save fields."""

    segments: tuple[NativeHornSegment, ...]
    termination: str = 'open'
    fixed_centre: bool = True
    auto_s3: bool = False
    auto_path: bool = True
    manual_path_cm: float = 0.
    _total_length_cm: float | None = field(default=None, repr=False)
    _centre_cm: float | None = field(default=None, repr=False)

    def __post_init__(self):
        segments = _segments(self.segments)
        if self.termination not in ('open', 'mass_load', 'port'):
            raise ValueError('Select open, mass_load or port termination')
        if len(segments) not in ((3, 4) if self.termination == 'open' else (4,)):
            raise ValueError('Dual Offset TL requires three or four segments as applicable')
        if not isfinite(self.manual_path_cm) or self.manual_path_cm < 0:
            raise ValueError('Manual path must be nonnegative and finite')
        if self.auto_s3:
            second, third = segments[1:3]
            area = _auto_s3(second.throat_area_cm2, third.mouth_area_cm2, second.length_cm,
                            third.length_cm, second.profile)
            segments = (segments[0], replace(second, mouth_area_cm2=area),
                        replace(third, throat_area_cm2=area), *segments[3:])
        object.__setattr__(self, 'segments', segments)
        if self._total_length_cm is None:
            object.__setattr__(self, '_total_length_cm', sum(s.length_cm for s in segments))
        if self._centre_cm is None:
            object.__setattr__(self, '_centre_cm', segments[0].length_cm + segments[1].length_cm / 2)

    @property
    def path_length_cm(self):
        if not self.auto_path:
            return self.manual_path_cm
        lengths = tuple(s.length_cm for s in self.segments)
        path = lengths[1] / 2 + lengths[2]
        if len(lengths) == 4 and self.termination != 'port':
            path += lengths[3]
        return round_r8(path, 1)

    @property
    def committed_geometry(self):
        return _saved_segments(self.segments)

    @property
    def record_values(self):
        return _record_values(self.committed_geometry)

    @property
    def record_captions(self):
        return {6 + 4*i: s.profile for i, s in enumerate(self.committed_geometry)}

    def edit_l23(self, length_cm):
        """Redistribute L12/L34 while holding the prepared total length constant."""
        if not isfinite(length_cm) or length_cm < .1:
            raise ValueError('L23 must be at least .1 cm')
        first, second, third, *tail = self.segments
        l12, l23, l45 = first.length_cm, length_cm, tail[0].length_cm if tail else 0.
        total, centre = self._total_length_cm, self._centre_cm
        if self.fixed_centre:
            l12 = centre - l23 / 2
            if l12 < .1:
                l12 = .1
                l23 = (centre - .1) * 2
            l34 = ((total - l12) - l23) - l45
            if l34 < .1:
                l34 = .1
                l23 = (((total - centre) - .1) - l45) * 2
                l12 = ((total - l23) - l34) - l45
        else:
            l34 = ((total - l12) - l23) - l45
            if l34 < .1:
                l34 = .1
                l23 = ((total - l12) - .1) - l45
            centre = l23 / 2 + l12
        return replace(self, segments=(replace(first, length_cm=l12),
                                       replace(second, length_cm=l23),
                                       replace(third, length_cm=l34), *tail),
                       _centre_cm=centre)

    def set_auto_s3(self, enabled):
        """Choose Auto or retain the current S3 when returning to Manual."""
        return replace(self, auto_s3=enabled)

    def edit_s3(self, area_cm2):
        """Apply a prepared Manual S3 to both adjoining segment endpoints."""
        if self.auto_s3:
            raise ValueError('Switch S3 to Manual before entering an area')
        first, second, third, *tail = self.segments
        return replace(self, segments=(first, replace(second, mouth_area_cm2=area_cm2),
                                       replace(third, throat_area_cm2=area_cm2), *tail))

    def set_auto_path(self, enabled):
        """Choose Auto or retain the current acoustic path as the Manual value."""
        return replace(self, auto_path=enabled, manual_path_cm=self.path_length_cm)
