"""Hornresp's integer-angle patterns, directivity charts and half-degree polar map."""

from collections.abc import Callable
from dataclasses import dataclass, field
from math import acos, cos, degrees, isfinite, log10, pi, radians, sin, sqrt

from hornresp_directivity import directivity_grid, horn_directivity


def beam_width(pattern, peak_amplitude):
    """0x10b2d60 interpolates the first -6 dB crossing relative to the axis."""
    maximum = len(pattern) - 1
    if not 1 <= maximum <= 90 or not isfinite(peak_amplitude) or peak_amplitude <= 0:
        raise ValueError('Beam width requires a positive peak and a pattern through 1..90 degrees')
    levels = [20 * log10(max(.01, p / peak_amplitude)) for p in pattern]
    target = levels[0] - 6
    width = 2 * maximum
    for i in range(1, maximum + 1):
        if levels[i] < target:
            if i != 90:
                width = 2 * (i - 1 + (target - levels[i-1]) / (levels[i] - levels[i-1]))
            break
    return 2 * degrees(acos(.75)) if width == 82 else width


@dataclass(frozen=True)
class PolarPattern:
    frequency_hz: float
    angles_degrees: tuple[int, ...]
    amplitudes: tuple[float, ...]  # relative to the largest lobe
    directivity_indices_db: tuple[float, ...]
    beam_width_degrees: float | None
    ka: float | None = None  # native label uses driver Sd

    @property
    def levels_db(self):
        """Pattern display range is 0..-40 dB."""
        return tuple(20 * log10(max(.01, a)) for a in self.amplitudes)

    def coordinates(self, *, decibels=False):
        """Symmetric polar plot, with the axis pointing up and the peak at unit radius."""
        radii = tuple(1 + db / 40 for db in self.levels_db) if decibels else self.amplitudes
        return tuple((r * sin(radians(angle)), r * cos(radians(angle)))
                     for angle, r in zip(self.angles_degrees, radii))


@dataclass(frozen=True)
class DirectivityCurve:
    frequencies_hz: tuple[float, ...]
    values: tuple[float, ...]
    quantity: str
    angle_degrees: float | None = field(default=None, kw_only=True)


@dataclass(frozen=True)
class PolarMap:
    frequencies_hz: tuple[float, ...]
    angles_degrees: tuple[float, ...]
    levels_db: tuple[tuple[float, ...], ...]  # frequency-major, signed angles
    normalized: bool


@dataclass(frozen=True)
class AngularSource:
    profile: str
    throat_area_cm2: float
    mouth_area_cm2: float
    length_cm: float
    profile_options: tuple = ()

    def response(self, frequency, angle, space, speed, *, dense=False):
        return horn_directivity(frequency, self.profile, self.throat_area_cm2, self.mouth_area_cm2,
                                self.length_cm, angle_degrees=angle, radiation_mode=space,
                                sound_speed_cm_s=speed, polar=dense, **dict(self.profile_options))


def _chart_frequencies(scale):
    if not isfinite(scale) or scale <= 0:
        raise ValueError('Chart frequency scale must be positive and finite')
    return tuple(min(scale * 10 ** (i/161), 2000*scale) for i in range(533))


@dataclass(frozen=True)
class DirectivityCharts:
    source: AngularSource
    space_factor: float
    sound_speed_cm_s: float
    power_spl_at: Callable[[float], float]
    ka_driver_area_cm2: float | None = None

    def _response(self, frequency, angle=0, *, dense=False):
        return self.source.response(frequency, angle, self.space_factor, self.sound_speed_cm_s, dense=dense)

    def pattern(self, frequency_hz):
        response = self._response(frequency_hz, dense=True)
        amplitude = response.pattern
        normalized = tuple(p / response.peak_amplitude for p in amplitude)
        indices = tuple(response.directivity_index_db + 20 * log10(p / amplitude[0]) for p in amplitude)
        angles = tuple(range(1-len(amplitude), len(amplitude)))
        ka = None
        if self.ka_driver_area_cm2 is not None:
            radius = sqrt(self.ka_driver_area_cm2/pi)
            ka = 2*pi*frequency_hz/self.sound_speed_cm_s * radius
        return PolarPattern(frequency_hz, angles, normalized[:0:-1] + normalized,
                            indices[:0:-1] + indices, beam_width(amplitude, response.peak_amplitude), ka)

    def directivity_index(self, angle_degrees=0, *, frequency_scale=10):
        frequencies = _chart_frequencies(frequency_scale)
        return DirectivityCurve(frequencies, tuple(self._response(f, angle_degrees).correction_db for f in frequencies),
                                'Directivity index (dB)', angle_degrees=angle_degrees)

    def angular_response(self, angle_degrees=0, *, frequency_scale=10):
        curve = self.directivity_index(angle_degrees, frequency_scale=frequency_scale)
        space_db = 10 * log10(4 / self.space_factor)
        return DirectivityCurve(curve.frequencies_hz, tuple(self.power_spl_at(f) - space_db + index
            for f, index in zip(curve.frequencies_hz, curve.values)), 'Angular SPL (dB)', angle_degrees=angle_degrees)

    def beam_widths(self, *, frequency_scale=10):
        frequencies = _chart_frequencies(frequency_scale)
        widths = []
        for f in frequencies:
            r = self._response(f, dense=True)
            widths.append(beam_width(r.pattern, r.peak_amplitude))
        return DirectivityCurve(frequencies, tuple(widths), '−6 dB beam width (°)')

    def polar_map(self, *, frequency_scale=10, normalized=False):
        """0xca4c00 samples 144 bins/decade and interpolates half angles in dB."""
        if not isfinite(frequency_scale) or frequency_scale <= 0:
            raise ValueError('Map frequency scale must be positive and finite')
        frequencies = tuple(frequency_scale * 10 ** (i/144) for i in range(round(144*log10(2000)) + 1))
        maximum, _ = directivity_grid(self.space_factor)
        angles = tuple(i/2 for i in range(-2*maximum, 2*maximum+1))
        space_db = 10 * log10(4/self.space_factor)
        rows = []
        for f in frequencies:
            result = self._response(f, dense=True)
            on_axis = self.power_spl_at(f) - space_db + result.directivity_index_db
            levels = [max(-999, on_axis + 20*log10(p/result.pattern[0])) for p in result.pattern]
            positive = []
            for left, right in zip(levels, levels[1:]):
                positive.extend((left, (left + right)/2))
            positive.append(levels[-1])
            if normalized:
                positive = [v - levels[0] for v in positive]
            rows.append(tuple(positive[:0:-1] + positive))
        return PolarMap(frequencies, angles, tuple(rows), normalized)
