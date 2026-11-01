"""Attribute existing asymptotic Bessel differences using unchanged native ops.

This replaces one helper at a time in an in-memory expression, never in the
shared implementation. It diagnoses the retained partial-filling failures.
"""
import hashlib
import json
from math import pi, ulp
from pathlib import Path
import struct
import subprocess
import sys

ROOT = Path(__file__).resolve().parents[3]
HERE = Path(__file__).resolve().parent
sys.path.insert(0, str(ROOT))
import hornresp_special as special
from hornresp_math import complex_cos, complex_sin, complex_sqrt, complex_real_power

calls = []
cache = {}


def native(operation, values):
    key = operation, tuple(values)
    if key not in cache:
        packet = list(values) + [0] * (12 - len(values))
        result = subprocess.run([str(HERE/'native/oracle'), str(HERE/'native/image.bin'),
                                 str(HERE/'native/helpers.bin')],
                                input=struct.pack('<I12d', operation, *packet), capture_output=True, timeout=5)
        assert result.returncode == 0, (operation, values, result.stderr)
        cache[key] = struct.unpack('<10d', result.stdout)
        calls.append({'operation': operation, 'inputs': packet, 'outputs': cache[key]})
    return cache[key]


def candidate(z, helpers):
    radius = abs(z)
    assert z.real > 0 and radius > 12
    count = 8 if radius >= 50 else 10 if radius >= 35 else 12
    norm = z.real * z.real + z.imag * z.imag
    scale_arg = complex((z.real * (2 / pi)) / norm, (z.imag * (-2 / pi)) / norm)
    scale = complex(*native(10, (scale_arg.real, scale_arg.imag))[:2]) if 'sqrt' in helpers else complex_sqrt(scale_arg)
    values = []
    for order, even, odd, leading in ((0, special.P0, special.Q0, -.125),
                                      (1, special.P1, special.Q1, .375)):
        p = 1+0j
        q = complex((z.real * leading) / norm, (z.imag * -leading) / norm)
        for n in range(1, count + 1):
            for coefficients, exponent in ((even, -2*n), (odd, -2*n-1)):
                power = (complex(*native(14, (z.real, z.imag, exponent))[:2]) if 'power' in helpers
                         else complex_real_power(z, exponent))
                if coefficients is even:
                    p += coefficients[n-1] * power
                else:
                    q += coefficients[n-1] * power
        angle = z - pi * (.25 + .5 * order)
        cosine = complex(*native(0, (angle.real, angle.imag))[:2]) if 'trig' in helpers else complex_cos(angle)
        sine = complex(*native(1, (angle.real, angle.imag))[:2]) if 'trig' in helpers else complex_sin(angle)
        values.append((scale * (p*cosine-q*sine), scale * (p*sine+q*cosine)))
    (j0, y0), (j1, y1) = values
    return j0, j1, y0, y1


def scalar_parts(values):
    return [part for value in values for part in (value.real, value.imag)]


original_failures = json.loads((HERE/'evidence/partial-filling-parabolic-failures.json').read_text())
arguments = sorted({tuple(argument) for case in original_failures['cases']
                    for piece in case['material_matrix_reduction']
                    for argument in piece['complex_bessel_arguments'] if abs(complex(*argument)) > 12})
results = []
for argument in arguments:
    z = complex(*argument)
    actual = native(15, argument)[:8]
    variants = {'current': special.complex_bessel(z)}
    variants.update({'+'.join(helpers) if helpers else 'explicit_division': candidate(z, helpers)
                     for helpers in ((), ('power',), ('trig',), ('power', 'trig'), ('power', 'trig', 'sqrt'))})
    differences = {name: [int(round((v-n)/ulp(n))) for v, n in zip(scalar_parts(values), actual)]
                   for name, values in variants.items()}
    results.append({'argument': argument, 'native': actual, 'ulp_differences': differences})
    print(argument, differences)
paths = ['hornresp_math.py', 'hornresp_special.py', str(Path(__file__).relative_to(ROOT)),
         'analysis/recovery/profiles/native/helpers.bin', 'analysis/recovery/profiles/native/image.bin']
receipt = {'scope': 'One-helper-at-a-time numerical attribution, not an implementation change.',
           'sha256': {p: hashlib.sha256((ROOT/p).read_bytes()).hexdigest() for p in paths},
           'results': results, 'calls': calls}
(HERE/'evidence/bessel-rounding-attribution.json').write_text(json.dumps(receipt, indent=2)+'\n')
print('Retained', len(calls), 'native calls')
