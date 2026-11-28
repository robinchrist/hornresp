"""Hornresp 60.60 Loudspeaker Wizard and Dual Offset TL editing.

Lengths, areas, rear volume and path are in cm, cm², litres and cm. See
analysis/recovery/loudspeaker-wizard/HANDOFF.md for the original handlers.
"""
from dataclasses import dataclass, field, replace
from cmath import phase
from math import cos, exp, isfinite, log, log10, pi, sin, sqrt

from hornresp_math import complex_phase

from hornresp_special_offset_coupled import SpecialOffsetCoupled
from hornresp_direct_radiators import DirectRadiator, baffle_spacing
from hornresp_geometry_tools import dipole_path_length, offset_path_length, schematic_profile
from hornresp_loudspeaker_controls import WizardPortControl
from hornresp_resize import _format_parameter
from hornresp_rounding import round_r8
from hornresp_special_offset import SpecialOffset
from hornresp_topologies import HornFilling, NativeHornSegment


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


def _prepare_fillings(values, count):
    values = (None,)*count if values is None else tuple(values)
    if len(values) != count or any(v is not None and not isinstance(v, HornFilling) for v in values):
        raise ValueError('Supply one HornFilling or None for each active segment')
    return values


def _edit_filling(wizard, index, *, airflow_resistivity_mks=None, tal_percent=None, all_segments=False):
    if not isinstance(index, int) or not 0 <= index < len(wizard.fillings):
        raise ValueError('The filling segment index is inactive')
    updated = list(wizard.fillings)
    for i in range(len(updated)) if all_segments else (index,):
        old = updated[i] or HornFilling(0)
        updated[i] = HornFilling(old.airflow_resistivity_mks if airflow_resistivity_mks is None
                                else airflow_resistivity_mks,
                                old.tal_percent if tal_percent is None else tal_percent)
    return replace(wizard, fillings=tuple(updated))


def _filling_record_values(fillings):
    result = []
    for setting in (*fillings, *((None,) * (4-len(fillings)))):
        if setting is None:
            result.append((0., ' -0'))
        else:
            percent = setting.tal_percent
            result.append((setting.airflow_resistivity_mks, abs(percent) if abs(percent) == 100
                           else percent if percent else ' -0'))
    return tuple(result)


def _has_filling(values):
    return any(value and value.tal_percent and value.airflow_resistivity_mks for value in values)


def _cycle_segment_flare(segments, index, all_segments, stepped, automatic, closed_mouth):
    if not isinstance(index, int) or not 0 <= index < len(segments):
        raise ValueError('The flare segment index is inactive')
    profile = segments[index].profile
    if profile == 'Con' and stepped and not any(automatic):
        next_profile = 'Cyl'
    elif profile in ('Con', 'Cyl'):
        next_profile = 'Exp' if len(segments) > 1 or closed_mouth else 'Par'
    elif profile in ('Exp', 'Par'):
        next_profile = 'Par' if profile == 'Exp' else 'Con'
    else:
        raise ValueError('The Wizard flare cycle applies to Con, Cyl, Exp and Par')
    return tuple(replace(s, profile=next_profile,
                         mouth_area_cm2=s.throat_area_cm2 if next_profile == 'Cyl' else s.mouth_area_cm2)
                 if all_segments or i == index else s for i, s in enumerate(segments))


def _update_automatic_areas(segments, automatic, stepped):
    """Use the first flare in an Auto run between its Manual endpoints."""
    if not stepped:
        for i in range(1, len(segments)):
            previous = segments[i - 1].mouth_area_cm2
            if segments[i].throat_area_cm2 != previous:
                segments[i] = replace(segments[i], throat_area_cm2=previous)
    if len(automatic) == 3 and all(automatic):
        # The first two Auto flags take the first branch in 0xE4C2B0.
        automatic = (True, True, False)
    lengths = tuple(s.length_cm for s in segments)
    for start in range(len(automatic)):
        if not automatic[start] or start and automatic[start - 1]:
            continue
        end = start + 1
        while end < len(automatic) and automatic[end]:
            end += 1
        throat, mouth = segments[start].throat_area_cm2, segments[end].mouth_area_cm2
        profile = segments[start].profile
        for joint in range(start, end):
            area = _wizard_junction_area(throat, mouth, sum(lengths[start:joint+1]),
                                        sum(lengths[joint+1:end+1]), profile)
            segments[joint] = replace(segments[joint], mouth_area_cm2=area)
            segments[joint+1] = replace(segments[joint+1], throat_area_cm2=area)
    return tuple(segments)


def _refresh_saved_flares(fields, sound_speed):
    """Refresh the ordinary Wizard's analytic flare readouts (frmMain 0x909df0)."""
    from hornresp_record_profiles import _AUXILIARY_FOURTH_SECTION
    if not isfinite(sound_speed) or sound_speed <= 0:
        raise ValueError('Sound speed must be positive and finite')
    sections = {}
    for start in range(4, 20, 4):
        flare = fields[start+2][0]
        if flare not in ('Con', 'Exp', 'Par', 'Cyl'):
            continue
        throat, mouth, length = (float(fields[i][1]) for i in range(start, start+3))
        if min(throat, mouth, length) <= 0:
            continue
        section = NativeHornSegment(flare, throat, mouth, length)
        cutoff = sound_speed*log(mouth/throat)/(4*pi*length) if flare == 'Exp' else 0.
        index = start+3
        label = fields[index][0]
        fields[index] = ('F23' if label == 'AT' else label), f'{_format_parameter(cutoff, 2):.2f}'
        sections[start] = section
    if fields[27][0] in _AUXILIARY_FOURTH_SECTION:
        sections.pop(16, None)
    if not sections or fields[6][0] not in ('Con', 'Cyl', 'Exp', 'Par'):
        return
    last = max(sections)
    section = sections[last]
    throat, mouth = schematic_profile((section,), increment_cm=section.length_cm).profiles[0]
    if fields[105][1] == '1':
        fields[3] = 'Clo', '0.00'
    elif section.profile == 'Exp':
        space = float(fields[0][1].split()[0])
        ratio = 4*float(fields[last+3][1])/sound_speed*sqrt(pi*section.mouth_area_cm2/space) if space else 0.
        fields[3] = 'Cir', f'{_format_parameter(ratio, 2):.2f}'
    else:
        fields[3] = 'Fta', f'{_format_parameter(mouth.angle_degrees, 2):.2f}'
    if last == 4 and section.profile in ('Par', 'Exp'):
        fields[11] = 'AT', f'{_format_parameter(throat.angle_degrees, 2):.2f}'
    elif fields[11][0] == 'AT':
        fields[11] = 'F23', '0.00'


@dataclass(frozen=True)
class WizardRecordUpdate:
    """Main parameter fields and auxiliary state written by the Wizard."""

    values: dict[int, float]
    captions: dict[int, str]
    fillings: tuple[tuple[float, int | str], ...]
    path_length_cm: float | None
    filling_enabled: bool
    port_end_correction: bool | None = None
    auto_path: bool | None = None

    def apply_to(self, record, *, sound_speed_cm_s=34400.):
        """Apply Save to the current design's exchange record before storing it."""
        from hornresp_record_exchange import HornrespRecord, _DAT_SLOTS
        if not isinstance(record, HornrespRecord):
            raise TypeError('Wizard Save requires a current exchange record')
        fields = list(record.fields)
        for native in self.values.keys() | self.captions.keys():
            slot = _DAT_SLOTS.index(native)
            caption, value = fields[slot]
            if native in self.values:
                number = self.values[native]
                if native == 28 and caption == 'Vrc' and int(record.values[102]) & 2:
                    number *= 1000
                places = 1 if number > 99999.99 else 2
                value = f'{number:.{places}f}'
            fields[slot] = self.captions.get(native, caption), value
        for i, (resistivity, percent) in enumerate(self.fillings):
            fields[49+i] = fields[49+i][0], f'{resistivity:.2f}'
            fields[53+i] = fields[53+i][0], str(int(percent)) if percent != ' -0' else '-0'
        if self.path_length_cm is not None and fields[42][0] == 'Acoustic Path Length':
            fields[42] = fields[42][0], f'{self.path_length_cm:.1f}'
            if self.auto_path is not None:
                fields[101] = fields[101][0], str(int(self.auto_path))
        if self.port_end_correction is not None:
            # The transfer flag stays enabled for absorbers and throat adaptors.
            enabled = self.port_end_correction or fields[38][0] in ('Ap1', 'Ap2')
            fields[107] = fields[107][0], str(int(enabled))
            if fields[38][0] == 'Ap' and fields[39][0] == 'Lpt' and fields[41][0] == 'Apt':
                fields[41] = 'Atc', fields[41][1]
        if record.captions[27] in ('TH', 'TH1') and fields[38][0] in ('Ap', 'Ap1'):
            other = ('Ap1', 'Lp') if fields[38][0] == 'Ap' else ('Ap', 'Lpt')
            if fields[35][0] != other[0]:
                fields[35] = other[0], record.values[38]
                fields[42] = other[1], record.values[39]
        if any(4 <= index <= 18 for index in self.values):
            _refresh_saved_flares(fields, sound_speed_cm_s)
        return replace(record, fields=tuple(fields))


@dataclass(frozen=True)
class UFrameCardioid:
    """Native Auto filling result for the long face of an open U-frame."""

    face: str
    filling: HornFilling
    thickness_cm: float
    specific_resistance_mks: float
    acoustic_resistance_mks: float


def u_frame_cardioid(geometry, driver_area_cm2, *, airflow_resistivity_mks=None,
                     space_factor=2, sound_speed_cm_s=34400, density_g_cm3=.001205):
    """Prepare FrmSpeaker's Auto transition or adjust it for an entered material."""
    if not isinstance(geometry, DirectRadiator) or geometry.mode != 'u_frame':
        raise ValueError('Cardioid Auto requires a direct radiator in an open U-frame')
    if (driver_area_cm2 is None or not isfinite(driver_area_cm2) or not 0 < driver_area_cm2 <= geometry.area_cm2
            or not all(isfinite(value) and value > 0 for value in (sound_speed_cm_s, density_g_cm3))):
        raise ValueError('Use positive air constants and effective Sd within the baffle area')
    front = geometry.front_depth_cm > .1
    depth = geometry.front_depth_cm if front else geometry.rear_depth_cm
    area = geometry.area_cm2
    spacing, _, _ = baffle_spacing(area, driver_area_cm2, geometry.front_depth_cm,
                                   geometry.rear_depth_cm, space_factor)
    speed, density = sound_speed_cm_s / 100, density_g_cm3 * 1000
    time = .8 * (spacing / 100) / speed
    compliance = (depth * area / 1e6) / (speed**2 * density)
    resistance = time / compliance
    specific = resistance * area / 1e4
    if airflow_resistivity_mks is None:
        for percent in range(1, 101):
            thickness = round_r8(percent * depth / 100, 2)
            if thickness == 0:
                raise ValueError('U-frame is too shallow for native Auto filling')
            resistivity = round_r8(specific / (thickness / 100), 2)
            if resistivity <= 99999.99:
                break
        else:
            raise ValueError('Cardioid resistance exceeds the native filling range')
    else:
        if not isfinite(airflow_resistivity_mks) or not 0 <= airflow_resistivity_mks <= 99999.99:
            raise ValueError('Airflow resistivity must be in [0, 99999.99] mks rayls/m')
        resistivity = round_r8(airflow_resistivity_mks, 2)
        required = round_r8(specific / resistivity * 100, 0) if resistivity else depth
        percent = 100 - int(round_r8(100 - 100 * min(depth, required) / depth, 0))
    thickness = percent * depth / 100
    return UFrameCardioid('front' if front else 'rear', HornFilling(resistivity, percent),
                          thickness, specific, resistance)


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
    fillings: tuple[HornFilling | None, ...] | None = None
    filling_enabled: bool = True
    stepped_segments: bool = False
    automatic_junctions: tuple[bool, ...] | None = None
    closed_mouth: bool = False
    _width_reference: tuple[tuple[tuple[float, float], ...], float | None] | None = field(default=None, repr=False)
    cardioid: UFrameCardioid | None = None
    cardioid_auto: bool = False
    port_control: WizardPortControl | None = None
    path_auto: bool = False
    path_space_factor: float = 2.
    offset_selection: SpecialOffset | SpecialOffsetCoupled | None = None

    def __post_init__(self):
        if isinstance(self.geometry, DirectRadiator):
            if self.topology != 'normal':
                raise ValueError('Direct radiators use normal topology')
        else:
            object.__setattr__(self, 'geometry', _segments(self.geometry))
        count = 0 if isinstance(self.geometry, DirectRadiator) else len(self.geometry)
        object.__setattr__(self, 'fillings', _prepare_fillings(self.fillings, count))
        automatic = ((False,) * max(0, count - 1) if self.automatic_junctions is None
                     else tuple(self.automatic_junctions))
        if len(automatic) != max(0, count - 1) or any(type(value) is not bool for value in automatic):
            raise ValueError('Supply one Manual or Auto flag per active junction')
        object.__setattr__(self, 'automatic_junctions', automatic)
        if self.topology not in ('normal', 'OD', 'OD1', 'OD2', 'OD3', 'CH', 'CH1', 'CH2', 'CH3',
                                 'SH1', 'SH2', 'SH3', 'SH4', 'TH', 'TH1', 'PH1', 'PH2', 'PH3', 'PH4'):
            raise ValueError('Use a topology supported by the ordinary Loudspeaker Wizard')
        for value in (self.rear_volume_litres, self.path_length_cm):
            if value is not None and (not isfinite(value) or value < 0):
                raise ValueError('Rear volume and acoustic path must be nonnegative and finite')
        if self.port_control is not None and not isinstance(self.port_control, WizardPortControl):
            raise TypeError('Expected a WizardPortControl')
        if self.offset_selection is not None:
            ordinary = isinstance(self.offset_selection, SpecialOffset) and self.topology in ('OD', 'OD1')
            coupled = isinstance(self.offset_selection, SpecialOffsetCoupled) and self.topology == 'CH1'
            if not (ordinary or coupled) or not self.closed_mouth or self.port_control is not None:
                raise ValueError('Use a prepared termination on a closed OD, OD1 or coupled CH1')
        if self.path_auto:
            object.__setattr__(self, 'path_length_cm', self._calculate_path())

    @property
    def committed_geometry(self):
        if isinstance(self.geometry, DirectRadiator):
            return self.geometry
        return _saved_segments(self.geometry)

    def _direct_geometry(self, *, retained=False):
        geometry = self.geometry
        if not retained and not self.filling_enabled:
            return replace(geometry, front_filling=None, rear_filling=None)
        if self.cardioid is not None:
            return replace(geometry, **{self.cardioid.face + '_filling': self.cardioid.filling})
        return geometry

    def _calculate_path(self):
        if isinstance(self.geometry, tuple):
            if self.topology == 'OD3' and len(self.geometry) == 4:
                near, far = self.geometry[0], self.geometry[-1]
                return dipole_path_length(near.throat_area_cm2, far.mouth_area_cm2,
                    near.length_cm, far.length_cm, space_factor=self.path_space_factor,
                    folded_baffle=True).length_cm
            if (self.topology in ('OD', 'OD1') and self.closed_mouth and len(self.geometry) >= 3
                    and ((self.port_control is not None and self.port_control.kind == 'offset_vent')
                         or (self.offset_selection is not None and
                             self.offset_selection.mode in ('vented', 'passive_radiator')))):
                return offset_path_length(self.geometry[1].length_cm,
                                          self.geometry[2].length_cm if len(self.geometry) == 4 else 0)
        raise ValueError('Path Auto requires a folded baffle or a closed offset vent')

    def set_auto_path(self, enabled, *, space_factor=None):
        """Change the Path label and retain the live value when switching to Manual."""
        return replace(self, path_auto=enabled,
                       path_space_factor=self.path_space_factor if space_factor is None else space_factor)

    def edit_path(self, length_cm):
        """Set the ordinary Wizard's prepared Manual path in cm."""
        if self.path_auto:
            raise ValueError('Select Manual before editing Path')
        self._calculate_path()
        if not isfinite(length_cm) or not 0 <= length_cm <= 999.9:
            raise ValueError('Path must be within [0, 999.9] cm')
        return replace(self, path_length_cm=round_r8(length_cm, 1))

    def cycle_port(self):
        if self.port_control is None:
            raise ValueError('The Wizard has no active Lp or Lpt control')
        if self.port_control.kind == 'throat_adaptor' and self.topology in ('OD', 'OD1', 'OD2', 'CH1'):
            raise ValueError('This offset throat adaptor uses a cylindrical port')
        return replace(self, port_control=self.port_control.cycle())

    @property
    def record_values(self):
        values = {} if isinstance(self.geometry, DirectRadiator) else _record_values(self.committed_geometry)
        if self.rear_volume_litres is not None:
            values[28] = _format_parameter(self.rear_volume_litres, 2)
        if self.port_control is not None:
            values.update(self.port_control.record_values)
        return values

    @property
    def record_captions(self):
        values = ({} if isinstance(self.geometry, DirectRadiator) else
                  {6 + 4*i: s.profile for i, s in enumerate(self.committed_geometry)})
        if self.port_control is not None:
            values.update(self.port_control.record_captions)
        return values

    def save(self):
        return WizardRecordUpdate(self.record_values, self.record_captions,
                                  self.filling_record_values, self.path_length_cm, self.filling_enabled,
                                  self.port_control.end_correction if self.port_control else None,
                                  self.path_auto)

    def edit_segment(self, index, segment):
        """Apply one prepared serial segment update and invalidate the Width reference."""
        if isinstance(self.geometry, DirectRadiator) or not 0 <= index < len(self.geometry):
            raise ValueError('The segment index is inactive')
        segments = self.geometry[:index] + (segment,) + self.geometry[index+1:]
        if any(self.automatic_junctions):
            segments = _update_automatic_areas(list(segments), self.automatic_junctions, self.stepped_segments)
        return replace(self, geometry=segments, _width_reference=None)

    def cycle_flare(self, index, *, all_segments=False):
        """Apply the segment length-label double-click, with the Ctrl option."""
        if isinstance(self.geometry, DirectRadiator):
            raise ValueError('Direct radiators have no horn flare slider')
        segments = _cycle_segment_flare(self.geometry, index, all_segments, self.stepped_segments,
                                        self.automatic_junctions, self.closed_mouth)
        if any(self.automatic_junctions):
            segments = _update_automatic_areas(list(segments), self.automatic_junctions, self.stepped_segments)
        return replace(self, geometry=segments, _width_reference=None)

    def set_auto_junction(self, index, enabled):
        """Toggle S2 through S4 between the calculated and retained area."""
        if not isinstance(index, int) or not 0 <= index < len(self.automatic_junctions):
            raise ValueError('The area junction index is inactive')
        if type(enabled) is not bool:
            raise ValueError('Use True for Auto or False for Manual')
        automatic = self.automatic_junctions[:index] + (enabled,) + self.automatic_junctions[index+1:]
        segments = _update_automatic_areas(list(self.geometry), automatic, self.stepped_segments)
        return replace(self, geometry=segments, automatic_junctions=automatic, _width_reference=None)

    def edit_area(self, index, area_cm2, *, endpoint='mouth'):
        """Apply an entered area and mirror the adjoining Manual junction."""
        if isinstance(self.geometry, DirectRadiator) or not 0 <= index < len(self.geometry):
            raise ValueError('The segment index is inactive')
        if endpoint not in ('throat', 'mouth'):
            raise ValueError('Select throat or mouth')
        if not isfinite(area_cm2) or not .01 <= area_cm2 <= 99999.99:
            raise ValueError('Area must be in [0.01, 99999.99] cm²')
        area = _format_parameter(area_cm2, 2)
        segments = list(self.geometry)
        current = segments[index]
        adjacent = index + (1 if endpoint == 'mouth' else -1)
        if 0 <= adjacent < len(segments) and self.automatic_junctions[min(index, adjacent)]:
            raise ValueError('Select Manual before editing this junction')
        if current.profile == 'Cyl':
            segments[index] = replace(current, throat_area_cm2=area, mouth_area_cm2=area)
        else:
            segments[index] = replace(current, **{endpoint + '_area_cm2': area})
        if not self.stepped_segments and 0 <= adjacent < len(segments):
            neighbor = segments[adjacent]
            other = 'mouth' if endpoint == 'throat' else 'throat'
            segments[adjacent] = replace(neighbor, **{other + '_area_cm2': area})
        return replace(self, geometry=_update_automatic_areas(segments, self.automatic_junctions,
                                                               self.stepped_segments),
                       _width_reference=None)

    @property
    def filling_record_values(self):
        """The four saved Fr and Tal pairs, including the native no-fill string."""
        if isinstance(self.geometry, DirectRadiator):
            geometry = self._direct_geometry(retained=True)
            rear = geometry.rear_filling
            if rear is not None:
                rear = replace(rear, tal_percent=-rear.tal_percent)
            return _filling_record_values((geometry.front_filling, None, None, rear))
        return _filling_record_values(self.fillings)

    def set_cardioid_auto(self, enabled, driver_area_cm2=None, **air):
        """Toggle U-frame Auto, retaining the prepared filling on return to Manual."""
        if type(enabled) is not bool:
            raise ValueError('Use True for Auto or False for Manual')
        if (not self.filling_enabled or not isinstance(self.geometry, DirectRadiator)
                or self.geometry.mode != 'u_frame'):
            raise ValueError('Enable Filling on a direct radiator in an open U-frame')
        cardioid = u_frame_cardioid(self.geometry, driver_area_cm2, **air) if enabled else self.cardioid
        return replace(self, cardioid=cardioid, cardioid_auto=enabled)

    def fit_cardioid_material(self, driver_area_cm2, airflow_resistivity_mks, **air):
        """Change Fr in Auto and retain the material thickness calculated by the Wizard."""
        if not self.filling_enabled or not self.cardioid_auto:
            raise ValueError('Select Cardioid Auto before fitting a material')
        cardioid = u_frame_cardioid(self.geometry, driver_area_cm2,
                                    airflow_resistivity_mks=airflow_resistivity_mks, **air)
        return replace(self, cardioid=cardioid)

    def set_filling_enabled(self, enabled):
        """Toggle all filling while keeping the entered values."""
        if not isinstance(enabled, bool):
            raise ValueError('Filling enable must be boolean')
        return replace(self, filling_enabled=enabled)

    def edit_filling(self, index, *, airflow_resistivity_mks=None, tal_percent=None, all_segments=False):
        """Set entered Fr or Tal, with the Ctrl-all option."""
        return _edit_filling(self, index, airflow_resistivity_mks=airflow_resistivity_mks,
                             tal_percent=tal_percent, all_segments=all_segments)

    def with_width(self, width_cm, *, initial_width_cm=None):
        """Apply Width to the captured horn heights or direct enclosure volume."""
        direct = isinstance(self.geometry, DirectRadiator)
        if self.topology != 'normal' or (direct and (self.geometry.mode != 'infinite_baffle'
                                                     or self.rear_volume_litres is None)):
            raise ValueError('Width scaling requires a serial horn or direct radiator enclosure')
        if not isfinite(width_cm):
            raise ValueError('Width must be finite')
        width = min(300., max(1., _format_parameter(width_cm, 1)))
        if self._width_reference is None:
            if initial_width_cm is None or not isfinite(initial_width_cm) or not 1 <= initial_width_cm <= 300:
                raise ValueError('Supply the original width in [1, 300] cm on the first edit')
            heights = () if direct else tuple(
                (s.throat_area_cm2 / initial_width_cm, s.mouth_area_cm2 / initial_width_cm)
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
        geometry = self.geometry if direct else tuple(replace(s, throat_area_cm2=a, mouth_area_cm2=b)
                                                       for s, (a, b) in zip(self.geometry, areas))
        return replace(self, geometry=geometry, rear_volume_litres=volume, _width_reference=reference)


def loudspeaker_wizard_calculator_inputs(wizard, driver, *, rear_chamber=None, committed=False,
                                        driver_controls=None, chamber_controls=None,
                                        chamber_tuning_hz=None, chamber_compliance_native=None,
                                        front_chamber=None, stub=None, radiation=None):
    """Return shared calculate_horn/calculate_sweep inputs for the selected design."""
    from hornresp import DistributedRearChamber, RearChamber

    if not isinstance(wizard, LoudspeakerWizard):
        raise TypeError('Expected a single-driver LoudspeakerWizard')
    if wizard.rear_volume_litres is not None:
        if not isinstance(rear_chamber, (RearChamber, DistributedRearChamber)):
            raise ValueError('Supply the rear chamber whose volume the Wizard edits')
        volume = wizard.record_values[28] if committed else wizard.rear_volume_litres
        rear_chamber = replace(rear_chamber, volume_litres=volume)
    if chamber_controls is not None:
        rear_chamber = chamber_controls.prepare_chamber(rear_chamber, tuning_hz=chamber_tuning_hz,
                                                        compliance_native=chamber_compliance_native)
    segments = wizard.committed_geometry if committed else wizard.geometry
    if isinstance(segments, DirectRadiator):
        segments = wizard._direct_geometry()
    inputs = dict(segments=segments,
                  driver=driver, topology=wizard.topology, rear_chamber=rear_chamber)
    if radiation is not None:
        inputs['radiation'] = radiation
    if front_chamber is not None:
        inputs['front_chamber'] = front_chamber
    if stub is not None:
        inputs['stub'] = stub
    if driver_controls is not None:
        inputs.update(driver=driver_controls.prepare_driver(driver), voltage=driver_controls.level,
                      drive_mode=driver_controls.drive_mode)
    if wizard.filling_enabled and _has_filling(wizard.fillings):
        if wizard.topology != 'normal':
            raise ValueError('The ordinary filling binder requires serial geometry')
        inputs['fillings'] = tuple(value if value and value.tal_percent and value.airflow_resistivity_mks
                                  else None for value in wizard.fillings)
    if wizard.path_length_cm is not None and radiation in (None, 'combined'):
        inputs['spacing_cm'] = wizard.path_length_cm
        if wizard.path_auto and wizard.topology == 'OD3':
            inputs['space_factor'] = wizard.path_space_factor
    if wizard.offset_selection is not None:
        if rear_chamber is not None or front_chamber is not None:
            raise ValueError('Use the chambers included in the prepared special offset selection')
        inputs.update(segments=replace(wizard.offset_selection, segments=segments), topology='normal')
    control = wizard.port_control
    if control is not None:
        if committed:
            values = control.record_values
            control = replace(control, area_cm2=values[29], length_cm=values[32],
                              other_area_cm2=values.get(33, control.other_area_cm2))
        if control.kind == 'rear_vent':
            inputs['rear_chamber'] = control.prepare_rear_chamber(rear_chamber)
        elif control.kind == 'offset_vent':
            if not wizard.closed_mouth or wizard.topology not in ('OD', 'OD1'):
                raise ValueError('An offset vent requires a closed OD or OD1 Wizard')
            sealed = None
            if rear_chamber is not None:
                if (not isinstance(rear_chamber, RearChamber) or not rear_chamber.depth_cm
                        or rear_chamber.port_area_cm2 is not None or rear_chamber.passive_radiator is not None
                        or rear_chamber.lining_thickness_cm):
                    raise ValueError('Use a prepared distributed sealed chamber on the opposite face')
                sealed = rear_chamber.volume_litres, rear_chamber.depth_cm
            inputs.update(segments=SpecialOffset(segments, control.offset_port(),
                entry_index=2 if wizard.topology == 'OD1' else 1, sealed_front_chamber=sealed),
                topology='normal', rear_chamber=None)
        elif control.kind == 'throat_adaptor':
            if not isinstance(segments, tuple) or front_chamber is None:
                raise ValueError('A throat adaptor requires a prepared horn and front chamber')
            if control.profile != 'Cyl' and wizard.topology in ('OD', 'OD1', 'OD2', 'CH1'):
                raise ValueError('This offset throat adaptor uses a cylindrical port')
            index = {'OD': 1, 'OD1': 2, 'OD2': 3, 'CH1': 1}.get(wizard.topology, 0)
            inputs['front_neck'] = control.segment(segments[index].throat_area_cm2)
        else:
            if not wizard.topology.startswith('SH') or not isinstance(stub, NativeHornSegment):
                raise ValueError('An absorber port requires an SH Wizard and prepared stub')
            inputs['stub_neck'] = control.segment(stub.throat_area_cm2)
    return inputs


def _wizard_junction_area(s2, s4, l23, l34, profile):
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
    fillings: tuple[HornFilling | None, ...] | None = None
    filling_enabled: bool = True
    stepped_segments: bool = False
    _total_length_cm: float | None = field(default=None, repr=False)
    _centre_cm: float | None = field(default=None, repr=False)
    port_control: WizardPortControl | None = None

    def __post_init__(self):
        segments = _segments(self.segments)
        object.__setattr__(self, 'fillings', _prepare_fillings(self.fillings, len(segments)))
        if self.termination not in ('open', 'mass_load', 'port'):
            raise ValueError('Select open, mass_load or port termination')
        if len(segments) not in ((3, 4) if self.termination == 'open' else (4,)):
            raise ValueError('Dual Offset TL requires three or four segments as applicable')
        if self.port_control is not None and (self.termination != 'port' or
                not isinstance(self.port_control, WizardPortControl) or self.port_control.kind != 'offset_vent'):
            raise ValueError('Use an offset Lpt control only on a dual offset-port line')
        if not isfinite(self.manual_path_cm) or self.manual_path_cm < 0:
            raise ValueError('Manual path must be nonnegative and finite')
        if self.auto_s3:
            second, third = segments[1:3]
            area = _wizard_junction_area(second.throat_area_cm2, third.mouth_area_cm2, second.length_cm,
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
        values = _record_values(self.committed_geometry)
        if self.port_control is not None:
            values.update(self.port_control.record_values)
        return values

    @property
    def record_captions(self):
        values = {6 + 4*i: s.profile for i, s in enumerate(self.committed_geometry)}
        if self.port_control is not None:
            values.update(self.port_control.record_captions)
        return values

    def save(self):
        return WizardRecordUpdate(self.record_values, self.record_captions,
                                  self.filling_record_values, self.path_length_cm, self.filling_enabled,
                                  self.port_control.end_correction if self.port_control else None,
                                  self.auto_path)

    def cycle_flare(self, index, *, all_segments=False):
        """Change an active line segment flare and refresh Auto S3."""
        segments = _cycle_segment_flare(self.segments, index, all_segments,
                                        self.stepped_segments, (self.auto_s3,), False)
        return replace(self, segments=segments)

    def set_fixed_centre(self, enabled):
        """Switch the L23 adjustment between a fixed midpoint and fixed L12."""
        if type(enabled) is not bool:
            raise ValueError('Use True for fixed centre or False for fixed L12')
        return replace(self, fixed_centre=enabled)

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

    @property
    def filling_record_values(self):
        """The four saved Fr and Tal pairs, including the native no-fill string."""
        return _filling_record_values(self.fillings)

    def set_filling_enabled(self, enabled):
        """Toggle all filling while keeping the entered values."""
        if not isinstance(enabled, bool):
            raise ValueError('Filling enable must be boolean')
        return replace(self, filling_enabled=enabled)

    def edit_filling(self, index, *, airflow_resistivity_mks=None, tal_percent=None, all_segments=False):
        """Set entered Fr or Tal, with the Ctrl-all option."""
        return _edit_filling(self, index, airflow_resistivity_mks=airflow_resistivity_mks,
                             tal_percent=tal_percent, all_segments=all_segments)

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

    def edit_path(self, length_cm):
        if self.auto_path:
            raise ValueError('Select Manual before editing Path')
        if not isfinite(length_cm) or not 0 <= length_cm <= 999.9:
            raise ValueError('Path must be within [0, 999.9] cm')
        return replace(self, manual_path_cm=round_r8(length_cm, 1))

    def cycle_port(self):
        if self.port_control is None:
            raise ValueError('The Wizard has no active Lpt control')
        return replace(self, port_control=self.port_control.cycle())


@dataclass(frozen=True)
class DualOffsetAcousticResponse:
    """Prepared acoustic states in dyn/cm² and cm³/s."""

    driver_flows: tuple[complex, complex]
    entry_pressures: tuple[complex, complex]
    line_exit_flow: complex
    line_exit_pressure: complex


def solve_dual_offset_acoustics(source_pressures, source_impedances, closed_impedance,
                                inter_entry, downstream_impedance, downstream_sections, *, neck=None):
    """Solve two pressure-source entries between a closed end and the outlet.

    Inputs and outputs use native acoustic units. Matrices are the forward
    row-vector convention, and downstream_impedance is seen at the S3 entry.
    For an offset port, downstream_sections ends at the S4 port junction.
    neck is the optional forward transfer from each diaphragm to its entry.
    """
    from hornresp_multiple_entry import solve_entry_network
    from hornresp_segments import propagate_pair

    if neck is None:
        neck = ((1, 0), (0, 1))
    (a, b), (c, d) = neck
    determinant = a*d-b*c
    try:
        first, second = tuple(a-c*z for z in source_impedances)
        pressure1, pressure2 = tuple(p*determinant/denominator
                                    for p, denominator in zip(source_pressures, (first, second)))
        impedance1, impedance2 = tuple((d*z-b)/denominator
                                      for z, denominator in zip(source_impedances, (first, second)))
        closed_divider = closed_impedance / (closed_impedance + impedance1)
        state = solve_entry_network((closed_divider*pressure1, pressure2),
                                    (closed_divider*impedance1, impedance2),
                                    (inter_entry,), (((1, 0), (0, 1)),), downstream_impedance)
        flows = tuple((d*p-node)/(d*z-b)
                      for p, node, z in zip(source_pressures, state.entry_pressures, source_impedances))
    except ZeroDivisionError as exc:
        raise ValueError('The dual offset acoustic source network is singular') from exc
    pressure1, pressure2 = state.entry_pressures
    exit_flow, exit_pressure = state.downstream_flow, pressure2
    for matrix in downstream_sections:
        exit_flow, exit_pressure = propagate_pair(matrix, exit_flow, exit_pressure)
    return DualOffsetAcousticResponse(flows,
                                      state.entry_pressures, exit_flow, exit_pressure)


@dataclass(frozen=True)
class DualOffsetDriveLimits:
    """The Wizard's separate per-driver Pmax and Xmax controls."""

    power_w: float
    peak_displacement_mm: float

    def __post_init__(self):
        if not all(isfinite(value) and value > 0 for value in (self.power_w, self.peak_displacement_mm)):
            raise ValueError('Pmax and Xmax must be positive and finite')


@dataclass(frozen=True)
class DualOffsetTLResponse:
    """Dual-driver voltage response. Complex state fields use SI units."""

    frequency_hz: float
    driver_currents: tuple[complex, complex]
    driver_volume_velocities: tuple[complex, complex]
    driver_peak_displacements_mm: tuple[float, float]
    entry_pressures: tuple[complex, complex]
    mouth_volume_velocity: complex
    mouth_pressure: complex
    electrical_impedance: complex
    outlet_power_w: float
    rear_volume_velocities: tuple[complex, complex]
    rear_powers_w: tuple[float, float]
    front_spl_db: float
    rear_spl_db: tuple[float, float]
    combined_spl_db: float
    drive_reference: complex = 1+0j
    excursion_limited: tuple[bool, bool] = (False, False)

    def selected_spl_db(self, radiation='front'):
        if radiation == 'front':
            return self.front_spl_db
        if radiation == 'combined':
            return self.combined_spl_db
        if radiation in ('rear1', 'rear2'):
            return self.rear_spl_db[0 if radiation == 'rear1' else 1]
        raise ValueError('Select front, rear1, rear2 or combined radiation')

    def phase_degrees(self, radiation='front'):
        """Get the original signed phase for one Power selector."""
        first, second = self.rear_volume_velocities
        if radiation == 'front':
            flow = -self.mouth_volume_velocity
        elif radiation == 'rear1':
            flow = first
        elif radiation == 'rear2':
            flow = second
        elif radiation == 'combined':
            flow = first + second - self.mouth_volume_velocity
        else:
            raise ValueError('Select front, rear1, rear2 or combined radiation')
        angle = complex_phase(1j * flow) - complex_phase(self.drive_reference)
        if abs(angle) > pi:
            angle -= 2*pi if angle > 0 else -2*pi
        return angle / pi * 180


def calculate_dual_offset_tl(frequency_hz, wizard, driver, *, wiring='parallel', voltage=2.83,
                             drive_mode='voltage', drive_limits=None,
                             source_resistance=0, rear_chamber=None, offset_port=None,
                             port_end_correction=False, throat_necks=(), space_factor=2, sound_speed_cm_s=34400,
                             density_g_cm3=.001205, committed=False):
    """Calculate the finite Dual Offset TL voltage response for two equal drivers.

    Supply per-driver electrical and mechanical parameters. Each driver sees its
    own identical rear load. Open/mass-loaded lines radiate at their last segment;
    offset-port lines use a closed L45 and a separate port at the S4 junction.
    """
    from hornresp import DriverParameters, HornDuct, RearAirLoad, RearChamber
    from hornresp_chambers import port_end_corrections, vented_rear_output
    from hornresp_drivers import mechanical_impedance, voice_coil_impedance
    from hornresp_profile_losses import normal_filled_segment_transfer
    from hornresp_radiation import piston_radiation_impedance
    from hornresp_segments import cylindrical_transfer, propagate_pair, transform_impedance
    from hornresp_topologies import _matrix_product, segment_transfer

    if not isinstance(wizard, DualOffsetTLWizard):
        raise TypeError('Expected a DualOffsetTLWizard')
    if not isinstance(driver, DriverParameters):
        raise TypeError('Expected per-driver DriverParameters')
    if drive_mode not in ('voltage', 'velocity', 'acceleration'):
        raise ValueError('Select voltage, velocity or acceleration drive')
    if drive_limits is not None and (not isinstance(drive_limits, DualOffsetDriveLimits)
                                     or drive_mode != 'voltage'):
        raise ValueError('Use DualOffsetDriveLimits with voltage drive')
    if wiring not in ('series', 'parallel'):
        raise ValueError('Select series or parallel dual-driver wiring')
    if space_factor not in (.5, 1, 2, 4) or not all(isfinite(v) and v > 0 for v in
            (frequency_hz, sound_speed_cm_s, density_g_cm3)):
        raise ValueError('Use finite air and frequency values and a supported finite Ang')
    if not all(isfinite(v) and v >= 0 for v in (voltage, source_resistance)):
        raise ValueError('Use a nonnegative finite voltage and source resistance')
    if driver.effective_driver_counts != (1, 1, 1, 1):
        raise ValueError('Supply single-driver parameters before Nd scaling')
    if driver.lossy_inductance:
        raise ValueError('The dual Le-derived force-factor adjustment is outside this binding')
    if rear_chamber is not None and (not isinstance(rear_chamber, RearChamber)
            or rear_chamber.lining_thickness_cm or rear_chamber.passive_radiator is not None
            or rear_chamber.leakage_resistance):
        raise ValueError('Use an empty, sealed or vented ordinary rear chamber')

    segments = wizard.committed_geometry if committed else wizard.segments
    if any(s.profile not in ('Con', 'Exp', 'Par', 'Cyl') for s in segments):
        raise ValueError('Use Con, Exp, Par or Cyl in the dual transmission line')
    throat_necks = tuple(throat_necks)
    if len(throat_necks) > 2 or any(not isinstance(duct, HornDuct)
            or min(duct.area_cm2, duct.length_cm) <= 0 for duct in throat_necks):
        raise ValueError('Supply up to two positive cylindrical HornDuct necks')
    if wizard.termination == 'port':
        if throat_necks:
            raise ValueError('The offset-port record uses the shared neck controls for its port')
        if wizard.port_control is not None:
            if offset_port is not None or port_end_correction:
                raise ValueError('Port settings are already supplied by the Wizard control')
            offset_port = wizard.port_control.segment()
            if committed:
                offset_port, = _saved_segments((offset_port,))
            port_end_correction = wizard.port_control.end_correction
        if not isinstance(offset_port, NativeHornSegment) or offset_port.profile not in ('Con', 'Exp', 'Par', 'Cyl'):
            raise ValueError('Supply the offset-port tube at S4')
        if rear_chamber is not None:
            raise ValueError('Use the offset port with exposed driver backs')
    elif offset_port is not None or port_end_correction:
        raise ValueError('Offset port settings require port termination')

    omega = 2*pi*frequency_hz
    k = omega / sound_speed_cm_s
    rho_c = sound_speed_cm_s*density_g_cm3

    def piston(area):
        return piston_radiation_impedance(area, space_factor, k, sound_speed_cm_s, density_g_cm3)

    def transfer(segment):
        return segment_transfer(segment, k, rho_c)

    def port_correction(area):
        port_space = 4 if space_factor == 2 else space_factor
        return round_r8(port_end_corrections(area, port_space, True)[1], 2)

    neck = ((1, 0), (0, 1))
    for duct in throat_necks:
        neck = _matrix_product(neck, cylindrical_transfer(duct.area_cm2, duct.length_cm, k, rho_c))

    def filled_transfer(segment, filling):
        if not wizard.filling_enabled or filling is None or not filling.airflow_resistivity_mks or not filling.tal_percent:
            return transfer(segment)
        profile = 'Con' if segment.profile == 'Cyl' else segment.profile
        return normal_filled_segment_transfer(profile, segment.throat_area_cm2, segment.mouth_area_cm2,
                    segment.length_cm, frequency_hz, filling.airflow_resistivity_mks,
                    tal_percent=filling.tal_percent, sound_speed=sound_speed_cm_s,
                    density=density_g_cm3, density_si=density_g_cm3*1000)

    matrices = tuple(filled_transfer(s, filling) for s, filling in zip(segments, wizard.fillings))
    closed = complex(1e99, 1e99)
    (a, b), (c, d) = matrices[0]
    closed_load = transform_impedance(((d, b), (c, a)), closed)
    inter_entry = matrices[1]
    port_matrix = None
    if wizard.termination == 'port':
        if port_end_correction:
            if offset_port.throat_area_cm2 != offset_port.mouth_area_cm2:
                raise ValueError('Port end correction applies to the cylindrical port selection')
            added = port_correction(offset_port.mouth_area_cm2)
            offset_port = replace(offset_port, length_cm=offset_port.length_cm + added)
        outlet_load = piston(offset_port.mouth_area_cm2)
        port_matrix = transfer(offset_port)
        port_load = transform_impedance(port_matrix, outlet_load)
        closed_tail = transform_impedance(matrices[3], closed)
        tail_load = closed_tail*port_load / (closed_tail+port_load)
        tail = matrices[2:3]
    else:
        outlet_load = piston(segments[-1].mouth_area_cm2)
        tail_load = outlet_load
        tail = matrices[2:]
    downstream_load = tail_load
    for matrix in reversed(tail):
        downstream_load = transform_impedance(matrix, downstream_load)

    sd_si = driver.area_cm2*1e-4
    if rear_chamber is None:
        rear_chamber = RearAirLoad()
    elif rear_chamber.port_extra_correction:
        rear_chamber = replace(rear_chamber, port_extra_correction=False,
                               port_added_length_cm=port_correction(rear_chamber.port_area_cm2))
    rear_load = rear_chamber.impedance(frequency_hz, space_factor, sound_speed_cm_s, density_g_cm3,
                                       driver_area_cm2=driver.area_cm2)
    z_mech = mechanical_impedance(frequency_hz, driver.moving_mass_g,
                                  driver.compliance, driver.mechanical_resistance,
                                  sd_si**2 * rear_load*1e5, driver.loss_compliance)
    source_impedance = z_mech / (sd_si**2 * 1e5)
    source_gain = driver.force_factor / sd_si * 10
    coil = voice_coil_impedance(frequency_hz, driver.resistance, driver.inductance_mh, driver.lossy_coil)

    def acoustic(i1, i2):
        return solve_dual_offset_acoustics((source_gain*i1, source_gain*i2),
                                           (source_impedance, source_impedance), closed_load,
                                           inter_entry, downstream_load, tail, neck=neck)

    def back_emf(flow):
        return driver.force_factor*flow*1e-6/sd_si

    if wiring == 'parallel' or drive_limits is not None or drive_mode != 'voltage':
        qa = acoustic(1, 0).driver_flows
        qb = acoustic(0, 1).driver_flows
        a, b = coil+back_emf(qa[0]), back_emf(qb[0])
        c, d = back_emf(qa[1]), coil+back_emf(qb[1])
        determinant = a*d - b*c
        probe_currents = (d-b)/determinant, (a-c)/determinant

    if wiring == 'series':
        probe_currents = 1, 1
        unit = acoustic(*probe_currents)
        electrical = 2*coil + sum(back_emf(q) for q in unit.driver_flows)
        current = voltage/(electrical+source_resistance)
        currents = current, current
    else:
        electrical = 1/sum(probe_currents)
        drive_voltage = voltage/(1+source_resistance/electrical)
        currents = tuple(drive_voltage*current for current in probe_currents)

    reference = complex(voltage)
    target_displacements = None
    excursion_limited = (False, False)
    if drive_limits is not None or drive_mode != 'voltage':
        probe_flows = acoustic(*probe_currents).driver_flows
        velocity_per_amp = tuple(q*1e-6/sd_si/i for q, i in zip(probe_flows, probe_currents))
        motional = tuple(driver.force_factor*v for v in velocity_per_amp)
        individual = tuple(coil+z for z in motional)
        if drive_limits is None:
            target = voltage if drive_mode == 'velocity' else voltage/omega
            velocities = (target, target)
        else:
            mechanical = tuple(driver.force_factor/v for v in velocity_per_amp)
            velocities = tuple(sqrt(drive_limits.power_w/z.real)*sqrt(m.real/load.real)
                               for z, m, load in zip(individual, motional, mechanical))
            displacement_speed = (drive_limits.peak_displacement_mm*1e-3)*omega/sqrt(2)
            excursion_limited = tuple(drive_limits.peak_displacement_mm < 99.90000000000001
                                      and v > displacement_speed for v in velocities)
            velocities = tuple(displacement_speed if limited else v
                               for v, limited in zip(velocities, excursion_limited))
        target_displacements = tuple(sqrt(2)*v*1000/omega for v in velocities)
        voltage1, voltage2 = tuple(v*z/ratio for v, z, ratio in zip(velocities, individual, velocity_per_amp))
        currents = (d*voltage1-b*voltage2)/determinant, (a*voltage2-c*voltage1)/determinant
        reference = (voltage1 if wiring == 'parallel' else voltage1+voltage2) * (1+source_resistance/electrical)

    states = acoustic(*currents)
    flow, pressure = states.line_exit_flow, states.line_exit_pressure
    if port_matrix is not None:
        flow, pressure = propagate_pair(port_matrix, pressure/port_load, pressure)
    outlet_power = abs(flow)**2 * outlet_load.real*1e-7
    volumes_si = tuple(q*1e-6 for q in states.driver_flows)
    displacements = (target_displacements if target_displacements is not None else
                     tuple(sqrt(2)*abs(q)/(sd_si*omega)*1000 for q in volumes_si))
    rear_flows = (0j, 0j)
    rear_radiation = 0.
    if isinstance(rear_chamber, RearAirLoad):
        rear_flows = volumes_si
        rear_radiation = rear_load.real*1e5
    elif rear_chamber.port_area_cm2 is not None:
        port_area = rear_chamber.port_area_cm2
        rear_radiation = piston(port_area).real*1e5
        rear_flows = tuple(vented_rear_output(
            frequency_hz, q, rear_load, rear_chamber.volume_litres, port_area,
            rear_chamber.port_length_cm, rear_chamber.added_port_length(space_factor),
            rear_chamber.depth_cm, rear_chamber.depth_cm==0, sound_speed=sound_speed_cm_s,
            density=density_g_cm3)[0] for q in volumes_si)
    rear_powers = tuple(abs(q)**2*rear_radiation for q in rear_flows)

    def pressure_from_power(power):
        return sqrt(power*rho_c*10/(pi*space_factor))

    def spl(pressure):
        return 20*log10(pressure/2e-5) if pressure > 2e-15 else -990.

    def sinc(distance_cm):
        angle = k*distance_cm
        return sin(angle)/angle if angle else 1.

    front = pressure_from_power(outlet_power)
    rear1, rear2 = (pressure_from_power(p) for p in rear_powers)
    rear_phase1, rear_phase2 = (phase(q) for q in rear_flows)
    rear = sqrt(abs((rear1**2 + rear2**2 + 2*rear1*rear2*cos(rear_phase1-rear_phase2)
                     * sinc(segments[1].length_cm))/2))
    path = wizard.path_length_cm
    combined_phase = phase(flow)-phase(sum(rear_flows))
    combined = sqrt(abs(front**2+rear**2-2*front*rear*cos(combined_phase)*sinc(path)))
    combined_spl = -990. if path == 0 and combined < 2e-12 else spl(combined)
    return DualOffsetTLResponse(frequency_hz, currents, volumes_si, displacements,
        tuple(p*.1 for p in states.entry_pressures), flow*1e-6, pressure*.1, electrical,
        outlet_power, rear_flows, rear_powers, spl(front), (spl(rear1), spl(rear2)), combined_spl,
        reference, excursion_limited)


def calculate_dual_offset_tl_sweep(wizard, driver, *, frequency_scale=10, **options):
    """Return the dual voltage response on the original calculator frequency grid."""
    from hornresp import frequency_grid

    return tuple(calculate_dual_offset_tl(frequency, wizard, driver, **options)
                 for frequency in frequency_grid(frequency_scale))


@dataclass(frozen=True)
class WizardFilterOverlay:
    """Combined curves and filter-only delay for the Wizard's dry Power rows."""

    frequencies_hz: tuple[float, ...]
    spl_db: tuple[float, ...]
    phase_degrees: tuple[float, ...]
    group_delay_ms: tuple[float, ...]
    filter_group_delay_ms: tuple[float, ...]


def wizard_filter_available(drive_mode='voltage', *, pmax_visible=False):
    """Return the F8 enable state on an eligible Wizard chart (0xDBBF16)."""
    if drive_mode not in ('voltage', 'velocity', 'acceleration'):
        raise ValueError('Select voltage, velocity or acceleration')
    return drive_mode == 'voltage' and not pmax_visible


def loudspeaker_wizard_filter_overlay(frequencies_hz, spl_db, phase_degrees, group_delay_ms,
                                      active_filter, *, drive_mode='voltage', pmax_visible=False):
    """Combine selected dry Power rows with one frmFilter tab using 0x631AA0.

    Pass crossover-only or equalizer-only settings for the corresponding tab.
    Include the right guard when available so it participates in delay cleanup.
    """
    from hornresp_filter_settings import ActiveFilter
    from hornresp_math import real_log10
    from hornresp_phase import clean_group_delay

    if not wizard_filter_available(drive_mode, pmax_visible=pmax_visible):
        raise ValueError('The Wizard filter requires voltage mode with Pmax hidden')
    if not isinstance(active_filter, ActiveFilter):
        raise TypeError('Supply ActiveFilter settings for the selected tab')
    if active_filter.crossover is not None and any(band is not None for band in active_filter.bands):
        raise ValueError('Select crossover or equalizer for the Wizard chart')
    frequencies, spl, phases, delays = map(tuple, (frequencies_hz, spl_db, phase_degrees, group_delay_ms))
    if not len(frequencies) or len({len(frequencies), len(spl), len(phases), len(delays)}) != 1:
        raise ValueError('Each frequency needs SPL, phase and group delay')
    if not all(isfinite(f) and f > .1 for f in frequencies) or any(
            left >= right for left, right in zip(frequencies, frequencies[1:])):
        raise ValueError('Supply ascending finite frequencies above 0.1 Hz')
    if not all(isfinite(value) for values in (spl, phases, delays) for value in values):
        raise ValueError('Dry chart values must be finite')

    filtered_spl, filtered_phase, filter_delay = [], [], []
    for frequency, dry_spl, dry_phase in zip(frequencies, spl, phases):
        gain, angle = active_filter.response(frequency)
        combined = dry_phase + angle / pi * 180
        filtered_spl.append(dry_spl + 20 * real_log10(gain))
        filtered_phase.append(combined - 360 * round_r8(combined / 360, 0))
        lower = frequency - .1
        low_angle = active_filter.response(lower)[1] / pi * 180
        high_angle = active_filter.response(lower + .2)[1] / pi * 180
        filter_delay.append(_wizard_group_delay(low_angle, high_angle, 10))
    combined_delays = tuple(dry + filtered for dry, filtered in zip(delays, filter_delay))
    if len(combined_delays) >= 4:
        combined_delays = clean_group_delay(combined_delays)
    return WizardFilterOverlay(frequencies, tuple(filtered_spl), tuple(filtered_phase),
                               combined_delays, tuple(filter_delay))


@dataclass(frozen=True)
class DualOffsetTLChart:
    """Wizard Power phase and delay samples, including its right-hand guard."""

    responses: tuple[DualOffsetTLResponse, ...]
    phase_degrees: tuple[float, ...]
    group_delay_ms: tuple[float, ...]
    radiation: str
    sound_speed_cm_s: float
    filter_available: bool = True

    def delay_chart(self, *, per_period=False):
        from hornresp_phase import delay_chart

        return delay_chart(tuple(point.frequency_hz for point in self.responses[:-1]),
                           self.group_delay_ms[:-1], per_period=per_period,
                           sound_speed_cm_s=self.sound_speed_cm_s)

    def filter_overlay(self, active_filter):
        """Apply one Filter Wizard tab to the selected Power chart."""
        return loudspeaker_wizard_filter_overlay(
            (point.frequency_hz for point in self.responses),
            (point.selected_spl_db(self.radiation) for point in self.responses),
            self.phase_degrees, self.group_delay_ms, active_filter,
            pmax_visible=not self.filter_available)


def _wizard_group_delay(low, high, frequency_scale):
    if high - low > 270:
        high -= 360
    return (-(high - low) / ((.2 * frequency_scale) / 10)) * 1000 / 360


def calculate_dual_offset_tl_chart(wizard, driver, *, radiation='front',
                                   frequency_scale=10, pmax_visible=None, **options):
    """Compute the 532 native Wizard chart samples and the final 2000×scale guard.

    frmSpeaker uses only the selected Power phase column for its finite
    difference. Combined uses phase of the signed flow sum. Its path setting
    influences the SPL correlation but does not rotate that phase column.
    """
    from hornresp_phase import clean_group_delay

    if not isfinite(frequency_scale) or frequency_scale <= 0:
        raise ValueError('Frequency scale must be positive and finite')
    if pmax_visible is None:
        pmax_visible = options.get('drive_limits') is not None
    filter_available = wizard_filter_available(options.get('drive_mode', 'voltage'),
                                                pmax_visible=pmax_visible)

    def response_at(frequency):
        return calculate_dual_offset_tl(frequency, wizard, driver, **options)

    frequencies = tuple(frequency_scale * 10**(i/161) for i in range(532)) + (2000 * frequency_scale,)
    responses = tuple(response_at(frequency) for frequency in frequencies)
    phases = tuple(point.phase_degrees(radiation) for point in responses)
    delays = []
    for frequency in frequencies:
        lower = frequency - (.1 * frequency_scale) / 10
        higher = lower + (.2 * frequency_scale) / 10
        delays.append(_wizard_group_delay(response_at(lower).phase_degrees(radiation),
                                          response_at(higher).phase_degrees(radiation),
                                          frequency_scale))
    delays = clean_group_delay(delays[:-1]) + (delays[-1],)
    return DualOffsetTLChart(responses, phases, delays, radiation, options.get('sound_speed_cm_s', 34400),
                             filter_available)


def export_loudspeaker_wizard_chart(wizard, driver, *, chart='spl', file_format='txt', decimal='.',
                                     frequency_scale=10, radiation='front', driver_index=None,
                                     room_gain=None,
                                     rear_chamber=None, committed=False, driver_controls=None,
                                     chamber_controls=None, chamber_tuning_hz=None, chamber_compliance_native=None,
                                     front_chamber=None, stub=None, **options):
    """Return the F9 chart as ASCII with the original header, grid and formatting."""
    from hornresp import calculate_horn
    from hornresp_chart_export import _HEADERS, _ascii_rows, _chart_decimal, _export_settings, _ze
    from hornresp_chart_sample import response_phase
    from hornresp_wizard_baffle import wizard_baffle_source

    baffle_angle = None
    if chart == 'pressure':
        if not isinstance(wizard, LoudspeakerWizard) or not isinstance(wizard.geometry, DirectRadiator):
            raise ValueError('The Wizard Pressure export needs a finite open baffle')
        baffle_angle = options.pop('angle_degrees', 0)
        chart, radiation = 'spl', 'combined'

    if chart not in ('spl', 'ze', 'displacement'):
        raise ValueError('Select spl, ze or displacement')
    if room_gain is not None and frequency_scale != 10 and chart == 'spl':
        raise ValueError('Room gain requires the 10 Hz frequency scale')
    if not isfinite(frequency_scale) or frequency_scale <= 0:
        raise ValueError('Frequency scale must be positive and finite')
    file_format, separator = _export_settings(chart, file_format, decimal)
    dual = isinstance(wizard, DualOffsetTLWizard)
    if chart == 'displacement' and dual:
        if type(driver_index) is not int or driver_index not in (0, 1):
            raise ValueError('Choose driver 0 or 1 for Dual Offset TL displacement')
    elif driver_index is not None:
        raise ValueError('Driver selection applies to Dual Offset TL displacement')
    if not dual:
        options = {**loudspeaker_wizard_calculator_inputs(
            wizard, driver, rear_chamber=rear_chamber, committed=committed, driver_controls=driver_controls,
            chamber_controls=chamber_controls, chamber_tuning_hz=chamber_tuning_hz,
            chamber_compliance_native=chamber_compliance_native, front_chamber=front_chamber,
            stub=stub, radiation=radiation), **options}
    elif driver_controls is not None or chamber_controls is not None:
        raise ValueError('Use the Dual Offset TL driver and chamber options')
    if not dual and isinstance(options['segments'], DirectRadiator):
        direct = options['segments']
        filled = _has_filling((direct.front_filling, direct.rear_filling))
    else:
        filled = wizard.filling_enabled and _has_filling(wizard.fillings)
    upper = 2000 if filled else 2000 * frequency_scale
    frequencies = (frequency_scale * 10**(i/161) for i in range(371 if filled else 532))
    digits = (2, 3) if chart == 'displacement' else (2, 2, 2)
    width = 0 if file_format == 'csv' else 8
    point_separator = decimal if file_format == 'csv' else '.'
    rows = [_HEADERS[chart]]
    for index, frequency in enumerate((*frequencies, upper)):
        if dual:
            point = calculate_dual_offset_tl(frequency, wizard, driver, rear_chamber=rear_chamber,
                                             committed=committed, **options)
            if chart == 'spl':
                data = point.selected_spl_db(radiation), point.phase_degrees(radiation)
            elif chart == 'ze':
                impedance = point.electrical_impedance
                data = abs(impedance), complex_phase(impedance) / pi * 180
            else:
                data = (point.driver_peak_displacements_mm[driver_index],)
        else:
            point = calculate_horn(frequency, **options)
            if chart == 'spl':
                if baffle_angle is None:
                    phase, _ = response_phase(point, radiation, wizard.topology == 'OD3')
                    data = point.spl, phase
                else:
                    air = {key: options[key] for key in ('space_factor','sound_speed_cm_s','density_g_cm3')
                           if key in options}
                    source = wizard_baffle_source(point, options['driver'].area_cm2, **air)
                    # 0xdf79e4 uses the front phase reference in the Pressure export.
                    phase, _ = response_phase(point, 'front', False)
                    data = source.spl(baffle_angle), phase
            elif chart == 'ze':
                data = _ze(point)
            else:
                data = (point.main_driver.peak_displacement_mm,)
        if chart == 'spl' and baffle_angle is None and room_gain is not None:
            # The F9 writer adds every stored slot, including zero outside the profile.
            data = (data[0] + room_gain.gain_db[index], data[1])
        rows.append(tuple(_chart_decimal(value, point_separator, precision, width)
                          for value, precision in zip((frequency, *data), digits)))
    return _ascii_rows(separator, rows)
