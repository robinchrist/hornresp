"""Hornresp 60.60 room-gain profile import and power-chart selection."""

from bisect import bisect_left
from dataclasses import dataclass
from functools import cached_property
from math import isfinite, nan
from pathlib import Path
import re

from hornresp_phase import frequency_grid
from hornresp_polar import DirectivityCurve


_PROFILE_FREQUENCIES = frequency_grid()[11:-1]
_RECORD_CHARACTERS = re.compile(r'[0-9.,\- \t]+')
_DECIMAL = re.compile(r'-?(?:[0-9]+(?:[.,][0-9]*)?|[.,][0-9]+)')


@dataclass(frozen=True)
class RoomGainChart(DirectivityCurve):
    """A power-chart view whose mask is also available to cursor and export."""

    valid: tuple[bool, ...]


@dataclass(frozen=True)
class RoomGainProfile:
    """Frequency-ordered (Hz, gain in dB) measurements relative to 0 dB."""

    records: tuple[tuple[float, float], ...]

    def __post_init__(self):
        data = tuple((float(frequency), float(gain)) for frequency, gain in self.records)
        if not data or not all(isfinite(frequency) and isfinite(gain) for frequency, gain in data):
            raise ValueError('Room gain requires finite frequency and gain records')
        usable = tuple((f, gain) for f, gain in data if 10 <= f <= 20000)
        if any(left[0] >= right[0] for left, right in zip(usable, usable[1:])):
            raise ValueError('Room gain frequencies must increase strictly')
        object.__setattr__(self, 'records', usable)

    @classmethod
    def parse(cls, text: str | bytes):
        """Read native, whitespace-delimited .txt or .frd contents."""
        if isinstance(text, bytes):
            text = text.decode('cp1252', errors='replace')
        rows = []
        for i, line in enumerate(text.splitlines(), 1):
            # The import routine skips headers and any line with foreign characters.
            if _RECORD_CHARACTERS.fullmatch(line) is None or not line.strip():
                continue
            fields = line.split()
            if len(fields) < 2 or not all(_DECIMAL.fullmatch(field) for field in fields[:2]):
                raise ValueError(f'Invalid room gain frequency or gain at line {i}')
            rows.append(tuple(float(field.replace(',', '.')) for field in fields[:2]))
        return cls(tuple(rows))

    @classmethod
    def load(cls, path):
        """Load a .txt or .frd profile from disk."""
        path = Path(path)
        if path.suffix.lower() not in ('.txt', '.frd'):
            raise ValueError('Choose a .txt or .frd room gain profile')
        return cls.parse(path.read_bytes())

    @property
    def frequencies_hz(self):
        return _PROFILE_FREQUENCIES

    @cached_property
    def _record_frequencies(self):
        return tuple(f for f, _ in self.records)

    def gain_at(self, frequency_hz):
        """Interpolate in Hz. Return None outside the measured span."""
        if not isfinite(frequency_hz) or frequency_hz <= 0:
            raise ValueError('Room gain lookup requires a positive finite frequency')
        frequencies = self._record_frequencies
        if not frequencies or frequency_hz < frequencies[0] or frequency_hz > frequencies[-1]:
            return None
        j = bisect_left(frequencies, frequency_hz)
        if j == 0:
            return self.records[0][1]
        (low, a), (high, b) = self.records[j-1:j+1]
        return a + (frequency_hz-low)*(b-a)/(high-low)

    @cached_property
    def _sampled(self):
        samples = tuple(map(self.gain_at, self.frequencies_hz))
        return (tuple(0. if gain is None else gain for gain in samples),
                tuple(gain is not None for gain in samples))

    @property
    def gain_db(self):
        """Native room gain array, with zero stored in invalid entries."""
        return self._sampled[0]

    @property
    def valid(self):
        """Native room gain validity array, including measured zeros."""
        return self._sampled[1]

    def chart(self):
        return room_gain_chart(self.frequencies_hz, profile=self, mode='profile')


def room_gain_chart(frequencies_hz, spl_db=None, *, profile=None, mode='excluded',
                    frequency_scale=10, start_index=1):
    """Select the dry, corrected or profile-only trace by native array index."""
    if mode not in ('excluded', 'included', 'profile'):
        raise ValueError('Select excluded, included or profile room gain')
    frequencies = tuple(frequencies_hz)
    if mode in ('included', 'profile'):
        if frequency_scale != 10:
            raise ValueError('Room gain requires the 10–20000 Hz chart frequency scale')
        if not isinstance(profile, RoomGainProfile):
            raise ValueError('Import a room gain profile')
        if type(start_index) is not int or not 1 <= start_index <= len(profile.frequencies_hz):
            raise ValueError('Room gain chart indices must be within 1–533')
        end = start_index + len(frequencies) - 1
        if end > len(profile.frequencies_hz):
            raise ValueError('Room gain chart indices must be within 1–533')
        correction = profile.gain_db[start_index-1:end]
        valid = profile.valid[start_index-1:end]
    else:
        valid = (True,)*len(frequencies)
    if mode == 'profile':
        values = correction
        label = 'Room Gain Profile (dB)'
    else:
        if spl_db is None:
            raise ValueError('The power chart requires its dry SPL values')
        values = tuple(spl_db)
        if len(values) != len(frequencies):
            raise ValueError('SPL values must align with the chart frequency grid')
        label = 'Acoustical Power (dB)'
        if mode == 'included':
            values = tuple(spl + gain for spl, gain in zip(values, correction))
            label = 'Acoustical Power with Room Gain (dB)'
    return RoomGainChart(frequencies, tuple(v if show else nan for v, show in zip(values, valid)), label, valid)
