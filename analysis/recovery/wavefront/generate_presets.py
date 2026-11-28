"""Capture the supplied frmWavefront presets as symmetric row runs."""

from itertools import groupby
from pathlib import Path
import struct
import subprocess

HERE = Path(__file__).resolve().parent
ROOT = HERE.parents[2]
NATIVE = HERE/'native'
PRESETS = (
    ('Point Source', (27,45,81,135)),
    ('Piston in Baffle', (45,81,135)),
    ('Bessel Horn', (81,135)),
    ('Conical Horn', (81,135)),
    ('Exponential Horn', (81,135)),
    ('Hyperbolic-Exponential Horn', (81,135)),
    ('Le Cléac’h Horn', (81,135)),
    ('Oblate Spheroidal Waveguide', (81,135)),
    ('Parabolic Horn', (81,135)),
    ('Radius Horn', (81,135)),
    ('Spherical Wave Horn', (81,135)),
    ('Tractrix Horn', (81,135)),
    ('Conical Horn - 2 Segments', (81,135)),
)


def original(kind, resolution):
    packet = struct.pack('<I12d',361,kind,resolution,*([0]*10))
    result = subprocess.run([NATIVE/name for name in ('oracle','image.bin','helpers.bin')],
                            input=packet,capture_output=True,timeout=5)
    if result.returncode or len(result.stdout) != 8+resolution*resolution:
        raise RuntimeError(f'Native preset {kind}/{resolution}: {result.stderr.decode().strip()}')
    return packet, result.stdout


def row_runs(raster, resolution):
    for y in range(resolution//2+1):
        row = raster[y*resolution:(y+1)*resolution]
        assert row == raster[(resolution-y-1)*resolution:(resolution-y)*resolution]
        runs = []
        start = 0
        for flags, group in groupby(row):
            count = len(tuple(group))
            if flags != 4:
                runs.append((start,start+count-1,flags))
            start += count
        if runs:
            yield y,tuple(runs)


def main():
    lines = [
        '"""Original frmWavefront row runs captured by generate_presets.py.',
        '',
        'Each run gives inclusive column endpoints and cell flags.',
        'Bit 0 is a wall, bit 1 a source marker. Remaining bits store side + 1.',
        'Rows below the axis mirror the upper half.',
        '"""',
        '',
        'WAVEFRONT_RASTERS = {',
    ]
    for kind,(name,resolutions) in enumerate(PRESETS):
        lines.append(f'    {name!r}: {{')
        for resolution in resolutions:
            _,output = original(kind,resolution)
            cell, = struct.unpack('<d',output[:8])
            lines.append(f'        {resolution}: ({cell!r}, (')
            for y,runs in row_runs(output[8:],resolution):
                lines.append(f'            ({y}, {runs!r}),')
            lines.append('        )),')
        lines.append('    },')
    lines.append('}')
    (ROOT/'hornresp_wavefront_preset_data.py').write_text('\n'.join(lines)+'\n')


if __name__ == '__main__':
    main()
