"""Hornresp 60.60 impulse synthesis, spectrum display, and WAV data."""

from dataclasses import dataclass
from math import cos, floor, hypot, isfinite, log10, pi, sin
from struct import pack

from hornresp_rounding import round_r8

SAMPLE_RATE_HZ = 48000
IMPULSE_SAMPLE_COUNT = 20001
SPECTROGRAM_TIME_COUNT = 481


@dataclass(frozen=True)
class ImpulseResponse:
    """Cropped, peak-normalized chart and full unscaled WAV source."""

    times_ms: tuple[float, ...]
    samples: tuple[float, ...]
    raw_samples: tuple[float, ...]
    samples_pcm16: tuple[int, ...]
    spectrogram_stride: int
    sample_rate_hz: int = SAMPLE_RATE_HZ

    def to_wav(self, *, bits: int = 16, offset_db: float = 0.0, offset_mode: str = 'rms') -> bytes:
        """Encode an ordinary native mono WAV, including negative-time samples."""
        return impulse_wav(self, bits=bits, offset_db=offset_db, offset_mode=offset_mode)


def _envelope(samples, frequency, radius):
    increment = (2 * pi * frequency) / SAMPLE_RATE_HZ
    accum_real = [0.0, samples[0]]
    accum_imag = [0.0, 0.0]
    for i, value in enumerate(samples[1:], 2):
        angle = i * increment
        accum_real.append(accum_real[-1] + value * cos(angle))
        accum_imag.append(accum_imag[-1] + value * sin(angle))
    return [
        hypot(accum_real[min(len(samples), i+radius)] - accum_real[max(1, i-radius)],
              accum_imag[min(len(samples), i+radius)] - accum_imag[max(1, i-radius)])
        for i in range(1, len(samples)+1)
    ]


def impulse_response(frequencies_hz, pressures_pa, reference_phase_radians,
                     reference_group_delay_ms, *, spl_db=None) -> ImpulseResponse:
    """0xCA7290/0x6C02F0 synthesis from native acoustic or Filter Wizard arrays.

    The chart arrays start at native index 1. The reference delay array also
    includes one trailing guard, used in the native 50-sample upper-band median.
    Ordinary chart magnitudes are Pa. Pass the original prepared magnitude
    ratios for an off-axis chart. Supply its actual SPL column when it differs
    from 20 log10(pressure/20 µPa).
    """
    frequencies = tuple(frequencies_hz)
    pressures = tuple(pressures_pa)
    phases = tuple(reference_phase_radians)
    delays = tuple(reference_group_delay_ms)
    count = len(frequencies)
    if count < 50 or len(pressures) != count or len(phases) != count or len(delays) != count+1:
        raise ValueError('Impulse needs at least 50 chart samples and one extra reference delay')
    if not all(isfinite(v) for values in (frequencies, pressures, phases, delays) for v in values):
        raise ValueError('Impulse chart data must be finite')
    if frequencies[0] <= 0 or any(a >= b for a, b in zip(frequencies, frequencies[1:])):
        raise ValueError('Impulse chart frequencies must be positive and increasing')
    if min(pressures) < 0 or max(pressures) == 0:
        raise ValueError('Impulse chart pressures must be nonnegative with a nonzero sample')
    levels = pressures if spl_db is None else tuple(spl_db)
    if len(levels) != count or not all(isfinite(v) for v in levels) or max(levels) <= -999:
        raise ValueError('Impulse baseline needs a finite chart SPL above -999 dB')
    peak_frequency = frequencies[max(range(count), key=levels.__getitem__)]

    delay = min(sorted(delays[-50:])[24] / 1000, .025)
    half_window = max(round_r8(SAMPLE_RATE_HZ * delay, 0) + 10001, 10001)
    half_window = int(half_window)
    taper_start = int(round_r8(.9 * half_window))
    half_span = 10000 / SAMPLE_RATE_HZ
    times = [(2 * half_span * i / 20000) - half_span for i in range(IMPULSE_SAMPLE_COUNT)]
    raw = [0.0] * IMPULSE_SAMPLE_COUNT
    for f, pressure, phase in zip(frequencies, pressures, phases):
        centre = int(round_r8(3360000 / f + .5000000100000001, 0))
        lower = max(1, half_window - centre)
        upper = min(IMPULSE_SAMPLE_COUNT, centre + half_window)
        start = max(taper_start, lower)
        if upper < start:
            continue
        if upper == lower:
            raise ValueError('Impulse synthesis has a zero-width frequency window')
        angle = 2 * pi * f
        for n in range(start, upper+1):
            window = ((cos((n-half_window) * (2*pi) / (upper-lower)) + 1) * .5)**2
            raw[n-1] += cos(angle * times[n-1] + phase) * (pressure * (f * window))

    taper_end = 10001 if delay > 0 else half_window
    for n in range(taper_start, taper_end+1):
        raw[n-1] *= ((n-taper_start) / (taper_end-taper_start))**4
    magnitude = max(map(abs, raw))
    if magnitude == 0:
        raise ValueError('Impulse synthesis has zero peak magnitude')
    pcm_scale = 32767 / magnitude
    pcm = tuple(floor(pcm_scale * sample) for sample in raw)

    high_band = _envelope(pcm, 9000, round(SAMPLE_RATE_HZ / 27000))
    peak = 1 + max(range(len(pcm)), key=high_band.__getitem__)
    main_band = _envelope(pcm, peak_frequency, round(SAMPLE_RATE_HZ / (3 * peak_frequency)))
    main_band_peak = max(main_band)
    first = next((i for i, value in enumerate(main_band[:peak], 1)
                  if value > main_band_peak / 200), None)
    last = next((i for i in range(len(main_band), peak-1, -1)
                 if main_band[i-1] > main_band_peak / 100), None)
    if first is None or last is None:
        raise ValueError('Native impulse envelope does not define a chart window')
    width = round((last-first+1) * 1.2)
    first = max(1, round((last+first) / 2) - round(width*1.15 / 2))
    last = IMPULSE_SAMPLE_COUNT if width > IMPULSE_SAMPLE_COUNT else first+width
    stride = round((last-first+1) / SPECTROGRAM_TIME_COUNT + .5)
    last = peak + round(stride * SPECTROGRAM_TIME_COUNT * (last-peak) / (last-first+1))
    first = last - stride*SPECTROGRAM_TIME_COUNT + 1
    if not 1 <= first <= last <= IMPULSE_SAMPLE_COUNT:
        raise ValueError('Native impulse window falls outside the synthesized record')

    chart = pcm[first-1:last]
    chart_peak = max(map(abs, chart)) or 1
    time_s = (first-peak+1) / SAMPLE_RATE_HZ
    chart_times = []
    for _ in chart:
        chart_times.append(time_s * 1000)
        time_s += 1 / SAMPLE_RATE_HZ
    return ImpulseResponse(tuple(chart_times), tuple(.9*(sample/chart_peak) for sample in chart),
                           tuple(raw), chart, stride)


@dataclass(frozen=True)
class ImpulseSpectrogram:
    """Native spectrogram levels by frequency row and time column."""

    frequencies_hz: tuple[float, ...]
    times_ms: tuple[float, ...]
    levels_db: tuple[tuple[float, ...], ...]


def impulse_spectrogram(response: ImpulseResponse, *, frequency_scale: float = 10) -> ImpulseSpectrogram:
    """0xCA5C70 logarithmic chart with sliding quadrature and a −40 dB floor."""
    if frequency_scale not in (1, 10):
        raise ValueError('Impulse spectrogram frequency scale must be 1 or 10')
    samples = response.samples_pcm16
    size = len(samples)
    stride = response.spectrogram_stride
    if size != SPECTROGRAM_TIME_COUNT*stride or len(response.times_ms) != size or size < 3:
        raise ValueError('Spectrogram requires a native cropped impulse')
    frequencies = tuple(frequency_scale * 10**((i+84)/141) for i in range(340))
    rows = {}
    for i in range(0, 340, 3):
        f = frequencies[i]
        omega_ms = (2*pi*f) / 1000
        window = round(SAMPLE_RATE_HZ/(1.5*f))
        if window > size:
            window = size-2
        accum_real, accum_imag = [0.0]*size, [0.0]*size
        for k in range(1, size):
            angle = response.times_ms[k] * omega_ms
            accum_real[k] = accum_real[k-1] + samples[k]*cos(angle)
            accum_imag[k] = accum_imag[k-1] + samples[k]*sin(angle)
        for channel in (accum_real, accum_imag):
            for _ in range(2):
                for k in range(1, size-window):
                    channel[k] = channel[k+window] + (channel[k-1] - channel[k])
                channel[0] = 0
                for k in range(size-window-1, size):
                    channel[k] = channel[k-1]
            channel[0] = 0
        offset = round(1.5*window)
        row = []
        for column in range(SPECTROGRAM_TIME_COUNT):
            left = min(max(column*stride-offset, 0), size-1)
            right = min(max(column*stride-offset+window, 0), size-1)
            magnitude = hypot(accum_real[right]-accum_real[left], accum_imag[right]-accum_imag[left]) * (f*f)
            row.append(20*log10(magnitude) if magnitude else -999.0)
        rows[i] = row
    for i in range(0, 337, 3):
        start, end = rows[i], rows[i+3]
        delta = frequencies[i+3] - frequencies[i]
        for step in (1, 2):
            fraction = (frequencies[i+step] - frequencies[i]) / delta
            rows[i+step] = [a + (b-a)*fraction for a, b in zip(start, end)]
    maximum = max(max(rows[i]) for i in range(1, 340))
    levels = tuple(tuple(max(-40.0, value-maximum) for value in rows[i]) for i in range(1, 340))
    spacing = (response.times_ms[-1] - response.times_ms[0]) / SPECTROGRAM_TIME_COUNT
    times = tuple(response.times_ms[0] + i*spacing for i in range(SPECTROGRAM_TIME_COUNT))
    return ImpulseSpectrogram(frequencies[1:], times, levels)


def impulse_wav(response: ImpulseResponse, *, bits: int = 16, offset_db: float = 0.0,
                offset_mode: str = 'rms') -> bytes:
    """Full-length 0xFBD8C0/0xFD1090 little-endian 16-bit PCM or IEEE float WAV."""
    if bits not in (16, 32) or offset_mode not in ('rms', 'peak') or not isfinite(offset_db):
        raise ValueError('Select 16- or 32-bit WAV and a finite rms or peak dB offset')
    samples = response.raw_samples
    if len(samples) != IMPULSE_SAMPLE_COUNT or response.sample_rate_hz != SAMPLE_RATE_HZ:
        raise ValueError('WAV export requires the native 20,001-sample impulse at 48 kHz')
    width = bits // 8
    size = width * len(samples)
    header = pack('<4sI4s4sIHHIIHH4sI', b'RIFF', size+36, b'WAVE', b'fmt ', 16,
                  1 if bits == 16 else 3, 1, SAMPLE_RATE_HZ, SAMPLE_RATE_HZ*width,
                  width, bits, b'data', size)
    if bits == 16:
        peak = max(map(abs, samples))
        scale = 32767 / peak if peak else 0
        return header + pack(f'<{len(samples)}h', *(floor(sample*scale) for sample in samples))
    effective_offset = offset_db - (10*log10(2) if offset_mode == 'peak' else 0)
    gain = 10**(effective_offset / 20)
    return header + pack(f'<{len(samples)}f', *(sample / 33.565 / gain for sample in samples))
