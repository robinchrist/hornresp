"""Prepared Filter Wizard settings shared by the point solver and sweep."""

from dataclasses import dataclass, field
from math import isfinite

from hornresp_filters import (active_filter_response, biquad_coefficients, equalizer_response,
                             linkwitz_circuit_response, linkwitz_components)
from hornresp_rounding import round_r8


@dataclass(frozen=True)
class Crossover:
    """Native alignment 1 Butterworth, 2 Linkwitz-Riley, 3 Bessel, 4/5 variable Q."""

    mode: int
    highpass_hz: float = 0
    lowpass_hz: float = 0
    highpass_parameter: float = 2
    lowpass_parameter: float = 2

    def __post_init__(self):
        if type(self.mode) is not int or self.mode not in range(1, 6):
            raise ValueError('Unknown active crossover alignment')
        for cutoff, parameter in ((self.highpass_hz, self.highpass_parameter),
                                  (self.lowpass_hz, self.lowpass_parameter)):
            if not isfinite(cutoff) or cutoff < 0 or cutoff and (not isfinite(parameter) or parameter <= 0):
                raise ValueError('Each enabled cutoff needs a positive finite order or Q')
        self.response(self.highpass_hz or self.lowpass_hz or 100)

    def response(self, frequency_hz):
        return active_filter_response(frequency_hz, self.mode, self.highpass_hz,
            self.lowpass_hz, self.highpass_parameter, self.lowpass_parameter)


@dataclass(frozen=True)
class EqualizerBand:
    """A saved band kind, centre frequency in Hz, Q, and gain in dB."""

    kind: int
    frequency_hz: float
    q: float = 1
    gain_db: float = 0
    retained_coefficients: tuple | None = None

    def prepare(self):
        if type(self.kind) is not int:
            raise ValueError('Use an integer EQ band kind')
        if not isfinite(self.frequency_hz) or self.frequency_hz < 0:
            raise ValueError('EQ frequency must be finite and nonnegative')
        if self.kind > -7 or self.frequency_hz == 0:
            return self.kind, self.frequency_hz, (), ()
        if not isfinite(self.q) or self.q <= 0 or not isfinite(self.gain_db):
            raise ValueError('EQ bands need positive finite Q and finite gain')
        coefficients = biquad_coefficients(self.kind, self.frequency_hz, self.q, self.gain_db)
        if coefficients is None:
            coefficients = self.retained_coefficients
            if (coefficients is None or len(coefficients) != 2 or
                    any(len(row) != 3 or not all(map(isfinite, row)) for row in coefficients)):
                raise ValueError('This active band kind requires the retained numerator and denominator')
        return self.kind, self.frequency_hz, *map(tuple, coefficients)


@dataclass(frozen=True)
class LinkwitzTransform:
    capacitances: tuple[float, float, float]  # F
    resistances: tuple[float, float, float]  # ohm

    def __post_init__(self):
        for field_name in ('capacitances', 'resistances'):
            values = tuple(getattr(self, field_name))
            if len(values) != 3 or not all(isfinite(v) and v > 0 for v in values):
                raise ValueError('The Linkwitz circuit needs three positive finite values of each kind')
            object.__setattr__(self, field_name, values)

    @classmethod
    def design(cls, natural_hz, target_hz, natural_q, target_q, *, c2_uf=.047):
        if not all(isfinite(v) and v > 0 for v in (natural_hz, target_hz, natural_q, target_q, c2_uf)):
            raise ValueError('Linkwitz frequencies, quality factors and C2 must be positive and finite')
        try:
            caps, resistors, _, k = linkwitz_components(round_r8(natural_hz, 1), target_hz,
                                                       round_r8(natural_q, 2), target_q)
        except ZeroDivisionError as exc:
            raise ValueError('Singular Linkwitz circuit design') from exc
        if k <= 0:
            raise ValueError('The Linkwitz circuit requires positive k')
        scale = c2_uf / .047
        return cls(tuple(c * scale for c in caps), tuple(r / scale for r in resistors))

    def response(self, frequency_hz):
        return linkwitz_circuit_response(frequency_hz, self.capacitances, self.resistances)


@dataclass(frozen=True)
class ActiveFilter:
    """Crossover and up to six parametric bands. Linkwitz occupies band one."""

    crossover: Crossover | None = None
    bands: tuple[EqualizerBand | LinkwitzTransform | None, ...] = ()
    enabled: bool = True
    _prepared: tuple = field(init=False, repr=False)

    def __post_init__(self):
        if not isinstance(self.enabled, bool):
            raise ValueError('Filter enable must be boolean')
        if self.crossover is not None and not isinstance(self.crossover, Crossover):
            raise ValueError('Use Crossover for the active alignment')
        bands = tuple(self.bands)
        if len(bands) > 6:
            raise ValueError('The equalizer has six bands')
        bypass = (0, 0, (), ())
        prepared = []
        for i, band in enumerate(bands):
            if band is None:
                prepared.append(bypass)
            elif isinstance(band, LinkwitzTransform) and i == 0:
                prepared.append((-16, 1, (), ()))
            elif i == 0 and isinstance(band, EqualizerBand) and band.kind == -16:
                if not isfinite(band.frequency_hz) or band.frequency_hz < 0:
                    raise ValueError('Linkwitz frequency must be finite and nonnegative')
                prepared.append((-16, band.frequency_hz, (), ()))
            elif isinstance(band, EqualizerBand) and band.kind != -16:
                prepared.append(band.prepare())
            else:
                raise ValueError('Use EqualizerBand or a LinkwitzTransform in the first slot')
        object.__setattr__(self, 'bands', bands)
        object.__setattr__(self, '_prepared', tuple(prepared + [bypass] * (6-len(bands))))

    def response(self, frequency_hz):
        if not isfinite(frequency_hz) or frequency_hz <= 0:
            raise ValueError('Filter frequency must be positive and finite')
        if not self.enabled:
            return 1.0, 0.0
        gain, phase = self.crossover.response(frequency_hz) if self.crossover else (1.0, 0.0)
        if self.bands:
            first = self.bands[0]
            transform = first.response(frequency_hz) if isinstance(first, LinkwitzTransform) else None
            eq_gain, eq_phase = equalizer_response(frequency_hz, self._prepared, transform)
            gain *= eq_gain
            phase += eq_phase
        return gain, phase
