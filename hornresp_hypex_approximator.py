"""Geometry and record updates from the Hornresp Hypex Approximator."""

from dataclasses import dataclass, replace
from itertools import accumulate
from math import floor, isclose, isfinite

from hornresp_design import _hypex_area_at
from hornresp_profiles import segment_volume
from hornresp_resize import _format_parameter
from hornresp_rounding import round_r8
from hornresp_topologies import NativeHornSegment


_MAX_AREA = 99999.99
_FLARES = ("Con", "Exp", "Par")
_THROAT_FIELDS = (4, 8, 12, 16)
_MOUTH_FIELDS = (5, 9, 13, 17)
_LENGTH_FIELDS = (6, 10, 14, 18)


@dataclass(frozen=True)
class HypexApproximation:
    """Preview geometry, formatted calculator segments and schematic volumes."""

    preview_segments: tuple[NativeHornSegment, ...]
    segments: tuple[NativeHornSegment, ...]
    original_volume_litres: float
    approximate_volume_litres: float
    source_geometry: tuple[float, float, float, float]
    junction_areas_cm2: tuple[float | None, ...]
    integration_step_cm: int = 15
    _length_ticks: tuple[int, ...] = ()
    _drawn_segments: tuple[NativeHornSegment, ...] | None = None
    _all_profiles: tuple[str, ...] = ()
    _area_ticks: tuple[int, ...] = ()

    @property
    def schematic_segments(self) -> tuple[NativeHornSegment, ...]:
        """Approximation geometry from the last schematic redraw."""
        return self.preview_segments if self._drawn_segments is None else self._drawn_segments

    def source_area_at(self, position_cm: float) -> float:
        """Original Hyp contour area at an axial position in cm."""
        throat, mouth, length, parameter = self.source_geometry
        if not 0 <= position_cm <= length:
            raise ValueError("Position must be within the source horn")
        return _hypex_area_at(throat, mouth, length, position_cm, parameter)

    def edit_length(self, segment_index: int, value_cm: float, *, mode: str = "text") -> "HypexApproximation":
        """Return the result of one text, slider or thumb-drag length edit.

        Segment indices are zero-based. Lengths are in cm. The returned object
        retains the scrollbar positions and Auto/Manual state for another edit.
        """
        profiles, lengths, areas = self._editable_geometry()
        count = len(lengths)
        if type(segment_index) is not int or count < 2 or not 0 <= segment_index < count:
            raise ValueError("Select an active length editor on a multi-segment horn")
        if mode not in ("text", "slider", "drag") or not isfinite(value_cm):
            raise ValueError("Choose text, slider or drag with a finite length")
        total = self.source_geometry[2]
        ticks = list(self._length_ticks)

        def change(index, tick):
            # Setting a different VB6 Value calls the Change handler synchronously.
            if ticks[index] == tick:
                return
            ticks[index] = tick
            # Each handler gives the original pair's remaining length to its neighbor.
            neighbor = 1 if index == 0 else index + 1 if index + 1 < count else index - 1
            available = total
            for other, length in enumerate(lengths):
                if other != index and other != neighbor:
                    available -= length

            previous = lengths[index]
            lengths[index] = tick / 10
            delta = _format_parameter(lengths[index] - previous, 2)
            if .1 < abs(delta) < .2:
                target = min(index, neighbor)
                change(target, ticks[target] - (1 if delta > 0 else -1))

            lengths[neighbor] = available - lengths[index]
            if lengths[neighbor] < .1:
                lengths[neighbor] = .1
                lengths[index] = available - .1
                change(index, int(round_r8(lengths[index] * 10)))
            change(neighbor, int(round_r8(lengths[neighbor] * 10)))

            junction = min(index, neighbor)
            if self.junction_areas_cm2[junction] is None:
                position = 0.0
                for length in lengths[:junction + 1]:
                    position += length
                areas[junction + 1] = self.source_area_at(position)

        if mode == "text":
            value_cm = _format_parameter(value_cm, 2)
        value_cm = min(total, max(.1, value_cm))
        if mode == "text":
            value_cm = _format_parameter(value_cm, 2)
            lengths[segment_index] = value_cm
        tick = int(round_r8(value_cm * 10))
        previous_tick = ticks[segment_index]
        if mode == "drag" and tick != previous_tick:
            lengths[segment_index] = tick / 10
        change(segment_index, tick)

        last_drawing = self if tick == previous_tick else None
        return _approximation(self.source_geometry, profiles, lengths, areas, self.junction_areas_cm2,
                              self.integration_step_cm, tuple(ticks), last_drawing,
                              all_profiles=self._all_profiles, area_ticks=self._area_ticks)

    def _editable_geometry(self):
        profiles = tuple(segment.profile for segment in self.preview_segments)
        lengths = [segment.length_cm for segment in self.preview_segments]
        areas = [self.preview_segments[0].throat_area_cm2,
                 *(segment.mouth_area_cm2 for segment in self.preview_segments)]
        return profiles, lengths, areas

    def toggle_area_mode(self, junction_index: int) -> "HypexApproximation":
        """Switch the selected interior junction between Auto and Manual."""
        profiles, lengths, areas = self._editable_geometry()
        if type(junction_index) is not int or not 0 <= junction_index < len(profiles) - 1:
            raise ValueError("Select an active interior junction")
        manual = list(self.junction_areas_cm2)
        area_ticks = list(self._area_ticks)
        area_index = junction_index + 1
        if manual[junction_index] is None:
            manual[junction_index] = areas[area_index]
            area_ticks[junction_index] = _area_tick(areas[area_index])
        else:
            manual[junction_index] = None
            position = list(accumulate(lengths))[junction_index]
            areas[area_index] = self.source_area_at(position)
        return _approximation(self.source_geometry, profiles, lengths, areas, tuple(manual),
                              self.integration_step_cm, self._length_ticks,
                              all_profiles=self._all_profiles, area_ticks=tuple(area_ticks))

    def edit_area(self, junction_index: int, value_cm2: float, *, mode: str = "text") -> "HypexApproximation":
        """Edit a Manual junction by text, slider step, or final thumb position."""
        profiles, lengths, areas = self._editable_geometry()
        if type(junction_index) is not int or not 0 <= junction_index < len(profiles) - 1:
            raise ValueError("Select an active interior junction")
        if self.junction_areas_cm2[junction_index] is None:
            raise ValueError("Switch the junction to Manual before editing its area")
        if mode not in ("text", "slider", "drag") or not isfinite(value_cm2):
            raise ValueError("Choose text, slider or drag with a finite area")

        manual = list(self.junction_areas_cm2)
        area_ticks = list(self._area_ticks)
        area_index = junction_index + 1
        if mode == "text":
            area = min(_MAX_AREA, max(.01, _format_parameter(value_cm2, 2)))
            tick = _area_tick(area)
        else:
            largest = max(areas)
            maximum = 1000 * (floor(largest / 1000) + 1 if largest < 10000
                              else floor(largest / 10000) + 10)
            tick = min(maximum, _area_tick(max(0, value_cm2)))
            if tick == area_ticks[junction_index]:
                return self
            tick = max(1, min(tick, 18999))
            area = _area_from_tick(tick)
            if mode == "slider":
                delta = _format_parameter(area - areas[area_index], 2)
                if -2 < delta < -1 or -20 < delta < -10:
                    tick += 1
                    area = _area_from_tick(tick)
        areas[area_index] = manual[junction_index] = area
        area_ticks[junction_index] = tick
        return _approximation(self.source_geometry, profiles, lengths, areas, tuple(manual),
                              self.integration_step_cm, self._length_ticks,
                              all_profiles=self._all_profiles, area_ticks=tuple(area_ticks))

    def cycle_flare(self, segment_index: int, *, all_segments: bool = False) -> "HypexApproximation":
        """Advance Con to Exp to Par to Con, optionally applying the choice to all sections."""
        profiles, lengths, areas = self._editable_geometry()
        if type(segment_index) is not int or not 0 <= segment_index < len(profiles):
            raise ValueError("Select an active section")
        next_profile = _FLARES[(_FLARES.index(profiles[segment_index]) + 1) % len(_FLARES)]
        flares = list(self._all_profiles)
        if all_segments:
            flares[:] = [next_profile] * 4
        else:
            flares[segment_index] = next_profile
        return _approximation(self.source_geometry, tuple(flares[:len(profiles)]), lengths, areas,
                              self.junction_areas_cm2, self.integration_step_cm, self._length_ticks,
                              all_profiles=tuple(flares), area_ticks=self._area_ticks)

    def change_count(self, count: int) -> "HypexApproximation":
        """Apply the original section chooser and retain its four flare selections."""
        if type(count) is not int or not 1 <= count <= 4:
            raise ValueError("Choose one to four sections")
        if count == len(self.preview_segments):
            return self
        start = approximate_hypex(*self.source_geometry, self._all_profiles[:count],
                                  integration_step_cm=self.integration_step_cm)
        if count == 1:
            ticks = start._length_ticks[:1] + self._length_ticks[1:]
        else:
            ticks = self._length_ticks
        result = replace(start, _all_profiles=self._all_profiles, _length_ticks=ticks)
        # Updating the scrollbar positions also dispatches their Change events.
        if count > 1:
            for index in range(count):
                length = result.preview_segments[index].length_cm
                result = result.edit_length(index, length, mode="slider")
        return result

    @property
    def record_values(self) -> dict[int, float]:
        """Numeric writes to the active frmMain geometry controls."""
        values = {}
        for segment, throat_field, mouth_field, length_field in zip(
            self.segments, _THROAT_FIELDS, _MOUTH_FIELDS, _LENGTH_FIELDS
        ):
            values[throat_field] = segment.throat_area_cm2
            values[mouth_field] = segment.mouth_area_cm2
            values[length_field] = segment.length_cm
        return values

    @property
    def profile_captions(self) -> dict[int, str]:
        """Flare captions written to the active frmMain length controls."""
        return dict(zip(_LENGTH_FIELDS, (segment.profile for segment in self.segments)))

    @property
    def volume_difference_litres(self) -> float:
        return self.approximate_volume_litres - self.original_volume_litres

    @property
    def volume_difference_percent(self) -> float:
        return 100 * (self.volume_difference_litres / self.original_volume_litres)

    def volume_difference_text(self, *, percent: bool = False) -> str:
        """The signed numeric part of the schematic's volume difference caption."""
        number = self.volume_difference_percent if percent else self.volume_difference_litres
        rounded = _format_parameter(number, 2)
        return (f"{rounded:+.2f}" if rounded else "0.00") + ("%" if percent else "")


def approximate_hypex(
    throat_area_cm2, mouth_area_cm2, length_cm, parameter, profiles=("Con",), *,
    lengths_cm=None, junction_areas_cm2=None, integration_step_cm=15,
) -> HypexApproximation:
    """Approximate a Hyp horn with one to four Con, Exp or Par segments.

    With no lengths supplied, the Approximator splits the original length into
    equal parts, rounds the early lengths to 0.1 cm and leaves the remainder in
    the final segment. Supply all segment lengths for an edited split.

    In junction_areas_cm2, None samples the original Hyp curve at that junction.
    A numeric value follows the Manual area editor's two-decimal rounding and
    bounds. Omit junction_areas_cm2 for all Auto. Lengths are in cm, areas in
    cm², and parameter is the original Hyp T. The integration step is used by
    the original volume calculation for T above 100.
    """
    profiles = tuple(profiles)
    count = len(profiles)
    if not 1 <= count <= 4 or any(profile not in _FLARES for profile in profiles):
        raise ValueError("Choose one to four Con, Exp or Par profiles")
    if not all(isfinite(x) for x in (
        throat_area_cm2, mouth_area_cm2, length_cm, parameter, integration_step_cm
    )):
        raise ValueError("Hypex geometry and integration step must be finite")
    if throat_area_cm2 < .01 or not .01 <= mouth_area_cm2 <= _MAX_AREA:
        raise ValueError("Hypex Approximator requires S1 >= .01 and .01 <= S2 <= 99999.99 cm²")
    if not 1 <= length_cm <= 3200:
        raise ValueError("Hypex Approximator requires length between 1 and 3200 cm")
    if parameter < 0 or integration_step_cm <= 0 or integration_step_cm % 1:
        raise ValueError("Hypex T must be nonnegative and integration step a positive integer")

    if lengths_cm is None:
        step = round_r8(length_cm / count, 1)
        remainder = length_cm
        for _ in range(count - 1):
            remainder -= step
        lengths = (step,) * (count - 1) + (remainder,)
    else:
        lengths = tuple(lengths_cm)
        if len(lengths) != count or not all(isfinite(x) and .1 <= x <= length_cm for x in lengths):
            raise ValueError("Supply one edited length of at least 0.1 cm per segment")
        if not isclose(sum(lengths), length_cm, rel_tol=1e-14):
            raise ValueError("The edited segment lengths must sum to the original length")

    entries = (None,) * (count - 1) if junction_areas_cm2 is None else tuple(junction_areas_cm2)
    if len(entries) != count - 1 or any(x is not None and not isfinite(x) for x in entries):
        raise ValueError("Supply one finite Manual area or None for each interior junction")
    manual = tuple(None if area is None else min(_MAX_AREA, max(.01, _format_parameter(area, 2)))
                   for area in entries)
    areas = [throat_area_cm2]
    for position, area in zip(accumulate(lengths), manual):
        if area is None:
            area = _hypex_area_at(throat_area_cm2, mouth_area_cm2, length_cm, position, parameter)
        areas.append(area)
    areas.append(mouth_area_cm2)

    geometry = throat_area_cm2, mouth_area_cm2, length_cm, parameter
    ticks = tuple(int(round_r8(length * 10)) for length in lengths) + (0,) * (4 - count)
    return _approximation(geometry, profiles, lengths, areas, manual, integration_step_cm, ticks)


def _area_tick(area):
    if area > 99990:
        return 19000
    return int(round_r8(area / 10 + 9000 if area >= 10000 else area))


def _area_from_tick(tick):
    return (tick - 9000) * 10 if tick > 10000 else tick


def _approximation(geometry, profiles, lengths, areas, manual, integration_step_cm, ticks,
                   last_drawing=None, *, all_profiles=None, area_ticks=None):
    preview = tuple(NativeHornSegment(profile, start, end, length)
                    for profile, start, end, length in zip(profiles, areas, areas[1:], lengths))
    saved_areas = [_format_parameter(area, 2) for area in areas]
    saved = tuple(NativeHornSegment(profile, start, end, _format_parameter(length, 2))
                  for profile, start, end, length in zip(profiles, saved_areas, saved_areas[1:], lengths))
    if last_drawing is None:
        schematic = None
        approximate_volume = 0.0
        for segment in preview:
            approximate_volume += round_r8(segment_volume(
                segment.profile, segment.throat_area_cm2, segment.mouth_area_cm2, segment.length_cm
            ), 3)
        throat, mouth, length, parameter = geometry
        original = round_r8(segment_volume(
            "Hyp", throat, mouth, length, parameter=parameter, integration_step=integration_step_cm,
        ), 3)
    else:
        original = last_drawing.original_volume_litres
        approximate_volume = last_drawing.approximate_volume_litres
        schematic = last_drawing.schematic_segments
    if all_profiles is None:
        all_profiles = profiles + ("Con",) * (4 - len(profiles))
    if area_ticks is None:
        area_ticks = tuple(_area_tick(area) for area in areas[1:-1])
    return HypexApproximation(preview, saved, original, approximate_volume, geometry, manual,
                              integration_step_cm, ticks, schematic, all_profiles, area_ticks)
