"""Time-domain calculations compared with original Hornresp x86 outputs."""

from dataclasses import replace
from hashlib import sha256
from math import isclose, log10, sin
from pathlib import Path
from struct import pack, unpack
import subprocess
import unittest

from hornresp_phase import frequency_grid
from hornresp_time_domain import ImpulseResponse, impulse_response, impulse_spectrogram, impulse_wav

NATIVE = Path(__file__).resolve().parents[1] / 'analysis/recovery/time-domain/native'
CALLS = []


def native(operation, values, payload):
    params = (*values, *([0] * (12-len(values))))
    packet = pack('<I12d', operation, *params) + pack(f'<{len(payload)}d', *payload)
    result = subprocess.run([NATIVE/'oracle', NATIVE/'image.bin', NATIVE/'helpers.bin'],
                            input=packet, capture_output=True, timeout=20)
    CALLS.append(dict(
        operation=operation, parameters=values, input_sha256=sha256(packet).hexdigest(),
        output_sha256=sha256(result.stdout).hexdigest(), output_bytes=len(result.stdout),
        exit_code=result.returncode,
    ))
    if result.returncode:
        raise AssertionError(f'Original time-domain code failed ({result.returncode}): {result.stderr!r}')
    return result.stdout


def original_chart(operation, frequencies, magnitudes, phases, delays, levels, *options):
    """Send prepared chart arrays plus the native +1 reference delay guard."""
    rows = zip(frequencies, magnitudes, phases, delays, levels)
    payload = (*[value for row in rows for value in row], delays[-1])
    output = native(operation, (len(frequencies), *options), payload)
    return unpack(f'<{len(output)//8}d', output)


def chart(scale, delay, phase_depth=0):
    frequencies = frequency_grid(scale)[11:-2]
    magnitudes = tuple(1 / (1 + (f/(100*scale))**2) / (1 + (5*scale/f)**2)
                       for f in frequencies)
    phases = tuple(phase_depth * sin(log10(f)) for f in frequencies)
    delays = [delay] * (len(frequencies)+1)
    levels = tuple(-abs(f - 50*scale) for f in frequencies)
    return frequencies, magnitudes, phases, delays, levels


class TimeDomainTests(unittest.TestCase):
    def assertSeries(self, actual, expected, *, atol=1e-10):
        self.assertEqual(len(actual), len(expected))
        for index, (model, native_value) in enumerate(zip(actual, expected)):
            if not isclose(model, native_value, rel_tol=3e-12, abs_tol=atol):
                self.fail(f'Index {index}: Python {model!r}, native {native_value!r}')

    def check_impulse(self, inputs, *, operation=1):
        model = impulse_response(*inputs[:4], spl_db=inputs[4])
        actual = original_chart(operation, *inputs)
        length = int(actual[0])
        stride = int(actual[1])
        raw = actual[2:20003]
        pcm = tuple(int(v) for v in actual[20003:20003+length])
        times = actual[20003+length:]
        self.assertSeries(model.raw_samples, raw)
        self.assertSeries(model.times_ms, times)
        self.assertEqual(model.spectrogram_stride, stride)
        if model.samples_pcm16 != pcm:
            # Binary64/libm and x87 can place the signed absolute peak on
            # opposite sides of the final PCM truncation boundary.
            differences = [(a, b) for a, b in zip(model.samples_pcm16, pcm) if a != b]
            self.assertEqual(len(differences), 1)
            self.assertEqual(set(differences[0]), {-32768, -32767})
        return model, pcm

    def test_ordinary_impulse_and_filter_wizard_reuse(self):
        inputs = chart(10, 1)
        impulse, _ = self.check_impulse(inputs)
        self.assertSeries(impulse.samples, original_chart(6, *inputs))
        self.assertEqual(max(map(abs, impulse.samples)), .9)
        self.check_impulse(chart(10, -20, .13), operation=3)

    def test_reference_delay_guard_changes_the_native_median(self):
        native_inputs = chart(10, 12)
        delays = native_inputs[3]
        delays[-50:-26] = [-1] * 24
        delays[-1] = -1
        negative, _ = self.check_impulse(native_inputs)
        delays[-1] = 12
        positive, _ = self.check_impulse(native_inputs)
        self.assertNotEqual(negative.raw_samples, positive.raw_samples)

    def test_spectrogram_all_cells_both_ranges_and_entry_paths(self):
        for scale, delay, phase, fresh in ((10, 29, .4, True), (1, 2, .4, False)):
            with self.subTest(scale=scale, fresh_impulse=fresh):
                inputs = chart(scale, delay, phase)
                response, pcm = self.check_impulse(inputs)
                # Compare the spectral stage at the same quantized input when
                # the original x87/Variant boundary rounds a peak differently.
                response = replace(response, samples_pcm16=pcm)
                model = impulse_spectrogram(response, frequency_scale=scale)
                native_output = original_chart(2, *inputs, scale, int(fresh))
                self.assertSeries(model.frequencies_hz, native_output[:339])
                actual_levels = tuple(value for row in model.levels_db for value in row)
                self.assertSeries(actual_levels, native_output[339:])
                self.assertEqual(len(model.times_ms), 481)
                self.assertEqual(min(actual_levels), -40)
                self.assertEqual(max(actual_levels), 0)

    def test_original_wav_bytes_integer_and_float_offsets(self):
        pattern = (2.0, -2.0, 1.7, -.11, 0.)
        raw = tuple(pattern[i % len(pattern)] for i in range(20001))
        response = ImpulseResponse((), (), raw, (), 0)
        for bits, db, peak in ((16, 0, False), (32, 0, False), (32, 6.75, True), (32, -4.5, False)):
            with self.subTest(bits=bits, offset=db, peak=peak):
                actual = native(4 if bits==16 else 5, (db, int(peak)), raw)
                model = impulse_wav(response, bits=bits, offset_db=db, offset_mode='peak' if peak else 'rms')
                self.assertEqual(model, actual)

    def test_prepared_chart_requires_reference_delay_guard(self):
        frequencies, magnitudes, phases, delays, levels = chart(10, 1)
        with self.assertRaisesRegex(ValueError, 'extra reference delay'):
            impulse_response(frequencies, magnitudes, phases, delays[:-1], spl_db=levels)
